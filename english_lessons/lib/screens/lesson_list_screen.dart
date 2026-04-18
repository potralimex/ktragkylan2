// screens/lesson_list_screen.dart
// Màn hình danh sách bài học với search và dark mode toggle

import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../utils/app_theme.dart';
import '../widgets/lesson_card.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/stats_header.dart';
import 'lesson_detail_screen.dart';

class LessonListScreen extends StatefulWidget {
  final ValueNotifier<ThemeMode> themeModeNotifier;

  const LessonListScreen({super.key, required this.themeModeNotifier});

  @override
  State<LessonListScreen> createState() => _LessonListScreenState();
}

class _LessonListScreenState extends State<LessonListScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Lesson> _filteredLessons = mockLessons;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ─── Search logic ─────────────────────────────────────────────────────────
  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query.toLowerCase().trim();
      if (_searchQuery.isEmpty) {
        _filteredLessons = mockLessons;
      } else {
        _filteredLessons = mockLessons.where((lesson) {
          return lesson.title.toLowerCase().contains(_searchQuery) ||
              lesson.description.toLowerCase().contains(_searchQuery) ||
              lesson.category.toLowerCase().contains(_searchQuery) ||
              lesson.level.toLowerCase().contains(_searchQuery);
        }).toList();
      }
    });
  }

  // ─── Navigate to detail ───────────────────────────────────────────────────
  void _navigateToDetail(Lesson lesson) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            LessonDetailScreen(lesson: lesson),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // Slide + fade transition
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;

          final tween = Tween(begin: begin, end: end).chain(
            CurveTween(curve: curve),
          );
          final fadeTween = Tween<double>(begin: 0.0, end: 1.0);

          return SlideTransition(
            position: animation.drive(tween),
            child: FadeTransition(
              opacity: animation.drive(fadeTween),
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ─── Sliver AppBar ───────────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            stretch: true,
            backgroundColor: isDark
                ? const Color(0xFF0F172A)
                : AppTheme.primaryBlue,
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [
                StretchMode.zoomBackground,
                StretchMode.blurBackground,
              ],
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark
                        ? [
                            const Color(0xFF0F172A),
                            const Color(0xFF1E3A5F),
                          ]
                        : [
                            const Color(0xFF1D4ED8),
                            const Color(0xFF2563EB),
                            const Color(0xFF3B82F6),
                          ],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Logo + App name
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text(
                                    '🇬🇧',
                                    style: TextStyle(fontSize: 20),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'EnglishPro',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: -0.3,
                                      ),
                                    ),
                                    Text(
                                      'Learn smarter, not harder',
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.7),
                                        fontSize: 11,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            // Dark mode toggle
                            ValueListenableBuilder<ThemeMode>(
                              valueListenable: widget.themeModeNotifier,
                              builder: (_, themeMode, __) {
                                final isLight =
                                    themeMode == ThemeMode.light;
                                return GestureDetector(
                                  onTap: () {
                                    widget.themeModeNotifier.value = isLight
                                        ? ThemeMode.dark
                                        : ThemeMode.light;
                                  },
                                  child: AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 300),
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.15),
                                      borderRadius:
                                          BorderRadius.circular(12),
                                    ),
                                    child: AnimatedSwitcher(
                                      duration: const Duration(
                                          milliseconds: 250),
                                      child: Icon(
                                        isLight
                                            ? Icons.dark_mode_rounded
                                            : Icons.light_mode_rounded,
                                        color: Colors.white,
                                        size: 20,
                                        key: ValueKey(isLight),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // Greeting text
                        Text(
                          'Today\'s Lessons 📚',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.85),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'What will you learn today?',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              titlePadding: EdgeInsets.zero,
              title: null,
            ),
            // Collapsed app bar title
            title: const Text('EnglishPro'),
          ),

          // ─── Search Bar ──────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: SearchBarWidget(
                controller: _searchController,
                onChanged: _onSearchChanged,
                onClear: () => setState(() {
                  _filteredLessons = mockLessons;
                  _searchQuery = '';
                }),
              ),
            ),
          ),

          // ─── Stats Row ───────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: StatsHeader(
              totalLessons: mockLessons.length,
              filteredCount: _filteredLessons.length,
              isFiltered: _searchQuery.isNotEmpty,
            ),
          ),

          // ─── Lesson List ─────────────────────────────────────────────────
          _filteredLessons.isEmpty
              ? SliverFillRemaining(
                  child: _EmptyState(query: _searchQuery),
                )
              : SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final lesson = _filteredLessons[index];
                      return LessonCard(
                        lesson: lesson,
                        index: index,
                        onTap: () => _navigateToDetail(lesson),
                      );
                    },
                    childCount: _filteredLessons.length,
                  ),
                ),

          // ─── Bottom padding ──────────────────────────────────────────────
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }
}

// ─── Empty State Widget ────────────────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  final String query;

  const _EmptyState({required this.query});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF1E293B)
                    : const Color(0xFFF1F5F9),
                shape: BoxShape.circle,
              ),
              child: const Text('🔍', style: TextStyle(fontSize: 48)),
            ),
            const SizedBox(height: 20),
            Text(
              'No lessons found',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'No results for "$query".\nTry different keywords.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isDark ? Colors.grey[400] : Colors.grey[500],
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
