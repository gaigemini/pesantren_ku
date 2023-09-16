import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class PageViewMentor extends StatefulWidget {
  const PageViewMentor({super.key});

  @override
  State<PageViewMentor> createState() => _PageViewMentorState();
}

class _PageViewMentorState extends State<PageViewMentor> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: ConfigColor.colorGreen1,
        elevation: 0.0,
        leading: const ButtonBack(),
        title: Text(
          'All Mentor',
          style: TextStyle(
            color: ConfigColor.colorWhite,
          ),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 20,
          vertical: 20,
        ),
        children: <Widget>[
          const Text(
            'Mentors List',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            child: Row(
              children: <Widget>[
                Container(
                  height: 180,
                  margin: const EdgeInsets.only(bottom: 15),
                  width: 150,
                  decoration: BoxDecoration(
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: ConfigColor.colorGray.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(-3, 5),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(10),
                    color: Theme.of(context).brightness == Brightness.light
                        ? Colors.white
                        : Colors.black.withOpacity(0.5),
                  ),
                  child: Column(
                    children: <Widget>[
                      Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            const SizedBox(height: 15),
                            SizedBox(
                              height: 60,
                              width: 60,
                              child: Image.asset(
                                'assets/images/man.png',
                                fit: BoxFit.fill,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Anton Suharto',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Creative Director',
                              style: TextStyle(
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            CircleAvatar(
                              backgroundColor: ConfigColor.colorGreen,
                              radius: 3,
                            ),
                            const Text(
                              '2 New Courses',
                              style: TextStyle(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 15),
                Container(
                  height: 180,
                  width: 150,
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: ConfigColor.colorGray.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(-3, 5),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(10),
                    color: Theme.of(context).brightness == Brightness.light
                        ? Colors.white
                        : Colors.black.withOpacity(0.5),
                  ),
                  child: Column(
                    children: <Widget>[
                      Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            const SizedBox(height: 15),
                            SizedBox(
                              height: 60,
                              width: 60,
                              child: Image.asset(
                                'assets/images/man.png',
                                fit: BoxFit.fill,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Anton Suharto',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Creative Director',
                              style: TextStyle(
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            CircleAvatar(
                              backgroundColor: ConfigColor.colorGreen,
                              radius: 3,
                            ),
                            const Text(
                              '2 New Courses',
                              style: TextStyle(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 15),
                Container(
                  height: 180,
                  width: 150,
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: ConfigColor.colorGray.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(-3, 5),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(10),
                    color: Theme.of(context).brightness == Brightness.light
                        ? Colors.white
                        : Colors.black.withOpacity(0.5),
                  ),
                  child: Column(
                    children: <Widget>[
                      Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            const SizedBox(height: 15),
                            SizedBox(
                              height: 60,
                              width: 60,
                              child: Image.asset(
                                'assets/images/man.png',
                                fit: BoxFit.fill,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Anton Suharto',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Creative Director',
                              style: TextStyle(
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            CircleAvatar(
                              backgroundColor: ConfigColor.colorGreen,
                              radius: 3,
                            ),
                            const Text(
                              '2 New Courses',
                              style: TextStyle(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
