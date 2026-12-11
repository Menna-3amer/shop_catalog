import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_catalog/models/user.dart';
import 'package:shop_catalog/providers/service_providers.dart';

class AuthNotifier extends Notifier<User?> {
  @override
  User? build() => ref.read(storageServiceProvider).user;

  Future<void> login(User user) async {
    await ref.read(storageServiceProvider).saveUser(user);
    state = user;
  }

  Future<void> logout() async {
    await ref.read(storageServiceProvider).clearUser();
    state = null;
  }
}

final authProvider = NotifierProvider<AuthNotifier, User?>(AuthNotifier.new);
