import 'package:arafat/core/model/company_model.dart';
import 'package:arafat/core/network/remote/serviceshandler.dart';

class ComPanyInfoData {
  getCompanyInfo() async {
    var response = await ServicesHandler()
        .getService(urlSuffix: "api/custom/company/info");
    print("response $response");
    CompanyModel companyModel = CompanyModel.fromJson(response["result"][0]);
    return companyModel;
  }
}
