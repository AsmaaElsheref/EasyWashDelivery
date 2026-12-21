import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../models/delivery_representative_model.dart';

enum DeleteAccountResult { deleted, invalidSession, failed, localCleanupFailed }

abstract class ProfileRepo {
  Future<Either<Failure, DeliveryRepresentativeModel>> getCurrentUser();
  Future<DeleteAccountResult> deleteAccount({required String? userId});
}
