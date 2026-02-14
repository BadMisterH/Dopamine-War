import 'package:flutter/material.dart';
import 'package:dopamine_war/core/theme/app_colors.dart';

class AppIconMapper {
  static Color getColor(String appName) {
    final name = appName.toLowerCase();
    if (name.contains('instagram')) return AppColors.appInstagram;
    if (name.contains('twitter') || name.contains(' x')) return AppColors.appTwitter;
    if (name.contains('youtube')) return AppColors.appYoutube;
    if (name.contains('tiktok')) return AppColors.appTikTok;
    if (name.contains('reddit')) return const Color(0xFFFF4500);
    if (name.contains('snapchat')) return const Color(0xFFFFFC00);
    return AppColors.appDefault;
  }

  static IconData getIcon(String appName) {
    final name = appName.toLowerCase();
    if (name.contains('instagram')) return Icons.camera_alt_outlined;
    if (name.contains('twitter') || name.contains(' x')) return Icons.tag;
    if (name.contains('youtube')) return Icons.play_circle_outline;
    if (name.contains('tiktok')) return Icons.music_note_outlined;
    if (name.contains('reddit')) return Icons.forum_outlined;
    if (name.contains('snapchat')) return Icons.chat_bubble_outline;
    return Icons.apps_outlined;
  }

  static String getInterceptionLabel(String appName) {
    final name = appName.toLowerCase();
    if (name.contains('instagram')) return 'SCROLL_TRAP_DETECTED';
    if (name.contains('twitter') || name.contains(' x')) return 'DOOMSCROLL_PROTOCOL';
    if (name.contains('youtube')) return 'AUTO_PLAY_OVERRIDE';
    if (name.contains('tiktok')) return 'SHORT_FORM_TRAP';
    if (name.contains('reddit')) return 'FEED_LOOP_DETECTED';
    return 'DOPAMINE_REQUEST';
  }
}
