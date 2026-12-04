import 'package:material_ui/material_ui.dart';
import '../widget/ridesafe_map_widget.dart';
import 'review_fare_screen.dart';

class BookRideScreen extends StatefulWidget {
  final String studentName;
  final String rideMode;

  const BookRideScreen({
    super.key,
    this.studentName = 'Amira',
    this.rideMode = 'Carpool',
  });

  @override
  State<BookRideScreen> createState() => _BookRideScreenState();
}

class _BookRideScreenState extends State<BookRideScreen> {
  final TextEditingController _pickupController = TextEditingController(
    text: 'Kolej Harun Aminurrashid (KHAR)',
  );
  final TextEditingController _destinationController = TextEditingController(
    text: 'Kampus Sultan Idris - Main gate',
  );

  @override
  void dispose() {
    _pickupController.dispose();
    _destinationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F7F9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Color(0xFF0E1A2B)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Book a ride',
          style: TextStyle(
            color: Color(0xFF0E1A2B),
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _LocationBox(
              caption: 'PICKUP · CURRENT LOCATION',
              controller: _pickupController,
            ),
            const SizedBox(height: 10),
            _LocationBox(
              caption: 'DESTINATION',
              controller: _destinationController,
            ),
            const SizedBox(height: 14),

            // Reusing the shared OpenStreetMap widget
            RideSafeMapWidget(
              pickupPoint: RideSafeMapWidget.kDefaultPickup,
              destinationPoint: RideSafeMapWidget.kDefaultDestination,
              pickupLabel: 'KHAR',
              destinationLabel: 'Kampus Sultan Idris',
              height: 190,
              interactive: true,
            ),
            const SizedBox(height: 16),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: const Column(
                children: [
                  _SummaryRow(label: 'Distance', value: '4.8 km'),
                  SizedBox(height: 10),
                  _SummaryRow(label: 'Estimated travel time', value: '12 min'),
                  SizedBox(height: 10),
                  _SummaryRow(
                    label: 'UPSI Ride · 1–4 passengers',
                    value: 'From RM7.80',
                    valueColor: Color(0xFF0B4F9C),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            const Text(
              'Fixed estimate before you confirm. No bidding or hidden charges.',
              style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
            ),
            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ReviewFareScreen(
                        pickup: _pickupController.text.trim().isEmpty
                            ? 'Kolej Harun Aminurrashid (KHAR)'
                            : _pickupController.text.trim(),
                        destination: _destinationController.text.trim().isEmpty
                            ? 'Kampus Sultan Idris - Main gate'
                            : _destinationController.text.trim(),
                        rideMode: widget.rideMode,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0B4F9C),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'See ride & fare',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LocationBox extends StatelessWidget {
  final String caption;
  final TextEditingController controller;

  const _LocationBox({
    required this.caption,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            caption,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              color: Color(0xFF6B7280),
            ),
          ),
          TextField(
            controller: controller,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0E1A2B),
            ),
            decoration: const InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.only(top: 4),
              border: InputBorder.none,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Color(0xFF4B5563)),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: valueColor ?? const Color(0xFF0E1A2B),
          ),
        ),
      ],
    );
  }
}