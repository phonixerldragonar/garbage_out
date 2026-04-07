import 'package:flutter/material.dart';

class LanguageMenuButton extends StatelessWidget {
  const LanguageMenuButton({
    super.key,
    required this.currentLocale,
    required this.onSelected,
    this.languages = const {
      'en': 'English',
      'fr': 'Français',
    },
    this.iconColor = Colors.white,
    this.checkColor = Colors.green,
  });

  final Locale currentLocale;
  final ValueChanged<String> onSelected;

  final Map<String, String> languages;

  final Color iconColor;
  final Color checkColor;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.language, color: iconColor),
      onSelected: onSelected,
      itemBuilder: (context) => languages.entries.map((entry) {
        final isSelected = currentLocale.languageCode == entry.key;

        return PopupMenuItem<String>(
          value: entry.key,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  entry.value,
                  style: TextStyle(
                    fontWeight:
                    isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
              if (isSelected)
                Icon(Icons.check, color: checkColor),
            ],
          ),
        );
      }).toList(),
    );
  }
}
