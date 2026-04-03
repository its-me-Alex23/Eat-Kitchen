import 'package:eat_kitchen/api/api_client.dart';
import 'package:eat_kitchen/features/subscription/domain/repositories/subscription_repository_interface.dart';
import 'package:eat_kitchen/util/app_constants.dart';
import 'package:get/get.dart';

class SubscriptionRepository implements SubscriptionRepositoryInterface {
  final ApiClient apiClient;
  SubscriptionRepository({required this.apiClient});

  @override
  Future<Response> renewBusinessPlan(
      Map<String, String> body, Map<String, String>? headers) async {
    return await apiClient.postData(AppConstants.renewBusinessPlanUri, body,
        headers: headers);
  }

  @override
  Future add(value) {
    //  implement add
    throw UnimplementedError();
  }

  @override
  Future delete({int? id}) {
    //  implement delete
    throw UnimplementedError();
  }

  @override
  Future get(int id) {
    //  implement get
    throw UnimplementedError();
  }

  @override
  Future getList() {
    //  implement getList
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body) {
    //  implement update
    throw UnimplementedError();
  }
}
