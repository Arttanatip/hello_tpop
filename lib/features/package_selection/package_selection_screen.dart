import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hello_tpop/features/package_selection/states/package_selection_state.dart';
import 'package:hello_tpop/features/package_selection/widgets/package_select_bottom_bar.dart';
import 'package:hello_tpop/features/package_selection/widgets/package_select_card.dart';
import 'package:hello_tpop/providers/language_provider.dart';
import 'package:hello_tpop/widgets/app_bar_widget.dart';
import 'package:hello_tpop/widgets/skeletons/package_select_skeleton.dart';
import 'package:hello_tpop/widgets/state/empty_state.dart';
import 'package:hello_tpop/widgets/state/error_state.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PackageSelectionScreen extends HookConsumerWidget {
  const PackageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(languageProvider);
    final state = ref.watch(packageSelectionProvider);
    final notify = ref.read(packageSelectionProvider.notifier);

    final isLoadingMore = useState(false);

    final scrollController = useScrollController();

    void loadMore() async {
      if (scrollController.position.extentAfter == 0 && !isLoadingMore.value) {
        isLoadingMore.value = true;
        // await notify.getData(isFetch: true);
        isLoadingMore.value = false;
      }
    }

    useEffect(
      () {
        scrollController.addListener(loadMore);
        return () => scrollController.removeListener(loadMore);
      },
      [scrollController],
    );

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBarWidget(
        title: t.appBarPackageSelection ?? '',
        onBack: () => Navigator.of(context).pop(),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: RefreshIndicator(
          key: ValueKey(state.runtimeType),
          onRefresh: () async {
            ref.invalidate(packageSelectionProvider);
          },
          child: state.when(
            init: () => const PackageSelectSkeleton(),
            loading: () => const PackageSelectSkeleton(),
            error: (err) => ErrorState(message: err),
            data: (state) {
              final packages = state.packages;
              return CustomScrollView(
                controller: scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  if (packages.isEmpty)
                    SliverFillRemaining(
                      // ไม่มีรายการก็สามารถดึงเพื่อรีเฟรชได้
                      child: EmptyState(),
                    )
                  else ...[
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final zone = packages[index];
                          return PackageSelectCard(
                            item: zone,
                            quantity: state.selected[zone.id] ?? 0,
                            onIncrement: (id) => notify.increment(id),
                            onDecrement: (id) => notify.decrement(id),
                          );
                        },
                        childCount: packages.length,
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 120)),
                  ],
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: state.when(
        init: () => const SizedBox(),
        loading: () => const SizedBox(),
        error: (err) => const SizedBox(),
        data: (state) {
          if (state.packages.isEmpty) return SizedBox();
          return PackageSelectBottomBar(
            state: state,
            onTapCheckout: () => notify.onTapCheckOut(),
          );
        },
      ),
    );
  }
}
