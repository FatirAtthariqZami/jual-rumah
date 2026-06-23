import 'package:flutter/material.dart';

import 'api_service.dart';
import 'chat_message.dart';

class ChatBotPage extends StatefulWidget {

  const ChatBotPage({
    super.key,
  });

  @override
  State<ChatBotPage> createState() =>
      _ChatBotPageState();

}

class _ChatBotPageState
    extends State<ChatBotPage> {

  final controller =
      TextEditingController();

  final List<ChatMessage>
  messages = [];

  bool loading = false;

  Future<void> sendMessage()
  async {

    final text =
    controller.text.trim();

    if(text.isEmpty){
      return;
    }

    setState(() {

      messages.add(

        ChatMessage(

          text: text,

          isUser: true,

        ),

      );

      loading = true;

    });

    controller.clear();

    final response =
    await ApiService()
        .sendChat(text);

    setState(() {

      messages.add(

        ChatMessage(

          text: response,

          isUser: false,

        ),

      );

      loading = false;

    });

  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title:
        const Text(
          "Chatbot Rumah",
        ),

      ),

      body: Column(

        children: [

          Expanded(

            child:
            ListView.builder(

              padding:
              const EdgeInsets.all(
                  12),

              itemCount:
              messages.length,

              itemBuilder:
                  (context,index){

                final msg =
                messages[index];

                return Align(

                  alignment:

                  msg.isUser

                      ? Alignment
                      .centerRight

                      : Alignment
                      .centerLeft,

                  child: Container(

                    margin:
                    const EdgeInsets
                        .symmetric(
                      vertical: 4,
                    ),

                    padding:
                    const EdgeInsets
                        .all(12),

                    decoration:
                    BoxDecoration(

                      color:

                      msg.isUser

                          ? Colors.blue

                          : Colors.grey
                          .shade300,

                      borderRadius:
                      BorderRadius
                          .circular(
                          12),

                    ),

                    child: Text(

                      msg.text,

                      style:
                      TextStyle(

                        color:

                        msg.isUser

                            ? Colors.white

                            : Colors.black,

                      ),

                    ),

                  ),

                );

              },

            ),

          ),

          if(loading)

            const Padding(

              padding:
              EdgeInsets.all(8),

              child:
              CircularProgressIndicator(),

            ),

          Padding(

            padding:
            const EdgeInsets.all(
                8),

            child: Row(

              children: [

                Expanded(

                  child:
                  TextField(

                    controller:
                    controller,

                    decoration:
                    const InputDecoration(

                      hintText:
                      "Tanyakan sesuatu...",

                    ),

                  ),

                ),

                IconButton(

                  onPressed:
                  sendMessage,

                  icon:
                  const Icon(
                    Icons.send,
                  ),

                )

              ],

            ),

          )

        ],

      ),

    );

  }

}