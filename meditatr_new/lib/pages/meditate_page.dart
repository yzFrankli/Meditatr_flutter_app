import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class MeditatePage extends StatefulWidget {
  const MeditatePage({super.key});

  @override
  State<MeditatePage> createState() => _MeditatePageState();
}

// enum PageLabel {
//   meditate(),
//   focus(),

//   const PageLabel(this.label);
// }

class _MeditatePageState extends State<MeditatePage>
    with TickerProviderStateMixin {
  final List<String> _item = ['Meditate', 'Focus'];
  final String? _selectionItem = 'Meditate';

  // page view
  late PageController _pageController;
  late TabController _tabController;
  int _currentPageIndex = 0;

  int _pageIndex = 0;
  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 28, 28, 30),
      body: Stack(
        children: [
          // * app bar *
          Container(
            // height: 200,
            decoration: BoxDecoration(
              // border: Border.all(color: Colors.white),
            ),
            child: Column(
              children: [
                const SizedBox(height: 70,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.close, color: Colors.white),
                    ),
                    // const SizedBox(width: 5,),
                    // drop down menu bar
                      SizedBox(
                      width: 312,
                        child: DropdownMenu(
                        dropdownMenuEntries: <DropdownMenuEntry<int>>[
                          DropdownMenuEntry(value: 0, label: 'Meditate'),
                          DropdownMenuEntry(value: 1, label: 'Focus'),
                        ],
                        textStyle: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
                        // width: 137,
                        initialSelection: 0,
                        onSelected: (index) {
                          if (index != null) {
                            setState(() {
                              _pageIndex = index;
                            });
                            _updateCurrentPageIndex(index);
                          }
                        },
                        inputDecorationTheme: InputDecorationTheme(
                          filled: true,
                          fillColor: Color.fromARGB(255, 153, 153, 153),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          )
                        ),
                        // menuStyle: MenuStyle(
                        //   shape: WidgetStatePropertyAll(
                        //     RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20))
                        //   )
                        // ),
                        ),
                      ),
                    // const SizedBox(width: 10),
                  ],
                ),
              ],
            ),
          ),

          IgnorePointer(
            child: PageView(
              controller: _pageController,
              onPageChanged: _handlePageViewChanged,
              children: <Widget>[
                Scaffold(
                  backgroundColor: Colors.transparent,
                    body: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 70.0, left: 20, right: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            
            
                            const SizedBox(height: 70),
            
                            // bell
                            Container(
                              height: 102,
                              width: 154,
                              decoration: BoxDecoration(
                                // border: Border.all(color: Colors.white),
                                image: DecorationImage(
                                  image: AssetImage('lib/images/bell.png'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Text(
                              "Zen bell",
                              style: TextStyle(
                                color: Color.fromARGB(255, 255, 157, 10),
                                fontSize: 16,
                              ),
                            ),
            
                            const SizedBox(height: 40),
            
                            // settings
                            _timerSetting(context),
                            const SizedBox(height: 20),
                            _timerSetting(context),
                            const SizedBox(height: 20),
                            _timerSetting(context),
            
                            const SizedBox(height: 100),
            
                            // play button
                            Stack(
                              alignment: AlignmentDirectional.center,
                              children: [
                                Container(
                                  height: 100,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.white),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {},
                                  child: Container(
                                    height: 90,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.white),
                                      shape: BoxShape.circle,
                                      color: Color.fromARGB(255, 217, 217, 217),
                                    ),
                                  ),
                                ),
                                Text(
                                  "Start",
                                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
            
                ),
                Center(
                  child: Text(
                    'First Page',
                    style: TextStyle(color: Colors.white, fontSize: 30),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      // body: 
    );
  }

  @override
  void dispose() {
    super.dispose();
    _pageController.dispose();
    _tabController.dispose();
  }

  Widget _timerSetting(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(13),
      child: Container(
        height: 60,
        width: 370,
        decoration: BoxDecoration(
          color: Colors.black,
          // border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Duration",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  Text(
                    "10 minutes",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(width: 10),
                  Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  void _handlePageViewChanged(int currentIndex) {
    _tabController.index = currentIndex;
    setState(() {
      _currentPageIndex = currentIndex;
    });
  }
  void _updateCurrentPageIndex(int index) {
    if (index == _tabController.index) {
      return;
    }
    _tabController.index = index;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }
}
