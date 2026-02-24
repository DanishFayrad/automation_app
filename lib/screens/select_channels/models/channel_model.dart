class ChannelModel {
  final String name;
  final String subscribers;
  bool isSelected;

  ChannelModel({
    required this.name,
    required this.subscribers,
    this.isSelected = false,
  });
}