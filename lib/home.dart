import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spotify_clone/mohanlal.dart';
import 'package:spotify_clone/sliver.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Center(
          child: CircleAvatar(backgroundColor: Colors.deepOrange),
        ),
        title: Row(
          children: [
            TextButton(
              onPressed: () {},
              child: Text(
                "All",
                style: GoogleFonts.montserrat(fontSize: 15, fontWeight: .w500),
              ),
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.black,
              ),
            ),
            SizedBox(width: 8),
            TextButton(
              onPressed: () {
                setState(() {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MussicPage()),
                  );
                });
              },
              child: Text(
                "Music",
                style: GoogleFonts.montserrat(fontSize: 15, fontWeight: .w500),
              ),
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.black,
              ),
            ),
            SizedBox(width: 8),
            TextButton(
              onPressed: () {},
              child: Text(
                "Podcasts",
                style: GoogleFonts.montserrat(fontSize: 15, fontWeight: .w500),
              ),
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.black,
              ),
            ),
          ],
        ),
      ),

      backgroundColor: Color(0xff121212),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 55,
                      width: 200,
                      child: Row(
                        children: [
                          Container(
                            height: 55,
                            width: 55,
                            decoration: BoxDecoration(
                              borderRadius: .circular(7),
                              color: Colors.white,
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQxPg3FVoEBBFSo47yFpwIcIoYn2ZZqaIL1avtNEoZ7jQ&s=10",
                                ),
                                fit: .fill,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Playlist 1",
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: .w500,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      height: 55,
                      width: 200,
                      child: Row(
                        children: [
                          Container(
                            height: 55,
                            width: 55,
                            decoration: BoxDecoration(
                              borderRadius: .circular(7),
                              color: Colors.white,
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQSSWk7w21LydyJ_hKHlaoo8WKyJU1L5r-51T8qAN8fbQ&s=10",
                                ),
                                fit: .fill,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Playlist 2",
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: .w500,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Colors.grey.shade700,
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
                      height: 55,
                      width: 200,
                      child: Row(
                        children: [
                          Container(
                            height: 55,
                            width: 55,
                            decoration: BoxDecoration(
                              borderRadius: .circular(7),
                              color: Colors.white,
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTzKtT5EgMOXGrVYZwXdTDLd0ESElv4iQkzoLODEjqtog&s=10",
                                ),
                                fit: .fill,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Playlist 3",
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: .w500,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      height: 55,
                      width: 200,
                      child: Row(
                        children: [
                          Container(
                            height: 55,
                            width: 55,
                            decoration: BoxDecoration(
                              borderRadius: .circular(7),
                              color: Colors.white,
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRD69ro4Nn-T0KhRZtpEHzVDWpe81Z0pi5jsYMnr5L3PA&s=10",
                                ),
                                fit: .fill,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Playlist 4",
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: .w500,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Colors.grey.shade700,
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
                      height: 55,
                      width: 200,
                      child: Row(
                        children: [
                          Container(
                            height: 55,
                            width: 55,
                            decoration: BoxDecoration(
                              borderRadius: .circular(7),
                              color: Colors.white,
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT9fSG1LQ74QbeZ_wzDMQG3mHTvCkycioY5SG1JddPoew&s=10",
                                ),
                                fit: .fill,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Playlist 5",
                            style: GoogleFonts.montserrat(
                              fontSize: 15,
                              fontWeight: .w500,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      height: 55,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: .circular(7),
                        color: Colors.transparent,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(
                "Jump back in",
                style: GoogleFonts.montserrat(
                  fontSize: 18,
                  fontWeight: .bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8),

              SingleChildScrollView(
                scrollDirection: .horizontal,
                child: Row(
                  children: [
                    Container(
                      height: 250,
                      width: 200,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Mohanlal(),
                                ),
                              );
                            },
                            child: Container(
                              height: 180,
                              width: 200,

                              decoration: BoxDecoration(
                                borderRadius: .circular(5),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWde0ZIt8wldsDeEYLxcbMO46_0_cWywvdZEGfnaOgaQ&s=10",
                                  ),
                                  fit: .fill,
                                ),
                              ),
                            ),
                          ),
                          Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                "Playlist",
                                style: GoogleFonts.montserrat(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                "Latettan Hits Songs |\nMohanlal Hits 80s 90s",
                                style: GoogleFonts.montserrat(
                                  fontSize: 12,
                                  fontWeight: .w700,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                "Manu Mohanan",
                                style: GoogleFonts.montserrat(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      height: 250,
                      width: 200,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 180,
                            width: 200,

                            decoration: BoxDecoration(
                              borderRadius: .circular(5),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTBRU9T71XFbPLN0pHD_3WlOyE5-iY0fBuYaq-yjYrQFg&s",
                                ),
                                fit: .fill,
                              ),
                            ),
                          ),
                          Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                "Playlist",
                                style: GoogleFonts.montserrat(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                "Romantic songs malayalam\nand tamil",
                                style: GoogleFonts.montserrat(
                                  fontSize: 12,
                                  fontWeight: .w700,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                "Mr_aj_",
                                style: GoogleFonts.montserrat(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      height: 250,
                      width: 200,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Center(
                            child: CircleAvatar(
                              radius: 95,
                              backgroundImage: NetworkImage(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT91RCcqRgNcufM1hdE3db5v4OHX2S2_qT0TzdEx7OK4g&s=10",
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text(
                                  "Artist",
                                  style: GoogleFonts.montserrat(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                                Text(
                                  "M. G. Sreekumar",
                                  style: GoogleFonts.montserrat(
                                    fontSize: 12,
                                    fontWeight: .w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(width: 8),
                    Container(
                      height: 250,
                      width: 200,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 180,
                            width: 200,

                            decoration: BoxDecoration(
                              borderRadius: .circular(5),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSsLo9RmoXM-FxRmaN6haGrO_HMsR_Q7fgzvM60ZazJKg&s=10",
                                ),
                                fit: .fill,
                              ),
                            ),
                          ),
                          Spacer(),
                          Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                "Playlist",
                                style: GoogleFonts.montserrat(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                "Feel good tamil romantic\nSongs",
                                style: GoogleFonts.montserrat(
                                  fontSize: 12,
                                  fontWeight: .w700,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                "Aagneyyy",
                                style: GoogleFonts.montserrat(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),

              Text(
                "More of what you like",
                style: GoogleFonts.montserrat(
                  fontSize: 18,
                  fontWeight: .bold,
                  color: Colors.white,
                ),
              ),
              SingleChildScrollView(
                scrollDirection: .horizontal,
                child: Row(
                  children: [
                    Container(
                      height: 240,
                      width: 200,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 200,
                            width: 200,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRke11sUzMWRWWKD3ooAHlEU-RFbNPlbUo8Ag3eQQMlYw&s",
                              fit: .fill,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Sai Abhyankkar,Jakes\nBeyoy, Vishnu Vijay, Aksom ",
                            maxLines: 2,
                            style: GoogleFonts.montserrat(
                              fontSize: 12,
                              fontWeight: .w500,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      height: 240,
                      width: 200,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 200,
                            width: 200,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSFv-nShfdcU5q0JaSIDIs3tMoZ0conQmyUgZKayevsA&s=10",
                              fit: .fill,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Udit Narayan, K. S. Chithra,\nShankar Mahadevan, Karthik..",
                            maxLines: 2,
                            style: GoogleFonts.montserrat(
                              fontSize: 12,
                              fontWeight: .w500,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      height: 240,
                      width: 200,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 200,
                            width: 200,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxsYF3GQ9dxM073lAtWmmE4KcwH1MY7NY0bRxXFAGL5g&s",
                              fit: .fill,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Devi Sri Prasad, Vidiyasagar, M.M.\nKeeravani, Deepak Dev Suresh",
                            maxLines: 2,
                            style: GoogleFonts.montserrat(
                              fontSize: 12,
                              fontWeight: .w500,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      height: 240,
                      width: 200,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 200,
                            width: 200,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTw1A1dBTL3-J1bdj9WQIfX7BI61t0WPJJhl4p0--NxqQ&s=10",
                              fit: .fill,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Jakes Bejoy,Justin Prabhakaran\nShaan Rahman, Neha S. Nair",
                            maxLines: 2,
                            style: GoogleFonts.montserrat(
                              fontSize: 12,
                              fontWeight: .w500,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      height: 240,
                      width: 200,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 200,
                            width: 200,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTENvYgBWIlytgozegtarW92Zmkfh8eb7WSFGVtAlp4zQ&s=10",
                              fit: .fill,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Sid Sriram, Karthik,K.J. Yesudas\nSoorajSanthos, Shaan Rehman",
                            maxLines: 2,
                            style: GoogleFonts.montserrat(
                              fontSize: 12,
                              fontWeight: .w500,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      height: 240,
                      width: 200,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 200,
                            width: 200,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRIGNYv9AK4dTAqc86bp5bJrdbN7KZO9PMClI_Xv0fkMg&s=10",
                              fit: .fill,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Shankar Mahadevan, Jakes Bejoy,\nVinayak Sasikumar",
                            maxLines: 2,
                            style: GoogleFonts.montserrat(
                              fontSize: 12,
                              fontWeight: .w500,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      height: 240,
                      width: 200,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 200,
                            width: 200,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQfqfMl8T6ptQBjVgJYPqWWkhNX2dV7mYW9ritwzQA02A&s=10",
                              fit: .fill,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Sid Sriram, Jakes Byoy, Gopi\nSundhar, Vijay Yesudas",
                            maxLines: 2,
                            style: GoogleFonts.montserrat(
                              fontSize: 12,
                              fontWeight: .w500,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      height: 240,
                      width: 200,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 200,
                            width: 200,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRwhc6AWQdOktAF-fEvGWzsNZB8M4cCN5KC_3CbVXySuQ&s",
                              fit: .fill,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Haricharan, ARJN, Gopi Sundar,\nVijay Yesudas,Vishnu Vijay",
                            maxLines: 2,
                            style: GoogleFonts.montserrat(
                              fontSize: 12,
                              fontWeight: .w500,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),

              Row(
                children: [
                  Text(
                    "Recents",
                    style: GoogleFonts.montserrat(
                      fontSize: 18,
                      fontWeight: .bold,
                      color: Colors.white,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "show all",
                    style: GoogleFonts.montserrat(
                      fontSize: 18,
                      fontWeight: .bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              SingleChildScrollView(
                scrollDirection: .horizontal,
                child: Row(
                  children: [
                    SizedBox(width: 8),
                    Container(
                      height: 170,
                      width: 120,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 130,
                            width: 120,
                            decoration: BoxDecoration(
                              borderRadius: .circular(5),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQk20nQUljGF5ZXiUcnGaR8Kt7tO_gCX6RAawAT7WteFw&s=10",
                                ),
                                fit: .fill,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 8,
                              right: 8,
                              top: 4,
                              bottom: 4,
                            ),
                            child: Text(
                              "Playlist #1",
                              style: GoogleFonts.montserrat(
                                fontSize: 15,
                                fontWeight: .bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 16),
                    Container(
                      height: 170,
                      width: 120,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 130,
                            width: 120,
                            decoration: BoxDecoration(
                              borderRadius: .circular(5),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQk20nQUljGF5ZXiUcnGaR8Kt7tO_gCX6RAawAT7WteFw&s=10",
                                ),
                                fit: .fill,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 8,
                              right: 8,
                              top: 4,
                              bottom: 4,
                            ),
                            child: Text(
                              "Playlist #2",
                              style: GoogleFonts.montserrat(
                                fontSize: 15,
                                fontWeight: .bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 16),
                    Container(
                      height: 170,
                      width: 120,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 130,
                            width: 120,
                            decoration: BoxDecoration(
                              borderRadius: .circular(5),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQk20nQUljGF5ZXiUcnGaR8Kt7tO_gCX6RAawAT7WteFw&s=10",
                                ),
                                fit: .fill,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 8,
                              right: 8,
                              top: 4,
                              bottom: 4,
                            ),
                            child: Text(
                              "Playlist #3",
                              style: GoogleFonts.montserrat(
                                fontSize: 15,
                                fontWeight: .bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 16),
                    Container(
                      height: 170,
                      width: 120,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 130,
                            width: 120,
                            decoration: BoxDecoration(
                              borderRadius: .circular(5),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQk20nQUljGF5ZXiUcnGaR8Kt7tO_gCX6RAawAT7WteFw&s=10",
                                ),
                                fit: .fill,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 8,
                              right: 8,
                              top: 4,
                              bottom: 4,
                            ),
                            child: Text(
                              "Playlist #4",
                              style: GoogleFonts.montserrat(
                                fontSize: 15,
                                fontWeight: .bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 16),
                    Container(
                      height: 170,
                      width: 120,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 130,
                            width: 120,
                            decoration: BoxDecoration(
                              borderRadius: .circular(5),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQk20nQUljGF5ZXiUcnGaR8Kt7tO_gCX6RAawAT7WteFw&s=10",
                                ),
                                fit: .fill,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 8,
                              right: 8,
                              top: 4,
                              bottom: 4,
                            ),
                            child: Text(
                              "Playlist #5",
                              style: GoogleFonts.montserrat(
                                fontSize: 15,
                                fontWeight: .bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 16),
                    Container(
                      height: 170,
                      width: 120,

                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 130,
                            width: 120,
                            decoration: BoxDecoration(
                              borderRadius: .circular(5),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQk20nQUljGF5ZXiUcnGaR8Kt7tO_gCX6RAawAT7WteFw&s=10",
                                ),
                                fit: .fill,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 8,
                              right: 8,
                              top: 4,
                              bottom: 4,
                            ),
                            child: Text(
                              "Playlist #6",
                              style: GoogleFonts.montserrat(
                                fontSize: 15,
                                fontWeight: .bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),

              Text(
                "Jump back in",
                style: GoogleFonts.montserrat(
                  fontSize: 15,
                  fontWeight: .bold,
                  color: Colors.white,
                ),
              ),
              SingleChildScrollView(
                scrollDirection: .horizontal,
                child: Row(
                  children: [
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),

              Text("Throwback", style: TextStyle(color: Colors.white)),
              SingleChildScrollView(
                scrollDirection: .horizontal,
                child: Row(
                  children: [
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),

              Text("More like\nJust us", style: TextStyle(color: Colors.white)),
              SingleChildScrollView(
                scrollDirection: .horizontal,
                child: Row(
                  children: [
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "Based on your recent listening",
                style: TextStyle(color: Colors.white),
              ),
              SingleChildScrollView(
                scrollDirection: .horizontal,
                child: Row(
                  children: [
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 200,
                      width: 160,
                      color: Colors.brown,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            height: 170,
                            width: 160,
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQulqyk8XmoFP5fZGE1y_sXg_HzOTJ8EvkRT8Zz4s6N_g&s=10",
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
      ),
    );
  }
}
