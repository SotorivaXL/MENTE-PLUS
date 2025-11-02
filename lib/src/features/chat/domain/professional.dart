// Simple Professional model
class Professional {
  final String id;
  final String name;
  final String title;
  final bool online;
  final List<String> availableSlots; // ISO or human strings for now

  Professional({
    required this.id,
    required this.name,
    required this.title,
    required this.online,
    required this.availableSlots,
  });
}

