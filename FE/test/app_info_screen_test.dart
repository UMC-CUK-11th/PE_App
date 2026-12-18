import 'package:flutter_test/flutter_test.dart';
import 'package:movielog/app/movie_log_app.dart';
import 'package:movielog/router/app_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  testWidgets('프로필에서 앱 정보와 설치된 버전을 확인하고 돌아온다', (tester) async {
    PackageInfo.setMockInitialValues(
      appName: 'MovieLog',
      packageName: 'com.heogeonwoo.movielog',
      version: '2.3.4',
      buildNumber: '7',
      buildSignature: '',
    );
    final router = AppRouter.createRouter(initialLocation: '/my');
    addTearDown(router.dispose);
    await tester.pumpWidget(MovieLogApp(router: router));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('앱 정보'));
    await tester.pumpAndSettle();

    expect(find.text('앱 정보'), findsOneWidget);
    expect(find.text('버전 2.3.4 (7)'), findsOneWidget);
    expect(find.text('영화 정보 · TMDB'), findsOneWidget);
    expect(
      find.text(
        'This product uses the TMDB API but is not endorsed or certified by TMDB.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('뒤로 가기'));
    await tester.pumpAndSettle();
    expect(find.text('내 프로필'), findsOneWidget);
  });
}
