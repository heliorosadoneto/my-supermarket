import 'package:app_supermercado/core/constants/app_colors.dart';
import 'package:app_supermercado/core/constants/app_sizes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Verde um pouco mais escuro para o footer da navegação.
const Color _navBarGreen = Color(0xFF81C784);

/// Verde escuro para ícones/labels não selecionados (bom contraste no fundo).
const Color _navBarIconInactive = Color(0xFF1B5E20);

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child, required this.selectedIndex});

  final Widget child;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSizes.paddingMd,
          AppSizes.paddingSm,
          AppSizes.paddingMd,
          AppSizes.paddingMd,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: _navBarGreen,
            borderRadius: BorderRadius.circular(AppSizes.radiusXl),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radiusXl),
            child: Theme(
              data: Theme.of(context).copyWith(
                colorScheme: Theme.of(context).colorScheme.copyWith(
                  onSurface: _navBarIconInactive,
                  primary: AppColors.onPrimary,
                  onPrimary: _navBarGreen,
                ),
                navigationBarTheme: NavigationBarThemeData(
                  iconTheme: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return const IconThemeData(
                        color: AppColors.onPrimary,
                        size: 24,
                      );
                    }
                    return const IconThemeData(
                      color: _navBarIconInactive,
                      size: 24,
                    );
                  }),
                  labelTextStyle: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return TextStyle(
                        color: AppColors.onPrimary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      );
                    }
                    return TextStyle(
                      color: _navBarIconInactive,
                      fontSize: 12,
                    );
                  }),
                  indicatorColor: AppColors.primary.withValues(alpha: 0.35),
                  surfaceTintColor: Colors.transparent,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                ),
              ),
              child: NavigationBar(
                selectedIndex: selectedIndex,
                onDestinationSelected: (index) {
                  switch (index) {
                    case 0:
                      context.go('/');
                      break;
                    case 1:
                      context.go('/products');
                      break;
                    case 2:
                      context.go('/profile');
                      break;
                  }
                },
                backgroundColor: Colors.transparent,
                elevation: 0,
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.shopping_bag_outlined),
                    selectedIcon: Icon(Icons.shopping_bag),
                    label: 'Produtos',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person),
                    label: 'Perfil',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
