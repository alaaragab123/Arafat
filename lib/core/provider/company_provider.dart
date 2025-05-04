import 'package:flutter/cupertino.dart';
import 'package:arafat/core/data/company_data.dart';
import 'package:arafat/core/model/company_model.dart';
import 'package:arafat/core/model/providergeneralstate.dart';

class CompanyProvider extends ChangeNotifier {
  late ProviderGeneralState<CompanyModel> companyGeneralState =
      ProviderGeneralState(waiting: true);

  getCompanyInfo() async {
    try {
      setWaiting(companyGeneralState);
      CompanyModel companyModel = await ComPanyInfoData().getCompanyInfo();
      companyGeneralState =
          ProviderGeneralState(data: companyModel, hasData: true);
      notifyListeners();
    } catch (ex) {
      rethrow;
    }
  }

  void setWaiting(ProviderGeneralState providerGeneralState) {
    providerGeneralState = ProviderGeneralState(waiting: true);
  }
}
