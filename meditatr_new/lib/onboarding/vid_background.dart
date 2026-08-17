import 'package:go_router/go_router.dart';
import 'package:meditatr_new/components/button.dart';
import 'package:meditatr_new/components/button_outline.dart';
import 'package:story_view/story_view.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter/material.dart';

class VidBackground extends StatefulWidget {
  const VidBackground({super.key});

  @override
  State<VidBackground> createState() => _VideoIntroPages();
}

class _VideoIntroPages extends State<VidBackground> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
      _controller = VideoPlayerController.asset('lib/videos/beach.mp4');
      _controller.initialize().then((_) {
      _controller.play();
      _controller.setLooping(true);
      _controller.setVolume(0.0);
      setState(() {});
    });
   
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: VideoPlayer(_controller),
              ),
            ),
          ),
          IntroPages(),
        ],
      )
    );
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
}

class StoryProgressBar extends StatelessWidget {
  final int pageCount;
  final int currentPageIndex;

  const StoryProgressBar({
    super.key,
    required this.pageCount,
    required this.currentPageIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(pageCount, (index) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 2.5),
            height: 4,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: index == currentPageIndex
                ? TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(seconds: 4),
                    builder: (context, value, _) => LinearProgressIndicator(
                      value: value,
                      backgroundColor: Colors.white.withValues(alpha: 0.3),
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : LinearProgressIndicator(
                    value: index < currentPageIndex ? 1.0 : 0.0,
                    backgroundColor: Colors.white.withValues(alpha: 0.3),
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
            ),
          ),
        );
      }),
    );
  }
}

class IntroPages extends StatefulWidget {
  const IntroPages({super.key});
  @override
  State<IntroPages> createState() => _IntroPagesState();
}

class _IntroPagesState extends State<IntroPages> {
  late PageController _pageViewController;
  int _currentPageIndex = 0;
  final StoryController controller = StoryController();

  // automatically goes to the next page
  void _startStoryProgressForPage(int pageIndex) {
    // Skip if we're already on last page
    if (pageIndex >= 2) return;

    Future.delayed(const Duration(seconds: 4), () {
      // Make sure we're still on the same page before navigating
      if (_pageViewController.hasClients && _currentPageIndex == pageIndex) {
        _updateCurrentPageIndex(pageIndex + 1);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _pageViewController = PageController();
    _startStoryProgressForPage(0);
  }

  void _updateCurrentPageIndex(int index) {
    _pageViewController.animateToPage(
      index, 
      duration: const Duration(milliseconds: 400), 
      curve: Curves.easeInOut,
    );
  }

  // runs when the page changes
  void _handlePageViewChanged(int currentPageIndex) {
    setState(() {
      _currentPageIndex = currentPageIndex;
      _pageViewController = PageController();
    });
    _startStoryProgressForPage(currentPageIndex);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12.0),
            child: StoryProgressBar(
              pageCount: 3, 
              currentPageIndex: _currentPageIndex
            ),
          ),

          Expanded(
            child: PageView(
              controller: _pageViewController,
              onPageChanged: _handlePageViewChanged,
              children: [
                // page 1
                IntroPage1(
                  currentPageIndex: _currentPageIndex, 
                  updateCurrentPageIndex: _updateCurrentPageIndex
                ),
                
                // page 2
                IntroPage2(
                  currentPageIndex: _currentPageIndex,
                  updateCurrentPageIndex: _updateCurrentPageIndex
                ),
            
                // page 3
                IntroPage3()
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class PageChangeButton extends StatelessWidget {
  final int currentPageIndex;
  final void Function(int) updateCurrentPageIndex;

  const PageChangeButton({
    super.key,
    required this.currentPageIndex,
    required this.updateCurrentPageIndex,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonOutline(text: "Next", onTap: () {
      // if (currentPageIndex == 1) {
      //   return;
      // }
      updateCurrentPageIndex(currentPageIndex + 1);
      
    });
  }
}

class IntroPage1 extends StatelessWidget {

  final int currentPageIndex;
  final void Function(int) updateCurrentPageIndex;

  const IntroPage1({
    super.key,
    required this.currentPageIndex,
    required this.updateCurrentPageIndex,
    });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Icon + Text + subtitle
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 280,
              width: 350,
              // margin: EdgeInsets.only(bottom: 75),
              decoration: BoxDecoration(
                // border: Border.all()
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icon
                  Icon(Icons.self_improvement, size: 35, color: Colors.white,),
                  
                  const SizedBox(height: 5),
          
                  // Text 
                  Text("Welcome to, \nSerenity.", 
                    style: TextStyle(
                      fontSize: 30, 
                      color: Colors.white, 
                      fontWeight: FontWeight.w600
                    ),
                  ),
          
                  const SizedBox(height: 10),
          
                  // subtitle
                  Text("Discover a space designed to calm your mind, ease your breath, and reset your day.", 
                    style: TextStyle(
                      fontSize: 15, 
                      color: Colors.white, 
                      fontWeight: FontWeight.w300
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // next page button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: PageChangeButton(
            currentPageIndex: currentPageIndex, 
            updateCurrentPageIndex: updateCurrentPageIndex,
          ),
        ),

        const SizedBox(height: 10,)
      ],
    );
  }
}

class IntroPage2 extends StatelessWidget {
  final int currentPageIndex;
  final void Function(int) updateCurrentPageIndex;

  const IntroPage2({
    super.key,
    required this.currentPageIndex,
    required this.updateCurrentPageIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Icon + Text + subtitle
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 280,
              width: 350,
              // margin: EdgeInsets.only(bottom: 75),
              decoration: BoxDecoration(
                // border: Border.all()
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icon
                  Icon(Icons.travel_explore, size: 35, color: Colors.white,),
                  
                  const SizedBox(height: 5),
          
                  // Text 
                  Text("Your Journey \nBegins Here.", 
                    style: TextStyle(
                      fontSize: 30, 
                      color: Colors.white, 
                      fontWeight: FontWeight.w600
                    ),
                  ),
          
                  const SizedBox(height: 10),
          
                  // subtitle
                  Text("Explore guided meditations, peaceful sounds, and tools to help you rest and recharge.", 
                    style: TextStyle(
                      fontSize: 15, 
                      color: Colors.white, 
                      fontWeight: FontWeight.w300
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // next page button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: PageChangeButton(
            currentPageIndex: currentPageIndex, 
            updateCurrentPageIndex: updateCurrentPageIndex
          ),
        ),

        const SizedBox(height: 10,)
      ],
    );
  }
}

class IntroPage3 extends StatelessWidget {
  const IntroPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // title + subtitle
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 280,
              width: 350,
              decoration: BoxDecoration(
                // border: Border.all()
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icon
                  Icon(Icons.bedtime, size: 35, color: Colors.white,),
                  
                  const SizedBox(height: 5),
          
                  // Text 
                  Text("Ready to \nFeel Better?", 
                    style: TextStyle(
                      fontSize: 30, 
                      color: Colors.white, 
                      fontWeight: FontWeight.w600
                    ),
                  ),
          
                  const SizedBox(height: 10),
          
                  // subtitle
                  Text("Let’s start your journey to mindfulness, rest, and a better night’s sleep.", 
                    style: TextStyle(
                      fontSize: 15, 
                      color: Colors.white, 
                      fontWeight: FontWeight.w300
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // start button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: MyButton(text: "Get Started", onTap: () {
            context.go('/home');
          }),
        ),

        const SizedBox(height: 10,)
      ]
    );
  }
}