import 'package:fa5_creativity_app/config/app_config.dart';
import 'package:fa5_creativity_app/detail/slot_detail_screen.dart';
import 'package:fa5_creativity_app/home/chart/chart.dart';
import 'package:fa5_creativity_app/home/slots/best_window_card.dart';
import 'package:fa5_creativity_app/home/slots/slots_list.dart';
import 'package:fa5_creativity_app/model/city_location.dart';
import 'package:fa5_creativity_app/model/hourly_slot.dart';
import 'package:fa5_creativity_app/model/walk_forecast.dart';
import 'package:fa5_creativity_app/service/weather_service.dart';
import 'package:fa5_creativity_app/model/app_user.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen(
    this.switchTheme, {
    super.key,
    required this.currentUser,
    required this.logout,
  });

  final void Function() switchTheme;
  final void Function() logout;
  final AppUser currentUser;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final weatherService = WeatherService();
  final cityController = TextEditingController();

  var isLoading = false;
  var notFound = false;
  String? errorMessage;
  String lastQuery = AppConfig.defaultCity;

  List<CityLocation> cityMatches = [];
  WalkForecast? forecast;
  int selectedDayOffset = 0;

  Future<void> proceedLogout() async {
    await Future.delayed(Durations.medium1);
    widget.logout();
  }

  void toLogout() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'Logout confirmation',
          style: Theme.of(context).textTheme.titleMedium!
              .copyWith(fontWeight: FontWeight.bold),
        ),
        content: Text(
          'Are you sure you want to logout?',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
            },
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              proceedLogout();
            },
            child: Text('Yes'),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    loadCityByName(AppConfig.defaultCity);
  }

  @override
  void dispose() {
    cityController.dispose();
    super.dispose();
  }

  Future<void> loadCityByName(String query) async {
    final cleaned = query.trim();
    if (cleaned.isEmpty) return;

    FocusManager.instance.primaryFocus?.unfocus();

    setState(() {
      isLoading = true;
      notFound = false;
      errorMessage = null;
      lastQuery = cleaned;
    });

    try {
      final matches = await weatherService.searchCities(query: cleaned);
      if (!mounted) return;

      if (matches.isEmpty) {
        setState(() {
          cityMatches = [];
          forecast = null;
          notFound = true;
          isLoading = false;
        });
        return;
      }
      final tempForecast = await weatherService.getForecast(
        location: matches.first,
      );
      if (!mounted) return;

      setState(() {
        cityMatches = matches;
        forecast = tempForecast;
        isLoading = false;
      });
    } on WeatherServiceException catch (error) {
      if (!mounted) return;
      setState(() {
        errorMessage = error.message;
        isLoading = false;
      });
    }
  }

  Future<void> selectCity(CityLocation city) async {
    setState(() {
      isLoading = true;
      notFound = false;
      errorMessage = null;
    });

    try {
      final tempForecast = await weatherService.getForecast(location: city);
      if (!mounted) return;

      setState(() {
        forecast = tempForecast;
        isLoading = false;
      });
    } on WeatherServiceException catch (error) {
      if (!mounted) return;
      setState(() {
        errorMessage = error.message;
        isLoading = false;
      });
    }
  }

  void openDetails(HourlySlot slot) {
    final currentForecast = forecast;
    if (currentForecast == null) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) =>
            SlotDetailScreen(location: currentForecast.location, slot: slot),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentForecast = forecast;
    final daySlots = currentForecast != null
        ? currentForecast.slotsForDay(selectedDayOffset)
        : <HourlySlot>[];
    final activeSlots = daySlots
        .where((s) => s.time.hour >= 5 && s.time.hour <= 22)
        .toList();
    final bestWindow = currentForecast?.bestTwoHourWindow(selectedDayOffset);

    Widget mainContent = Center(
      child: Text(
        'Search a city to view outdoor comfort windows~',
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );

    if (isLoading) {
      mainContent = const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            CircularProgressIndicator(),
            Text('Checking live outdoor conditions...'),
          ],
        ),
      );
    } else if (errorMessage != null) {
      mainContent = Center(
        child: Padding(
          padding: EdgeInsets.all(AppConfig.padLarge),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 12,
            children: [
              Icon(
                Icons.wifi_off,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              ),
              Text(
                'Could not load forecast',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                errorMessage!,
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              ElevatedButton.icon(
                onPressed: () => loadCityByName(lastQuery),
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
              ),
            ],
          ),
        ),
      );
    } else if (notFound) {
      mainContent = Center(
        child: Padding(
          padding: EdgeInsets.all(AppConfig.padLarge),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 12,
            children: [
              Icon(
                Icons.location_off,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              ),
              Text(
                'No city found for "$lastQuery"',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              ElevatedButton(
                onPressed: () {
                  cityController.clear();
                  loadCityByName(AppConfig.defaultCity);
                },
                child: const Text('Back to ${AppConfig.defaultCity}'),
              ),
            ],
          ),
        ),
      );
    } else if (currentForecast != null && activeSlots.isNotEmpty) {
      mainContent = RefreshIndicator(
        onRefresh: () => selectCity(currentForecast.location),
        child: ListView(
          padding: const EdgeInsets.only(bottom: AppConfig.padLarge),
          children: [
            if (cityMatches.length > 1)
              SizedBox(
                height: 44,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConfig.padMedium,
                  ),
                  scrollDirection: Axis.horizontal,
                  itemCount: cityMatches.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (ctx, index) {
                    final match = cityMatches[index];
                    return ChoiceChip(
                      label: Text(match.fullLabel),
                      selected: match.id == currentForecast.location.id,
                      onSelected: (_) => selectCity(match),
                    );
                  },
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConfig.padMedium,
                vertical: AppConfig.padSmall,
              ),
              child: SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 0, label: Text('Today')),
                  ButtonSegment(value: 1, label: Text('Tomorrow')),
                ],
                selected: {selectedDayOffset},
                onSelectionChanged: (selection) {
                  setState(() {
                    selectedDayOffset = selection.first;
                  });
                },
              ),
            ),
            if (bestWindow != null)
              BestWindowCard(
                cityName: currentForecast.location.name,
                bestWindow: bestWindow,
                onTap: () => openDetails(bestWindow.startSlot),
              ),
            Chart(
              isLoading,
              daySlots: daySlots,
              timeBlocks: DayBlock.standardBlocks,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppConfig.padMedium,
                AppConfig.padSmall,
                AppConfig.padMedium,
                4,
              ),
              child: Text(
                'Hourly Breakdown (5 AM = 10 PM)',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            SlotsList(slots: activeSlots, onSelectSlot: openDetails),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: widget.switchTheme,
          icon: const Icon(Icons.brightness_6),
        ),
        title: Text(
          'Hi, ${widget.currentUser.firstName}!',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: toLogout,
            icon: const Icon(Icons.logout_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppConfig.padMedium,
                AppConfig.padMedium,
                AppConfig.padMedium,
                AppConfig.padSmall,
              ),
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: TextField(
                      controller: cityController,
                      textInputAction: TextInputAction.search,
                      onSubmitted: loadCityByName,
                      decoration: const InputDecoration(
                        hintText: 'Search city (e.g., Quezon City, Manila)',
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: isLoading
                        ? null
                        : () => loadCityByName(cityController.text),
                    child: const Text('Go'),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 40,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConfig.padMedium,
                ),
                scrollDirection: Axis.horizontal,
                itemCount: AppConfig.quickCities.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (ctx, index) {
                  final city = AppConfig.quickCities[index];
                  return ActionChip(
                    label: Text(city),
                    onPressed: () {
                      cityController.text = city;
                      loadCityByName(city);
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: AppConfig.padSmall),
            Expanded(child: mainContent),
          ],
        ),
      ),
    );
  }
}
