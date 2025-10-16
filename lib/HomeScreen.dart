
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sewa_lapangan/court_model.dart'; 
import 'package:sewa_lapangan/PackageDuration.dart';
import 'package:sewa_lapangan/LikedPage.dart';


class Homescreen extends StatefulWidget {
  Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final List<Court> courtList = [
    Court(
      itemName: "Futsal Court A",
      hall: "Indoor • Air Conditioned",
      price: "Rp. 50,000/hour",
      rating: 4.5,
      imagePath: "assets/images/futsal.png",
    ),
    Court(
      itemName: "Basketball Court B",
      hall: "Outdoor • Premium Floor",
      price: "Rp. 75,000/hour",
      rating: 4.7,
      imagePath: "assets/images/basket.png",
    ),
    Court(
      itemName: "Badminton Court C",
      hall: "Indoor • Wooden Floor",
      price: "Rp. 45,000/hour",
      rating: 4.9,
      imagePath: "assets/images/badmin.png",
    ),
    Court(
      itemName: "Tennis Court D",
      hall: "Outdoor • Hard Surface",
      price: "Rp. 80,000/hour",
      rating: 4.6,
      imagePath: "assets/images/tennis.png",
    ),
    Court(
      itemName: "Volleyball Court E",
      hall: "Indoor • Synthetic Floor",
      price: "Rp. 60,000/hour",
      rating: 4.3,
      imagePath: "assets/images/voli.png",
    ),
  ];

  void _toggleLike(int index) {
    setState(() {
      courtList[index].isLiked = !courtList[index].isLiked; 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "Sports Courts",
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.favorite, color: Colors.red),
            onPressed: () async { 
              List<Court> likedCourts =
                  courtList.where((court) => court.isLiked).toList();

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LikedPage(likedCourts: likedCourts),
                ),
              );
              setState(() {}); 
            },
          ),
        ],
      ),
      
      body: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        itemCount: courtList.length,
        itemBuilder: (context, index) {
          final court = courtList[index];
          return Padding(
            padding: EdgeInsets.only(bottom: 16.0),
            child: buildCourtCard(
              context,
              court: court,
              onLikeTapped: () => _toggleLike(index),
            ),
          );
        },
      ),
    );
  }

  Widget buildCourtCard(
    BuildContext context, {
    required Court court,
    required VoidCallback onLikeTapped,
  }) {
    return Card(
      color: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(
                  court.imagePath, 
                  width: MediaQuery.of(context).size.width,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      court.itemName, // Menggunakan itemName
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 18),
                        SizedBox(width: 4),
                        Text(
                          court.rating.toString(), 
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                
                SizedBox(height: 4),
                Text(
                  court.hall, // Menggunakan hall
                  style: GoogleFonts.poppins(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      court.price, 
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            court.isLiked
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: court.isLiked ? Colors.red : Colors.grey[600],
                            size: 28,
                          ),
                          onPressed: onLikeTapped,
                        ),
                        SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            String priceString = court.price.replaceAll(RegExp(r'[^0-9]'), "");
                            int basePrice = int.parse(priceString);

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PackageDurationPage(
                                  courtName: court.itemName, 
                                  basePrice: basePrice,
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                          ),
                          child: Text(
                            "Select",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}