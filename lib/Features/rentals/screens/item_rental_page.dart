import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../widgets/primary_button.dart';

/// A detailed view of a single rental item, including an image carousel,
/// description, and a booking calendar.
class ItemRentalPage extends StatefulWidget {
  const ItemRentalPage({super.key});

  @override
  State<ItemRentalPage> createState() => _ItemRentalPageState();
}

class _ItemRentalPageState extends State<ItemRentalPage> {
  // Dummy data for the item
  final String itemName = 'Tractor';
  final String ownerName = 'K. Ganesan';
  final double pricePerDay = 1200.0;
  final int minTrustScore = 75;
  final List<String> portfolioImages = [
    'https://placehold.co/600x400/orange/white?text=Tractor+View+1',
    'https://placehold.co/600x400/orange/white?text=Tractor+View+2',
    'https://placehold.co/600x400/orange/white?text=Tractor+View+3',
  ];
  final String description = 'A well-maintained tractor suitable for all types of farm work. Available for daily rental.';
  final String rentalTerms = '- Renter must have a valid license.\n- Fuel is not included.\n- Any damage must be reported immediately.';

  // State for the calendar
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  // State for the image carousel
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(itemName),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- IMAGE CAROUSEL ---
            _buildImageCarousel(),

            // --- ITEM DETAILS ---
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(itemName, style: theme.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('by $ownerName', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Chip(
                        label: Text('₹${pricePerDay.toStringAsFixed(0)}/day', style: theme.textTheme.titleMedium),
                        backgroundColor: theme.colorScheme.primaryContainer,
                      ),
                      Chip(
                        avatar: Icon(Icons.shield_outlined, color: theme.colorScheme.primary),
                        label: Text('Trust Score: $minTrustScore+'),
                      ),
                    ],
                  ),
                  const Divider(height: 32),
                  Text('Description', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(description, style: theme.textTheme.bodyLarge),
                  const SizedBox(height: 16),
                  Text('Rental Terms', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(rentalTerms, style: theme.textTheme.bodyLarge),
                  const Divider(height: 32),

                  // --- BOOKING CALENDAR WIDGET ---
                  Text('Booking Calendar', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  _buildBookingCalendar(),
                ],
              ),
            ),
          ],
        ),
      ),
      // --- BOOK NOW BUTTON ---
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: PrimaryButton(
          text: 'Book Now',
          onPressed: () {
            // TODO: Initiate chat with owner to confirm booking
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Chat with owner to confirm (simulated).')),
            );
          },
        ),
      ),
    );
  }

  Widget _buildImageCarousel() {
    return Column(
      children: [
        SizedBox(
          height: 250,
          child: PageView.builder(
            controller: _pageController,
            itemCount: portfolioImages.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Image.network(portfolioImages[index], fit: BoxFit.cover);
            },
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(portfolioImages.length, (index) {
            return Container(
              width: 8.0,
              height: 8.0,
              margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 2.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _currentPage == index
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey.shade400,
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildBookingCalendar() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TableCalendar(
          firstDay: DateTime.utc(2020, 1, 1),
          lastDay: DateTime.utc(2030, 12, 31),
          focusedDay: _focusedDay,
          selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
          onDaySelected: (selectedDay, focusedDay) {
            setState(() {
              _selectedDay = selectedDay;
              _focusedDay = focusedDay; // update `_focusedDay` here as well
            });
          },
          calendarStyle: CalendarStyle(
            todayDecoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondaryContainer,
              shape: BoxShape.circle,
            ),
            selectedDecoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              shape: BoxShape.circle,
            ),
          ),
          headerStyle: const HeaderStyle(
            formatButtonVisible: false,
            titleCentered: true,
          ),
        ),
      ),
    );
  }
}
