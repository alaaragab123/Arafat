class CompanyModel {
 late String city;
 late String countryId;
 late String countryName;
 late String name;
 late String phone;
 late String stateId;
 late String stateName;
 late String street;
 late String website;
 late String zip;

 CompanyModel({required this.name,required this.phone,required this.street,required this.stateName,required this.countryName,required this.stateId,required this.countryId,required this.city,required this.website,required this.zip});

 factory CompanyModel.fromJson(Map<String, dynamic> json){
 return CompanyModel(name: json["name"],
     phone: json["phone"], street: json["street"],
     stateName: "",//json["state"][1].toString(),
     countryName:  json["country_id"].toString(),
     stateId: ["state"][0].toString(),
     countryId: json["country_id"][0].toString(), city: json["city"],
     website: json["website"]==false?"":json["website"], zip: json["zip"]==false?"":json["zip"]);
 }
}