import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sewa_lapangan/OrderSummayPage.dart';

class PackageDurationPage extends StatefulWidget {
  final String courtName;
  final int basePrice;

  PackageDurationPage({
    super.key,
    required this.courtName,
    required this.basePrice,
  });

  @override
  State<PackageDurationPage> createState() => _PackageDurationPageState();
}

class _PackageDurationPageState extends State<PackageDurationPage> {
  final durations = [
    {"hours": 1, "desc": "Perfect for training"},
    {"hours": 2, "desc": "Best value for groups"},
    {"hours": 3, "desc": "Great for tournaments"},
  ];

  int? selectedHours; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Package Duration",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: durations.map((item) {
            int hours = item["hours"] as int;
            String desc = item["desc"] as String;
            int totalPrice = widget.basePrice * hours;

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedHours = hours;
                });

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder : (context) => Ordersummaypage(
                      courtName: widget.courtName, 
                      courtAddress: "courtAddress", 
                      basePrice: widget.basePrice, 
                      durationHours: hours
                    ),
                  ),
                );
              },
              child: Card(
                margin: EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: selectedHours == hours ? Colors.black : Colors.transparent,
                    width: 2,
                  ),
                ),
                elevation: 2,
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  title: Text(
                    "$hours Hour${hours > 1 ? 's' : ''}",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(
                    desc,
                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                      fontSize: 13,
                    ),
                  ),
                  trailing: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Rp ${totalPrice.toString().replaceAllMapped(
                              RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                              (m) => "${m[1]}.",
                            )}",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        "per session",
                        style: GoogleFonts.poppins(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
