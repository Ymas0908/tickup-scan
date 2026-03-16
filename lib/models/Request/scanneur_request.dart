class ScanneurRequest {
  String? name;
  String? email;
  String? eventId;


  ScanneurRequest({
    this.name,
    this.email,
    this.eventId,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'eventId': eventId,
    };
  }
  factory ScanneurRequest.fromJson(Map<String, dynamic> json) {
    return ScanneurRequest(
      name: json['name'],
      email: json['email'],
      eventId: json['eventId'],

    );
  }
}
