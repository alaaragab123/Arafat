class LineModel {
late double discount;
late String name;
late double orderedQty;
late  double priceUnit;
late String product;
late int productId;
late double total;
late int uomId;
late String uomName;

LineModel({required this.name,
  required this.product,required this.productId,required this.discount,required this.orderedQty,required this.priceUnit,required this.total,required this.uomId,required this.uomName});


factory LineModel.fromJson(Map<String, dynamic> json){
  return LineModel(name: json["name"], product:json["product"], productId: json["product_id"], discount: json["discount"], orderedQty: json["ordered_qty"], priceUnit: json["price_unit"], total:json["total"],
      uomId: json["uom_id"], uomName: json["uom_name"]);
  
}

}