import 'package:flutter/material.dart';

class ChatGPTScreen extends StatelessWidget {
  static String id = 'ChatGPTScreen';
  const ChatGPTScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: const BackButton(
          color: Colors.white,
        ),
        title: const Row(
          children: [
            Icon(
              Icons.android,
              color: Colors.blue,
              size: 24,
            ),
            SizedBox(width: 8),
            Text(
              'ChatGPT',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            SizedBox(width: 8),
            CircleAvatar(
              radius: 3,
              backgroundColor: Colors.green,
            ),
            SizedBox(width: 4),
            Text(
              'Online',
              style: TextStyle(fontSize: 12, color: Colors.white),
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(
              Icons.volume_up,
              size: 24,
              color: Colors.white,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(
              Icons.upload,
              size: 24,
              color: Colors.white,
            ),
          ),
        ],
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(physics: const BouncingScrollPhysics(), children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * .58,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(child: _buildSectionHeader(Icons.menu, 'Explain')),
                    _buildOptionButton('Explain Quantum physics'),
                    _buildOptionButton(
                        'What are wormholes explain like i am 5'),
                    const SizedBox(height: 24),
                    Center(
                        child: _buildSectionHeader(Icons.edit, 'Write & edit')),
                    _buildOptionButton('Write a tweet about global warming'),
                    _buildOptionButton('Write a poem about flower and love'),
                    _buildOptionButton('Write a rap song lyrics about'),
                  ],
                ),
              ),
              Center(child: _buildSectionHeader(Icons.translate, 'Translate')),
              _buildOptionButton('How do you say "how are you" in korean?'),
              _buildOptionButton('Write a poem about flower and love'),
            ],
          ),
        ]),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
            left: 18,
            right: 18,
            top: 18,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                cursorColor: Colors.grey,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.only(left: 20),
                  hintText: 'Hello chatGPT, how are you today?',
                  hintStyle: TextStyle(fontSize: 16, color: Colors.grey[400]),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 2),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          iconSize: 20,
                          onPressed: () {},
                          icon: const Icon(
                            Icons.mic,
                          ),
                          color: Colors.white,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {},
                          icon: const Icon(
                            Icons.send,
                            size: 20,
                          ),
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 24,
            color: Colors.grey[600],
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionButton(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(0, 40),
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
        ),
      ),
    );
  }
}
