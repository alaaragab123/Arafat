import 'line_Model.dart';

class LastOrderModel {
late double amountDue;
late double   amountTax;
late double amountUnTaxed;
late  DateTime confirmationDate ;
late  String  name;
late List <LineModel> lastLine;
LastOrderModel({

required this.lastLine , required this.name,required this.amountDue,required this.amountTax,required this.amountUnTaxed,required this.confirmationDate,
});

factory LastOrderModel.fromJson(Map<String, dynamic> json,List<LineModel> lines){

  return LastOrderModel(lastLine: lines,name: json["name"],amountDue: json["amount_due"],amountTax: json["amount_tax"],amountUnTaxed: json["amount_untaxed"],confirmationDate: json["confirmation_date"]==false?DateTime.now():json["confirmation_date"]);
}


}

