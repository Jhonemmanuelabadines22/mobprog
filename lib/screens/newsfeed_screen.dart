import 'package:flutter/material.dart';

import '../widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(top: 4, bottom: 12),
      children: const [
        NewsfeedCard(
          userName: 'Mark Anthony Fernandez',
          postContent: 'Greetings sayo!',
          numOfLikes: 100,
          date: 'Just Now',
          avatarColor: Color(0xFF7555A5),
          avatarPath: 'assets/images/rene.jpg',
        ),
        NewsfeedCard(
          userName: 'Andrei Jimena',
          postContent: 'OTW sa pobla hahaha',
          numOfLikes: 200,
          date: '40 mins ago',
          avatarColor: Color(0xFF198754),
          avatarPath: 'assets/images/jimvel.jpg',
          hasImage: true,
          imagePath: 'assets/images/post1.jpg', 
        ),
      ],
    );
  }
}
