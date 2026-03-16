class ScanneurRequest {
  String? nom;
  String? prenom;
  String? email;
  String? telephone;
  String? dateNaissance;

  ScanneurRequest({
    this.nom,
    this.prenom,
    this.email,
    this.telephone,
    this.dateNaissance,
  });

  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'telephone': telephone,
      'dateNaissance': dateNaissance,
    };
  }
  factory ScanneurRequest.fromJson(Map<String, dynamic> json) {
    return ScanneurRequest(
      nom: json['nom'],
      prenom: json['prenom'],
      email: json['email'],
      telephone: json['telephone'],
      dateNaissance: json['dateNaissance'],

    );
  }
}
