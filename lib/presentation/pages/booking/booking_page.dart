import 'package:flutter/material.dart';
import '../../../../domain/entities/parking.dart';
import '../../../../core/theme/app_theme.dart';
import '../payment/payment_page.dart';

class BookingPage extends StatefulWidget {
  final Parking parking;
  const BookingPage({super.key, required this.parking});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  DateTime? startDate;
  TimeOfDay? startTime;
  DateTime? endDate;
  TimeOfDay? endTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Réservation')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Card(
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    widget.parking.imageUrl,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, err, stack) => const Icon(Icons.local_parking),
                  ),
                ),
                title: Text(widget.parking.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(widget.parking.address),
              ),
            ),
            const SizedBox(height: 24),
            

            _buildSectionTitle('Arrivée'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _buildDateTimePicker(
                  context, 
                  label: startDate == null ? 'Choisir date' : '${startDate!.day}/${startDate!.month}/${startDate!.year}',
                  icon: Icons.calendar_today,
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 30)),
                    );
                    if (date != null) setState(() => startDate = date);
                  },
                )),
                const SizedBox(width: 16),
                Expanded(child: _buildDateTimePicker(
                  context, 
                  label: startTime == null ? 'Heure' : startTime!.format(context),
                  icon: Icons.access_time,
                  onTap: () async {
                    final time = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                    if (time != null) setState(() => startTime = time);
                  },
                )),
              ],
            ),
            const SizedBox(height: 16),
            _buildSectionTitle('Départ'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _buildDateTimePicker(
                  context, 
                  label: endDate == null ? 'Choisir date' : '${endDate!.day}/${endDate!.month}/${endDate!.year}',
                  icon: Icons.calendar_today,
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: startDate ?? DateTime.now(),
                      firstDate: startDate ?? DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 30)),
                    );
                    if (date != null) setState(() => endDate = date);
                  },
                )),
                const SizedBox(width: 16),
                Expanded(child: _buildDateTimePicker(
                  context, 
                  label: endTime == null ? 'Heure' : endTime!.format(context),
                  icon: Icons.access_time,
                  onTap: () async {
                    final time = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                    if (time != null) setState(() => endTime = time);
                  },
                )),
              ],
            ),
            
            const SizedBox(height: 32),
            

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildSummaryRow('Tarif horaire', '${widget.parking.pricePerHour.toStringAsFixed(0)} FCFA / h'),
                  const SizedBox(height: 8),
                  _buildSummaryRow('Durée estimée', _calculateDuration()),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      Text(
                        '${_calculateTotal().toStringAsFixed(0)} FCFA',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppTheme.primaryColor),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: (startDate != null && endDate != null && startTime != null && endTime != null)
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => PaymentPage(parking: widget.parking, amount: _calculateTotal())),
                      );
                    }
                  : null,
                child: const Text('Confirmer la réservation'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _calculateDuration() {
    if (startDate == null || endDate == null || startTime == null || endTime == null) {
      return 'Sélectionnez les dates';
    }
    final start = DateTime(startDate!.year, startDate!.month, startDate!.day, startTime!.hour, startTime!.minute);
    final end = DateTime(endDate!.year, endDate!.month, endDate!.day, endTime!.hour, endTime!.minute);
    final diff = end.difference(start);
    if (diff.isNegative) return 'Dates invalides';
    final hours = diff.inHours;
    final minutes = diff.inMinutes.remainder(60);
    return '${hours}h ${minutes.toString().padLeft(2, '0')}min';
  }

  double _calculateTotal() {
    if (startDate == null || endDate == null || startTime == null || endTime == null) return 0;
    final start = DateTime(startDate!.year, startDate!.month, startDate!.day, startTime!.hour, startTime!.minute);
    final end = DateTime(endDate!.year, endDate!.month, endDate!.day, endTime!.hour, endTime!.minute);
    final diff = end.difference(start);
    if (diff.isNegative) return 0;
    final hours = diff.inMinutes / 60.0;
    return widget.parking.pricePerHour * hours;
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16));
  }
  
  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600])),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildDateTimePicker(BuildContext context, {required String label, required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: Colors.grey[600]),
            const SizedBox(width: 8),
            Text(label, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
