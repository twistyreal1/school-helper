import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/mock_database.dart';
import '../models/topic_model.dart';
import '../services/user_prefs_service.dart';
import '../widgets/page_transitions.dart';
import '../widgets/math_formula_widget.dart';
import '../widgets/geometry_diagram_widget.dart';
import '../widgets/task_illustration_widget.dart';
import '../widgets/problem_dano_widget.dart';
import '../widgets/trace_table_widget.dart';

class TopicDetailScreen extends StatefulWidget {
  final Topic topic;

  const TopicDetailScreen({super.key, required this.topic});

  @override
  State<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  late Topic _currentTopic;
  final ScrollController _scrollController = ScrollController();
  int _transitionDirection = 1;

  // Выбранная вкладка: 'all', 'summary', 'formulas', 'rules', 'definitions', 'lifehacks', 'examples'
  String _selectedSection = 'all';
  bool _cheatSheetOnlyMode = false;
  bool _isSearchVisible = false;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  bool get _isChemistry => _currentTopic.subjectId == 'chemistry';
  // Информатика и гуманитарные предметы не должны превращать V2, B2, function_name в химические/подстрочные индексы
  bool get _preservePlainIdentifiers => const {
        'informatics',
        'english',
        'russian',
        'literature',
        'history',
      }.contains(_currentTopic.subjectId);
  bool get _allowSlashFractions =>
      _currentTopic.subjectId != 'english' &&
      _currentTopic.subjectId != 'russian' &&
      _currentTopic.subjectId != 'literature';

  @override
  void initState() {
    super.initState();
    _currentTopic = widget.topic;
  }

