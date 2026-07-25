import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gym_cycle/core/config/router/app_route.dart';
import 'package:gym_cycle/core/config/router/route_manager.dart';
import 'package:gym_cycle/core/config/service_locator/injection.dart';
import 'package:gym_cycle/core/data/database/isar_database_service.dart';
import 'package:gym_cycle/core/notifications/local_notification_service.dart';
import 'package:gym_cycle/modules/gym/features/home/data/repository/home_repository.dart';
import 'package:gym_cycle/modules/gym/features/workout/data/repository/workout_repository.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final TextEditingController _nameController;
  late bool _allowMultipleSessionsToday;
  bool _isResetting = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: sl<HomeRepository>().getUserName() ?? '',
    );
    _allowMultipleSessionsToday = sl<HomeRepository>()
        .getAllowMultipleSessionsToday();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr())),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _SettingsCard(
            title: 'name'.tr(),
            subtitle: 'edit_name_subtitle'.tr(),
            child: Column(
              children: [
                TextField(
                  controller: _nameController,
                  decoration: InputDecoration(labelText: 'your_name'.tr()),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _saveName,
                    icon: const Icon(Icons.save_rounded),
                    label: Text('save_name'.tr()),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _SettingsCard(
            title: 'language'.tr(),
            subtitle: isArabic ? 'arabic_egyptian'.tr() : 'English',
            child: Row(
              children: [
                Expanded(
                  child: FilledButton.tonal(
                    onPressed: () =>
                        context.setLocale(const Locale('ar', 'EG')),
                    child: Text('arabic'.tr()),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => context.setLocale(const Locale('en')),
                    child: const Text('English'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // _SettingsCard(
          //   title: 'notifications'.tr(),
          //   subtitle: 'notifications_subtitle'.tr(),
          //   child: FilledButton.icon(
          //     onPressed: _testNotification,
          //     icon: const Icon(Icons.notifications_active_rounded),
          //     label: Text('test_notification'.tr()),
          //   ),
          // ),
          const SizedBox(height: 12),
          _SettingsCard(
            title: 'test_mode'.tr(),
            subtitle: 'allow_multiple_sessions_today_subtitle'.tr(),
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('allow_multiple_sessions_today'.tr()),
              value: _allowMultipleSessionsToday,
              onChanged: _saveAllowMultipleSessionsToday,
            ),
          ),
          const SizedBox(height: 12),
          _SettingsCard(
            title: 'weight_unit'.tr(),
            subtitle: 'kg_first_version'.tr(),
            child: const SizedBox.shrink(),
          ),
          const SizedBox(height: 12),
          _SettingsCard(
            title: 'reset'.tr(),
            subtitle: 'reset_subtitle'.tr(),
            child: OutlinedButton.icon(
              onPressed: _isResetting ? null : _confirmReset,
              icon: _isResetting
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.delete_outline_rounded),
              label: Text(
                _isResetting ? 'resetting'.tr() : 'delete_all_data'.tr(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveName() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    await sl<HomeRepository>().saveUserName(name);
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('name_saved'.tr())));
  }

  Future<void> _confirmReset() async {
    final shouldReset = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('reset_title'.tr()),
        content: Text('reset_message'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('cancel'.tr()),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            icon: const Icon(Icons.delete_forever_rounded),
            label: Text('delete'.tr()),
          ),
        ],
      ),
    );

    if (shouldReset != true) return;
    setState(() => _isResetting = true);
    try {
      await sl<HomeRepository>().clearAll();
      await sl<IsarDatabaseService>().clearAll();
      await sl<WorkoutRepository>().seedInitialRoutines();
      if (!mounted) return;
      _nameController.clear();
      setState(() {
        _allowMultipleSessionsToday = false;
        _isResetting = false;
      });
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('reset_done'.tr())));
      AppRoutes.home.go();
    } catch (error) {
      if (!mounted) return;
      setState(() => _isResetting = false);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text('reset_failed'.tr(args: ['$error']))),
        );
    }
  }

  Future<void> _testNotification() async {
    final didSend = await sl<LocalNotificationService>().showTestNotification();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            didSend
                ? 'test_notification_sent'.tr()
                : 'notifications_permission_needed'.tr(),
          ),
        ),
      );
  }

  Future<void> _saveAllowMultipleSessionsToday(bool value) async {
    await sl<HomeRepository>().saveAllowMultipleSessionsToday(value);
    if (!mounted) return;
    setState(() => _allowMultipleSessionsToday = value);
  }
}

class _SettingsCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;

  const _SettingsCard({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF15120D),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF3A2F1D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(color: Color(0xFFB5A78E))),
          if (child is! SizedBox) ...[const SizedBox(height: 14), child],
        ],
      ),
    );
  }
}
