import 'package:eat_kitchen/common/models/response_model.dart';
import 'package:eat_kitchen/features/profile/domain/models/profile_model.dart';
import 'package:eat_kitchen/features/profile/domain/repositories/profile_repository_interface.dart';
import 'package:eat_kitchen/features/profile/domain/services/profile_service_interface.dart';
import 'package:image_picker/image_picker.dart';

class ProfileService implements ProfileServiceInterface {
  final ProfileRepositoryInterface profileRepositoryInterface;
  ProfileService({required this.profileRepositoryInterface});

  @override
  Future<ProfileModel?> getProfileInfo() async {
    return await profileRepositoryInterface.getProfileInfo();
  }

  @override
  Future<ResponseModel> deleteVendor() async {
    return await profileRepositoryInterface.delete();
  }

  @override
  bool isNotificationActive() {
    return profileRepositoryInterface.isNotificationActive();
  }

  @override
  void setNotificationActive(bool isActive) {
    profileRepositoryInterface.setNotificationActive(isActive);
  }

  @override
  String getUserToken() {
    return profileRepositoryInterface.getUserToken();
  }

  @override
  Future<bool> updateProfile(
      ProfileModel userInfoModel, XFile? data, String token,  adhar, pan, fassi ) {
    return profileRepositoryInterface.updateProfile(userInfoModel, data, token, adhar, pan, fassi );
  }
}
