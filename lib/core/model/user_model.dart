
class UserModel {
String name;
String phone;
String street;
String countryName;
String stateName;
int countryId;
String email;
double lat;
double lang;
int id;
int deliveryItem;
//String password;
int stateId;
String deliveryCost;
int userId;


UserModel({//required this.password,
  required this.name,
 required this.deliveryCost,
  required this.lang,
required this.email,
required this.id,
  required this.deliveryItem,
  required this.lat,
  required this.countryName,
  required this.stateId,
  required this.countryId,
  required this.phone,required this.stateName,required this.street,required this.userId});
factory UserModel.fromJson(Map<String, dynamic> json){
  return UserModel(countryId:json["country_id"]==false?0:json["country_id"][0],
      countryName:json["country_id"]==false?"":json["country_id"][1],
 // password: json["cus_pass"],
    name: json["name"],
    id: json["id"],
    deliveryItem: json["delivery_item"],
    deliveryCost: json["delivery_cost"].toString(),
    email: json["email"],
    lang: json["partner_longitude"],
    lat: json["partner_latitude"],
    stateId:  json["state_id"]==false?0:json["state_id"][0],
    phone: json["phone"],
      street: json["street"],stateName: json["state_id"]==false?"":json["state_id"][1],
    userId: json.containsKey("user_id") ? json["user_id"] : 0,
  );
}
}