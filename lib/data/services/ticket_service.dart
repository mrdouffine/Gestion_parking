import '../../domain/entities/parking.dart';

class Ticket {
  final String id;
  final String reservationNumber;
  final Parking parking;
  final String spotNumber;
  final DateTime startTime;
  DateTime endTime;
  double amount;
  final String status;
  final String vehiclePlate;

  Ticket({
    required this.id,
    required this.reservationNumber,
    required this.parking,
    required this.spotNumber,
    required this.startTime,
    required this.endTime,
    required this.amount,
    this.status = 'actif',
    this.vehiclePlate = '',
  });

  Duration get remainingTime {
    final now = DateTime.now();
    if (now.isAfter(endTime)) return Duration.zero;
    return endTime.difference(now);
  }

  Duration get totalDuration => endTime.difference(startTime);

  double get progressPercent {
    final total = totalDuration.inSeconds;
    final elapsed = DateTime.now().difference(startTime).inSeconds;
    if (total <= 0) return 1.0;
    return (elapsed / total).clamp(0.0, 1.0);
  }

  bool get isExpired => DateTime.now().isAfter(endTime);
  bool get isActive => !isExpired && status == 'actif';

  void extend(Duration duration, double extraCost) {
    endTime = endTime.add(duration);
    amount += extraCost;
  }
}

class TicketService {
  static final TicketService _instance = TicketService._internal();
  factory TicketService() => _instance;
  TicketService._internal();

  final List<Ticket> _tickets = [];

  List<Ticket> get tickets => List.unmodifiable(_tickets);
  List<Ticket> get activeTickets => _tickets.where((t) => t.isActive).toList();
  List<Ticket> get expiredTickets => _tickets.where((t) => t.isExpired).toList();

  void addTicket(Ticket ticket) {
    _tickets.insert(0, ticket);
  }

  Ticket? get currentTicket {
    final active = activeTickets;
    return active.isNotEmpty ? active.first : null;
  }
}
