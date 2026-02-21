import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

class WebRTCChatScreen extends StatefulWidget {
  @override
  State<WebRTCChatScreen> createState() => _WebRTCChatScreenState();
}

class _WebRTCChatScreenState extends State<WebRTCChatScreen> {
  RTCPeerConnection? _peerConnection;
  RTCDataChannel? _dataChannel;

  final TextEditingController _messageController = TextEditingController();
  List<String> messages = [];

  final Map<String, dynamic> configuration = {
    'iceServers': [
      {'urls': 'stun:stun.l.google.com:19302'},
    ]
  };

  Future<void> _createConnection() async {
    _peerConnection = await createPeerConnection(configuration);

    _dataChannel = await _peerConnection!.createDataChannel(
      "chat",
      RTCDataChannelInit(),
    );

    _dataChannel!.onMessage = (RTCDataChannelMessage message) {
      setState(() {
        messages.add("Peer: ${message.text}");
      });
    };

    RTCSessionDescription offer =
    await _peerConnection!.createOffer();
    await _peerConnection!.setLocalDescription(offer);

    print("Send this OFFER to other device:");
    print(offer.sdp);
  }

  Future<void> _joinConnection(String offerSdp) async {
    _peerConnection = await createPeerConnection(configuration);

    _peerConnection!.onDataChannel = (channel) {
      _dataChannel = channel;

      _dataChannel!.onMessage = (RTCDataChannelMessage message) {
        setState(() {
          messages.add("Peer: ${message.text}");
        });
      };
    };

    RTCSessionDescription offer =
    RTCSessionDescription(offerSdp, "offer");

    await _peerConnection!.setRemoteDescription(offer);

    RTCSessionDescription answer =
    await _peerConnection!.createAnswer();

    await _peerConnection!.setLocalDescription(answer);

    print("Send this ANSWER back:");
    print(answer.sdp);
  }

  void _sendMessage() {
    if (_dataChannel != null) {
      _dataChannel!.send(
        RTCDataChannelMessage(_messageController.text),
      );

      setState(() {
        messages.add("Me: ${_messageController.text}");
      });

      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("WebRTC Chat")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(messages[index]),
                );
              },
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _messageController,
                  decoration: InputDecoration(
                    hintText: "Enter message",
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.send),
                onPressed: _sendMessage,
              )
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                child: Text("Create Offer"),
                onPressed: _createConnection,
              ),
              ElevatedButton(
                child: Text("Join (Paste Offer)"),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) {
                      TextEditingController offerController =
                      TextEditingController();
                      return AlertDialog(
                        title: Text("Paste Offer SDP"),
                        content: TextField(
                          controller: offerController,
                          maxLines: 5,
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              _joinConnection(offerController.text);
                              Navigator.pop(context);
                            },
                            child: Text("Join"),
                          )
                        ],
                      );
                    },
                  );
                },
              ),
            ],
          )
        ],
      ),
    );
  }
}
