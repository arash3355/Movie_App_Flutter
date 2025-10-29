import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../widgets/movie_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double? get cardWidth => MediaQuery.of(context).size.width * 0.8;

  double? get cardHeight => MediaQuery.of(context).size.height * 0.5;

  @override
  Widget build(BuildContext context) {
    List<Container> cards = [
      Container(
        alignment: Alignment.center,
        child: CachedNetworkImage(
          fit: BoxFit.cover,
          imageUrl:
              'https://images.unsplash.com/photo-1761207299480-b419bb4f43b3?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1175',
          height: cardHeight,
          width: cardWidth,
        ),
      ),
      Container(
        alignment: Alignment.center,
        child: CachedNetworkImage(
          fit: BoxFit.cover,
          imageUrl:
              'https://images.unsplash.com/photo-1761588839158-dbbe666145c7?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1176',
          height: cardHeight,
          width: cardWidth,
        ),
      ),
      Container(
        alignment: Alignment.center,
        child: CachedNetworkImage(
          fit: BoxFit.cover,
          imageUrl:
              'https://images.unsplash.com/photo-1761426291431-1a2c543cc440?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1175',
          height: cardHeight,
          width: cardWidth,
        ),
      ),
    ];

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: cardHeight,
              child: CardSwiper(
                cardBuilder:
                    (
                      context,
                      index,
                      horizontalOffsetPercentage,
                      verticalOffsetPercentage,
                    ) => cards[index],
                cardsCount: cards.length,
              ),
            ),
            MovieList(),
            MovieList(),
            MovieList(),
          ],
        ),
      ),
    );
  }
}
