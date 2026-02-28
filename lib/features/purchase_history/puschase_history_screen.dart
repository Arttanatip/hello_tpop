import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hello_tpop/features/purchase_history/states/purchase_history_state.dart';
import 'package:hello_tpop/features/purchase_history/widgets/purchase_history_card.dart';
import 'package:hello_tpop/features/purchase_history/widgets/purchase_history_tab.dart';
import 'package:hello_tpop/providers/language_provider.dart';
import 'package:hello_tpop/widgets/app_bar_widget.dart';
import 'package:hello_tpop/widgets/skeletons/purchase_history_skeleton.dart';
import 'package:hello_tpop/widgets/skeletons/tab_skeleton.dart';
import 'package:hello_tpop/widgets/state/empty_state.dart';
import 'package:hello_tpop/widgets/state/error_state.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PurchaseHistoryScreen extends HookConsumerWidget {
  const PurchaseHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(languageProvider);
    final state = ref.watch(purchaseHistoryProvider);
    final notifier = ref.read(purchaseHistoryProvider.notifier);

    final tabs = [t.tabActive, t.tabExpired];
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
      appBar: AppBarWidget(title: t.appBarPurchaseHistory),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: state.when(
          init: () => _buildLoading(),
          loading: () => _buildLoading(),
          error: (reason) => ErrorState(message: reason),
          data: (s) {
            return RefreshIndicator(
              // refresh แค่ tab ที่ active อยู่ครับ
              onRefresh: () async => notifier.loadData(isRefresh: true),
              child: Column(
                children: [
                  PurchaseHistoryTab(
                    tabs: tabs,
                    selectedTab: s.selectedTab,
                    onTabSelected: (index) => notifier.setTab(index),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: CustomScrollView(
                      controller: scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        if (s.isLoadingTab)
                          const SliverFillRemaining(
                            child: PurchaseHistorySkeleton(),
                          )
                        else if (s.record.isEmpty)
                          SliverFillRemaining(child: EmptyState())
                        else ...[
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                            sliver: SliverList(
                              delegate: SliverChildBuilderDelegate(
                                (context, i) => PurchaseHistoryCard(
                                  data: s.record[i],
                                ),
                                childCount: s.record.length,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Column(
      key: const ValueKey('loading'),
      children: [
        const TabSkeleton(),
        const SizedBox(height: 12),
        Expanded(child: PurchaseHistorySkeleton()),
      ],
    );
  }
}
