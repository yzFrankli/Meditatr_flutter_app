import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final ScrollController _scrollController = ScrollController();
  bool _isCollapsed = false;

  static const double expandedBarHeight = 500.0;
  static const double collapsedBarHeight = 50.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (_scrollController.hasClients) {
            final bool newValue =
                _scrollController.offset >
                (expandedBarHeight - collapsedBarHeight);

            if (newValue != _isCollapsed) {
              setState(() {
                _isCollapsed = newValue;
              });
            }
          }
          return false;
        },
        child: CustomScrollView(
          controller: _scrollController,
          slivers: <Widget>[
            SliverAppBar(
              title: Text(
                "Explore",
                style: TextStyle(
                  color: Colors.white.withAlpha(_isCollapsed ? 1000 : 0),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              automaticallyImplyLeading: false,
              backgroundColor: Colors.black,
              foregroundColor: Colors.black,
              stretch: true,
              expandedHeight: expandedBarHeight,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(background: Background()),
            ),
            SliverToBoxAdapter(
              child: Column(
                children: [
                  CourseCard(
                    title: 'Protect your body from daily stress',
                    person: 'Linda Hall',
                    description:
                        'Lorem fjdakslfjd akfl;dsa jfkl;das fjklads;f jdkaslf jdsaklf djasklfdasjklf jklfadjkl fjkfdasjkl fdasjlf adsfjl fjdaf jf jklfda jf ajlfdsalj;jroewf jlfdas.',
                  ),
                  const SizedBox(height: 40),
                  CourseCard(
                    title: 'Protect your body from daily stress',
                    person: 'Linda Hall',
                    description:
                        'Lorem fjdakslfjd akfl;dsa jfkl;das fjklads;f jdkaslf jdsaklf djasklfdasjklf jklfadjkl fjkfdasjkl fdasjlf adsfjl fjdaf jf jklfda jf ajlfdsalj;jroewf jlfdas.',
                  ),
                  const SizedBox(height: 40),
                  CourseCard(
                    title: 'Protect your body from daily stress',
                    person: 'Linda Hall',
                    description:
                        'Lorem fjdakslfjd akfl;dsa jfkl;das fjklads;f jdkaslf jdsaklf djasklfdasjklf jklfadjkl fjkfdasjkl fdasjlf adsfjl fjdaf jf jklfda jf ajlfdsalj;jroewf jlfdas.',
                  ),
                  const SizedBox(height: 40),
                  CourseCard(
                    title: 'Protect your body from daily stress',
                    person: 'Linda Hall',
                    description:
                        'Lorem fjdakslfjd akfl;dsa jfkl;das fjklads;f jdkaslf jdsaklf djasklfdasjklf jklfadjkl fjkfdasjkl fdasjlf adsfjl fjdaf jf jklfda jf ajlfdsalj;jroewf jlfdas.',
                  ),
                  const SizedBox(height: 40),
                  CourseCard(
                    title: 'Protect your body from daily stress',
                    person: 'Linda Hall',
                    description:
                        'Lorem fjdakslfjd akfl;dsa jfkl;das fjklads;f jdkaslf jdsaklf djasklfdasjklf jklfadjkl fjkfdasjkl fdasjlf adsfjl fjdaf jf jklfda jf ajlfdsalj;jroewf jlfdas.',
                  ),
                  const SizedBox(height: 200),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Background extends StatelessWidget {
  const Background({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Stack(
        children: [
          ShaderMask(
            shaderCallback: (rect) {
              return LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black, Colors.transparent],
              ).createShader(Rect.fromLTRB(0, 0, rect.width, rect.height));
            },
            blendMode: BlendMode.dstIn,
            child: Image.asset(
              'lib/images/water.jpg',
              colorBlendMode: BlendMode.darken,
              width: 500,
              height: 700,
              fit: BoxFit.cover,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Ready to",
                    style: GoogleFonts.inspiration(
                      fontSize: 40,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Explore",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 50,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    "Master lifelong skills to call upon \nwhenever you find yourself feeling \nstressed and overwhelmed.",
                    style: TextStyle(
                      color: Colors.white.withAlpha(200),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final String title;
  final String person;
  final String description;

  const CourseCard({
    super.key,
    required this.title,
    required this.person,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CoursePage(
                  imagePath: 'lib/images/beach.jpg',
                  title: title,
                  person: person,
                  description: description,
                ),
              ),
            );
          },
          child: Container(
            height: 280,
            width: 360,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.black),
              image: DecorationImage(
                image: AssetImage('lib/images/mountain.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        SizedBox(
          width: 360,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.person, color: Colors.white),
                  const SizedBox(width: 7),
                  Text(
                    person,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                description,
                style: TextStyle(color: Colors.white.withAlpha(200)),
              ),
            ],
          ),
        ),
        // const SizedBox(height: 1000),
      ],
    );
  }
}

class CoursePage extends StatelessWidget {
  final String imagePath;
  final String title;
  final String person;
  final String description;

  const CoursePage({
    super.key,
    required this.imagePath,
    required this.title,
    required this.person,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      // appBar: AppBar(),
      body: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 340,
                width: 402,
                decoration: BoxDecoration(
                  // borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: AssetImage('lib/images/beach.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white
                      ),
                    ),
                    const SizedBox(height: 10,),
                    Text(
                      person,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.7)
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.7)
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: FloatingActionButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                elevation: 0,
                backgroundColor: Colors.black,
                shape: CircleBorder(),
                child: Icon(Icons.arrow_back, color: Colors.white,),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
