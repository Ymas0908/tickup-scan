class TicketModel {
  String? id;
  String? event;      // Id de l'événement
  String? type;
  double? price;
  int? quantity;
  int? sold;
  DateTime? createdAt;

  TicketModel({
    this.id,
    this.event,
    this.type,
    this.price,
    this.quantity,
    this.sold,
    this.createdAt,
  });

  // Pour sérialiser en JSON (envoi au backend)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'event': event,
      'type': type,
      'price': price,
      'quantity': quantity,
      'sold': sold,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  // Pour créer un objet Ticket à partir du JSON (réponse du backend)
  factory TicketModel.fromJson(Map<String, dynamic> json) {
    return TicketModel(
      id: json['id'],
      event: json['event'],
      type: json['type'],
      price: (json['price'] is int) ? (json['price'] as int).toDouble() : json['price'],
      quantity: json['quantity'],
      sold: json['sold'] ?? 0,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
    );
  }
}