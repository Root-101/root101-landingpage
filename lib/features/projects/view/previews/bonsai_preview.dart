import 'package:root101/app_exporter.dart';
import 'package:material_ui/material_ui.dart';

/// Bonsai: its main window (branches, the commit graph and the changes ready
/// to commit), drawn at real size and shown at 60 %, in its own palette
class BonsaiPreview extends StatelessWidget {
  static const double scale = 0.6;

  static const Color background = Color(0xFF121019);
  static const Color panel = Color(0xFF17151F);
  static const Color bar = Color(0xFF1E1B29);
  static const Color field = Color(0xFF1D1A28);
  static const Color line = Color(0xFF3A3746);
  static const Color border = Color(0xFF4F4C5C);
  static const Color faint = Color(0xFF6B6878);
  static const Color lilac = Color(0xFFD0BCFF);
  static const Color violet = Color(0xFF9D8FD0);
  static const Color selected = Color(0x299D8FD0);
  static const Color white = Color(0xFFFFFFFF);
  static const Color text = Color(0xFFE6E0E9);
  static const Color grey = Color(0xFFB0AEB8);
  static const Color grey2 = Color(0xFF8C8A98);

  static const String branch =
      '<circle cx="6" cy="5" r="2.2"/><circle cx="6" cy="19" r="2.2"/><circle cx="18" cy="8" r="2.2"/><path d="M6 7.2v9.6"/><path d="M18 10.2c0 3.6-6 3-12 5.3"/>';
  static const String gear =
      '<path d="M12 15.2a3.2 3.2 0 1 0 0-6.4 3.2 3.2 0 0 0 0 6.4z"/><path d="M19.4 15a1.7 1.7 0 0 0 .3 1.8l.1.1a2 2 0 1 1-2.8 2.8l-.1-.1a1.7 1.7 0 0 0-1.8-.3 1.7 1.7 0 0 0-1 1.5V21a2 2 0 1 1-4 0v-.1a1.7 1.7 0 0 0-1.1-1.5 1.7 1.7 0 0 0-1.8.3l-.1.1a2 2 0 1 1-2.8-2.8l.1-.1a1.7 1.7 0 0 0 .3-1.8 1.7 1.7 0 0 0-1.5-1H3a2 2 0 1 1 0-4h.1a1.7 1.7 0 0 0 1.5-1.1 1.7 1.7 0 0 0-.3-1.8l-.1-.1a2 2 0 1 1 2.8-2.8l.1.1a1.7 1.7 0 0 0 1.8.3H9a1.7 1.7 0 0 0 1-1.5V3a2 2 0 1 1 4 0v.1a1.7 1.7 0 0 0 1 1.5 1.7 1.7 0 0 0 1.8-.3l.1-.1a2 2 0 1 1 2.8 2.8l-.1.1a1.7 1.7 0 0 0-.3 1.8V9a1.7 1.7 0 0 0 1.5 1H21a2 2 0 1 1 0 4h-.1a1.7 1.7 0 0 0-1.5 1z"/>';
  static const String down = '<path d="M6 9l6 6 6-6"/>';
  static const String right = '<path d="M9 6l6 6-6 6"/>';
  static const String close = '<path d="M6 6l12 12M18 6L6 18"/>';
  static const String plus = '<path d="M12 5v14M5 12h14"/>';
  static const String check = '<path d="M5 12.5l4.5 4.5L19 7.5"/>';
  static const String cloud =
      '<path d="M7 18a4 4 0 0 1-.5-7.97 5.5 5.5 0 0 1 10.6 1.1A3.5 3.5 0 0 1 17 18z"/>';
  static const String stash =
      '<path d="M4 13l2.2-7h11.6L20 13v5.5H4z"/><path d="M4 13h4.5l1 2.5h5l1-2.5H20"/>';

