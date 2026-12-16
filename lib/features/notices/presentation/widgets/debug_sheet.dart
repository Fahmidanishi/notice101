import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice101/core/providers/core_providers.dart';
import 'package:notice101/features/notices/presentation/notices_controller.dart';

class DebugSheet extends ConsumerWidget {
  const DebugSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final debug = ref.watch(debugSwitchProvider);

    return SafeArea(
      child: StatefulBuilder(
        builder: (context, setState) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SwitchListTile(
              title: Text('debug.fail_load'.tr()),
              value: debug.failNextLoad,
              onChanged: (v) => setState(() => debug.failNextLoad = v),
            ),
            SwitchListTile(
              title: Text('debug.fail_save'.tr()),
              value: debug.failNextSave,
              onChanged: (v) => setState(() => debug.failNextSave = v),
            ),
            ListTile(
              leading: const Icon(Icons.refresh),
              title: Text('debug.reload'.tr()),
              onTap: () {
                Navigator.pop(context);
                ref.invalidate(noticesControllerProvider);
              },
            ),
          ],
        ),
      ),
    );
  }
}