  @override
  void didUpdateWidget(covariant TopicDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.topic.id != widget.topic.id) {
      _currentTopic = widget.topic;
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<Topic> _getTopicSiblings() {
    return MockDatabase.getTopicsForGradeAndSubject(
      _currentTopic.grade,
      _currentTopic.subjectId,
    );
  }

  void _switchTopic(int delta) {
    final siblings = _getTopicSiblings();
    if (siblings.length <= 1) return;
    final currentIndex = siblings.indexWhere((t) => t.id == _currentTopic.id);
    final baseIndex = currentIndex >= 0 ? currentIndex : 0;
    final nextIndex = (baseIndex + delta + siblings.length) % siblings.length;
    final nextTopic = siblings[nextIndex];
    if (nextTopic.id == _currentTopic.id) return;

    setState(() {
      _transitionDirection = delta >= 0 ? 1 : -1;
      _currentTopic = nextTopic;
      _selectedSection = 'all';
      _searchController.clear();
      _searchQuery = '';
    });

    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _copyToClipboard(String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text('$label скопировано!'),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  bool _matchesSearch(String text) {
    if (_searchQuery.trim().isEmpty) return true;
    return text.toLowerCase().contains(_searchQuery.trim().toLowerCase());
  }

  static const _geometryFigureKeys = <String>{
    'parallelogram',
    'trapezoid',
    'rectangle',
    'rhombus',
    'square',
    'right_triangle',
    'similar_triangles',
    'triangle_midline',
    'trig_triangle',
    'circle_tangent',
    'circle_angles',
    'inscribed_quad',
    'circumscribed_quad',
    'adjacent_vertical_angles',
    'isosceles_triangle',
    'parallel_lines_angles',
    'triangle_congruence',
    'vector_addition',
    'unit_semicircle',
    'circle_equation',
    'circle_sector',
    'regular_polygon',
  };

  String? _resolveFigureType(Topic topic) {
    if (topic.figureType != null) return topic.figureType;

    final text = '${topic.title} ${topic.tags.join(' ')}'.toLowerCase();
    if (topic.subjectId == 'geometry') {
      if (text.contains('смежн') || text.contains('вертикальн')) return 'adjacent_vertical_angles';
      if (text.contains('равнобедрен')) return 'isosceles_triangle';
      if (text.contains('параллельн') || text.contains('секущ')) return 'parallel_lines_angles';
      if (text.contains('признак') && text.contains('равенств')) return 'triangle_congruence';
      if (text.contains('вектор')) return 'vector_addition';
      if (text.contains('единичн') || (text.contains('синус') && topic.grade == 9)) return 'unit_semicircle';
      if (text.contains('уравнение окружности')) return 'circle_equation';
      if (text.contains('сектор') || text.contains('длины дуги') || text.contains('площадь круга')) return 'circle_sector';
      if (text.contains('правильн') && text.contains('многоугольник')) return 'regular_polygon';
      if (text.contains('параллелограмм')) return 'parallelogram';
      if (text.contains('трапеци')) return 'trapezoid';
      if (text.contains('прямоугольник')) return 'rectangle';
      if (text.contains('ромб')) return 'rhombus';
      if (text.contains('квадрат')) return 'square';
      if (text.contains('пифагор') || text.contains('прямоугольн')) return 'right_triangle';
      if (text.contains('средняя линия')) return 'triangle_midline';
      if (text.contains('подобн') || text.contains('подоби')) return 'similar_triangles';
      if (text.contains('синус') || text.contains('косинус') || text.contains('тангенс')) return 'trig_triangle';
      if (text.contains('касательн')) return 'circle_tangent';
      if (text.contains('вписанн') && text.contains('угол')) return 'circle_angles';
      if (text.contains('вписанн') || text.contains('описанн')) return 'inscribed_quad';
      return null;
    }

    if (topic.subjectId == 'informatics') {
      if (text.contains('единиц') && text.contains('информац')) return 'inf_task_units_ladder';
      if (text.contains('растр') || text.contains('компьютерная графика')) return 'inf_task_raster_vs_vector';
      if (text.contains('мультимедиа') || text.contains('звук')) return 'inf_task_sound_sampling';
      if (text.contains('двоичн')) return 'inf_task_dec_to_bin';
      if (text.contains('представление чисел')) return 'inf_task_byte_code';
      if (text.contains('таблицы истинности')) return 'inf_task_truth_table';
      if (text.contains('логические элементы') || text.contains('вентил')) return 'inf_task_logic_gates';
      if (text.contains('ветвящ')) return 'inf_task_branch_flow';
      if (text.contains('циклич')) return 'inf_task_loop_flow';
      if (text.contains('графические модели') || text.contains('граф')) return 'inf_task_graph_path';
      if (text.contains('электронные таблицы') || text.contains('вычислений в электронных')) return 'inf_task_excel_refs';
      if (text.contains('информационные ресурсы') || text.contains('поисков')) return 'inf_task_euler_sets';
      if (text.contains('огэ')) return 'inf_task_fano_tree';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final prefs = UserPrefsService();
    final topic = _currentTopic;
    final siblings = _getTopicSiblings();
    final currentTopicIndex = siblings.indexWhere((t) => t.id == topic.id);
    final subject = MockDatabase.subjects.firstWhere(
      (s) => s.id == topic.subjectId,
      orElse: () => MockDatabase.subjects.first,
    );
    final isFav = prefs.isFavorite(topic.id);
    final isRussian = topic.subjectId == 'russian';
    final isLiterature = topic.subjectId == 'literature';
    final figureType = _resolveFigureType(topic);

    final hasFormulas = topic.formulas.isNotEmpty;
    final hasRules = topic.rules.isNotEmpty;
    final hasDefs = topic.definitions.isNotEmpty;
    final hasLifehacks = topic.lifehacks.isNotEmpty;
    final hasExamples = topic.allExamples.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(subject.name),
        actions: [
          // Поиск внутри темы
          IconButton(
            tooltip: _isSearchVisible ? 'Закрыть поиск' : 'Искать в теме',
            icon: Icon(
              _isSearchVisible ? Icons.search_off_rounded : Icons.search_rounded,
              color: _isSearchVisible ? theme.colorScheme.primary : null,
            ),
            onPressed: () {
              setState(() {
                _isSearchVisible = !_isSearchVisible;
                if (!_isSearchVisible) {
                  _searchController.clear();
                  _searchQuery = '';
                }
              });
            },
          ),
          // Кнопка режима быстрой шпоры
          IconButton(
            tooltip: _cheatSheetOnlyMode ? 'Полный конспект' : 'Режим шпаргалки',
            icon: Icon(
              _cheatSheetOnlyMode ? Icons.view_headline_rounded : Icons.flash_on_rounded,
              color: _cheatSheetOnlyMode ? Colors.amber : null,
            ),
            onPressed: () {
              setState(() {
                _cheatSheetOnlyMode = !_cheatSheetOnlyMode;
                if (_cheatSheetOnlyMode) {
                  _selectedSection = 'all';
                }
              });
            },
          ),
          // Кнопка избранного
          IconButton(
            tooltip: isFav ? 'Убрать из избранного' : 'Добавить в избранное',
            icon: Icon(
              isFav ? Icons.star_rounded : Icons.star_border_rounded,
              color: isFav ? Colors.amber : null,
            ),
            onPressed: () {
              setState(() {
                prefs.toggleFavorite(topic.id);
              });
            },
          ),
        ],
      ),
      body: SwipeBackWrapper(
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 320),
                reverseDuration: const Duration(milliseconds: 240),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                layoutBuilder: (currentChild, previousChildren) {
                  return Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      ...previousChildren,
                      ?currentChild,
                    ],
                  );
                },
                transitionBuilder: (child, animation) {
                  final isIncoming = child.key == ValueKey(_currentTopic.id);
                  final dir = _transitionDirection.toDouble();
                  final beginOffset = isIncoming
                      ? Offset(dir * 0.14, 0.0)
                      : Offset(-dir * 0.14, 0.0);
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: beginOffset,
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: Column(
                  key: ValueKey(topic.id),
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 1. Шапка темы со стрелками переключения параграфов
                    _buildHeader(theme, subject, siblings, currentTopicIndex),
                    const SizedBox(height: 14),

                  // 2. Строка поиска внутри темы (если открыта)
                  if (_isSearchVisible) ...[
                    _buildInlineSearchBar(theme),
                    const SizedBox(height: 12),
                  ],

                  // 3. Баннер режима шпоры (если включен)
                  if (_cheatSheetOnlyMode) ...[
                    _buildCheatSheetBanner(),
                    const SizedBox(height: 12),
                  ],

                  // 4. Интерактивная панель разделов (Табы/Фильтры)
                  _buildSectionTabs(
                    theme: theme,
                    subject: subject,
                    isRussian: isRussian,
                    isLiterature: isLiterature,
                    hasFormulas: hasFormulas,
                    hasRules: hasRules,
                    hasDefs: hasDefs,
                    hasLifehacks: hasLifehacks,
                    hasExamples: hasExamples,
                  ),
                  const SizedBox(height: 16),

                  // 5. РАЗДЕЛ: КРАТКАЯ СУТЬ
                  if ((_selectedSection == 'all' || _selectedSection == 'summary') &&
                      !_cheatSheetOnlyMode &&
                      _matchesSearch(topic.shortSummary)) ...[
                    _buildSectionDivider(
                      theme: theme,
                      title: isLiterature ? 'О произведении' : 'Краткая суть темы',
                      icon: isLiterature ? Icons.menu_book_rounded : Icons.lightbulb_outline_rounded,
                      color: const Color(0xFF3B82F6),
                    ),
                    const SizedBox(height: 10),
                    _buildSummaryCard(theme, topic.shortSummary, subject),
                    const SizedBox(height: 20),
                  ],

                  // 5.5. ВЕКТОРНЫЙ ЧЕРТЕЖ ИЛИ СХЕМА К ТЕМЕ
                  if (figureType != null &&
                      (_selectedSection == 'all' || _selectedSection == 'formulas' || _selectedSection == 'rules')) ...[
                    if (_geometryFigureKeys.contains(figureType))
                      RepaintBoundary(child: GeometryDiagramWidget(figureType: figureType))
                    else
                      RepaintBoundary(
                        child: TaskIllustrationWidget(
                          diagramType: figureType,
                          accentColor: subject.primaryColor,
                        ),
                      ),
                    const SizedBox(height: 14),
                  ],

                  // 6. РАЗДЕЛ: СХЕМЫ / ФОРМУЛЫ
                  if (hasFormulas &&
                      (_selectedSection == 'all' || _selectedSection == 'formulas')) ...[
                    _buildSectionDivider(
                      theme: theme,
                      title: isRussian ? 'Синтаксические схемы и модели' : 'Формулы и законы',
                      icon: isRussian ? Icons.account_tree_rounded : Icons.functions_rounded,
                      color: const Color(0xFF0D9488),
                      count: topic.formulas.length,
                    ),
                    const SizedBox(height: 10),
                    ...topic.formulas.where((f) {
                      if (_searchQuery.isEmpty) return true;
                      return _matchesSearch(f.title) ||
                          _matchesSearch(f.formula) ||
                          (f.description != null && _matchesSearch(f.description!));
                    }).map((f) => _buildFormulaCard(theme, f, subject, isRussian)),
                    const SizedBox(height: 20),
                  ],

                  // 7. РАЗДЕЛ: ПРАВИЛА И НОРМЫ
                  if (hasRules &&
                      (_selectedSection == 'all' || _selectedSection == 'rules')) ...[
                    _buildSectionDivider(
                      theme: theme,
                      title: isLiterature
                          ? 'Краткое содержание и сюжет по главам'
                          : (isRussian ? 'Правила и нормы пунктуации' : 'Главные правила и свойства'),
                      icon: isLiterature ? Icons.history_edu_rounded : Icons.check_circle_outline_rounded,
                      color: const Color(0xFF8B5CF6),
                      count: topic.rules.length,
                    ),
                    const SizedBox(height: 10),
                    ...topic.rules.where((r) => _matchesSearch(r)).map((r) =>
                        _buildRuleCard(theme, r, subject)),
                    const SizedBox(height: 20),
                  ],

                  // 8. РАЗДЕЛ: ТЕРМИНЫ И ОПРЕДЕЛЕНИЯ (скрыты в режиме шпоры)
                  if (hasDefs &&
                      !_cheatSheetOnlyMode &&
                      (_selectedSection == 'all' || _selectedSection == 'definitions')) ...[
                    _buildSectionDivider(
                      theme: theme,
                      title: isLiterature ? 'Герои и действующие лица' : 'Определения и ключевые понятия',
                      icon: isLiterature ? Icons.people_alt_rounded : Icons.menu_book_rounded,
                      color: const Color(0xFF10B981),
                      count: topic.definitions.length,
                    ),
                    const SizedBox(height: 10),
                    ...topic.definitions.where((d) {
                      if (_searchQuery.isEmpty) return true;
                      return _matchesSearch(d.term) ||
                          _matchesSearch(d.definition) ||
                          (d.note != null && _matchesSearch(d.note!));
                    }).map((d) => _buildDefinitionCard(theme, d, subject)),
                    const SizedBox(height: 20),
                  ],

                  // 9. РАЗДЕЛ: ЛАЙФХАКИ И ЛОВУШКИ (скрыты в режиме шпоры)
                  if (hasLifehacks &&
                      !_cheatSheetOnlyMode &&
                      (_selectedSection == 'all' || _selectedSection == 'lifehacks')) ...[
                    _buildSectionDivider(
                      theme: theme,
                      title: isLiterature ? 'Тема, главная мысль и анализ' : 'Ловушки ОГЭ и лайфхаки',
                      icon: isLiterature ? Icons.psychology_rounded : Icons.warning_amber_rounded,
                      color: const Color(0xFFF59E0B),
                      count: topic.lifehacks.length,
                    ),
                    const SizedBox(height: 10),
                    ...topic.lifehacks
                        .where((lh) => _matchesSearch(lh))
                        .map((lh) => _buildLifehackCard(theme, lh)),
                    const SizedBox(height: 20),
                  ],

                  // 10. РАЗДЕЛ: ПРАКТИЧЕСКИЕ ПРИМЕРЫ И РАЗБОРЫ (скрыты в режиме шпоры)
                  if (hasExamples &&
                      !_cheatSheetOnlyMode &&
                      (_selectedSection == 'all' || _selectedSection == 'examples')) ...[
                    _buildSectionDivider(
                      theme: theme,
                      title: isLiterature
                          ? 'Возможные вопросы с ответами'
                          : (isRussian
                              ? 'Практические разборы предложений'
                              : 'Примеры задач с пошаговым решением'),
                      icon: isLiterature ? Icons.quiz_rounded : Icons.assignment_turned_in_rounded,
                      color: const Color(0xFF059669),
                      count: topic.allExamples.length,
                    ),
                    const SizedBox(height: 10),
                    ...topic.allExamples.asMap().entries.where((e) {
                      if (_searchQuery.isEmpty) return true;
                      final ex = e.value;
                      return _matchesSearch(ex.task) ||
                          _matchesSearch(ex.answer) ||
                          ex.steps.any((s) => _matchesSearch(s));
                    }).map((entry) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: _buildExampleCard(
                          theme,
                          entry.value,
                          subject: subject,
                          index: topic.allExamples.length > 1 ? entry.key + 1 : null,
                          isRussian: isRussian,
                        ),
                      );
                    }),
                    const SizedBox(height: 20),
                  ],

                  // 11. Теги внизу
                  if (topic.tags.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: topic.tags.map((tag) {
                          return Chip(
                            label: Text('#$tag', style: const TextStyle(fontSize: 12)),
                            backgroundColor:
                                theme.colorScheme.onSurface.withValues(alpha: 0.05),
                            side: BorderSide(
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.1),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                  SizedBox(height: 32 + MediaQuery.paddingOf(context).bottom),
                ],
              ),
            ),
          ),
        ),
      ),
      ),
    );
  }

  // =========================================================================
  // ШАПКА ТЕМЫ СО СТРЕЛКАМИ ПЕРЕКЛЮЧЕНИЯ ПАРАГРАФОВ
  // =========================================================================

  Widget _buildParagraphArrowButton({
    required ThemeData theme,
    required Subject subject,
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: PressableBounce(
        scaleFactor: 0.86,
        onTap: onTap,
        child: Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: 16,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.72),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    ThemeData theme,
    Subject subject,
    List<Topic> siblings,
    int currentIndex,
  ) {
    final hasMultiple = siblings.length > 1;
    final safeIndex = currentIndex >= 0 ? currentIndex : 0;
    final prevTopic = hasMultiple
        ? siblings[(safeIndex - 1 + siblings.length) % siblings.length]
        : null;
    final nextTopic = hasMultiple
        ? siblings[(safeIndex + 1) % siblings.length]
        : null;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: hasMultiple ? 10 : 20,
        vertical: 18,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            subject.primaryColor.withValues(alpha: 0.2),
            subject.secondaryColor.withValues(alpha: 0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: subject.primaryColor.withValues(alpha: 0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (hasMultiple) ...[
            _buildParagraphArrowButton(
              theme: theme,
              subject: subject,
              icon: Icons.arrow_back_ios_new_rounded,
              tooltip: 'Назад: ${prevTopic!.title}',
              onTap: () => _switchTopic(-1),
            ),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: subject.primaryColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${_currentTopic.grade} класс',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        subject.name,
                        style: TextStyle(
                          color: subject.primaryColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (hasMultiple) ...[
                      const SizedBox(width: 6),
                      Text(
                        '${safeIndex + 1} / ${siblings.length}',
                        style: TextStyle(
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.45),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  _currentTopic.title,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                    letterSpacing: -0.4,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          if (hasMultiple) ...[
            const SizedBox(width: 8),
            _buildParagraphArrowButton(
              theme: theme,
              subject: subject,
              icon: Icons.arrow_forward_ios_rounded,
              tooltip: 'Вперёд: ${nextTopic!.title}',
              onTap: () => _switchTopic(1),
            ),
          ],
        ],
      ),
    );
  }

  // =========================================================================
  // ПОИСКОВАЯ СТРОКА ВНУТРИ ТЕМЫ
  // =========================================================================

  Widget _buildInlineSearchBar(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: theme.colorScheme.primary, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _searchController,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Искать в конспекте (правило, термин, пример)...',
                border: InputBorder.none,
                isDense: true,
                hintStyle: TextStyle(fontSize: 13.5),
              ),
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
          ),
          if (_searchQuery.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close_rounded, size: 18),
              onPressed: () {
                _searchController.clear();
                setState(() => _searchQuery = '');
              },
            ),
        ],
      ),
    );
  }

  // =========================================================================
  // БАННЕР ШПОРЫ
  // =========================================================================

  Widget _buildCheatSheetBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.amber.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.amber.withValues(alpha: 0.4)),
      ),
      child: const Row(
        children: [
          Icon(Icons.bolt_rounded, color: Colors.amber, size: 22),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Экспресс-режим: показаны только главные схемы, формулы и правила!',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // НАВИГАЦИОННЫЕ ТАБЫ (РАЗДЕЛИТЕЛИ РАЗДЕЛОВ)
  // =========================================================================

  Widget _buildSectionTabs({
    required ThemeData theme,
    required Subject subject,
    required bool isRussian,
    bool isLiterature = false,
    required bool hasFormulas,
    required bool hasRules,
    required bool hasDefs,
    required bool hasLifehacks,
    required bool hasExamples,
  }) {
    final tabs = <Map<String, dynamic>>[
      {'id': 'all', 'label': 'Все разделы', 'icon': Icons.apps_rounded, 'count': null},
      if (!_cheatSheetOnlyMode)
        {
          'id': 'summary',
          'label': isLiterature ? 'О книге' : 'Суть',
          'icon': isLiterature ? Icons.menu_book_rounded : Icons.lightbulb_outline_rounded,
          'count': null,
        },
      if (hasFormulas)
        {
          'id': 'formulas',
          'label': isRussian ? 'Схемы' : 'Формулы',
          'icon': isRussian ? Icons.account_tree_rounded : Icons.functions_rounded,
          'count': _currentTopic.formulas.length,
        },
      if (hasRules)
        {
          'id': 'rules',
          'label': isLiterature ? 'Сюжет' : 'Правила',
          'icon': isLiterature ? Icons.history_edu_rounded : Icons.check_circle_outline_rounded,
          'count': _currentTopic.rules.length,
        },
      if (hasDefs && !_cheatSheetOnlyMode)
        {
          'id': 'definitions',
          'label': isLiterature ? 'Герои' : 'Термины',
          'icon': isLiterature ? Icons.people_alt_rounded : Icons.menu_book_rounded,
          'count': _currentTopic.definitions.length,
        },
      if (hasLifehacks && !_cheatSheetOnlyMode)
        {
          'id': 'lifehacks',
          'label': isLiterature ? 'Анализ' : 'Ловушки',
          'icon': isLiterature ? Icons.psychology_rounded : Icons.warning_amber_rounded,
          'count': _currentTopic.lifehacks.length,
        },
      if (hasExamples && !_cheatSheetOnlyMode)
        {
          'id': 'examples',
          'label': isLiterature
              ? 'Вопросы'
              : (isRussian ? 'Разборы' : 'Практика'),
          'icon': isLiterature ? Icons.quiz_rounded : Icons.assignment_turned_in_rounded,
          'count': _currentTopic.allExamples.length,
        },
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: tabs.map((tab) {
          final isSelected = _selectedSection == tab['id'];
          final color = isSelected ? subject.primaryColor : theme.colorScheme.onSurface;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              avatar: Icon(
                tab['icon'] as IconData,
                size: 16,
                color: isSelected ? Colors.white : color.withValues(alpha: 0.7),
              ),
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    tab['label'] as String,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected ? Colors.white : color,
                    ),
                  ),
                  if (tab['count'] != null) ...[
                    const SizedBox(width: 5),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white.withValues(alpha: 0.25)
                            : theme.colorScheme.onSurface.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${tab['count']}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: isSelected ? Colors.white : color,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              selected: isSelected,
              selectedColor: subject.primaryColor,
              backgroundColor: theme.colorScheme.surface,
              side: BorderSide(
                color: isSelected
                    ? subject.primaryColor
                    : theme.colorScheme.onSurface.withValues(alpha: 0.12),
              ),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              onSelected: (_) {
                setState(() => _selectedSection = tab['id'] as String);
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  // =========================================================================
  // РАЗДЕЛИТЕЛЬ СЕКЦИЙ СО СТИЛЕМ
  // =========================================================================

  Widget _buildSectionDivider({
    required ThemeData theme,
    required String title,
    required IconData icon,
    required Color color,
    int? count,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.2,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                if (count != null) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '$count',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: color,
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
  }

  // =========================================================================
  // КРАТКАЯ СУТЬ (С ВЫДЕЛЕНИЕМ ПРИМЕРОВ)
  // =========================================================================

  Widget _buildSummaryCard(ThemeData theme, String summary, Subject subject) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF3B82F6).withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 4,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF3B82F6),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: _buildParsedRichText(
              summary,
              baseStyle: TextStyle(
                fontSize: 15.5,
                height: 1.55,
                fontWeight: FontWeight.w500,
                color: theme.colorScheme.onSurface,
              ),
              theme: theme,
              accentColor: subject.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // ПРАВИЛО: РАЗДЕЛЕНИЕ НА БЛОКИ, ПОДПУНКТЫ И ЛОВУШКИ
  // =========================================================================

  Widget _buildRuleCard(ThemeData theme, String ruleText, Subject subject) {
    // Проверяем, есть ли заголовок у правила (например, "ЧТО НЕ ЯВЛЯЕТСЯ...:" или "ТИРЕ СТАВИТСЯ:")
    String? headerTitle;
    List<String> items = [];

    final lines = ruleText.split('\n');
    if (lines.length > 1 && (lines[0].contains(':') || lines[0].toUpperCase() == lines[0])) {
      headerTitle = lines[0].trim();
      items = lines.sublist(1).where((l) => l.trim().isNotEmpty).toList();
    } else {
      items = [ruleText];
    }

    // Определяем статус заголовка для цветового акцента
    Color badgeColor = const Color(0xFF8B5CF6);
    IconData badgeIcon = Icons.rule_rounded;

    if (headerTitle != null) {
      final upper = headerTitle.toUpperCase();
      if (upper.contains('НЕ СТАВИТСЯ') ||
          upper.contains('НЕ ЯВЛЯЕТСЯ') ||
          upper.contains('НЕ ОБОСОБЛЯЮТСЯ') ||
          upper.contains('НИКОГДА')) {
        badgeColor = const Color(0xFFEF4444); // Красный для запретов
        badgeIcon = Icons.cancel_outlined;
      } else if (upper.contains('СТАВИТСЯ') ||
          upper.contains('ОБОСОБЛЯЮТСЯ') ||
          upper.contains('ОБЯЗАТЕЛЬНО')) {
        badgeColor = const Color(0xFF10B981); // Зеленый для обязательных правил
        badgeIcon = Icons.check_circle_outline_rounded;
      } else if (upper.contains('НОРМЫ') ||
          upper.contains('ЗАПОМНИ') ||
          upper.contains('ЛОВУШК')) {
        badgeColor = const Color(0xFFF59E0B); // Оранжевый для норм и ловушек
        badgeIcon = Icons.warning_amber_rounded;
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: headerTitle != null
              ? badgeColor.withValues(alpha: 0.25)
              : theme.colorScheme.onSurface.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Шапка правила, если есть заголовок
          if (headerTitle != null) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: badgeColor.withValues(alpha: 0.25)),
              ),
              child: Row(
                children: [
                  Icon(badgeIcon, color: badgeColor, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      headerTitle,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                        color: badgeColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],

          // Список подпунктов с красивым визуальным разделением
          ...items.asMap().entries.map((entry) {
            final idx = entry.key;
            final line = entry.value.trim();

            // Проверяем, начинается ли строка с цифры "1. " или "1) "
            final numberMatch = RegExp(r'^(\d+)[\.\)]\s*(.*)$').firstMatch(line);
            // Проверяем, начинается ли строка с дефиса "- "
            final bulletMatch = RegExp(r'^[\-\•]\s*(.*)$').firstMatch(line);

            if (numberMatch != null) {
              final numStr = numberMatch.group(1)!;
              final content = numberMatch.group(2)!;

              return Padding(
                padding: EdgeInsets.only(bottom: idx == items.length - 1 ? 0 : 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 2, right: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        numStr,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: badgeColor,
                        ),
                      ),
                    ),
                    Expanded(
                      child: _buildSubItemWithExceptions(
                        content,
                        theme: theme,
                        accentColor: subject.primaryColor,
                      ),
                    ),
                  ],
                ),
              );
            } else if (bulletMatch != null) {
              final content = bulletMatch.group(1)!;

              return Padding(
                padding: EdgeInsets.only(bottom: idx == items.length - 1 ? 0 : 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 6, right: 10),
                      child: Icon(Icons.circle, size: 7, color: badgeColor),
                    ),
                    Expanded(
                      child: _buildSubItemWithExceptions(
                        content,
                        theme: theme,
                        accentColor: subject.primaryColor,
                      ),
                    ),
                  ],
                ),
              );
            } else {
              // Обычный абзац правила
              return Padding(
                padding: EdgeInsets.only(bottom: idx == items.length - 1 ? 0 : 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (headerTitle == null)
                      Padding(
                        padding: const EdgeInsets.only(top: 6, right: 10),
                        child: Icon(Icons.circle, size: 7, color: badgeColor),
                      ),
                    Expanded(
                      child: _buildSubItemWithExceptions(
                        line,
                        theme: theme,
                        accentColor: subject.primaryColor,
                      ),
                    ),
                  ],
                ),
              );
            }
          }),
        ],
      ),
    );
  }

  /// Обрабатывает подпункт правила: если внутри есть "НО:", выделяет его в отдельный предупреждающий блок
  Widget _buildSubItemWithExceptions(
    String text, {
    required ThemeData theme,
    required Color accentColor,
  }) {
    if (text.contains('НО:')) {
      final parts = text.split('НО:');
      final before = parts[0].trim();
      final after = parts.sublist(1).join('НО:').trim();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildParsedRichText(
            before,
            baseStyle: TextStyle(
              fontSize: 14,
              height: 1.45,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.9),
            ),
            theme: theme,
            accentColor: accentColor,
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  margin: const EdgeInsets.only(right: 8, top: 1),
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'НО',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      color: Colors.black87,
                    ),
                  ),
                ),
                Expanded(
                  child: _buildParsedRichText(
                    after,
                    baseStyle: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                      color: theme.brightness == Brightness.dark
                          ? Colors.amber.shade200
                          : const Color(0xFFB45309),
                    ),
                    theme: theme,
                    accentColor: theme.brightness == Brightness.dark
                        ? Colors.amber.shade300
                        : const Color(0xFFD97706),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return _buildParsedRichText(
      text,
      baseStyle: TextStyle(
        fontSize: 14,
        height: 1.45,
        color: theme.colorScheme.onSurface.withValues(alpha: 0.9),
      ),
      theme: theme,
      accentColor: accentColor,
    );
  }

  // =========================================================================
  // ТЕРМИНЫ: СТРУКТУРИРОВАННАЯ КАРТОЧКА
  // =========================================================================

  Widget _buildDefinitionCard(ThemeData theme, DefinitionItem def, Subject subject) {
    // Проверяем, содержит ли определение списки с нумерацией
    final hasNumbering = def.definition.contains(RegExp(r'\n\d+[\.\)]'));

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.015),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 4,
                height: 20,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: Text(
                  def.term,
                  style: const TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'ТЕРМИН',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF10B981),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          if (hasNumbering) ...[
            ...def.definition.split('\n').map((line) {
              final trimmed = line.trim();
              if (trimmed.isEmpty) return const SizedBox.shrink();

              final match = RegExp(r'^(\d+)[\.\)]\s*(.*)$').firstMatch(trimmed);
              if (match != null) {
                final numVal = match.group(1)!;
                final txt = match.group(2)!;
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 2, right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFF10B981).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          numVal,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF047857),
                          ),
                        ),
                      ),
                      Expanded(
                        child: _buildParsedRichText(
                          txt,
                          baseStyle: TextStyle(
                            fontSize: 13.8,
                            height: 1.45,
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.88),
                          ),
                          theme: theme,
                          accentColor: subject.primaryColor,
                        ),
                      ),
                    ],
                  ),
                );
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: _buildParsedRichText(
                  trimmed,
                  baseStyle: TextStyle(
                    fontSize: 14,
                    height: 1.45,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.9),
                  ),
                  theme: theme,
                  accentColor: subject.primaryColor,
                ),
              );
            }),
          ] else ...[
            _buildParsedRichText(
              def.definition,
              baseStyle: TextStyle(
                fontSize: 14,
                height: 1.45,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.88),
              ),
              theme: theme,
              accentColor: subject.primaryColor,
            ),
          ],

          if (def.note != null) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 16,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildParsedRichText(
                      def.note!,
                      baseStyle: TextStyle(
                        fontSize: 12.5,
                        fontStyle: FontStyle.italic,
                        color: theme.colorScheme.primary,
                      ),
                      theme: theme,
                      accentColor: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // =========================================================================
  // ФОРМУЛЫ И СИНТАКСИЧЕСКИЕ СХЕМЫ
  // =========================================================================

  Widget _buildFormulaCard(
    ThemeData theme,
    FormulaItem formula,
    Subject subject,
    bool isRussian,
  ) {
    // В русском языке схема часто многострочная (Согласование: ... \n Управление: ...)
    final isMultiScheme = isRussian && formula.formula.contains('\n');

    return RepaintBoundary(
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFF0D9488).withValues(alpha: 0.25)),
        ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  formula.title,
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15.5),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy_rounded, size: 18),
                tooltip: 'Скопировать формулу/схему',
                visualDensity: VisualDensity.compact,
                onPressed: () => _copyToClipboard(
                  formatChemistryAndSubscripts(
                    formula.formula,
                    isInformatics: _preservePlainIdentifiers,
                    isChemistry: _isChemistry,
                  ),
                  'Формула',
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Если это многострочная схема по русскому языку — делим на отдельные блоки!
          if (isMultiScheme) ...[
            ...formula.formula.split('\n').map((schemeLine) {
              final line = schemeLine.trim();
              if (line.isEmpty) return const SizedBox.shrink();

              // Ищем название схемы до двоеточия или знака равно
              String badgeName = '';
              String content = line;

              if (line.contains(':')) {
                final idx = line.indexOf(':');
                badgeName = line.substring(0, idx).trim();
                content = line.substring(idx + 1).trim();
              } else if (line.contains('=')) {
                final idx = line.indexOf('=');
                badgeName = line.substring(0, idx).trim();
                content = line.substring(idx + 1).trim();
              }

              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D9488).withValues(alpha: 0.07),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF0D9488).withValues(alpha: 0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (badgeName.isNotEmpty) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0D9488),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          badgeName,
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
                    _buildParsedRichText(
                      content,
                      baseStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                        color: theme.colorScheme.onSurface,
                      ),
                      theme: theme,
                      accentColor: const Color(0xFF0D9488),
                    ),
                  ],
                ),
              );
            }),
          ] else ...[
            // Стандартный блок формулы для математики/физики
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: theme.colorScheme.primary.withValues(alpha: 0.22),
                  width: 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withValues(alpha: 0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: MathFormulaWidget(
                formula: formula.formula,
                accentColor: theme.colorScheme.primary,
                fontSize: 16.5,
                isChemistry: _isChemistry,
                isInformatics: _preservePlainIdentifiers,
                allowSlashFractions: _allowSlashFractions,
                baseStyle: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                  fontFamily: 'monospace',
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ],

          if (formula.description != null) ...[
            const SizedBox(height: 8),
            _buildParsedRichText(
              formula.description!,
              baseStyle: TextStyle(
                fontSize: 13,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
              ),
              theme: theme,
              accentColor: theme.colorScheme.primary,
            ),
          ],

          if (formula.variables != null && formula.variables!.isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.03),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: formula.variables!.entries.map((e) {
                  final varKeyStyle = TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.9),
                  );
                  final varValStyle = TextStyle(
                    fontSize: 12.5,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
                  );
                  final fmtKey = formatChemistryAndSubscripts(
                    e.key,
                    isInformatics: _preservePlainIdentifiers,
                    isChemistry: _isChemistry,
                  );
                  final fmtVal = formatChemistryAndSubscripts(
                    e.value,
                    isInformatics: _preservePlainIdentifiers,
                    isChemistry: _isChemistry,
                  );
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2.5),
                    child: RichText(
                      text: TextSpan(
                        style: varValStyle,
                        children: [
                          ...buildMathSubSupSpans(
                            '$fmtKey — ',
                            baseStyle: varKeyStyle,
                            indexColor: theme.colorScheme.primary,
                            isInformatics: _preservePlainIdentifiers,
                          ),
                          ...buildMathSubSupSpans(
                            fmtVal,
                            baseStyle: varValStyle,
                            indexColor: theme.colorScheme.primary,
                            isInformatics: _preservePlainIdentifiers,
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}

  // =========================================================================
  // ЛАЙФХАКИ И ЛОВУШКИ
  // =========================================================================

  Widget _buildLifehackCard(ThemeData theme, String hack) {
    final isDark = theme.brightness == Brightness.dark;
    final iconColor = isDark ? Colors.amber.shade300 : Colors.orange.shade800;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.orange.withValues(alpha: 0.16)
            : Colors.orange.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? Colors.orange.withValues(alpha: 0.45)
              : Colors.orange.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.orange.withValues(alpha: 0.3)
                  : Colors.orange.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.bolt_rounded, color: iconColor, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildParsedRichText(
              hack,
              baseStyle: TextStyle(
                fontSize: 13.8,
                height: 1.45,
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
              theme: theme,
              accentColor: isDark ? Colors.amber.shade300 : Colors.deepOrange,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // ПРИМЕРЫ И РАЗБОРЫ С ПОШАГОВЫМ РЕШЕНИЕМ
  // =========================================================================

  String _formatStepsCountLabel(int count) {
    final mod100 = count % 100;
    final mod10 = count % 10;
    if (mod100 >= 11 && mod100 <= 14) return '$count шагов';
    if (mod10 == 1) return '$count шаг';
    if (mod10 >= 2 && mod10 <= 4) return '$count шага';
    return '$count шагов';
  }

  String _cleanStepTokens(String text) {
    return text
        .replaceAll(r'\overline{A}', 'Ā')
        .replaceAll('varnothing', '∅')
        .replaceAll('setminus', '∖')
        .replaceAll(RegExp(r'\bapprox\b'), '≈')
        .replaceAll(RegExp(r'\bOmega\b'), 'Ω')
        .replaceAll(RegExp(r'\bsigma\b'), 'σ')
        .replaceAll(RegExp(r'\bcap\b'), '∩')
        .replaceAll(RegExp(r'\bcup\b'), '∪')
        .replaceAll(RegExp(r'(?<=\s)in(?=\s)'), '∈')
        .replaceAll(RegExp(r'\bsqrt\(([^)]+)\)'), r'√(\1)');
  }

  String _stripLeadingStepNumber(String text) {
    var s = text.trim();
    s = s.replaceFirst(RegExp(r'^(?:Шаг\s*\d+\s*[\.:\-]\s*|\d+\.\s+)'), '');
    s = s.replaceFirst(RegExp(r'^Решение:\s*'), '');
    return s.trim();
  }

  ({String? title, String body}) _splitStepTitleAndBody(String step) {
    final colonIdx = step.indexOf(':');
    if (colonIdx < 3 || colonIdx > 48) {
      return (title: null, body: step);
    }
    // Не разбиваем `:=` (Паскаль), время/отношения (10:30, 2:1) и URL
    if (colonIdx + 1 < step.length && step[colonIdx + 1] == '=') {
      return (title: null, body: step);
    }
    if (colonIdx > 0 && RegExp(r'\d').hasMatch(step[colonIdx - 1]) &&
        colonIdx + 1 < step.length && RegExp(r'\d').hasMatch(step[colonIdx + 1])) {
      return (title: null, body: step);
    }
    final prefix = step.substring(0, colonIdx).trim();
    final rest = step.substring(colonIdx + 1).trim();
    if (rest.isEmpty || prefix.contains('http') || prefix.contains('=')) {
      return (title: null, body: step);
    }
    return (title: prefix, body: rest);
  }

  Widget _buildExampleCard(
    ThemeData theme,
    ExampleItem ex, {
    required Subject subject,
    int? index,
    required bool isRussian,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    const emerald = Color(0xFF10B981);
    final emeraldStrong = isDark ? const Color(0xFF34D399) : const Color(0xFF047857);
    final cleanedAnswer = _cleanStepTokens(
      ex.answer.trim().replaceFirst(RegExp(r'^Ответ:\s*', caseSensitive: false), ''),
    );

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: emerald.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: emerald.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Icon(
                  Icons.assignment_turned_in_rounded,
                  color: emerald,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  index != null
                      ? (isRussian ? 'Разбор предложения #$index' : 'Задание с решением #$index')
                      : (isRussian ? 'Разбор примера' : 'Пример задачи'),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: emeraldStrong,
                  ),
                ),
              ),
              if (ex.steps.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: emerald.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _formatStepsCountLabel(ex.steps.length),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: emeraldStrong,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: theme.colorScheme.onSurface.withValues(alpha: isDark ? 0.045 : 0.03),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.07),
              ),
            ),
            child: _buildParsedRichText(
              _cleanStepTokens(ex.task),
              baseStyle: TextStyle(
                fontSize: 15.2,
                fontWeight: FontWeight.w700,
                height: 1.4,
                color: theme.colorScheme.onSurface,
              ),
              theme: theme,
              accentColor: emeraldStrong,
            ),
          ),
          if (ex.diagramType != null || ex.imageAsset != null) ...[
            const SizedBox(height: 12),
            TaskIllustrationWidget(
              diagramType: ex.diagramType,
              imageAsset: ex.imageAsset,
              caption: ex.diagramCaption,
              accentColor: subject.primaryColor,
            ),
          ],
          if (ex.dano != null)
            ProblemDanoWidget(
              dano: ex.dano!,
              accentColor: subject.primaryColor,
              isChemistry: _isChemistry,
            ),
          if (ex.traceTable != null)
            TraceTableWidget(
              table: ex.traceTable!,
              accentColor: subject.primaryColor,
            ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.route_rounded, size: 16, color: emeraldStrong),
              const SizedBox(width: 6),
              Text(
                isRussian ? 'Пошаговый синтаксический анализ' : 'Подробное пошаговое решение',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...ex.steps.asMap().entries.map((entry) {
            final stepIdx = entry.key + 1;
            final cleaned = _cleanStepTokens(_stripLeadingStepNumber(entry.value));
            final parsed = _splitStepTitleAndBody(cleaned);

            return Container(
              margin: EdgeInsets.only(bottom: entry.key == ex.steps.length - 1 ? 0 : 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.035)
                    : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.07),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    margin: const EdgeInsets.only(top: 1, right: 10),
                    decoration: BoxDecoration(
                      color: emerald.withValues(alpha: 0.16),
                      shape: BoxShape.circle,
                      border: Border.all(color: emerald.withValues(alpha: 0.35)),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '$stepIdx',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: emeraldStrong,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (parsed.title != null) ...[
                          Text(
                            parsed.title!,
                            style: TextStyle(
                              fontSize: 13.2,
                              fontWeight: FontWeight.w800,
                              color: emeraldStrong,
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 3),
                        ],
                        _buildParsedRichText(
                          parsed.body,
                          baseStyle: TextStyle(
                            fontSize: 13.8,
                            height: 1.48,
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.9),
                          ),
                          theme: theme,
                          accentColor: emerald,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: emerald.withValues(alpha: isDark ? 0.15 : 0.11),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: emerald.withValues(alpha: 0.3)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(Icons.check_circle_rounded, color: emeraldStrong, size: 19),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ОТВЕТ',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                          color: emeraldStrong.withValues(alpha: 0.85),
                        ),
                      ),
                      const SizedBox(height: 2),
                      _buildParsedRichText(
                        cleanedAnswer,
                        baseStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          height: 1.38,
                          color: emeraldStrong,
                        ),
                        theme: theme,
                        accentColor: emeraldStrong,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // ПАРСЕР ТЕКСТА: ВЫДЕЛЕНИЕ ПРИМЕРОВ В КАВЫЧКАХ И СТРЕЛОК СХЕМ
  // =========================================================================

  /// Разбивает текст на фрагменты и подсвечивает примеры в кавычках «...»,
  /// а также автоматически отображает любые математические дроби (LaTeX и слэш-дроби) в виде настоящих вертикальных дробей с чертой.
  Widget _buildParsedRichText(
    String text, {
    required TextStyle baseStyle,
    required ThemeData theme,
    Color? accentColor,
  }) {
    final effectiveStyle = baseStyle.color != null
        ? baseStyle
        : baseStyle.copyWith(color: theme.colorScheme.onSurface);
    final primary = accentColor ?? theme.colorScheme.primary;
    final formattedText = formatFormulaOperators(
      formatChemistryAndSubscripts(
        text,
        isInformatics: _preservePlainIdentifiers,
        isChemistry: _isChemistry,
      ),
    );

    final spans = _parseTextWithFractionsAndSpans(
      formattedText,
      baseStyle: effectiveStyle,
      theme: theme,
      accentColor: primary,
    );

    return RichText(text: TextSpan(children: spans));
  }

  /// Парсит строку с выделением дробей (LaTeX \frac и слэш-дроби), кавычек «...» и индексов
  List<InlineSpan> _parseTextWithFractionsAndSpans(
    String text, {
    required TextStyle baseStyle,
    required ThemeData theme,
    required Color accentColor,
  }) {
    // 1. Поиск LaTeX дробей \frac{...}{...}
    final latexFractions = FractionParser.findLatexFractions(text);
    if (latexFractions.isNotEmpty) {
      final spans = <InlineSpan>[];
      int lastIndex = 0;

      for (final match in latexFractions) {
        if (match.start > lastIndex) {
          final prefix = text.substring(lastIndex, match.start);
          if (prefix.isNotEmpty) {
            spans.addAll(_parseTextWithFractionsAndSpans(
              prefix,
              baseStyle: baseStyle,
              theme: theme,
              accentColor: accentColor,
            ));
          }
        }

        spans.add(WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: MathFractionWidget(
            numerator: match.numerator,
            denominator: match.denominator,
            baseStyle: baseStyle,
            primaryColor: accentColor,
            isChemistry: _isChemistry,
            isInformatics: _preservePlainIdentifiers,
          ),
        ));
        lastIndex = match.end;
      }

      if (lastIndex < text.length) {
        final suffix = text.substring(lastIndex);
        if (suffix.isNotEmpty) {
          spans.addAll(_parseTextWithFractionsAndSpans(
            suffix,
            baseStyle: baseStyle,
            theme: theme,
            accentColor: accentColor,
          ));
        }
      }

      return spans;
    }

    // 2. Поиск математических слэш-дробей вида (a)/(b), 1/2, (2x - 5) / (x - 4)
    final slashMatches = FractionParser.findSlashFractions(
      text,
      allowSlashFractions: _allowSlashFractions,
    );
    if (slashMatches.isNotEmpty) {
      final spans = <InlineSpan>[];
      int lastIndex = 0;

      for (final match in slashMatches) {
        if (match.start > lastIndex) {
          final prefix = text.substring(lastIndex, match.start);
          if (prefix.isNotEmpty) {
            spans.addAll(_parseSubAndSuperAndQuoteSpans(
              prefix,
              baseStyle: baseStyle,
              theme: theme,
              accentColor: accentColor,
            ));
          }
        }

        spans.add(WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: MathFractionWidget(
            numerator: match.numerator,
            denominator: match.denominator,
            baseStyle: baseStyle,
            primaryColor: accentColor,
            isChemistry: _isChemistry,
            isInformatics: _preservePlainIdentifiers,
          ),
        ));
        lastIndex = match.end;
      }

      if (lastIndex < text.length) {
        final suffix = text.substring(lastIndex);
        if (suffix.isNotEmpty) {
          spans.addAll(_parseSubAndSuperAndQuoteSpans(
            suffix,
            baseStyle: baseStyle,
            theme: theme,
            accentColor: accentColor,
          ));
        }
      }

      return spans;
    }

    // 3. Если дробей нет, парсим кавычки «...» и надстрочные/подстрочные индексы
    return _parseSubAndSuperAndQuoteSpans(
      text,
      baseStyle: baseStyle,
      theme: theme,
      accentColor: accentColor,
    );
  }

  /// Парсит кавычки «...» и индексы
  List<InlineSpan> _parseSubAndSuperAndQuoteSpans(
    String text, {
    required TextStyle baseStyle,
    required ThemeData theme,
    required Color accentColor,
  }) {
    final spans = <InlineSpan>[];
    final regex = RegExp(r'«([^»]+)»');
    int lastMatchEnd = 0;

    for (final match in regex.allMatches(text)) {
      if (match.start > lastMatchEnd) {
        final segment = text.substring(lastMatchEnd, match.start);
        spans.addAll(buildMathSubSupSpans(
          _preservePlainIdentifiers
              ? segment
              : prettifyMathSymbols(segment, stripBraces: false),
          baseStyle: baseStyle,
          indexColor: baseStyle.color ?? theme.colorScheme.onSurface,
          isInformatics: _preservePlainIdentifiers,
        ));
      }

      final quotedContent = match.group(0)!;
      final pillColor = accentColor;

      spans.add(WidgetSpan(
        alignment: PlaceholderAlignment.middle,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: pillColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: pillColor.withValues(alpha: 0.2)),
          ),
          child: Text(
            quotedContent,
            style: baseStyle.copyWith(
              fontWeight: FontWeight.w700,
              fontStyle: FontStyle.italic,
              fontSize: (baseStyle.fontSize ?? 14) * 0.95,
              color: pillColor,
            ),
          ),
        ),
      ));

      lastMatchEnd = match.end;
    }

    if (lastMatchEnd < text.length) {
      final segment = text.substring(lastMatchEnd);
      spans.addAll(buildMathSubSupSpans(
        _preservePlainIdentifiers
            ? segment
            : prettifyMathSymbols(segment, stripBraces: false),
        baseStyle: baseStyle,
        indexColor: baseStyle.color ?? theme.colorScheme.onSurface,
        isInformatics: _preservePlainIdentifiers,
      ));
    }

    return spans;
  }
}
