import 'package:flutter/foundation.dart';

class Channel {
  final String name;

  Channel({required this.name});
}

class ChannelList extends ChangeNotifier {
  final List<Channel> _channels = [];

  List<Channel> get channels => _channels;

  addChannel(Channel channel) {
    _channels.add(channel);

    notifyListeners();
  }
}
