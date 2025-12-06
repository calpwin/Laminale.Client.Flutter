import 'package:flutter/material.dart';
import 'package:laminale/routes/base.route.dart';
import 'package:laminale/routes/home.route.dart';
import 'package:laminale/widget/chat.widget.dart';

class ChatRouteWidget extends StatelessWidget {
  const ChatRouteWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseRouteWidget(child: UsersChatWidget());
  }
}
