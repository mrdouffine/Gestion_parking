import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../domain/entities/parking.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../data/services/ticket_service.dart';
import '../home/home_page.dart';

class ConfirmationPage extends StatefulWidget {
  final Parking parking;
  final double amount;

  const ConfirmationPage({super.key, required this.parking, required this.amount});

  @override
  State<ConfirmationPage> createState() => _ConfirmationPageState();
}

class _ConfirmationPageState extends State<ConfirmationPage> {
  late String _reservationNumber;

  Parking get parking => widget.parking;
  double get amount => widget.amount;

  @override
  void initState() {
    super.initState();
    _reservationNumber = '#PE-${Random().nextInt(90000) + 10000}';
    final spots = ['A-${Random().nextInt(30) + 1}', 'B-${Random().nextInt(20) + 1}', 'C-${Random().nextInt(15) + 1}'];

    final ticket = Ticket(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      reservationNumber: _reservationNumber,
      parking: parking,
      spotNumber: spots[Random().nextInt(spots.length)],
      startTime: DateTime.now(),
      endTime: DateTime.now().add(Duration(hours: (amount / parking.pricePerHour).ceil())),
      amount: amount,
      vehiclePlate: 'LT ${Random().nextInt(900) + 100} CM',
    );

    TicketService().addTicket(ticket);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.successColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle, size: 64, color: AppTheme.successColor),
              ),
              const SizedBox(height: 24),
              
              Text(
                'Paiement Réussi !',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Votre réservation au ${parking.name} est confirmée. Vous pouvez maintenant accéder à votre place.',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 32),
              

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.backgroundColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: parking.isAssetImage
                            ? Image.asset(
                                parking.imageUrl,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (ctx, err, stack) => const Icon(Icons.local_parking),
                              )
                            : Image.network(
                                parking.imageUrl,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (ctx, err, stack) => const Icon(Icons.local_parking),
                              ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('LIEU', style: TextStyle(color: Colors.grey[500], fontSize: 10)),
                              Text(parking.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                              Text(parking.address, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildDetailItem('RÉSERVATION', _reservationNumber, context),
                        _buildDetailItem('MONTANT', '${amount.toStringAsFixed(0)} FCFA', context, highlight: true),
                      ],
                    ),
                  ],
                ),
              ),
              
              const Spacer(),
              
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (_) => const Center(child: CircularProgressIndicator()),
                        );
                        Future.delayed(const Duration(seconds: 1), () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Row(
                                children: const [
                                  Icon(Icons.check_circle, color: Colors.white, size: 20),
                                  SizedBox(width: 10),
                                  Expanded(child: Text('Facture téléchargée avec succès')),
                                ],
                              ),
                              backgroundColor: const Color(0xFF2E7D32),
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                          );
                        });
                      },
                      child: const Text('Télécharger le reçu'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {

                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const HomePage()),
                          (route) => false,
                        );
                      },
                      child: const Text('Mes réservations'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, BuildContext context, {bool highlight = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[500], fontSize: 10, letterSpacing: 1.2)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: highlight ? 20 : 16,
            color: highlight ? AppTheme.primaryColor : Colors.black87,
          ),
        ),
      ],
    );
  }
}
