import 'package:material_ui/material_ui.dart';
import 'package:mytreknepal/widgets/inputs/outlined_field_widget.dart';

// Design only: the values are samples and the buttons do nothing yet.
class AddPlanPage extends StatelessWidget {
  const AddPlanPage({super.key});

  static const itinerary = [
    'Arrival in Kathmandu & Gear Check',
    'Kathmandu to Baglung via Tourist Bus',
    'Baglung Suspension Bridge & Jeep to Dhorpatan',
  ];

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).colorScheme.primary;
    // Height of the floating nav bar, so it does not cover the button
    final double navBarHeight = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 4,
        shadowColor: Colors.black26,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {},
          tooltip: 'Back',
          icon: Icon(Icons.arrow_back, color: primary),
        ),
        title: Text(
          'Create Trek Plan',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: primary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16, 24, 16, navBarHeight + 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Trek name
            TextFormField(
              initialValue: 'Dhorpatan Hunting Reserve Trek',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
              decoration: InputDecoration(
                hintText: 'Trek name',
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: primary, width: 2),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: primary, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Location and budget
            const Row(
              children: [
                Expanded(
                  child: OutlinedFieldWidget(
                    label: 'Location',
                    initialValue: 'Baglung, Nepal',
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: OutlinedFieldWidget(
                    label: 'Budget',
                    initialValue: 'USD 120',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Date
            OutlinedFieldWidget(
              label: 'Expected Date',
              initialValue: '03-01-2026',
              suffixIcon: IconButton(
                onPressed: () {},
                tooltip: 'Pick a date',
                icon: Icon(Icons.calendar_month_outlined, color: primary),
              ),
            ),
            const SizedBox(height: 20),

            // Itinerary
            InputDecorator(
              decoration: InputDecoration(
                labelText: 'Itinerary Plan',
                labelStyle: TextStyle(
                  color: primary,
                  fontWeight: FontWeight.bold,
                ),
                floatingLabelBehavior: FloatingLabelBehavior.always,
                filled: true,
                fillColor: const Color(0xFFFAFAFA),
                contentPadding: const EdgeInsets.fromLTRB(12, 36, 12, 12),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: primary),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (int i = 0; i < itinerary.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: OutlinedFieldWidget(
                        label: 'Day ${i + 1}',
                        initialValue: itinerary[i],
                        maxLines: null,
                        suffixIcon: IconButton(
                          onPressed: () {},
                          tooltip: 'Delete day ${i + 1}',
                          icon: Icon(
                            Icons.delete_outline,
                            color: Colors.red.shade400,
                          ),
                        ),
                      ),
                    ),
                  OutlinedButton.icon(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: primary),
                    ),
                    icon: const Icon(Icons.add_circle_outline, size: 20),
                    label: const Text('Add to itinerary'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const OutlinedFieldWidget(
              label: 'Description',
              initialValue:
                  'I want to explore whole baglung and Dhorpatan Hunting Reserve. May spend 2 additional days if weather permits.',
              maxLines: null,
            ),
            const SizedBox(height: 20),
            const OutlinedFieldWidget(
              label: 'Requirements',
              initialValue:
                  'Need English speaking licensed guide native to Baglung with high altitude medical kit experience.',
              maxLines: null,
            ),
            const SizedBox(height: 28),

            // Publish
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 14,
                  ),
                ),
                child: const Text(
                  'Publish Plan',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
