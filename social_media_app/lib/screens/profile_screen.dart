import 'package:flutter/material.dart';
import '../models/post_model.dart';

class ProfileScreen extends StatelessWidget {
  final KPopPost post;
  const ProfileScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Center(
        child: Container(
          width: 300, height: 500,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [BoxShadow(color: Colors.pink.withAlpha(80), blurRadius: 20)],
          ),
          child: Column(
            children: [
              Expanded(child: ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(25)), child: Image.network(post.imageUrl, fit: BoxFit.cover, width: double.infinity))),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(post.username.toUpperCase(), style: const TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.w900)),
                    const Text("IDOL PHOTOCARD", style: TextStyle(color: Colors.grey, fontSize: 10, letterSpacing: 2)),
                    const Divider(color: Colors.black12, height: 40),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(children: [Text("15M", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)), Text("Fans", style: TextStyle(color: Colors.grey, fontSize: 10))]),
                        Column(children: [Text("92", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)), Text("Awards", style: TextStyle(color: Colors.grey, fontSize: 10))]),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}