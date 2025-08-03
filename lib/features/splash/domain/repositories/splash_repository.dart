abstract class SplashRepository {
  Future<bool> checkFirstLaunch();
  Future<void> initAppDependencies();
}