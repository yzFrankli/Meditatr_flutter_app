import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:meditatr_new/onboarding/vid_background.dart';
import 'package:meditatr_new/pages/explore_page.dart';
import 'package:meditatr_new/pages/home_page.dart';
import 'package:meditatr_new/pages/meditate_page.dart';
import 'package:meditatr_new/pages/profile_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://cdutttzauglcalvszfpu.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNkdXR0dHphdWdsY2FsdnN6ZnB1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTMyMzM0MTQsImV4cCI6MjA2ODgwOTQxNH0.dyy66QSXrWmlRGGMiNqQnyqCK05wrdkdhNKqddb7jNU',
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,

      // debugShowCheckedModeBanner: false,

      // home: VidBackground(),
      // routes: {
      //   '/navpage': (context) => const HomeNav(currentPageIndex: 0,),
      //   '/intropage': (context) => const VidBackground(),
      //   '/homepage': (context) => const HomePage(currentPageIndex: 0,),
      //   '/explorepage': (context) => const ExplorePage(),
      //   '/profilepage': (context) => const ProfilePage(),
      //   '/meditatepage': (context) => const MeditatePage()
      // },
    );
  }
}

final _router = GoRouter(
  initialLocation: '/onboarding',
  routes: [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const VidBackground(),
    ),
    GoRoute(
      path: '/coursepage',
      builder: (context, state) => CoursePage(
        imagePath: 'imagePath',
        title: 'title',
        person: 'person',
        description: 'description',
      ),
    ),

    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return App(navigationShell: navigationShell);
      },
      branches: [
        // StatefulShellBranch(
        //   routes: [
        //     GoRoute(
        //       path: '/intro',
        //       builder: (context, state) => VidBackground(),
        //       )
        //     ],
        //   ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => HomePage(currentPageIndex: 0),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/meditate',
              builder: (context, state) => MeditatePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/explore',
              builder: (context, state) => ExplorePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => ProfilePage(),
            ),
          ],
        ),
      ],
    ),
  ],
);

class App extends StatefulWidget {
  final StatefulNavigationShell navigationShell;
  // final Widget child;
  const App({super.key, required this.navigationShell});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  int _locationToIndex(String location) {
    if (location.startsWith('/home')) return 0;
    if (location.startsWith('/meditate')) return 1;
    if (location.startsWith('/explore')) return 2;
    if (location.startsWith('/profile')) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();
    final int currentIndex = _locationToIndex(location);
    String? selectionItem;


    return Scaffold(
      body: widget.navigationShell,
      bottomNavigationBar: Container(
        height: 80,
        decoration: BoxDecoration(
          color: currentIndex == 0
              ? Color.fromARGB(500, 154, 144, 136)
              : Colors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _navIcon(
                  context,
                  () {
                    HapticFeedback.selectionClick();
                    widget.navigationShell.goBranch(0);
                  },
                  Icons.home_rounded,
                  currentIndex,
                  0,
                  "Home",
                ),
                _navIcon(
                  context,
                  () {
                    HapticFeedback.selectionClick();
                    // modal bottom sheet (pullup page)
                    showModalBottomSheet<void>(
                      // useSafeArea: true,
                      isDismissible: false,
                      context: context,
                      isScrollControlled: true,
                      // showDragHandle: true,
                      builder: (BuildContext context) {
                        return MeditatePage();
                      },
                    );
                  },
                  Icons.radio_button_checked_rounded,
                  currentIndex,
                  1,
                  "Record",
                ),
                _navIcon(
                  context,
                  () {
                    HapticFeedback.selectionClick();
                    widget.navigationShell.goBranch(2);
                  },
                  Icons.search,
                  currentIndex,
                  2,
                  "Explore",
                ),
                _navIcon(
                  context,
                  () {
                    HapticFeedback.selectionClick();
                    widget.navigationShell.goBranch(3);
                  },
                  Icons.person,
                  currentIndex,
                  3,
                  "You",
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _navIcon(
    BuildContext context,
    GestureTapCallback onTap,
    IconData icon,
    int currentIndex,
    int index,
    String pageTitle,
  ) {
    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(
            icon,
            // if (currentIndex == 1) {

            // }
            color: currentIndex == 0
                ? Colors.white.withValues(alpha: isSelected ? 1.0 : 0.3)
                : Colors.black.withValues(alpha: isSelected ? 1.0 : 0.3),
            size: 34,
          ),
          Text(
            pageTitle,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w400,
              color: currentIndex == 0
                  ? Colors.white.withValues(alpha: isSelected ? 1.0 : 0.5)
                  : Colors.black.withValues(alpha: isSelected ? 1.0 : 0.5),
            ),
          ),
        ],
      ),
    );
  }
}
