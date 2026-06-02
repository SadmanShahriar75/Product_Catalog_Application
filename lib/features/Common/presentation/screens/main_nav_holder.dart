import 'package:flutter/material.dart';
import 'package:productcatalogapp/features/Product%20Home/presentation/screens/home_screen.dart';
import 'package:productcatalogapp/features/Profile/presentation/screens/profile_screen.dart';
import 'package:productcatalogapp/features/Favourites/presentation/screens/favorites_screen.dart';

class BottomNavControllerScreen extends StatefulWidget {
  final int initialIndex;

  const BottomNavControllerScreen({super.key, this.initialIndex = 0});

  @override
  State<BottomNavControllerScreen> createState() => _BottomNavControllerState();
}

class _BottomNavControllerState extends State<BottomNavControllerScreen> {
  late int selected;

  final List<Widget> _pages = [
    HomeScreen(),
    const FavoritesScreen(),
    const ProfileScreen(),
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    selected = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AnimatedSwitcher for smooth transitions
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.0, 0.1),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        child: _pages[selected],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Colors.deepOrange.shade100, // Border color
              width: 1, // Border thickness
            ),
          ),
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            backgroundColor: Colors.white,
            indicatorColor: Colors.white.withOpacity(0.2),

            // 🔸 Label text color customization
            labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((
              Set<WidgetState> states,
            ) {
              if (states.contains(WidgetState.selected)) {
                return const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                );
              }
              return const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              );
            }),
          ),
          child: NavigationBar(
            selectedIndex: selected,
            elevation: 10,
            onDestinationSelected: (value) {
              setState(() => selected = value);
            },
            destinations: [
              NavigationDestination(
                icon: Icon(Icons.shopping_cart_outlined, size: 30),
                label: "Home",
              ),

              NavigationDestination(
                icon: Icon(Icons.favorite, size: 30),
                label: "Favorites",
              ),
              NavigationDestination(
                icon: Icon(Icons.person, size: 30),

                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
