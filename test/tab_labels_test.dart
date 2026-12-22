import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_drive_customer/helpers/theme/go_design_tokens.dart';
import 'package:go_drive_customer/helpers/theme/theme.dart';
import 'package:go_drive_customer/helpers/translation/all_translation.dart';

void main() {
  testWidgets('tab names are readable on the white app bar', (tester) async {
    await tester.runAsync(() => GlobalTranslations.setNewLanguage('ar', false));
    await tester.pumpWidget(MaterialApp(
      locale: GlobalTranslations.locale,
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Builder(
        builder: (context) => Theme(
          data: theme(context),
          child: DefaultTabController(
            length: 2,
            child: Scaffold(appBar: AppBar(bottom: const TabBar(tabs: [Tab(text: 'A'), Tab(text: 'B')]))),
          ),
        ),
      ),
    ));
    Color? color(String text) => tester.renderObject<RenderParagraph>(find.text(text)).text.style?.color;
    expect(color('A'), GoDesign.orange);
    expect(color('B'), GoDesign.muted);
  });
}
