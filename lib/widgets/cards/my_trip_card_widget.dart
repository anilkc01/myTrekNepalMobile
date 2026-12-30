import 'package:material_ui/material_ui.dart';

class MyTripCardWidget extends StatelessWidget {
  const MyTripCardWidget({
    super.key,
    required this.title,
    required this.location,
    required this.date,
    required this.budget,
    required this.status,
  });

  final String title;
  final String location;
  final String date;
  final String budget;
  final String status;

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).colorScheme.primary;
    final Color grey = Colors.grey.shade700;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(location, style: TextStyle(fontSize: 14, color: grey)),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.calendar_month_outlined, size: 18, color: primary),
              const SizedBox(width: 6),
              Expanded(child: Text(date, style: const TextStyle(fontSize: 14))),
              Text(
                budget,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            status,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: primary,
            ),
          ),
        ],
      ),
    );
  }
}
