import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const bg = Color(0xFF0E1118), card = Color(0xFF1A1F29), blue = Color(0xFF8FB0FF);
const ink = Color(0xFF0B1430), white = Color(0xFFF2F4F8), muted = Color(0xFF9AA3B2);
const line = Color(0xFF2A303C), red = Color(0xFFFF6B5E);

TextStyle ts(double size, [FontWeight w = FontWeight.w400, Color c = white]) =>
    GoogleFonts.figtree(fontSize: size, fontWeight: w, color: c, height: 1.25);
const bold = FontWeight.w700;

ThemeData appTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: bg,
    colorScheme: base.colorScheme.copyWith(primary: blue, onPrimary: ink, surface: bg),
    textTheme: GoogleFonts.figtreeTextTheme(base.textTheme),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: blue,
        foregroundColor: ink,
        minimumSize: const Size(64, 55),
        textStyle: GoogleFonts.figtree(fontSize: 16, fontWeight: bold),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
  );
}

Widget photo(String name, {double? width, double? height, double radius = 28}) => ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.asset('assets/images/$name.jpg', width: width, height: height, fit: BoxFit.cover),
    );

Widget chip(String text) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(8)),
      child: Text(text, style: ts(13, FontWeight.w600)),
    );

Widget segmented(List<String> labels, int selected, ValueChanged<int> onTap) => Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(14)),
      child: Row(children: [
        for (var i = 0; i < labels.length; i++)
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTap(i),
              child: Container(
                height: 39,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: i == selected ? blue : null, borderRadius: BorderRadius.circular(11)),
                child: Text(labels[i], style: ts(14, bold, i == selected ? ink : muted)),
              ),
            ),
          ),
      ]),
    );
