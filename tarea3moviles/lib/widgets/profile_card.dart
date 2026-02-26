import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 210, 237, 245),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 199, 199, 199),
            blurRadius: 8,
            offset: const Offset(0, 6),
          )
        ],
      ),
      child: Row(
        children: const [

          CircleAvatar(
            radius: 28,
            backgroundColor: Color.fromARGB(255, 255, 255, 255),
            child: Icon(Icons.person, color: Color.fromARGB(255, 1, 1, 1)),
          ),

          SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Karen Quemba Cruz",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Ingenieria Multimedia",
                  style: TextStyle(
                    color: Color.fromARGB(255, 132, 131, 131),
                  ),
                ),
              ],
            ),
          ),

          Icon(Icons.more_vert),
        ],
      ),
    );
  }
}