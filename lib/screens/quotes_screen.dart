import 'package:anime_quotes/data/quotes.dart';
import 'package:anime_quotes/quote_row.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuotesScreen extends StatelessWidget {
  const QuotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Quotes Screen',
          style: GoogleFonts.notoSans(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.blue.shade50,
          ),
        ),
        SizedBox(height: 20),
        SizedBox(
          height: 400,
          width: double.infinity,
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              child: Column(
                children: quotes
                    .map((quote) => QuoteRow(quote: quote))
                    .toList(),
              ),
            ),
          ),
        ),
        // Add more widgets to display quotes here
      ],
    );
  }
}
