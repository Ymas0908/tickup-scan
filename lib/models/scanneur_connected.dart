class ScanneurConnected {
  String? refScanneur;
  String? nom;
  String? prenom;
  String? dateNaissance;
  String? email;
  String? telephone;
  String? terminalId;

  ScanneurConnected({
    this.refScanneur,
    this.nom,
    this.prenom,
    this.telephone,
    this.dateNaissance,
    this.email,
    this.terminalId,
  });

  ScanneurConnected.fromJson(Map<String, dynamic> json) {
    refScanneur = json['refScanneur'];
    nom = json['nom'];
    prenom = json['prenom'];
    dateNaissance = json['dateNaissance'];
    email = json['email'];
    telephone = json['telephone'];
    terminalId = json['terminalId'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['refScanneur'] = this.refScanneur;
    data['nom'] = this.nom;
    data['prenom'] = this.prenom;
    data['dateNaissance'] = this.dateNaissance;
    data['email'] = this.email;
    data['telephone'] = this.telephone;
    data['terminalId'] = this.terminalId;
    return data;
  }
}