  const BonsaiPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: background,
      child: ScaledPreview(
        scale: scale,
        minSize: Size(1400, 0),
        child: DefaultTextStyle(
          style: TextStyle(fontFamily: 'DMSans', fontSize: 14, color: text),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Tabs(),
              _Toolbar(),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _Sidebar(),
                    Expanded(child: _Graph()),
                    _Changes(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget icon(
    String body, {
    double size = 14,
    Color color = grey2,
    double stroke = 1.75,
  }) => StrokeIcon(body, size: size, color: color, strokeWidth: stroke);

  static TextStyle mono(
    double size, {
    Color color = text,
    FontWeight weight = FontWeight.w500,
  }) => AppText.mono.copyWith(fontSize: size, color: color, fontWeight: weight);

  /// A section label (`LOCAL`, `COMMIT MESSAGE`)
  static TextStyle label(Color color) => TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.96,
    color: color,
  );
}

/// A tab per open repository
class _Tabs extends StatelessWidget {
  const _Tabs();

  @override
  Widget build(BuildContext context) {
    Widget tab(String name, {bool active = false}) => Container(
      width: 180,
      height: 38,
      padding: const EdgeInsets.fromLTRB(14, 0, 12, 0),
      decoration: BoxDecoration(
        color: active ? BonsaiPreview.bar : null,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
      ),
      child: Row(
        spacing: 8,
        children: [
          BonsaiPreview.icon(
            BonsaiPreview.branch,
            size: 13,
            color: BonsaiPreview.lilac,
          ),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                fontSize: 13,
                color: active ? BonsaiPreview.white : BonsaiPreview.grey,
                fontWeight: active ? FontWeight.w700 : null,
              ),
            ),
          ),
          BonsaiPreview.icon(BonsaiPreview.close, size: 13, stroke: 2),
        ],
      ),
    );
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        spacing: 2,
        children: [
          tab('bonsai'),
          tab('test-bonsai', active: true),
          Padding(
            padding: const EdgeInsets.fromLTRB(9, 0, 9, 11),
            child: BonsaiPreview.icon(
              BonsaiPreview.plus,
              size: 16,
              color: BonsaiPreview.grey,
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.fromLTRB(7, 0, 7, 12),
            child: BonsaiPreview.icon(
              BonsaiPreview.gear,
              size: 20,
              color: BonsaiPreview.grey,
            ),
          ),
        ],
      ),
    );
  }
}

/// Where (repository and branch) and the Git actions
class _Toolbar extends StatelessWidget {
  const _Toolbar();

  @override
  Widget build(BuildContext context) {
    Widget crumb(String label, String value, TextStyle style) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: BonsaiPreview.grey2),
          ),
          Row(
            spacing: 6,
            children: [
              Text(value, style: style),
              BonsaiPreview.icon(BonsaiPreview.down, color: BonsaiPreview.grey),
            ],
          ),
        ],
      ),
    );
    Widget tool(String label, String icon, {bool enabled = true}) => Opacity(
      opacity: enabled ? 1 : 0.4,
      child: Container(
        height: 48,
        constraints: const BoxConstraints(minWidth: 58),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 3,
          children: [
            BonsaiPreview.icon(icon, size: 18, color: BonsaiPreview.text),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
    final divider = Container(
      width: 1,
      height: 28,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: BonsaiPreview.line,
    );
    const tray =
        '<path d="M4 14v4a1.5 1.5 0 0 0 1.5 1.5h13A1.5 1.5 0 0 0 20 18v-4"/><path d="M4 14h4.5l1 2.5h5l1-2.5H20"/>';
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: const BoxDecoration(
        color: BonsaiPreview.bar,
        border: Border(bottom: BorderSide(color: BonsaiPreview.line)),
      ),
      child: Row(
        children: [
          crumb(
            'repository',
            'test-bonsai',
            const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: BonsaiPreview.white,
            ),
          ),
          BonsaiPreview.icon(
            BonsaiPreview.right,
            size: 12,
            color: BonsaiPreview.faint,
          ),
          crumb(
            'branch',
            'm12/work',
            BonsaiPreview.mono(15, color: BonsaiPreview.lilac),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 2,
              children: [
                tool(
                  'Undo',
                  '<path d="M9 14L4 9l5-5"/><path d="M4 9h10.5a5.5 5.5 0 0 1 0 11H11"/>',
                  enabled: false,
                ),
                tool(
                  'Redo',
                  '<path d="M15 14l5-5-5-5"/><path d="M20 9H9.5a5.5 5.5 0 0 0 0 11H13"/>',
                  enabled: false,
                ),
                divider,
                tool(
                  'Pull',
                  '<path d="M12 4v11"/><path d="M7 10.5l5 5 5-5"/><path d="M5 20h14"/>',
                  enabled: false,
                ),
                Opacity(
                  opacity: 0.4,
                  child: BonsaiPreview.icon(BonsaiPreview.down),
                ),
                tool(
                  'Push',
                  '<path d="M12 20V9"/><path d="M7 13.5l5-5 5 5"/><path d="M5 4h14"/>',
                  enabled: false,
                ),
                divider,
                tool('Branch', BonsaiPreview.branch),
                tool(
                  'Stash',
                  '$tray<path d="M12 3.5V11"/><path d="M8.5 7.5L12 11l3.5-3.5"/>',
                ),
                tool(
                  'Pop',
                  '$tray<path d="M12 11V3.5"/><path d="M8.5 7L12 3.5 15.5 7"/>',
                ),
                divider,
                tool(
                  'Terminal',
                  '<path d="M5 7l5 5-5 5"/><path d="M12.5 17H19"/>',
                  enabled: false,
                ),
              ],
            ),
          ),
          tool(
            'Search',
            '<circle cx="11" cy="11" r="6.5"/><path d="M16 16l4.5 4.5"/>',
          ),
        ],
      ),
    );
  }
}

