import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/quvlox_fonts.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';

/// The identity's appBar styling.
AppBarTheme quvloxAppBarTheme(QuvloxPalette p) => AppBarTheme(
        backgroundColor: p.canvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: quvloxTextStyle(p, size: 17, weight: FontWeight.w600, family: QuvloxFonts.display),
        iconTheme: IconThemeData(color: p.ink, size: 20),
      );

/// The identity's divider styling.
DividerThemeData quvloxDividerTheme(QuvloxPalette p) => DividerThemeData(color: p.hairline, thickness: 1, space: 1);

/// The identity's card styling.
CardThemeData quvloxCardTheme(QuvloxPalette p) => CardThemeData(
        color: p.card,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: p.hairline),
        ),
      );

/// The identity's dialog styling.
DialogThemeData quvloxDialogTheme(QuvloxPalette p) => DialogThemeData(
        backgroundColor: p.card,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: p.hairline),
        ),
      );

/// The identity's input styling.
InputDecorationTheme quvloxInputDecorationTheme(QuvloxPalette p) => InputDecorationTheme(
        filled: true,
        fillColor: p.mist,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: p.hairline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: p.hairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: p.jade, width: 1.5),
        ),
      );
