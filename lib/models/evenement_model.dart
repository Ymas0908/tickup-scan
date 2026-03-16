import 'package:tickupscan/models/enum/type_evenement.dart';

import 'enum/type_ticket.dart';

class EvenementModel {
  String? sId;
  String? nom;
  String? libelle;
  String? description;
  DateTime? dateHeureEvenement;
  TypeEvenement? typeEvenement;
  TypeTicket? typeTicket;
  String? prixTicketGP;
  String? prixTicketVIP;
  String? prixTicketVVIP;
  String? lieu;
  String? urlImage;
  



  EvenementModel(
      {this.sId,
        this.nom,
        this.libelle,
        this.description,
        this.dateHeureEvenement,
        this.lieu,
        this.urlImage,
        this.typeEvenement,
        this.typeTicket,
        this.prixTicketGP,
        this.prixTicketVIP,
        this.prixTicketVVIP,
      });

  EvenementModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    nom = json['nom'];
    libelle = json['libelle'];
    description = json['description'];
    dateHeureEvenement = json['dateHeureEvenement'];
    lieu = json['lieu'];
    urlImage = json['urlImage'];
    typeEvenement = json['typeEvenement'];
    typeTicket = json['typeTicket'];
    prixTicketGP = json['prixTicketGP'];
    prixTicketVIP = json['prixTicketVIP'];
    prixTicketVVIP = json['prixTicketVVIP'];
   
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['libelle'] = this.libelle;
    data['nom'] = this.nom;
    data['description'] = this.description;
    data['dateHeureEvenement'] = this.dateHeureEvenement;
    data['lieu'] = this.lieu;
    data['urlImage'] = this.urlImage;
    data['typeEvenement'] = this.typeEvenement;
    data['typeTicket'] = this.typeTicket;
    data['prixTicketGP'] = this.prixTicketGP;
    data['prixTicketVIP'] = this.prixTicketVIP;
    data['prixTicketVVIP'] = this.prixTicketVVIP;
    
    return data;
  }
}

class Venue {
  String? sId;
  String? name;
  String? address;
  String? city;
  String? country;
  int? capacity;
  String? createdAt;
  int? iV;

  Venue(
      {this.sId,
        this.name,
        this.address,
        this.city,
        this.country,
        this.capacity,
        this.createdAt,
        this.iV});

  Venue.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    address = json['address'];
    city = json['city'];
    country = json['country'];
    capacity = json['capacity'];
    createdAt = json['createdAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['address'] = this.address;
    data['city'] = this.city;
    data['country'] = this.country;
    data['capacity'] = this.capacity;
    data['createdAt'] = this.createdAt;
    data['__v'] = this.iV;
    return data;
  }
}

class Category {
  String? sId;
  String? name;
  String? description;
  String? createdAt;
  int? iV;

  Category({this.sId, this.name, this.description, this.createdAt, this.iV});

  Category.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    description = json['description'];
    createdAt = json['createdAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['description'] = this.description;
    data['createdAt'] = this.createdAt;
    data['__v'] = this.iV;
    return data;
  }
}

class Organizer {
  String? sId;
  String? name;
  String? email;
  String? password;
  String? role;
  String? createdAt;
  int? iV;

  Organizer(
      {this.sId,
        this.name,
        this.email,
        this.password,
        this.role,
        this.createdAt,
        this.iV});

  Organizer.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    password = json['password'];
    role = json['role'];
    createdAt = json['createdAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['password'] = this.password;
    data['role'] = this.role;
    data['createdAt'] = this.createdAt;
    data['__v'] = this.iV;
    return data;
  }
}