/// The branches, stashes and tags of the repository
class _Sidebar extends StatelessWidget {
  static const String _tag = '<path d="M4 4h7l9 9-7 7-9-9z"/>';

  const _Sidebar();

  @override
  Widget build(BuildContext context) {
    Widget item(
      String name, {
      String icon = BonsaiPreview.branch,
      double indent = 34,
      bool current = false,
      String? note,
    }) => Container(
      height: 28,
      color: current ? BonsaiPreview.selected : null,
      padding: EdgeInsets.only(left: current ? 13.5 : indent, right: 12),
      child: Row(
        children: [
          if (current)
            Container(
              width: 13,
              height: 13,
              margin: EdgeInsets.only(right: indent - 26.5),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: BonsaiPreview.violet,
                borderRadius: BorderRadius.circular(3),
              ),
              child: BonsaiPreview.icon(
                BonsaiPreview.check,
                size: 10,
                color: BonsaiPreview.background,
                stroke: 3.2,
              ),
            ),
          BonsaiPreview.icon(icon),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              name,
              style: BonsaiPreview.mono(
                11,
                color: current ? BonsaiPreview.white : BonsaiPreview.text,
                weight: current ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
          if (note != null)
            Text(
              note,
              style: const TextStyle(fontSize: 11, color: BonsaiPreview.grey2),
            ),
        ],
      ),
    );
    // open when it has items
    Widget section(
      String name,
      int count,
      String icon, [
      List<Widget> items = const [],
    ]) => Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: BonsaiPreview.line)),
      ),
      padding: EdgeInsets.only(bottom: items.isEmpty ? 0 : 14),
      child: Column(
        children: [
          Container(
            height: 35,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              spacing: 8,
              children: [
                BonsaiPreview.icon(
                  items.isEmpty ? BonsaiPreview.right : BonsaiPreview.down,
                ),
                BonsaiPreview.icon(icon, size: 15, color: BonsaiPreview.grey),
                Expanded(
                  child: Text(
                    name,
                    style: BonsaiPreview.label(BonsaiPreview.grey),
                  ),
                ),
                Text(
                  '$count',
                  style: BonsaiPreview.mono(12, color: BonsaiPreview.grey2),
                ),
              ],
            ),
          ),
          ...items,
        ],
      ),
    );
    return Container(
      width: 248,
      decoration: const BoxDecoration(
        color: BonsaiPreview.panel,
        border: Border(right: BorderSide(color: BonsaiPreview.line)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 32,
            margin: const EdgeInsets.fromLTRB(12, 10, 12, 6),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              color: BonsaiPreview.field,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: BonsaiPreview.border),
            ),
            child: const Text(
              'Filter branches, tags, PRs…',
              style: TextStyle(fontSize: 13, color: BonsaiPreview.grey2),
            ),
          ),
          section(
            'FLOW',
            2,
            '<path d="M4 7h13M14 4l3 3-3 3M20 17H7M10 14l-3 3 3 3"/>',
            [
              item('develop'),
              Container(
                height: 18,
                padding: const EdgeInsets.only(left: 36),
                child: Row(
                  spacing: 8,
                  children: [
                    BonsaiPreview.icon(
                      '<path d="M12 5v14M6 13l6 6 6-6"/>',
                      size: 12,
                      color: BonsaiPreview.lilac,
                    ),
                    Text(
                      '2 not in main',
                      style: BonsaiPreview.mono(
                        11.5,
                        color: BonsaiPreview.lilac,
                      ),
                    ),
                  ],
                ),
              ),
              item('main'),
            ],
          ),
          section(
            'LOCAL',
            3,
            '<rect x="5" y="5" width="14" height="10" rx="1.5"/><path d="M3 19h18"/>',
            [
              item('develop'),
              item(
                'm12',
                icon: '<path d="M3.5 7.5a2 2 0 0 1 2-2h4l2 2h7a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2h-13a2 2 0 0 1-2-2z"/>',
              ),
              item('work', indent: 50, current: true, note: 'local'),
              item('main'),
            ],
          ),
          section('REMOTE', 2, BonsaiPreview.cloud),
          section(
            'WORKTREES',
            0,
            '<path d="M12 2.5 7.5 8.5h2.5L6 14h3L5 19.5h14L15 14h3l-4-5.5h2.5z"/><path d="M12 19.5v2.5"/>',
          ),
          section('STASHES', 4, BonsaiPreview.stash),
          section(
            'PULL REQUESTS',
            0,
            '<circle cx="6" cy="6" r="2.2"/><circle cx="6" cy="18" r="2.2"/><circle cx="18" cy="18" r="2.2"/><path d="M6 8.2v7.6M18 15.8V10a3 3 0 0 0-3-3h-3M13.5 4.5L11 7l2.5 2.5"/>',
          ),
          section('TAGS', 2, _tag, [
            item('v1.1', icon: _tag, note: '@'),
            item('v1.0', icon: _tag),
          ]),
          const Spacer(),
          Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.centerRight,
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: BonsaiPreview.line)),
            ),
            child: BonsaiPreview.icon(BonsaiPreview.gear, size: 13),
          ),
        ],
      ),
    );
  }
}

