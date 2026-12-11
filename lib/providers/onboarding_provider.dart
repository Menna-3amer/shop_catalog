import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_catalog/providers/service_providers.dart';

class OnboardingNotifier extends Notifier<bool> {
  @override
  bool build() => ref.read(storageServiceProvider).isOnboardingDone;

  Future<void> complete() async {
    await ref.read(storageServiceProvider).setOnboardingDone();
    state = true;
  }
}

final onboardingProvider = NotifierProvider<OnboardingNotifier, bool>(
  OnboardingNotifier.new,
);
