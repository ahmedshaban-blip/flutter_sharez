import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/router/router.gr.dart';
import 'package:flutter_sharez/core/router/router_pod.dart';
import 'package:flutter_sharez/features/update_app_version/controller/update_cubit.dart';
import 'package:flutter_sharez/features/update_app_version/view/widgets/animated_sync.dart';
import 'package:flutter_sharez/shared/riverpod_ext/asynvalue_easy_when.dart';

class UpdateAppVersionIcon extends ConsumerWidget {
  const UpdateAppVersionIcon({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cubit = context.watch<UpdateCubit>();
    final updateCheckAsync = cubit.state;
    return updateCheckAsync.easyWhen(
        data: (updatemodel) {
          return IconButton(
            onPressed: () async {
              final data = await cubit.check();
              if (!context.mounted) return;
              ref
                  .read(autorouterProvider)
                  .navigate(ChangelogRoute(updateModel: data));
            },
            icon: Icon(
              Icons.sync,
              color: updatemodel != null ? Colors.green : null,
            ),
          );
        },
        errorWidget: (error, stackTrace) => IconButton(
            onPressed: () async {
              final data = await cubit.check();
              if (!context.mounted) return;
              ref
                  .read(autorouterProvider)
                  .navigate(ChangelogRoute(updateModel: data));
            },
            icon: const Icon(
              Icons.sync,
              color: Colors.red,
            )),
        loadingWidget: () => const SpinningIconButton(
              iconData: Icons.sync,
            ),
        skipLoadingOnRefresh: false,
        skipLoadingOnReload: false);
  }
}
