import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = ApiService.getMockPosts();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        // PICTURE IN APPBAR (Leading/User Profile)
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage("https://static.vecteezy.com/system/resources/previews/017/681/511/original/letter-k-star-logo-template-minimal-star-symbol-free-vector.jpg"),
          ),
        ),
        title: Text(
            "K-STAR",
            style: GoogleFonts.orbitron(fontWeight: FontWeight.w900, color: Colors.pinkAccent, letterSpacing: 2)
        ),
        actions: [
          // PICTURE-STYLE ICON BUTTONS
          _buildAppBarIcon(Icons.favorite, Colors.pink),
          _buildAppBarIcon(Icons.send_rounded, Colors.blueAccent),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            _buildStoryBar(),
            const Divider(color: Colors.white10, height: 1),
            // Map our mock API posts to UI cards
            ...posts.map((post) => _buildPortraitPost(context, post)),
            const SizedBox(height: 100), // Bottom padding
          ],
        ),
      ),
    );
  }

  Widget _buildAppBarIcon(IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: CircleAvatar(
          radius: 18,
          backgroundColor: Colors.white.withAlpha(20),
          child: Icon(icon, size: 18, color: color)
      ),
    );
  }

  // REQUIREMENT: Horizontal ScrollView with Separated Names
  Widget _buildStoryBar() {
    return SizedBox(
      height: 130,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: ApiService.storyData.length,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        itemBuilder: (context, i) {
          final data = ApiService.storyData[i];
          return Padding(
            padding: const EdgeInsets.only(right: 17),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(2.5),
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: [Colors.purple, Colors.pinkAccent])
                  ),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.black,
                    backgroundImage: NetworkImage(data['img']!),
                  ),
                ),
                const SizedBox(height: 8),
                Text(data['name']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
              ],
            ),
          );
        },
      ),
    );
  }

  // REQUIREMENT: Portrait Resized Post (Tall Layout)
  Widget _buildPortraitPost(BuildContext context, KPopPost post) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: User Info
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => ProfileScreen(post: post))),
              child: Row(
                children: [
                  CircleAvatar(backgroundImage: NetworkImage(post.imageUrl), radius: 18),
                  const SizedBox(width: 10),
                  Text(post.username, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const Spacer(),
                  const Icon(Icons.more_horiz, color: Colors.grey),
                ],
              ),
            ),
          ),

          // Image Resized for Portrait (Tall height: 550)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.network(
                      post.imageUrl,
                      height: 550, // Resized to tall portrait
                      width: double.infinity,
                      fit: BoxFit.cover
                  ),
                  if (post.isVideo) // REQUIREMENT: Video UI
                    Icon(Icons.play_circle_fill, size: 80, color: Colors.white.withAlpha(200)),
                ],
              ),
            ),
          ),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 5, 10, 0),
            child: Row(
              children: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.favorite, color: Colors.pinkAccent)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.mode_comment_outlined)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.send_outlined)),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.bookmark_border)),
              ],
            ),
          ),

          // REQUIREMENT: Messenger Theme Text Bubble
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(25),
                borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20)
                ),
              ),
              child: Text(post.message, style: const TextStyle(fontSize: 14, height: 1.4)),
            ),
          ),
        ],
      ),
    );
  }
}