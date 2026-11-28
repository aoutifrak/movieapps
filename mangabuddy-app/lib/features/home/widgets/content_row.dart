import 'package:flutter/material.dart';
import 'package:mangabuddy/features/home/widgets/section_header.dart';

class ContentRow extends StatelessWidget {
  final String title;
  final List<Widget> cards;

  const ContentRow({super.key, required this.title, required this.cards});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: title),
        SizedBox(
          height: 292,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: cards.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (context, index) => cards[index],
          ),
        ),
      ],
    );
  }
}
