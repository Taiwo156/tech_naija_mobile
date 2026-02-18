import 'package:intl/intl.dart';

class Event {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final DateTime date;
  final String location;
  final String time;
  final bool isPaid;
  final String price;
  final bool isVirtual;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.date,
    required this.location,
    required this.time,
    required this.isPaid,
    required this.price,
    required this.isVirtual,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    final location = json['location'] as String? ?? 'Virtual';
    final isPaid = json['isPaid'] as bool? ?? false;
    final priceAmount = json['priceAmount'] as double? ?? 0.0;

    return Event(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      date: DateTime.tryParse(json['startDate'] as String? ?? '') ?? DateTime.now(),
      location: location,
      time: json['time'] as String? ?? 'TBD',
      isPaid: isPaid,
      price: isPaid ? '₦${priceAmount.toStringAsFixed(0)}' : 'Free',
      isVirtual: location.toLowerCase().contains('virtual'),
    );
  }

  String get fullFormattedDate => DateFormat('EEEE, MMMM d, y').format(date);
}

final List<Event> dummyEvents = [
  Event(
    id: 1,
    title: "Founder Fireside Chat: Raising Your Series A",
    date: DateTime(2026, 1, 28),
    time: "06:00 PM WAT",
    isPaid: false,
    price: "Free",
    isVirtual: true,
    location: "Virtual Event",
    imageUrl: "https://images.unsplash.com/photo-1475721027785-f74eccf877e2?w=800",
    description: 'Live conversation with founders who recently closed Series A rounds.',
  ),
  Event(
    id: 2,
    title: "Virtual Career Fair: Global Tech Opportunities",
    date: DateTime(2026, 2, 1),
    time: "10:00 AM WAT",
    isPaid: false,
    price: "Free",
    isVirtual: true,
    location: "Virtual Event",
    imageUrl: "https://images.unsplash.com/photo-1591115765373-5207764f72e7?w=800",
    description: 'Connect with hiring managers from top tech companies.',
  ),
  Event(
    id: 3,
    title: "AI Workshop: Building Your First ML Model",
    date: DateTime(2026, 2, 14),
    time: "02:00 PM WAT",
    isPaid: true,
    price: "₦5,000",
    isVirtual: false,
    location: "iHub, Nairobi",
    imageUrl: "https://images.unsplash.com/photo-1677442136019-21780ecad995?w=800",
    description: 'Hands-on workshop for beginners.',
  ),
];
