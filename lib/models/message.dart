class Message {
  final String text;
  final String senderName;
  final DateTime timestamp;
  final bool isFromMe;

  Message({required this.text, required this.senderName, required this.timestamp, this.isFromMe = false});
}