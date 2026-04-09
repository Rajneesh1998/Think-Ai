import 'package:flutter/material.dart';
import 'package:think_ai/model/chat_message_model.dart';
import 'package:think_ai/services/chat_api_service.dart';
import 'package:think_ai/widgets/color_utils.dart';
import 'package:think_ai/widgets/image_utils.dart';
import 'package:think_ai/widgets/message_bubble.dart';
import 'package:think_ai/widgets/text_widgets.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController search = TextEditingController();
  final ScrollController scrollController = ScrollController();

  List<ChatMessageModel> messages = [];
  bool isLoading = false;

  final ChatApiService apiService = ChatApiService(
    apiKey: "AIzaSyAIflt-zGDHOHAuF2xXToyg7G-7Jm_sk8I",
  );

  @override
  void dispose() {
    search.dispose();
    scrollController.dispose();
    super.dispose();
  }

  Future<void> sendMessage() async {
    String userMessage = search.text.trim();

    if (userMessage.isEmpty || isLoading) return;

    setState(() {
      messages.add(
        ChatMessageModel(
          role: "user",
          content: userMessage,
        ),
      );
      isLoading = true;
    });

    search.clear();
    scrollToBottom();

    try {
      final response = await apiService.sendMessage(
        message: userMessage,
        history: messages.map((e) => e.toJson()).toList(),
      );

      setState(() {
        messages.add(
          ChatMessageModel(
            role: "assistant",
            content: response.reply,
          ),
        );
        isLoading = false;
      });

      scrollToBottom();
    } catch (e) {
      setState(() {
        messages.add(
          ChatMessageModel(
            role: "assistant",
            content: "Something went wrong. Please try again.",
          ),
        );
        isLoading = false;
      });

      scrollToBottom();
    }
  }

  void scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 200), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget buildMessageBubble(ChatMessageModel chat) {
    bool isUser = chat.role == "user";

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isUser ? ColorUtils.button : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(16),
        ),
        child: SelectableText(
          chat.content,
          style: TextStyle(
            fontSize: 15,
            color: isUser ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Text(
          "Thinking...",
          style: TextStyle(fontSize: 15),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
                image: DecorationImage(
                  image: AssetImage(ImageUtils.aiImage),
                  fit: BoxFit.cover,
                ),
              ),
              child: null,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image(
                    image: AssetImage(ImageUtils.aiLogo),
                    height: 50,
                    width: 50,
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.sticky_note_2_outlined),
              title: const Text("New chat"),
              onTap: () {
                setState(() {
                  messages.clear();
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.search_outlined),
              title: const Text("Search Chats"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.image),
              title: const Text("Images"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.touch_app_sharp),
              title: const Text("Apps"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.biotech),
              title: const Text("Deep Research"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.code_outlined),
              title: const Text("Codex"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.phonelink_rounded),
              title: const Text("Project"),
              onTap: () {},
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const TextWidgets(
                    text: "Your chats",
                    textColor: Colors.grey,
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Image(
                      image: AssetImage(ImageUtils.back),
                      height: 50,
                      width: 50,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        leadingWidth: 140,
        title: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorUtils.plus,
          ),
          onPressed: () {},
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.flare_outlined, size: 25, color: ColorUtils.blue),
              const SizedBox(width: 5),
              TextWidgets(
                text: "Get Plus",
                fontSize: 15,
                fontWeight: FontWeight.w700,
                textColor: ColorUtils.blue,
              ),
            ],
          ),
        ),
        leading: Builder(
          builder: (context) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(width: 10),
                IconButton(
                  icon: const Icon(Icons.notes_rounded, size: 25),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                ),
                TextWidgets(
                  text: "Think AI",
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ],
            );
          },
        ),
        actions: const [
          Icon(Icons.person_search_sharp, size: 25),
          SizedBox(width: 20),
          Icon(Icons.all_inbox_sharp, size: 25),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: messages.isEmpty
                ? Center(
              child: TextWidgets(
                text: "What can I help with?",
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            )
                : ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 20,
              ),
              itemCount: messages.length + (isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (isLoading && index == messages.length) {
                  return buildTypingIndicator();
                }
                return MessageBubble(message: messages[index]);              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: TextField(
              controller: search,
              minLines: 1,
              maxLines: 5,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => sendMessage(),
              decoration: InputDecoration(
                isDense: true,
                prefixIcon: Icon(
                  Icons.add,
                  size: 25,
                  color: ColorUtils.black,
                ),
                hintText: "Ask anything",
                hintStyle: TextStyle(color: ColorUtils.grey),
                suffixIcon: SizedBox(
                  width: 80,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.mic_outlined, size: 25),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: sendMessage,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isLoading
                                ? Colors.grey
                                : ColorUtils.button,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              Icons.arrow_upward,
                              size: 20,
                              color: ColorUtils.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: ColorUtils.button),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}