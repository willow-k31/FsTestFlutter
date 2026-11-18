import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

import 'menus/report_entries.dart';
import 'screen_entry.dart';

/// 화면 뷰 리스트 — Figma 「🟢 리포트」(27921:49273)
const screenMenus = <ScreenMenu>[
  ScreenMenu(
    key: 'report',
    title: '리포트',
    figmaSectionId: '27921:49273',
    entries: reportEntries,
  ),
];

ScreenEntry? findEntry(String route) {
  for (final m in screenMenus) {
    for (final e in m.entries) {
      if (e.route == route) return e;
    }
  }
  return null;
}

/// #/screens — 메뉴별 탭으로 나눈 화면 뷰 리스트
class ScreenListPage extends StatelessWidget {
  const ScreenListPage({super.key, this.initialMenu});

  final String? initialMenu;

  @override
  Widget build(BuildContext context) {
    final initial = screenMenus.indexWhere((m) => m.key == initialMenu);
    return DefaultTabController(
      length: screenMenus.length,
      initialIndex: initial < 0 ? 0 : initial,
      child: Scaffold(
        backgroundColor: AppColors.backgroundPrimary,
        appBar: AppBar(
          backgroundColor: AppColors.surfacePrimary,
          surfaceTintColor: AppColors.surfacePrimary,
          title: Text(
            '🟢 리포트 화면 뷰 리스트',
            style: AppTypography.boldH2.copyWith(
              color: AppColors.contentsPrimary,
            ),
          ),
          automaticallyImplyLeading: false,
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelStyle: AppTypography.boldH6,
            unselectedLabelStyle: AppTypography.regularH8,
            labelColor: AppColors.contentsPrimary,
            unselectedLabelColor: AppColors.contentsSecondary,
            indicatorColor: AppColors.contentsPrimary,
            tabs: [
              for (final m in screenMenus)
                Tab(text: '${m.title} ${m.entries.length}'),
            ],
          ),
        ),
        body: TabBarView(
          children: [for (final m in screenMenus) _MenuList(menu: m)],
        ),
      ),
    );
  }
}

class _MenuList extends StatelessWidget {
  const _MenuList({required this.menu});

  final ScreenMenu menu;

  @override
  Widget build(BuildContext context) {
    if (menu.entries.isEmpty) {
      return Center(
        child: Text(
          '아직 퍼블한 화면이 없습니다',
          style: AppTypography.regularH8.copyWith(
            color: AppColors.contentsTertiary,
          ),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.paddingGlobal),
      itemCount: menu.entries.length,
      separatorBuilder: (_, _) =>
          const SizedBox(height: AppSpacing.gapContents2xl),
      itemBuilder: (context, i) => _EntryTile(entry: menu.entries[i]),
    );
  }
}

class _EntryTile extends StatelessWidget {
  const _EntryTile({required this.entry});

  final ScreenEntry entry;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surfacePrimary,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: AppColors.borderPrimary,
          width: AppStroke.default_,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.paddingCardMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              entry.name.startsWith(entry.no)
                  ? entry.name
                  : '${entry.no}_${entry.name}',
              style: AppTypography.boldH6.copyWith(
                color: AppColors.contentsPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.gapContentsSm),
            Text(
              '${entry.view} · #${entry.route}',
              style: AppTypography.regularH11.copyWith(
                color: AppColors.contentsSecondary,
              ),
            ),
            if (entry.note != null) ...[
              const SizedBox(height: AppSpacing.gapContentsSm),
              Text(
                entry.note!,
                style: AppTypography.regularH11.copyWith(
                  color: AppColors.contentsError,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.gapContentsLg),
            Wrap(
              spacing: AppSpacing.gapContentsLg,
              runSpacing: AppSpacing.gapContentsLg,
              children: [
                for (final s in entry.states)
                  ActionChip(
                    label: Text(
                      entry.figmaNodeIds[s] == null
                          ? s
                          : '$s · ${entry.figmaNodeIds[s]}',
                      style: AppTypography.mediumC1.copyWith(
                        color: AppColors.contentsPrimary,
                      ),
                    ),
                    onPressed: () => Navigator.of(
                      context,
                    ).pushNamed('${entry.route}?state=$s'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
