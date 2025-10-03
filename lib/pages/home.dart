import 'package:flutter/material.dart';
import 'package:todo_app/components/my_drawer.dart';
import 'package:todo_app/components/user_tile.dart';
import 'package:todo_app/pages/chat_page.dart';
import 'package:todo_app/services/auth/auth_service.dart';
import 'package:todo_app/services/chat/chat_service.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final ChatService _chatService = ChatService();
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(title: Text("Home") , backgroundColor: Theme.of(context).colorScheme.background,),
      drawer: MyDrawer(),
      body: Container(padding: EdgeInsets.all(20),
        child: _buildUserList()),
    );
  }

  Widget _buildUserList() {
    return StreamBuilder(
      stream: _chatService.getUsersStream(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text("Error");
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text("Loading ...");
        }

        return ListView(
          children: snapshot.data!
              .map<Widget>((userData) => _buildUserListItem(userData, context))
              .toList(),
        );
      },
    );
  }

  Widget _buildUserListItem(
    Map<String, dynamic> userData,
    BuildContext context,
  ) {
    if (userData['email'] != _authService.getCurrentUser()!.email) {
      return UserTile(
        text: userData['email'],
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatPage(email: userData['email'], receiverID: userData['uid'],),
            ),
          );
        },
      );
    } else {
      return Container();
    }
  }
}
