import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class MovieList extends StatelessWidget {
  const MovieList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
          height: 50,
          color: const Color.fromARGB(255, 28, 28, 28),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Trending',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text('More', style: TextStyle(color: Colors.amber)),
            ],
          ),
        ),
        Container(
          height: 150,
          color: const Color.fromARGB(255, 19, 19, 19),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) => Container(
              height: double.maxFinite,
              width: 100,
              color: Colors.green,
              child: CachedNetworkImage(
                fit: BoxFit.cover,
                imageUrl:
                    'https://images.unsplash.com/photo-1761605160673-c364c707f11b?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=687',
              ),
            ),
            separatorBuilder: (context, index) => SizedBox(width: 7),
            itemCount: 7,
          ),
        ),
      ],
    );
  }
}
