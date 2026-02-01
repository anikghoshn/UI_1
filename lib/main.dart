import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Course UI',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xffF5F6FA),
        fontFamily: 'Roboto',
      ),
      home: const CoursePage(),
    );
  }
}

class CoursePage extends StatelessWidget {
  const CoursePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.72,
          children: const [
            CourseCard(
              image: 'assets/js_banner.jpg',
              title:
              'Full Stack Web Development with JavaScript (MERN)',
              batch: 'ব্যাচ ১১',
              seats: '৬৫ সিট বাকি',
              days: '৬ দিন বাকি',
            ),
            CourseCard(
              image: 'assets/python_banner.jpg',
              title:
              'Full Stack Web Development with Python, Django & React',
              batch: 'ব্যাচ ৬',
              seats: '৩৬ সিট বাকি',
              days: '৪০ দিন বাকি',
            ),
            CourseCard(
              image: 'assets/aspnet_banner.jpg',
              title:
              'Full Stack Web Development with ASP.Net Core',
              batch: 'ব্যাচ ৭',
              seats: '৭৫ সিট বাকি',
              days: '৩৫ দিন বাকি',
            ),
            CourseCard(
              image: 'assets/sqa_banner.jpg',
              title: 'SQA: Manual & Automated Testing',
              batch: 'ব্যাচ ১৩',
              seats: '৫৮ সিট বাকি',
              days: '৪১ দিন বাকি',
            ),
          ],
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final String image;
  final String title;
  final String batch;
  final String seats;
  final String days;

  const CourseCard({
    super.key,
    required this.image,
    required this.title,
    required this.batch,
    required this.seats,
    required this.days,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// IMAGE (clean, no title, no gradient)
          ClipRRect(
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(14)),
            child: Image.asset(
              image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          /// INFO CHIPS
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InfoChip(text: batch),
                InfoChip(text: seats),
                InfoChip(text: days),
              ],
            ),
          ),

          /// COURSE TITLE
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              title,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const Spacer(),

          /// BUTTON
          Padding(
            padding: const EdgeInsets.all(10),
            child: SizedBox(
              width: double.infinity,
              height: 40,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffF1F3F6),
                  foregroundColor: Colors.black,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  'বিস্তারিত দেখি →',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class InfoChip extends StatelessWidget {
  final String text;

  const InfoChip({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
      const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xffF1F3F6),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 10),
      ),
    );
  }
}