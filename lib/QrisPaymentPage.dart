import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sewa_lapangan/BookingSuccessPage.dart';

class Qrispaymentpage extends StatefulWidget {
  final String courtName;
  final String courtAddress;
  final int durationHours;
  final int totalPrice;

  Qrispaymentpage({
    super.key,
    required this.courtName,
    required this.courtAddress,
    required this.durationHours,
    required this.totalPrice,
  });

  @override
  State<Qrispaymentpage> createState() => _QrispaymentpageState();
}

class _QrispaymentpageState extends State<Qrispaymentpage> {
  @override
  Widget build(BuildContext context) {
    String formattedTotalPrice = widget.totalPrice.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => "${m[1]}.",
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "QRIS Payment",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Text(
              "Payment Amount",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 6),
            Text(
              "Rp $formattedTotalPrice",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 30),

            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset(
                "assets/images/qris.png",
                height: 180,
                width: 180,
                fit: BoxFit.contain,
              ),
            ),

            SizedBox(height: 24),
            Text(
              "Scan to Pay",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 6),
            Text(
              "Point your camera at the QR code\nOpen your mobile banking or e-wallet app and scan the QR code above to complete your payment",
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Bookingsuccesspage(
                        courtName: widget.courtName,
                        courtAddress: widget.courtAddress,
                        durationHours: widget.durationHours,
                        totalPrice: widget.totalPrice,
                      ),
                    ),
                  );
                },
                icon: Icon(Icons.check, color: Colors.white),
                label: Text(
                  "I Have Paid",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.share, size: 20, color: Colors.grey[600]),
                SizedBox(width: 4),
                Text(
                  "Share",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(width: 20),
                Icon(Icons.download, size: 20, color: Colors.grey[600]),
                SizedBox(width: 4),
                Text(
                  "Save",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
