import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../theme/app_colors.dart';
import '../widgets/common_app_bar.dart';

class AppInfoScreen extends StatefulWidget {
  const AppInfoScreen({super.key});

  @override
  State<AppInfoScreen> createState() => _AppInfoScreenState();
}

class _AppInfoScreenState extends State<AppInfoScreen> {
  static const _background = Color(0xFFFAF9F6);
  static const _bodyColor = Color(0xFF655F6C);
  static const _headingColor = Color(0xFF25232A);
  late final Future<PackageInfo> _packageInfo = PackageInfo.fromPlatform();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: CommonAppBar(
        title: '앱 정보',
        centerTitle: true,
        titleStyle: const TextStyle(
          color: AppColors.violet,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
        onBack: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go('/my');
          }
        },
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 67, 24, 32),
          children: [
            Center(
              child: SvgPicture.asset(
                'assets/logos/movielog_about_logo.svg',
                semanticsLabel: 'MovieLog 로고',
              ),
            ),
            const SizedBox(height: 46),
            const Text(
              'MovieLog',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _headingColor,
                fontSize: 26,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            FutureBuilder<PackageInfo>(
              future: _packageInfo,
              builder: (context, snapshot) {
                final info = snapshot.data;
                final label = switch (info) {
                  final value? when value.buildNumber.isNotEmpty =>
                    '버전 ${value.version} (${value.buildNumber})',
                  final value? => '버전 ${value.version}',
                  null when snapshot.hasError => '버전 정보를 확인할 수 없어요.',
                  null => '버전 확인 중',
                };
                return Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: _bodyColor, fontSize: 14),
                );
              },
            ),
            const SizedBox(height: 36),
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFDCD4E3)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(15, 16, 15, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '영화 정보 · TMDB',
                      style: TextStyle(
                        color: AppColors.violet,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SvgPicture.asset(
                      'assets/logos/tmdb_attribution.svg',
                      semanticsLabel: 'TMDB 로고',
                    ),
                    const SizedBox(height: 18),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 182),
                      child: const Text(
                        'This product uses the TMDB API but is not endorsed '
                        'or certified by TMDB.',
                        style: TextStyle(
                          color: _bodyColor,
                          fontSize: 12,
                          height: 1.75,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              '오픈소스 라이선스',
              style: TextStyle(
                color: _headingColor,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Manrope · Material Symbols',
              style: TextStyle(color: _bodyColor, fontSize: 13),
            ),
            const SizedBox(height: 32),
            const Text(
              '영화 데이터·이미지 출처를 확인합니다.',
              style: TextStyle(color: _bodyColor, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
