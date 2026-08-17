import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:meditatr_new/components/button.dart';
import 'package:meditatr_new/themes/color.dart';

class Pages extends StatefulWidget {
  const Pages({super.key});

  @override
  State<Pages> createState() => _PagesState();
}

class _PagesState extends State<Pages> with TickerProviderStateMixin{
  late PageController _pageViewController;
  late TabController _tabController;
  int _currentPageIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageViewController = PageController();
    _tabController = TabController(length: 2, vsync: this);
  }

  void _updateCurrentPageIndex(int index) {
    _tabController.index = index;
    _pageViewController.animateToPage(
      index, 
      duration: const Duration(milliseconds: 400), 
      curve: Curves.easeInOut,
    );
  }

   void _handlePageViewChanged(int currentPageIndex) {
    _tabController.index = currentPageIndex;
    setState(() {
      _currentPageIndex = currentPageIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment(0, 0.95),
      children: [
        PageView(
          controller: _pageViewController,
          onPageChanged: _handlePageViewChanged,
          children: [
            IntroPage(),
            IntroPage()
          ],
        ),
      PageIndicator(
        tabController: _tabController, 
        currentPageIndex: _currentPageIndex, 
        updateCurrentPageIndex: _updateCurrentPageIndex,
      ),
      ]
    );   
  }
}

class PageIndicator extends StatelessWidget {
  final TabController tabController;
  final int currentPageIndex;
  final void Function(int) updateCurrentPageIndex;

  const PageIndicator({
    super.key,
    required this.tabController,
    required this.currentPageIndex,
    required this.updateCurrentPageIndex,
    });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        IconButton(
          onPressed: () {
            if (currentPageIndex == 0) {
              return;
            }
            updateCurrentPageIndex(currentPageIndex - 1);
          }, 
          icon: Icon(Icons.arrow_left_rounded, size: 32.0,),
        ),
        TabPageSelector(
          controller: tabController,
        ),
        IconButton(
          onPressed: () {
            if (currentPageIndex == 1) {
              return;
            }
            updateCurrentPageIndex(currentPageIndex + 1);
          }, 
          icon: Icon(Icons.arrow_right_rounded, size: 32.0,),
        ),
      ],
    );
  }
}



class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            // app name
            Text("Meditatr", style: GoogleFonts.dmSerifDisplay(fontSize: 30)),

            // graphics image
            Lottie.asset('lib/icons/sitting.json'),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // title
              Text("Begin your meditation", style: GoogleFonts.dmSerifDisplay(fontSize: 25, fontWeight: FontWeight.bold)),

              const SizedBox(height: 10),

              // subtitle
              Text("Learn meditation practice from worldclass instructors", style: TextStyle(fontSize: 15, color: Colors.grey[600])),
              ],
            ),
           
            // get started button
            MyButton(text: "Get started", onTap: () {
              Navigator.pushNamed(context, '/navpage');
            },)
          ],
        ),
      ),
    );
  }
}