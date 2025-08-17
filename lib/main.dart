import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:io';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0A0E27), Color(0xFF7B4397)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 52),
                Text(
                  "North America",
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    letterSpacing: 0.47,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "Max: 24°   Min: 18°",
                  style: GoogleFonts.poppins(
                      color: Colors.white,
                      letterSpacing: 0.47,
                      fontSize: 24,
                  ),
                ),

                const SizedBox(height: 52),
                Text(
                  "7-Days Forecasts",
                  style: GoogleFonts.openSans(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                    letterSpacing: 0.47,
                  ),
                ),
                const SizedBox(height: 26.71),

                // Forecast Scroll
                SizedBox(
                  height: 150,
                  child: ListView(
                    scrollDirection: Axis.horizontal,

                    children: [
                      const Icon(Icons.arrow_back_ios,
                          color: Colors.white, size: 24),
                      forecastCard("19°C", "Mon", "assets/images/cloud.png"),
                      forecastCard("18°C", "Tue", "assets/images/rain.png"),
                      forecastCard("18°C", "Wed", "assets/images/rain.png"),
                      forecastCard("19°C", "Thu", "assets/images/cloud.png"),

                      const Icon(Icons.arrow_forward_ios,
                          color: Colors.white, size: 24),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Air Quality Card
                Container(
                  width: 340,
                  height: 174,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3E2D8F), Color(0xFF9D52AC)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomLeft,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.air, color: Colors.white70),
                          const SizedBox(width: 8),
                          Text(
                            "AIR QUALITY",
                            style: GoogleFonts.openSans(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.47
                            ),
                          )
                        ],
                      ),
                      const SizedBox(
                          height: 18,
                          width: 100,),
                      Text(
                        "3-Low Health Risk",
                        style: GoogleFonts.openSans(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.w600,

                        ),
                      ),
                      SizedBox(height: 40),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "See more",
                            style: GoogleFonts.openSans(
                                color: Colors.white70,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,

                              ),
                          ),
                          const Icon(Icons.arrow_forward_ios,
                              color: Colors.white, size: 20),
                        ],
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 15,
                  width: 15,
                ),

                // Bottom Info
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                  children: [
                    infoCard("SUNRISE", "5:28 AM", "Sunset: 7.25PM"),
                    infoCard("UV INDEX", "4", "Moderate"),

                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Forecast Card
  static Widget forecastCard(String temp, String day, String imagePath) {
    return Container(
      margin: const EdgeInsets.only(right: 5),

      height: 172,
      width: 75,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3E2D8F), Color(0xFF533595), Color(0xFF9D52AC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.all(Radius.circular(50)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text(temp,
              style: GoogleFonts.openSans(color: Colors.white, fontSize: 18)),
          const SizedBox(height: 5),

          Image.asset(
              imagePath,
              height: 70 ,
              width: 90,
          ),
          const SizedBox(height: 10),

          Text(day,
              style: GoogleFonts.openSans(color: Colors.white, fontSize: 18)),

        ],

      ),
    );
  }

  // Info Card
  static Widget infoCard(String title, String value, String subtitle) {
    return Container(
      width: 170,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: 0.8),
        gradient: LinearGradient(colors: [Color(0xFF3E2D8F), Color(0xFF9D52AC)],

          begin: Alignment.topRight,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.openSans(
                  color: Colors.white,
                  fontSize: 16,

                  fontWeight: FontWeight.w400)),
          const SizedBox(height: 12,),
          Text(value,
              style: GoogleFonts.openSans(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          Text(subtitle,
              style: GoogleFonts.openSans(color: Colors.white70, fontSize: 18)),
        ],
      ),
    );
  }
}