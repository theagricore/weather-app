import 'package:flutter/material.dart';
import 'package:news_app/core/core.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: preblack,
      title: const Row(
        
        children: [
          Text(
            "Daily",
            style: TextStyle(
              fontSize: 50,
              color: preyellow,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            "Scope",
            style: TextStyle(
              fontSize: 48,
              color: pregrey,
              fontWeight: FontWeight.w400,
            ),
          )
        ],
      ),
    );
  }
}
