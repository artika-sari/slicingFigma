import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sewa_lapangan/court_model.dart'; 

class LikedPage extends StatefulWidget {
  final List<Court> likedCourts;

  LikedPage({super.key, required this.likedCourts});

  @override
  State<LikedPage> createState() => _LikedPageState();
}

class _LikedPageState extends State<LikedPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Liked Courts",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: widget.likedCourts.isEmpty
          ? Center(
              child: Text(
                "No liked courts yet",
                style: GoogleFonts.poppins(color: Colors.grey, fontSize: 15),
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(16), 
              itemCount: widget.likedCourts.length,
              itemBuilder: (context, index) {
                final court = widget.likedCourts[index];
                return Card(
                  color: Colors.white,
                  elevation: 4,
                  margin: EdgeInsets.only(bottom: 16), 
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(12)), 
                        child: Image.asset(
                          court.imagePath, 
                          width: double.infinity,
                          height: 180,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(16), 
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              court.itemName, 
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 4), 
                            Text(
                              court.hall, 
                              style: GoogleFonts.poppins(
                                  fontSize: 14, color: Colors.grey[700]),
                            ),
                            SizedBox(height: 8), 
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.star, 
                                        color: Colors.amber, size: 18),
                                    SizedBox(width: 4), 
                                    Text(
                                      court.rating.toString(), 
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  court.price, 
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}