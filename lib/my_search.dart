import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spotify_clone/home.dart';
import 'package:spotify_clone/sliver.dart';

class MySearch extends StatefulWidget {
  const MySearch({super.key});

  @override
  State<MySearch> createState() => _MySearchState();
}

class _MySearchState extends State<MySearch> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff121212),
      appBar: AppBar(
        backgroundColor: Color(0xff121212),
        title: Text(
          "Search",
          style: GoogleFonts.montserrat(
            fontSize: 22,
            fontWeight: .bold,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.camera_alt_outlined, size: 34),
            color: Colors.white,
          ),SizedBox(width: 8,)
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              TextFormField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, size: 24),
                  hintText: "What do you want to listen to?",
                  filled: true,
                  fillColor: Color(0xffffffff),
                  hintStyle: GoogleFonts.montserrat(
                    fontWeight: .bold,
                    fontSize: 15,
                    color: Color(0xff121212),
                  ),
                  border: OutlineInputBorder(borderRadius: .circular(5)),
                ),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => MussicPage()),
                        );
                      },
                      child: Container(
                        height: 60,
                        width: 200,
                        decoration: BoxDecoration(
                          borderRadius: .circular(7),
                          color: const Color(0xFFe50997),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          children: [
                            const Positioned(
                              bottom: 25,
                              left: 8,
                              child: Text(
                                'Music',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            // Music image
                            Positioned(
                              top: 20,
                              right: -30,
                              bottom: -15,
                              child: Transform.rotate(
                                angle: 0.4,
                                child: Container(
                                  width: 85,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFe50997),
                                    borderRadius: BorderRadius.circular(10),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                      ),
                                      fit: .fill,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      height: 60,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xff006450),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 25,
                            left: 8,
                            child: Text(
                              'Podcast',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 20,
                            right: -30,
                            bottom: -15,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSuJT1ue9fHwT7I1AO-_OItK_aXbSo4-K8UHg6PYAW2Ow&s=10",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 60,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xff8000ff),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 25,
                            left: 8,
                            child: Text(
                              'Live Events',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 20,
                            right: -30,
                            bottom: -15,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3Z5PklfJirBtQC-_rIxPLz3Phw2dOyj8PNrqLmpSHoA&s=10",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      height: 60,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xff203864),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 8,
                            left: 8,
                            child: Text(
                              'Home of\nI-Pop',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 20,
                            right: -30,
                            bottom: -15,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqxSXp7p9xTm4Xr9G3e33-4wTgCTYBj_tpUq338gdlyQ&s=10",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 60,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xff9069a8),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 5,
                            left: 8,
                            child: Text(
                              'Made For\nYou',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 20,
                            right: -30,
                            bottom: -15,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRGwbemaUthpgq1Zj4AWDyP_oSk7QMlS0ZPCpCk_TQ4g&s=10",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      height: 60,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Colors.transparent,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),

              Text(
                "DIscover something new",
                textAlign: TextAlign.center,
                style: GoogleFonts.montserrat(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: .horizontal,
                child: Row(
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 190,
                          width: 140,

                          decoration: BoxDecoration(
                            borderRadius: .circular(5),
                            image: DecorationImage(
                              image: NetworkImage(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLh7PJUS9RfBuUPxOWRKIpZ8F5fjo2iWFy3XidrEGZ-A&s=10",
                              ),
                              fit: .fill,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 1,
                          left: 0,
                          right: 0,
                          child: Text(
                            "#tamil classics",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 16),
                    Stack(
                      children: [
                        Container(
                          height: 190,
                          width: 140,

                          decoration: BoxDecoration(
                            borderRadius: .circular(5),
                            image: DecorationImage(
                              image: NetworkImage(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLh7PJUS9RfBuUPxOWRKIpZ8F5fjo2iWFy3XidrEGZ-A&s=10",
                              ),
                              fit: .fill,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 1,
                          left: 0,
                          right: 0,
                          child: Text(
                            "#tollywood",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 16),
                    Stack(
                      children: [
                        Container(
                          height: 190,
                          width: 140,

                          decoration: BoxDecoration(
                            borderRadius: .circular(5),
                            image: DecorationImage(
                              image: NetworkImage(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLh7PJUS9RfBuUPxOWRKIpZ8F5fjo2iWFy3XidrEGZ-A&s=10",
                              ),
                              fit: .fill,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 1,
                          left: 0,
                          right: 0,
                          child: Text(
                            "#peppy",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 16),
                    Stack(
                      children: [
                        Container(
                          height: 190,
                          width: 140,

                          decoration: BoxDecoration(
                            borderRadius: .circular(5),
                            image: DecorationImage(
                              image: NetworkImage(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLh7PJUS9RfBuUPxOWRKIpZ8F5fjo2iWFy3XidrEGZ-A&s=10",
                              ),
                              fit: .fill,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 1,
                          left: 0,
                          right: 0,
                          child: Text(
                            "#pieasant",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 16),
                    Stack(
                      children: [
                        Container(
                          height: 190,
                          width: 140,
                          decoration: BoxDecoration(
                            borderRadius: .circular(5),
                            image: DecorationImage(
                              image: NetworkImage(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLh7PJUS9RfBuUPxOWRKIpZ8F5fjo2iWFy3XidrEGZ-A&s=10",
                              ),
                              fit: .fill,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 1,
                          left: 0,
                          right: 0,
                          child: Text(
                            "#playful",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 16),
                    Stack(
                      children: [
                        Container(
                          height: 190,
                          width: 140,
                          decoration: BoxDecoration(
                            borderRadius: .circular(5),
                            image: DecorationImage(
                              image: NetworkImage(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLh7PJUS9RfBuUPxOWRKIpZ8F5fjo2iWFy3XidrEGZ-A&s=10",
                              ),
                              fit: .fill,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 1,
                          left: 0,
                          right: 0,
                          child: Text(
                            "#indian jazz",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 16),
                    Stack(
                      children: [
                        Container(
                          height: 190,
                          width: 140,

                          decoration: BoxDecoration(
                            borderRadius: .circular(5),
                            image: DecorationImage(
                              image: NetworkImage(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLh7PJUS9RfBuUPxOWRKIpZ8F5fjo2iWFy3XidrEGZ-A&s=10",
                              ),
                              fit: .fill,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 1,
                          left: 0,
                          right: 0,
                          child: Text(
                            "#main\ncharacter",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 16),
                    Stack(
                      children: [
                        Container(
                          height: 190,
                          width: 140,
                          decoration: BoxDecoration(
                            borderRadius: .circular(5),
                            image: DecorationImage(
                              image: NetworkImage(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLh7PJUS9RfBuUPxOWRKIpZ8F5fjo2iWFy3XidrEGZ-A&s=10",
                              ),
                              fit: .fill,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 1,
                          left: 0,
                          right: 0,
                          child: Text(
                            "#travel",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 16),
                    Stack(
                      children: [
                        Container(
                          height: 190,
                          width: 140,
                          decoration: BoxDecoration(
                            borderRadius: .circular(5),
                            image: DecorationImage(
                              image: NetworkImage(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLh7PJUS9RfBuUPxOWRKIpZ8F5fjo2iWFy3XidrEGZ-A&s=10",
                              ),
                              fit: .fill,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 1,
                          left: 0,
                          right: 0,
                          child: Text(
                            "#angry",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 16),
                    Stack(
                      children: [
                        Container(
                          height: 190,
                          width: 140,
                          decoration: BoxDecoration(
                            borderRadius: .circular(5),
                            image: DecorationImage(
                              image: NetworkImage(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLh7PJUS9RfBuUPxOWRKIpZ8F5fjo2iWFy3XidrEGZ-A&s=10",
                              ),
                              fit: .fill,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 1,
                          left: 0,
                          right: 0,
                          child: Text(
                            "#flok",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xff006450),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 12,
                            left: 8,
                            child: Text(
                              'Upcom-\ning\nReleases',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  SizedBox(height: 16),
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xff608008),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 35,
                            left: 8,
                            child: Text(
                              'New\nReleases',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xff1673e8),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 8,
                            left: 8,
                            child: Text(
                              'Rain &\nMon-\nsoon',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  SizedBox(height: 16),
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Colors.pinkAccent,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 60,
                            left: 8,
                            child: Text(
                              'Hindi',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xffb85a00),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 60,
                            left: 8,
                            child: Text(
                              'Tamil',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  SizedBox(height: 16),
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xffae2695),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 60,
                            left: 8,
                            child: Text(
                              'Punjab',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xff9068a8),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 60,
                            left: 8,
                            child: Text(
                              'Charts',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  SizedBox(height: 16),
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xff20386d),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 40,
                            left: 8,
                            child: Text(
                              'Podcast\nCharts',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xff6058b2),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 10,
                            left: 8,
                            child: Text(
                              'Podcast\nNew\nRelease',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  SizedBox(height: 16),
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xffe52b00),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 40,
                            left: 8,
                            child: Text(
                              'Video\nPodcast',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xff808080),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 10,
                            left: 8,
                            child: Text(
                              'Business\n&\nTechnology',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  SizedBox(height: 16),
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color(0xffb85a00),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 60,
                            left: 8,
                            child: Text(
                              'Telugu',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Color.from(
                          alpha: 1,
                          red: 0.031,
                          green: 0.753,
                          blue: 0.659,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 40,
                            left: 8,
                            child: Text(
                              'Malaya-\nlam',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  SizedBox(height: 16),
                  Expanded(
                    child: Container(
                      height: 100,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Colors.red,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          const Positioned(
                            bottom: 60,
                            left: 8,
                            child: Text(
                              'Haryanvi',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Music image
                          Positioned(
                            top: 25,
                            right: -10,
                            bottom: -10,
                            child: Transform.rotate(
                              angle: 0.4,
                              child: Container(
                                width: 85,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFe50997),
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEj-FmTs0Luk9iInJwpjd8IXLYM2d2IqYjUK-AML_d0g&s",
                                    ),
                                    fit: .fill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
