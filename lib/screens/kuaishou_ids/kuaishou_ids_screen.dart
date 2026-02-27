import 'package:flutter/material.dart';
import 'models/kuaishou_id.dart';
import 'utils/constants.dart';
import 'widgets/custom_app_bar.dart';
import 'widgets/add_id_section.dart';
import 'widgets/stats_cards.dart';
import 'widgets/id_tile.dart';
import 'widgets/sync_button.dart';

class KuaishouIdsScreen extends StatefulWidget {
  const KuaishouIdsScreen({super.key});

  @override
  State<KuaishouIdsScreen> createState() => _KuaishouIdsScreenState();
}

class _KuaishouIdsScreenState extends State<KuaishouIdsScreen> {
  late List<KuaishouId> managedIds;
  final TextEditingController _idController = TextEditingController();

  @override
  void initState() {
    super.initState();
    managedIds = _getInitialIds();
  }

  List<KuaishouId> _getInitialIds() {
    return [
      KuaishouId(
        id: 'kuaishou_user_01',
        status: AppStrings.active,
        time: '2 min ago',
        statusColor: AppColors.active,
        statusIcon: Icons.check,
      ),
      KuaishouId(
        id: 'video_creator_22',
        status: AppStrings.checking,
        time: 'Just now',
        statusColor: AppColors.checking,
        statusIcon: Icons.more_horiz,
      ),
      KuaishouId(
        id: 'content_master',
        status: AppStrings.active,
        time: '5 min ago',
        statusColor: AppColors.active,
        statusIcon: Icons.check,
      ),
      KuaishouId(
        id: 'invalid_user',
        status: AppStrings.error,
        time: '10 min ago',
        statusColor: AppColors.error,
        statusIcon: Icons.close,
        errorMsg: 'ID not found or invalid',
      ),
      KuaishouId(
        id: 'trending_star_99',
        status: AppStrings.active,
        time: '15 min ago',
        statusColor: AppColors.active,
        statusIcon: Icons.check,
      ),
    ];
  }

  void _showSnackBar(String message, {Color? color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color ?? AppColors.accentBlue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _addKuaishouId() {
    if (_idController.text.isNotEmpty) {
      _showSnackBar('Added: ${_idController.text}');
      _idController.clear();
      FocusScope.of(context).unfocus();
    } else {
      _showSnackBar('Please enter an ID', color: Colors.red.shade800);
    }
  }

  void _syncAllIds() {
    _showSnackBar('Syncing all IDs...', color: Colors.green.shade800);
  }

  void _clearAll() {
    _showSnackBar('Clear all clicked', color: AppColors.accentBlue);
  }

  void _deleteId(String id) {
    _showSnackBar('Delete $id', color: Colors.red.shade800);
  }

  int get activeCount => managedIds.where((id) => id.isActive).length;
  int get checkingCount => managedIds.where((id) => id.isChecking).length;
  int get errorCount => managedIds.where((id) => id.isError).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: CustomAppBar(
                  onBackPressed: () => _showSnackBar('Back button pressed'),
                  onMenuPressed: () => _showSnackBar('Menu clicked'),
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: AddIdSection(
                  controller: _idController,
                  onAddPressed: _addKuaishouId,
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: StatsCards(
                  activeCount: activeCount,
                  checkingCount: checkingCount,
                  errorCount: errorCount,
                ),
              ),
              const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildManagedIdsHeader(),
              ),
              const SizedBox(height: 12),
              ...managedIds.asMap().entries.map(
                    (entry) => IdTile(
                  idData: entry.value,
                  onDelete: () => _deleteId(entry.value.id),
                  isLastItem: entry.key == managedIds.length - 1,
                ),
              ),
              const SizedBox(height: 16),
              SyncButton(onPressed: _syncAllIds),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildManagedIdsHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: AppStrings.managedIds,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              TextSpan(
                text: ' (${managedIds.length})',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFA3A3A3),
                ),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: _clearAll,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text(
            AppStrings.clearAll,
            style: TextStyle(
              color: AppColors.accentBlue,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _idController.dispose();
    super.dispose();
  }
}