import 'package:flutter/material.dart';

import 'surface_widgets.dart';

class CareerBanner extends StatelessWidget {
  const CareerBanner({super.key});

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: SizedBox(
      height: 160,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/career_day.jpg',
            fit: BoxFit.cover,
            semanticLabel: 'Peserta mengikuti acara pengembangan karier',
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x3015253A), Color(0xE615253A)],
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TagPill(
                  'EVENT • CAREER DAY',
                  color: Color(0x33FFFFFF),
                  textColor: Colors.white,
                ),
                SizedBox(height: 10),
                Text(
                  'Career & Skill Development Day',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      color: Colors.white70,
                      size: 14,
                    ),
                    SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        'Workshop, insight karier, dan koneksi baru',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.white70, fontSize: 12),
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
  );
}
