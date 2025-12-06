import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flyer_chat_image_message/flyer_chat_image_message.dart';

class UsersChatWidget extends StatefulWidget {  
  const UsersChatWidget({super.key});

  @override
  State<UsersChatWidget> createState() => _UsersChatState();
}

class _UsersChatState extends State<UsersChatWidget> {
  final _chatController = InMemoryChatController();

  @override
  void dispose() {
    _chatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(0,0,0,30),
      child: Chat(
        chatController: _chatController,
        currentUserId: 'user1',
        onMessageSend: (text) async {
          _chatController.insertMessage(
            TextMessage(
              // Better to use UUID or similar for the ID - IDs must be unique
              id: '${Random().nextInt(1000) + 1}',
              authorId: 'user1',
              createdAt: DateTime.now().toUtc(),
              text: text,
            ),
          );
      
          // await widget.chat.writeTextMessage(
          //   ChatTextMessage(fromEmail: widget.chat.currentUser.Email, text: text),
          // );
      
          // final msgs = await widget.chat.readTextMessages();
      
          _chatController.insertMessage(
            Message.image(
              // Better to use UUID or similar for the ID - IDs must be unique
              id: '${Random().nextInt(1000) + 1}',
              authorId: 'user2',
              createdAt: DateTime.now().toUtc(),
              text: 'Hei ho!',
              source:
                  'https://images.all-free-download.com/images/thumbjpg/wilderness_picture_cute_small_squirrel_branch_6932902.jpg',
            ),
          );
        },
        resolveUser: (UserID id) async {
          return User(id: id, name: 'John Doe');
        },
        builders: Builders(
          imageMessageBuilder:
              (
                context,
                message,
                index, {
                required bool isSentByMe,
                MessageGroupStatus? groupStatus,
              }) => FlyerChatImageMessage(message: message, index: index),
        ),
      ),
    );
  }
}