enum _Kind { wip, stash, commit, merge }

/// A branch or tag beside its commit
class _Ref {
  final String name;
  final bool current;
  final bool tag;
  final bool remote;

  const _Ref(
    this.name, {
    this.current = false,
    this.tag = false,
    this.remote = false,
  });
}

/// A row of the graph, on its [lane] (0 to 2)
class _Commit {
  final _Kind kind;
  final int lane;
  final String message;
  final String sha;
  final String date;
  final String author;
  final _Ref? ref;

  const _Commit(
    this.kind,
    this.lane,
    this.message,
    this.sha,
    this.date, {
    this.author = 'JB',
    this.ref,
  });
}

/// The commits of the repository, wired by lane
class _Graph extends StatelessWidget {
  static const double rowHeight = 32;
  static const double laneWidth = 22;
  static const double _refs = 172;
  static const double _lanes = 92;
  static const List<Color> laneColors = [
    Color(0xFF5B4AA8),
    Color(0xFF1F7F8C),
    Color(0xFFA35A1F),
  ];

  static const List<_Commit> commits = [
    _Commit(_Kind.wip, 0, '// WIP', '', ''),
    _Commit(
      _Kind.stash,
      1,
      'Backup before M13 tests',
      'b678f52',
      'Dec 17, 22:33',
    ),
    _Commit(
      _Kind.commit,
      0,
      'Change the middle line of m12notes.txt',
      'f39a124',
      'Dec 17, 21:59',
      ref: _Ref('m12/work', current: true),
    ),
    _Commit(
      _Kind.stash,
      1,
      'On m12/work: Will conflict',
      'cf7b7f3',
      'Dec 17, 21:59',
    ),
    _Commit(_Kind.commit, 0, 'Add m12notes.txt', '9523c0e', 'Dec 17, 21:59'),
    _Commit(
      _Kind.stash,
      1,
      'On mmm: Backup before M12 tests (other.txt, big_file.dart)',
      '5cb471f',
      'Dec 17, 21:59',
    ),
    _Commit(
      _Kind.commit,
      0,
      'Change clash.txt in feature/clash',
      '43ae288',
      'Dec 14, 12:18',
      author: 'AR',
      ref: _Ref('develop', remote: true),
    ),
    _Commit(
      _Kind.stash,
      1,
      'On develop: Something for later',
      'b9062dd',
      'Dec 14, 12:18',
    ),
    _Commit(
      _Kind.commit,
      0,
      'Add a long file and one to clash',
      'e2e86ff',
      'Dec 14, 12:18',
      author: 'AR',
      ref: _Ref('v1.1', tag: true),
    ),
    _Commit(
      _Kind.merge,
      1,
      "Merge branch 'hotfix/hf1' into main",
      '0b651a8',
      'Dec 10, 20:47',
      ref: _Ref('main', remote: true),
    ),
    _Commit(_Kind.commit, 2, 'hf1', '44f3c75', 'Dec 10, 20:47'),
    _Commit(
      _Kind.merge,
      0,
      "Merge branch 'release/abc' into main",
      'e5bd32e',
      'Dec 10, 20:04',
    ),
    _Commit(_Kind.commit, 1, 'abc', '6c0b0bb', 'Dec 10, 20:04'),
    _Commit(
      _Kind.merge,
      1,
      "Merge branch 'feature/123456' into develop",
      'cc3a868',
      'Dec 10, 20:03',
    ),
    _Commit(_Kind.commit, 2, '123456', '8ba6bbb', 'Dec 10, 20:03'),
    _Commit(_Kind.commit, 1, 'dev commit', 'c700b22', 'Dec 9, 21:23'),
    _Commit(_Kind.commit, 0, 'svg', '3fccca0', 'Dec 9, 10:54'),
    _Commit(
      _Kind.commit,
      0,
      'image',
      'f3cd3c5',
      'Dec 9, 10:53',
      ref: _Ref('v1.0', tag: true),
    ),
    _Commit(_Kind.commit, 0, 'copy 1', '4124f2b', 'Dec 9, 09:51'),
    _Commit(_Kind.commit, 0, 'remove others', '99f12ec', 'Dec 9, 09:40'),
    _Commit(_Kind.commit, 0, 'Others', 'fafbc2d', 'Dec 9, 09:40'),
    _Commit(_Kind.commit, 0, 'Initial files', '1d0e7a3', 'Dec 8, 18:12'),
    _Commit(_Kind.commit, 0, 'First commit', '8e21f4c', 'Dec 8, 18:02'),
    _Commit(_Kind.commit, 0, 'Init', '0a9b1c2', 'Dec 8, 17:58'),
  ];

