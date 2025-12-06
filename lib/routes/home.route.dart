import 'package:flutter/material.dart';
import 'package:laminale/routes/add_channel.route.dart';
import 'package:laminale/routes/base.route.dart';
import 'package:laminale/routes/chat.route.dart';

class HomeRouteWidget extends StatelessWidget {
  const HomeRouteWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseRouteWidget(child: Center(child: Text('OK!')));
  }
}
