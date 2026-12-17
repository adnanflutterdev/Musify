import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/core/widgets/async_when.dart';
import 'package:musify/feature/account/presentation/provider/user_data_provider.dart';

class MadeForYouWidget extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyRef = ref.watch(recentlyPlayedHistoryProvider);
    return AsyncWhen(
      value: historyRef,
      onData: (data) {
        print(data);
        print(data.length);
        return Container();
      },
    );
  }
}
