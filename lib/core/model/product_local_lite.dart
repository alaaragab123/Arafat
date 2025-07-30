// ignore_for_file: public_member_api_docs, sort_constructors_first
class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String image;
  final int idProduct;
  final String quantity;
  final int  unit;
  final double listPrice;
  final String time;
late int count=0;
late int idApi;
  late double discount = 0.0; // ← هنا أضفنا الخصم
  static final columns = ["id", "name", "description", "price","unit","idProduct","priceList","idApi", "image","quantity","time","count", "discount"];
  Product({required this.id,
   required this.count,
    required this.quantity,
    required this.unit,
    required this.name,
    required this.idProduct,
    required this.time,
    required this.idApi,
    required this.listPrice,

    required this.description,required this.price,required this.image,this.discount = 0.0});
  factory Product.fromMap(data) {

    return Product(
      idApi: data['idApi'],
      count: data["count"],
      idProduct: data["idProduct"],
      listPrice: double.parse( data["priceList"].toString()),
      id: data['id'],
      unit: data['unit'],
      time: data["time"],
      name:  data['name'],
      quantity: data["quantity"],
      description:  data['description'],
       price:  data['price'].toDouble(),
       image: data['image'],
      discount: data['discount']?.toDouble() ?? 0.0,
    );
  }
  Map<String, dynamic> toMap() => {
    "count":count,
    "name": name,
    "description": description,
    "price": price,
    "idApi": id,
    "time":time,
    "image": image,
    "discount": discount
  };

  @override
  String toString() {
    return 'Product(id: $id, name: $name, description: $description, price: $price, image: $image, idProduct: $idProduct, quantity: $quantity, unit: $unit, listPrice: $listPrice, time: $time, count=0: $count=0, idApi: $idApi, discount: $discount)';
  }
}