  const _Graph();

  @override
  Widget build(BuildContext context) {
    Widget header(String text, [double? width]) {
      final cell = Container(
        width: width,
        padding: const EdgeInsets.only(left: 12),
        alignment: Alignment.centerLeft,
        decoration: const BoxDecoration(
          border: Border(right: BorderSide(color: BonsaiPreview.line)),
        ),
        child: Text(
          text,
          maxLines: 1,
          style: BonsaiPreview.label(BonsaiPreview.grey2),
        ),
      );
      return width == null ? Expanded(child: cell) : cell;
    }

    return Column(
      children: [
        Container(
          height: 32,
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: BonsaiPreview.line)),
          ),
          child: Row(
            children: [
              header('BRANCH / TAG', _refs),
              header('GRAPH', _lanes),
              header('COMMIT MESSAGE'),
              header('SHA', 70),
              header('DATE', 104),
              SizedBox(
                width: 32,
                child: Center(
                  child: BonsaiPreview.icon(BonsaiPreview.gear, size: 13),
                ),
              ),
            ],
          ),
        ),
        // a window shorter than the history cuts it, like a list
        Expanded(
          child: ClipRect(
            child: OverflowBox(
              alignment: Alignment.topCenter,
              minHeight: 0,
              maxHeight: double.infinity,
              child: Stack(
                children: [
                  Column(children: [for (final c in commits) _row(c)]),
                  const Positioned(
                    left: _refs,
                    top: 0,
                    bottom: 0,
                    width: _lanes,
                    child: CustomPaint(painter: _LanesPainter()),
                  ),
                  // over the lines
                  for (final (i, c) in commits.indexed)
                    Positioned(
                      left: _refs + 4 + c.lane * laneWidth,
                      top: i * rowHeight + 4,
                      child: _node(c),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _row(_Commit c) {
    final color = laneColors[c.lane];
    final wip = c.kind == _Kind.wip;
    return Container(
      height: rowHeight,
      color: wip ? BonsaiPreview.selected : null,
      child: Row(
        children: [
          SizedBox(
            width: _refs,
            child: switch (c.ref) {
              null => null,
              final ref => _refLabel(ref, color),
            },
          ),
          // from the commit to the edge: the band of its lane
          Container(
            width: _lanes - 16 - c.lane * laneWidth,
            height: rowHeight - 4,
            margin: EdgeInsets.only(left: 16 + c.lane * laneWidth),
            decoration: BoxDecoration(
              color: wip
                  ? BonsaiPreview.violet.withValues(alpha: 0.3)
                  : color.withValues(alpha: 0.22),
              border: Border(
                right: BorderSide(
                  color: wip ? const Color(0xFF6B5AA8) : color,
                  width: 3,
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 12, 0),
              child: Text.rich(
                TextSpan(
                  text: c.message,
                  children: [
                    if (wip)
                      const TextSpan(
                        text: '   4 files changed',
                        style: TextStyle(color: BonsaiPreview.grey2),
                      ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: switch (c.kind) {
                    _Kind.wip => BonsaiPreview.lilac,
                    _Kind.commit => BonsaiPreview.white,
                    _Kind.stash || _Kind.merge => BonsaiPreview.grey,
                  },
                ),
              ),
            ),
          ),
          SizedBox(
            width: 70,
            child: Text(
              c.sha,
              style: BonsaiPreview.mono(
                12.5,
                color: BonsaiPreview.grey2,
                weight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(
            width: 136,
            child: Text(
              c.date,
              style: const TextStyle(fontSize: 13, color: BonsaiPreview.grey),
            ),
          ),
        ],
      ),
    );
  }

  Widget _refLabel(_Ref ref, Color color) {
    final foreground = ref.current ? BonsaiPreview.white : BonsaiPreview.grey;
    Widget icon(String body, double stroke) =>
        BonsaiPreview.icon(body, size: 12, color: foreground, stroke: stroke);
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: Row(
        children: [
          Container(
            height: 20,
            padding: const EdgeInsets.symmetric(horizontal: 7),
            decoration: BoxDecoration(
              color: ref.current ? color : color.withValues(alpha: 0.38),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              spacing: 4,
              children: [
                if (ref.current) icon(BonsaiPreview.check, 2.4),
                if (ref.tag)
                  icon(
                    '<path d="M3 12V4h8l10 10-8 8z"/><circle cx="7.5" cy="7.5" r="1.2"/>',
                    2,
                  ),
                Text(
                  ref.name,
                  style: BonsaiPreview.mono(
                    12,
                    color: foreground,
                    weight: FontWeight.w700,
                  ),
                ),
                if (!ref.tag)
                  icon(
                    '<rect x="4" y="5" width="16" height="11" rx="1.5"/><path d="M2 19h20"/>',
                    1.8,
                  ),
                if (ref.remote) icon(BonsaiPreview.cloud, 1.8),
              ],
            ),
          ),
          Expanded(
            child: Container(
              height: ref.current ? 2 : 1,
              color: color.withValues(alpha: ref.current ? 1 : 0.55),
            ),
          ),
        ],
      ),
    );
  }

  Widget _node(_Commit c) {
    final color = laneColors[c.lane];
    if (c.kind == _Kind.wip || c.kind == _Kind.stash) {
      final wip = c.kind == _Kind.wip;
      return DashedBorder(
        color: wip ? BonsaiPreview.lilac : color,
        radius: wip ? 12 : 4,
        child: Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: BonsaiPreview.background,
            borderRadius: BorderRadius.circular(wip ? 12 : 4),
          ),
          child: wip
              ? null
              : BonsaiPreview.icon(BonsaiPreview.stash, size: 16, color: color),
        ),
      );
    }
    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: c.author == 'AR'
            ? const Color(0xFF173A40)
            : const Color(0xFF2C2939),
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 2),
      ),
      child: Text(
        c.author,
        style: const TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: BonsaiPreview.white,
        ),
      ),
    );
  }
}

/// The lines between commits: each goes from a row's lane to another's, with a
/// rounded turn
class _LanesPainter extends CustomPainter {
  const _LanesPainter();

  static double _x(int lane) => 16 + lane * _Graph.laneWidth;

  static double _y(int row) => (row + 0.5) * _Graph.rowHeight;

  /// Down its lane, then in to the parent's
  static Path _join(int row, int lane, int toRow, int toLane) => Path()
    ..moveTo(_x(lane), _y(row))
    ..lineTo(_x(lane), _y(toRow) - 8)
    ..quadraticBezierTo(_x(lane), _y(toRow), _x(lane) - 8, _y(toRow))
    ..lineTo(_x(toLane), _y(toRow));

  /// Out of a merge, then down the merged lane
  static Path _fork(int row, int lane, int toRow, int toLane) => Path()
    ..moveTo(_x(lane), _y(row))
    ..lineTo(_x(toLane) - 8, _y(row))
    ..quadraticBezierTo(_x(toLane), _y(row), _x(toLane), _y(row) + 8)
    ..lineTo(_x(toLane), _y(toRow));

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint(int lane) => Paint()
      ..color = _Graph.laneColors[lane]
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawLine(Offset(_x(0), _y(0)), Offset(_x(0), size.height), paint(0));
    for (final row in [1, 3, 5, 7]) {
      drawDashedPath(
        canvas,
        _join(row, 1, row + 1, 0),
        paint(1),
        dash: 3,
        gap: 3,
      );
    }
    // the line of `main`, on to its commit
    canvas.drawLine(
      Offset(0, _y(9)),
      Offset(_x(1) - 12, _y(9)),
      Paint()..color = _Graph.laneColors[1].withValues(alpha: 0.55),
    );
    canvas
      ..drawPath(_join(9, 1, 11, 0), paint(1))
      ..drawPath(_fork(9, 1, 10, 2), paint(2))
      ..drawPath(_join(10, 2, 11, 0), paint(2))
      ..drawPath(_fork(11, 0, 12, 1), paint(1))
      ..drawPath(_join(12, 1, 16, 0), paint(1))
      ..drawPath(_fork(13, 1, 14, 2), paint(2))
      ..drawPath(_join(14, 2, 15, 1), paint(2));
  }

  @override
  bool shouldRepaint(covariant _LanesPainter oldDelegate) => false;
}

/// The files changed, staged or not, and the commit's message
class _Changes extends StatelessWidget {
  const _Changes();

  static const Color _red = Color(0xFFB04F55);
  static const Color _amber = Color(0xFFE8A05C);
  static const Color _green = Color(0xFF5FD17F);

  @override
  Widget build(BuildContext context) {
    Widget files(
      String title,
      List<String> names, {
      required String action,
      required Color actionColor,
      required Color actionBorder,
      required String icon,
      required Color color,
    }) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 40,
          padding: const EdgeInsets.fromLTRB(12, 0, 8, 0),
          child: Row(
            spacing: 8,
            children: [
              BonsaiPreview.icon(BonsaiPreview.down),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    text: '$title ',
                    children: [
                      TextSpan(
                        text: '${names.length}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          color: BonsaiPreview.grey2,
                        ),
                      ),
                    ],
                  ),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: BonsaiPreview.grey,
                  ),
                ),
              ),
              Container(
                height: 24,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: actionColor,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: actionBorder),
                ),
                child: Text(
                  action,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                    color: BonsaiPreview.white,
                  ),
                ),
              ),
            ],
          ),
        ),
        for (final name in names)
          Container(
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              spacing: 10,
              children: [
                Container(
                  width: 18,
                  height: 18,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: BonsaiPreview.icon(icon, size: 11, color: color),
                ),
                Text(
                  name,
                  style: BonsaiPreview.mono(12.5, weight: FontWeight.w400),
                ),
              ],
            ),
          ),
      ],
    );
    return Container(
      width: 348,
      decoration: const BoxDecoration(
        color: BonsaiPreview.panel,
        border: Border(left: BorderSide(color: BonsaiPreview.line)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _header(),
          Expanded(
            child: files(
              'Unstaged files',
              const ['m12notes.txt'],
              action: 'Stage all',
              actionColor: const Color(0xFF2B6338),
              actionBorder: const Color(0xFF4A9A5C),
              icon: '<path d="M4 20h4L18.5 9.5a2.1 2.1 0 0 0-3-3L5 17v3M13.5 8.5l3 3"/>',
              color: _amber,
            ),
          ),
          const ColoredBox(
            color: BonsaiPreview.line,
            child: SizedBox(height: 1),
          ),
          Expanded(
            child: files(
              'Staged files',
              const ['.DS_Store', 'idea.txt', 'new.txt'],
              action: 'Unstage all',
              actionColor: const Color(0xFF6E2A2F),
              actionBorder: _red,
              icon: BonsaiPreview.plus,
              color: _green,
            ),
          ),
          _message(),
        ],
      ),
    );
  }

  Widget _header() {
    Widget segment(String text, {bool active = false}) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.center,
      color: active ? const Color(0xFF3B2F63) : null,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          height: 1.2,
          fontWeight: FontWeight.w700,
          color: active ? BonsaiPreview.white : BonsaiPreview.grey,
        ),
      ),
    );
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: BonsaiPreview.line)),
      ),
      child: Row(
        spacing: 8,
        children: [
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0x29E85A5A),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: _red),
            ),
            child: BonsaiPreview.icon(
              '<path d="M4 7h16M9 7V4.5h6V7M6.5 7l1 12.5h9l1-12.5"/>',
              size: 17,
              color: const Color(0xFFFF8A8A),
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 3,
              children: [
                const Text(
                  '4 file changes',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: BonsaiPreview.white,
                  ),
                ),
                const Text('on', style: TextStyle(color: BonsaiPreview.grey)),
                Container(
                  height: 20,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: BonsaiPreview.violet.withValues(alpha: 0.24),
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: BonsaiPreview.violet),
                  ),
                  child: Text(
                    'm12/work',
                    style: BonsaiPreview.mono(
                      12,
                      weight: FontWeight.w700,
                    ).copyWith(height: 1.2),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 24,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: BonsaiPreview.border),
            ),
            child: Row(
              children: [segment('Path', active: true), segment('Tree')],
            ),
          ),
        ],
      ),
    );
  }

  Widget _message() => Container(
    padding: const EdgeInsets.all(12),
    decoration: const BoxDecoration(
      border: Border(top: BorderSide(color: BonsaiPreview.line)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        SizedBox(
          height: 26,
          child: Row(
            spacing: 8,
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  border: Border.all(color: BonsaiPreview.faint, width: 1.5),
                ),
              ),
              const Text(
                'Amend previous commit',
                style: TextStyle(fontSize: 13, color: BonsaiPreview.grey),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: BonsaiPreview.field,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: BonsaiPreview.border),
          ),
          child: DefaultTextStyle.merge(
            style: const TextStyle(fontSize: 13, color: BonsaiPreview.grey2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 38,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  alignment: Alignment.centerLeft,
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: BonsaiPreview.line),
                    ),
                  ),
                  child: const Text(
                    'Summary: what changed, in one line',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                Container(
                  height: 96,
                  padding: const EdgeInsets.all(10),
                  child: const Text(
                    'Description: why, and anything a reviewer should know',
                    style: TextStyle(height: 18 / 13),
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFF1D3324),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF2B4A33)),
          ),
          child: const Text(
            'Type a message to commit',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: Color(0xFF8FAE98),
            ),
          ),
        ),
      ],
    ),
  );
}
