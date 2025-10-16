import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sewa_lapangan/PaymentMethodPage.dart';

class Ordersummaypage extends StatefulWidget {
  final String courtName;
  final String courtAddress;
  final int basePrice;
  final int durationHours;

  Ordersummaypage({
    super.key,
    required this.courtName,
    required this.courtAddress,
    required this.basePrice,
    required this.durationHours,
  });

  @override
  State<Ordersummaypage> createState() => _OrdersummaypageState();
}

class _OrdersummaypageState extends State<Ordersummaypage> {
  late int subtotal;
  int serviceFee = 5000;
  late int total;

  @override
  void initState() {
    super.initState();
    subtotal = widget.basePrice * widget.durationHours;
    total = subtotal + serviceFee;
  }

  String formatCurrency(int value) {
    return "Rp ${value.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => "${m[1]}.",
        )}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Order Summary",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: Colors.black,
          ),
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
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.courtName,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          widget.courtAddress,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),

                  Row(
                    children: [
                      Icon(Icons.calendar_today, size: 16, color: Colors.black87),
                      SizedBox(width: 8),
                      Text("Date", style: GoogleFonts.poppins(fontSize: 13)),
                      Spacer(),
                      Text("Today, Dec 15",
                          style: GoogleFonts.poppins(
                              fontSize: 13, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  SizedBox(height: 8),

                  Row(
                    children: [
                      Icon(Icons.access_time, size: 16, color: Colors.black87),
                      SizedBox(width: 8),
                      Text("Duration", style: GoogleFonts.poppins(fontSize: 13)),
                      Spacer(),
                      Text("${widget.durationHours} Hours",
                          style: GoogleFonts.poppins(
                              fontSize: 13, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  Divider(height: 24, thickness: 1),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Price per Hour", style: GoogleFonts.poppins(fontSize: 14)),
                      Text(formatCurrency(widget.basePrice),
                          style: GoogleFonts.poppins(fontSize: 14)),
                    ],
                  ),
                  SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Subtotal (${widget.durationHours} hours)",
                          style: GoogleFonts.poppins(fontSize: 14)),
                      Text(formatCurrency(subtotal),
                          style: GoogleFonts.poppins(fontSize: 14)),
                    ],
                  ),
                  SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Service Fee", style: GoogleFonts.poppins(fontSize: 14)),
                      Text(formatCurrency(serviceFee),
                          style: GoogleFonts.poppins(fontSize: 14)),
                    ],
                  ),
                  Divider(height: 30, thickness: 1),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text(
                        formatCurrency(total),
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: Colors.black54, size: 18),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Free cancellation up to 5 hours before your booking time. Equipment rental available on-site.",
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),

            Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                        Paymentmethodpage(
                          courtName: widget.courtName, 
                          courtAddress: widget.courtAddress, 
                          durationHours: widget.durationHours, 
                          totalPrice: total)
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "Choose Payment Method →",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
