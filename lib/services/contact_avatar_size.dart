/// List avatar size scale (design dp × scale at render time).
const kContactAvatarSizeScalePrefKey = 'contact_avatar_size_scale';
const kRecentsAvatarSizeScalePrefKey = 'recents_avatar_size_scale';

const double kDefaultAvatarSizeScale = 1.0;
const double kMinAvatarSizeScale = 0.75;
const double kMaxAvatarSizeScale = 1.45;

double loadAvatarSizeScaleFromPrefs(double? stored) {
  if (stored == null || !stored.isFinite) return kDefaultAvatarSizeScale;
  return stored.clamp(kMinAvatarSizeScale, kMaxAvatarSizeScale);
}

String avatarSizeScaleLabel(double scale) {
  final pct = (scale * 100).round();
  return '$pct%';
}