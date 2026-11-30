import 'package:academix/screens/student/help_screen.dart';
import 'package:academix/widgets/student/profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Nosotros muestra al equipo con sus roles y avatares en móvil', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        builder:
            (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(1.4)),
              child: child!,
            ),
        home: const HelpScreen(),
      ),
    );
    await tester.pumpAndSettle();

    const members = {
      'Eliud': ('Desarrollador y tester', 'pixel'),
      'Marco Antonio': ('Líder del equipo y desarrollador', 'nova'),
      'Santiago': ('Analista', 'buho'),
      'Amaury': ('Desarrollador y tester', 'rover'),
    };
    for (final member in members.entries) {
      final name = find.text(member.key);
      await tester.scrollUntilVisible(
        name,
        120,
        scrollable: find.descendant(
          of: find.byType(ListView).first,
          matching: find.byType(Scrollable),
        ),
      );
      await tester.pumpAndSettle();
      final card = find.ancestor(of: name, matching: find.byType(Card));
      expect(
        find.descendant(of: card, matching: find.text(member.value.$1)),
        findsOneWidget,
      );
      final avatar = tester.widget<ProfileAvatar>(
        find.descendant(of: card, matching: find.byType(ProfileAvatar)),
      );
      expect(avatar.avatarId, member.value.$2);
      expect(tester.takeException(), isNull);
    }
  });
}
