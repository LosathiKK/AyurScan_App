import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';

class ThemeSelector extends StatelessWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => themeProvider.setThemeMode(false),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: !themeProvider.isDarkMode 
                        ? const Color(0xFF53CF1E) 
                        : themeProvider.currentTheme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: !themeProvider.isDarkMode 
                          ? const Color(0xFF53CF1E) 
                          : themeProvider.currentTheme.dividerColor,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'Light',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: !themeProvider.isDarkMode 
                            ? Colors.white 
                            : themeProvider.currentTheme.colorScheme.onSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            
            const SizedBox(width: 12),
            
            Expanded(
              child: GestureDetector(
                onTap: () => themeProvider.setThemeMode(true),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: themeProvider.isDarkMode 
                        ? const Color(0xFF53CF1E) 
                        : themeProvider.currentTheme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: themeProvider.isDarkMode 
                          ? const Color(0xFF53CF1E) 
                          : themeProvider.currentTheme.dividerColor,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'Dark',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: themeProvider.isDarkMode 
                            ? Colors.white 
                            : themeProvider.currentTheme.colorScheme.onSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
