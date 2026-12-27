import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:root101/app_exporter.dart';

/// The real fonts: the test one is wider and would overflow on its own
Future<void> _loadFonts() async {
  const fonts = {
    'SpaceGrotesk': ['Regular', 'Medium', 'SemiBold', 'Bold'],
    'JetBrainsMono': ['Regular', 'Medium'],
    'DMSans': ['Light', 'Regular', 'Medium', 'Bold'],
    'PlusJakartaSans': ['Medium', 'SemiBold', 'Bold', 'ExtraBold'],
  };
  for (final MapEntry(key: family, value: weights) in fonts.entries) {
    final loader = FontLoader(family);
    for (final weight in weights) {
      loader.addFont(
        rootBundle.load('assets/fonts/$family/$family-$weight.ttf'),
      );
    }
    await loader.load();
  }
}

void main() {
  setUpAll(_loadFonts);

  // an overflow (a tab too short for its links) fails the test on its own
  for (final width in [1440.0, 1200.0, 1024.0, 390.0]) {
    for (final locale in appSupportedLocales) {
      testWidgets('Every project fits at $width in $locale', (tester) async {
        tester.view
          ..devicePixelRatio = 1
          ..physicalSize = Size(width, 1600);
        addTearDown(tester.view.reset);
        final cubit = ProjectCubit(projects: ProjectsCatalog.all);
        await tester.pumpWidget(
          BlocProvider.value(
            value: cubit,
            child: MaterialApp(
              theme: ThemeConfig.theme,
              locale: locale,
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: appSupportedLocales,
              home: const Scaffold(
                body: SingleChildScrollView(child: ProjectsSection()),
              ),
            ),
          ),
        );
        for (var i = 0; i < ProjectsCatalog.all.length; i++) {
          cubit.pick(i);
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));
          expect(
            tester.takeException(),
            isNull,
            reason: ProjectsCatalog.all[i].slug,
          );
        }
        // the last tab on top of the screen: the whole window is next to it
        if (width >= 1024) {
          final name = find.text(ProjectsCatalog.all.last.name);
          final tab = find
              .ancestor(of: name, matching: find.byType(AnimatedContainer))
              .first;
          final list = tester.state<ScrollableState>(find.byType(Scrollable));
          double top(Finder f) => tester.getTopLeft(f).dy;
          tester.view.physicalSize = Size(width, 740);
          await tester.pump();
          expect(top(find.byType(WindowFrame)), top(tab) - 395);
          list.position.jumpTo(top(tab) - HomeHeader.height - 16);
          await tester.pump();
          expect(top(find.byType(WindowFrame)), top(tab));
          expect(tester.getSize(find.byType(WindowFrame)).height, 651);
        }
        await tester.pumpWidget(const SizedBox());
        await cubit.close();
      });
    }
  }
}
