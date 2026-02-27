import 'package:flutter/material.dart';
import 'models/channel_model.dart';
import 'widgets/channel_header.dart';
import 'widgets/channel_tile.dart';
import 'widgets/save_button.dart';

class SelectChannelsScreen extends StatefulWidget {
  const SelectChannelsScreen({super.key});

  @override
  State<SelectChannelsScreen> createState() => _SelectChannelsScreenState();
}

class _SelectChannelsScreenState extends State<SelectChannelsScreen> {
  late List<ChannelModel> channels;

  @override
  void initState() {
    super.initState();
    channels = _getInitialChannels();
  }

  List<ChannelModel> _getInitialChannels() {
    return [
      ChannelModel(name: 'Tech Channel Pro', subscribers: '1.2M'),
      ChannelModel(name: 'Vlog Life Daily', subscribers: '856K'),
      ChannelModel(name: 'Gaming Galaxy', subscribers: '2.4M'),
      ChannelModel(name: 'Cooking Kitchen', subscribers: '542K'),
      ChannelModel(name: 'Fitness Training Hub', subscribers: '3.1M'),
      ChannelModel(name: 'Music Beats Studio', subscribers: '678K'),
    ];
  }

  int get selectedCount => channels.where((c) => c.isSelected).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              HeaderWidget(selectedCount: selectedCount),

              const SizedBox(height: 16),

              ...channels.map((channel) => ChannelTileWidget(
                channel: channel,
                onTap: () {
                  setState(() {
                    channel.isSelected = !channel.isSelected;
                  });
                },
              )).toList(),

              const SizedBox(height: 22),

              const Divider(
                color: Color(0xFFE5E7EB),
                thickness: 0.7,
                height: 1,
              ),

              const SizedBox(height: 0),

              SaveButtonWidget(
                isEnabled: selectedCount > 0,
                onPressed: () {
                  final selected =
                  channels.where((c) => c.isSelected).toList();
                  String message = 'Saved ${selected.length} channels';
                  if (selected.isNotEmpty) {
                    message += ': ${selected.map((c) => c.name).join(', ')}';
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(message),
                      backgroundColor: const Color(0xFF1a73e8),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}