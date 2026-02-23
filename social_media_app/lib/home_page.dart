import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Pixie",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(Icons.send),
          ),
        ],
      ),
      body: ListView(
        children: const [
          SizedBox(height: 10),

          // 🔵 STORY SECTION
          StorySection(),

          Divider(),

          // 🔵 POST SECTION
          PostCard(
            username: "Ashley Cruz",
            profileImage: "assets/images/profile.jpg",
            postImage: "assets/images/post6.png", // Latest post
            caption: "Living my best travel life ✈️🌍",
          ),
        ],
      ),
    );
  }
}

class StorySection extends StatelessWidget {
  const StorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          SizedBox(width: 10),
          StoryItem("assets/images/profile.jpg", "Your Story"),
          StoryItem("assets/images/post1.jpg", "Anna"),
          StoryItem("assets/images/post2.png", "Mark"),
          StoryItem("assets/images/post3.jpg", "Jane"),
          StoryItem("assets/images/post4.png", "Leo"),
        ],
      ),
    );
  }
}

class StoryItem extends StatelessWidget {
  final String image;
  final String username;

  const StoryItem(this.image, this.username, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.pink,
            child: CircleAvatar(
              radius: 27,
              backgroundImage: AssetImage(image),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            username,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  final String username;
  final String profileImage;
  final String postImage;
  final String caption;

  const PostCard({
    super.key,
    required this.username,
    required this.profileImage,
    required this.postImage,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // 🔹 Header
        ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage(profileImage),
          ),
          title: Text(
            username,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          trailing: const Icon(Icons.more_vert),
        ),

        // 🔹 Post Image
        Image.asset(
          postImage,
          fit: BoxFit.cover,
          width: double.infinity,
        ),

        const SizedBox(height: 8),

        // 🔹 Action Icons
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Icon(Icons.favorite_border),
              SizedBox(width: 15),
              Icon(Icons.chat_bubble_outline),
              SizedBox(width: 15),
              Icon(Icons.send),
              Spacer(),
              Icon(Icons.bookmark_border),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // 🔹 Likes
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            "Liked by 1,203 people",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        const SizedBox(height: 5),

        // 🔹 Caption
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.black),
              children: [
                TextSpan(
                  text: "$username ",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: caption),
              ],
            ),
          ),
        ),

        const SizedBox(height: 15),
      ],
    );
  }
}