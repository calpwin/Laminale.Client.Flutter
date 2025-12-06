import 'package:flutter/material.dart';
import 'package:laminale/logic/IoC.dart';
import 'package:laminale/logic/channel_list.dart';
import 'package:laminale/routes/base.route.dart';
import 'package:laminale/routes/chat.route.dart';
import 'package:laminale/widget/chat.widget.dart';

class AddChannelRouteWidget extends StatefulWidget {
  const AddChannelRouteWidget({super.key});

  @override
  State<AddChannelRouteWidget> createState() => AddChannelRouteState();
}

class AddChannelRouteState extends State<AddChannelRouteWidget> {
  final TextEditingController myController = TextEditingController();
  final ChannelList _channelList = AppIoC.channelList;

  @override
  Widget build(BuildContext context) {
    return BaseRouteWidget(
      child: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // Add channel IP
            TextField(
              controller: myController,
              decoration: InputDecoration(
                hintText: 'Add your channel IP',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (name) => {
                _channelList.addChannel(Channel(name: name)),
              },
            ),

            // Channels
            ListenableBuilder(
              listenable: _channelList,
              builder: (context, child) {
                return Column(
                  children: [
                    for (var channel in _channelList.channels)
                      Text('Channel: ${channel.name}'),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
