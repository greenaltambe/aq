import 'package:flutter/material.dart';
import 'package:anime_quotes/models/quote.dart';
import 'package:google_fonts/google_fonts.dart';

class QuoteRow extends StatelessWidget {
  const QuoteRow({super.key, required this.quote});
  final Quote quote;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color.fromARGB(255, 3, 36, 63),
            const Color.fromARGB(255, 32, 32, 143),
          ],
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            quote.text,
            style: GoogleFonts.notoSans(
              color: Colors.blue.shade50,
              fontSize: 18,
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                quote.anime,
                style: GoogleFonts.notoSans(
                  color: Colors.blue.shade50,
                  fontSize: 12,
                ),
              ),
              Text(
                '~ ${quote.author}',
                style: GoogleFonts.notoSans(
                  color: Colors.blue.shade50,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          SizedBox(height: 40),
        ],
      ),
    );
  }
}
