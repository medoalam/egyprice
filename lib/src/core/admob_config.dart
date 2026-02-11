class AdMobConfig {
  static const String appId = 'ca-app-pub-9229193507869612~3968554494';

  // Replace these placeholders with your real ad unit IDs.
  static const String homeBannerUnit = 'ca-app-pub-9229193507869612/1111111111';
  static const String sectionBannerUnit = 'ca-app-pub-9229193507869612/2222222222';
  static const String newsNativeUnit = 'ca-app-pub-9229193507869612/3333333333';

  static List<String> get allIds => const [
        appId,
        homeBannerUnit,
        sectionBannerUnit,
        newsNativeUnit,
      ];
}
