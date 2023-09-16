import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pesantren_ku/utils/config/config.dart';

class PageMentorDetail extends StatefulWidget {
  const PageMentorDetail({super.key});

  @override
  State<PageMentorDetail> createState() => _PageMentorDetailState();
}

class _PageMentorDetailState extends State<PageMentorDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        color: Theme.of(context).colorScheme.background,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: ListView(
            physics: const BouncingScrollPhysics(),
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/man.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 60),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.cancel,
                        size: 30,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'Anton Suhartono',
                style: GoogleFonts.lato(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'Creative Director',
                style: GoogleFonts.lato(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'A designer with 10 years of experience in the field of design. He has worked on various projects for various companies and has won several awards in the field of design.',
                style: GoogleFonts.lato(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      fixedSize: const Size(230, 40),
                      backgroundColor: ConfigColor.colorGreen1,
                    ),
                    child: const Text('Book Class'),
                  ),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      fixedSize: const Size(100, 40),
                      backgroundColor: ConfigColor.colorRed,
                    ),
                    child: const Text('Follow'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  TextButton(
                    onPressed: () {},
                    child: Column(
                      children: <Widget>[
                        Text(
                          'Siswa',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: ConfigColor.colorGreen1,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '350 org',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: ConfigColor.colorGreen1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  verticalLine5(),
                  TextButton(
                    onPressed: () {},
                    child: Column(
                      children: <Widget>[
                        Text(
                          'Konten',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: ConfigColor.colorGreen1,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '150rb view',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: ConfigColor.colorGreen1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  verticalLine5(),
                  TextButton(
                    onPressed: () {},
                    child: Column(
                      children: <Widget>[
                        Text(
                          'Follower',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: ConfigColor.colorGreen1,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '3,5 M',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: ConfigColor.colorGreen1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Card(
                child: Container(
                  height: 150,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: ConfigColor.colorGreen1.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            'Become a UI Designer',
                            style: GoogleFonts.lato(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.favorite_border),
                          ),
                        ],
                      ),
                      Text(
                        'Learn the skils and get the job',
                        style: GoogleFonts.lato(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '/ / / / /',
                        style: GoogleFonts.lato(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Text(
                                '4.4 ',
                                style: GoogleFonts.lato(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              Text(
                                '* rating',
                                style: GoogleFonts.lato(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: <Widget>[
                              Text(
                                '26 h',
                                style: GoogleFonts.lato(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget verticalLine5() => Container(
        height: 15,
        width: 1,
        decoration: BoxDecoration(
          color: ConfigColor.colorGray,
        ),
      );
}
