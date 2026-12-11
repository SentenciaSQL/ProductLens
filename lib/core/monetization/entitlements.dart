/// Monetization is not implemented in Phase 1.
/// This contract keeps premium capabilities out of UI widgets.
enum AppPlan { free, premium }

class Entitlements {
  const Entitlements({this.plan = AppPlan.free});

  final AppPlan plan;

  bool get isPremium => plan == AppPlan.premium;

  bool get canUseAdvancedComparison => isPremium;

  bool get hasExtendedHistory => isPremium;
}

const defaultEntitlements = Entitlements();
