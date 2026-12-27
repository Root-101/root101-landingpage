import 'package:root101/app_exporter.dart';
import 'package:material_ui/material_ui.dart';

/// api-gateway: the gateway map of its console (the entry URL, the gateway and
/// its routes, wired), drawn at real size and shown at 74 %, in its own palette
class ApiGatewayPreview extends StatelessWidget {
  static const double scale = 0.74;

  static const Color background = Color(0xFF121019);
  static const Color rail = Color(0xFF16141F);
  static const Color surface = Color(0xFF17151F);
  static const Color raised = Color(0xFF1E1B2C);
  static const Color selected = Color(0xFF4A4458);
  static const Color line = Color(0xFF2F2C3F);
  static const Color divider = Color(0xFF2A2735);
  static const Color border = Color(0xFF3A3746);
  static const Color borderStrong = Color(0xFF575562);
  static const Color lilac = Color(0xFFD0BCFF);
  static const Color plain = Color(0xFF7D6FA8);
  static const Color maintenance = Color(0xFFFFB68A);
  static const Color rate = Color(0xFF90CAF9);
  static const Color text = Color(0xFFE6E0E9);
  static const Color text2 = Color(0xFFCAC4D0);
  static const Color text3 = Color(0xFF8F8E9B);
  static const Color text4 = Color(0xFF6F6C7B);

  static const String mark =
      '<path d="M12 6v10.5"/><path d="M12 9c0 2.2-8.5 1.3-8.5 4.2v3.3"/><path d="M12 9c0 2.2 8.5 1.3 8.5 4.2v3.3"/><circle cx="12" cy="3.5" r="2.5" fill="#d0bcff"/><circle cx="3.5" cy="19" r="2.5"/><circle cx="12" cy="19" r="2.5"/><circle cx="20.5" cy="19" r="2.5"/>';
  static const String globe =
      '<circle cx="12" cy="12" r="10"/><path d="M2 12h20"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/>';
  static const String wrench =
      '<path d="M14.7 6.3a1 1 0 0 0 0 1.4l1.6 1.6a1 1 0 0 0 1.4 0l3.77-3.77a6 6 0 0 1-7.94 7.94l-6.91 6.91a2.12 2.12 0 0 1-3-3l6.91-6.91a6 6 0 0 1 7.94-7.94l-3.76 3.76z"/>';
  static const String gauge =
      '<path d="m12 14 4-4"/><path d="M3.34 19a10 10 0 1 1 17.32 0"/>';

  const ApiGatewayPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: background,
      child: ScaledPreview(
        scale: scale,
        child: DefaultTextStyle(
          style: TextStyle(
            fontFamily: 'DMSans',
            fontSize: 14,
            height: 20 / 14,
            color: text,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Rail(),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _Header(),
                    Expanded(child: _Map()),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static TextStyle mono(double size, {Color color = text2}) =>
      AppText.mono.copyWith(fontSize: size, color: color);

  /// `api-gateway`, the `api` in lilac
  static Widget name(double size) => Text.rich(
    const TextSpan(
      children: [
        TextSpan(
          text: 'api',
          style: TextStyle(color: lilac),
        ),
        TextSpan(text: '-gateway'),
      ],
    ),
    style: mono(
      size,
      color: const Color(0xFFFFFFFF),
    ).copyWith(height: 24 / 19, fontWeight: FontWeight.w500),
  );
}

/// The console's rail, closed: the map (open), routes and logs; language and
/// logout at the bottom
class _Rail extends StatelessWidget {
  const _Rail();

  @override
  Widget build(BuildContext context) {
    Widget item(String body, {bool active = false}) => Container(
      width: 56,
      height: 48,
      margin: const EdgeInsets.only(bottom: 4),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: active ? ApiGatewayPreview.selected : null,
        borderRadius: BorderRadius.circular(24),
      ),
      child: StrokeIcon(
        body,
        size: 22,
        color: active ? const Color(0xFFE8DEF8) : ApiGatewayPreview.text2,
      ),
    );
    return Container(
      width: 80,
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      decoration: const BoxDecoration(
        color: ApiGatewayPreview.rail,
        border: Border(right: BorderSide(color: ApiGatewayPreview.line)),
      ),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 64,
            child: Stack(
              alignment: Alignment.center,
              children: [
                const StrokeIcon(
                  ApiGatewayPreview.mark,
                  size: 28,
                  color: ApiGatewayPreview.lilac,
                ),
                // the handle that opens the rail
                Positioned(
                  right: 0,
                  top: 8,
                  child: Container(
                    width: 16,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: ApiGatewayPreview.raised,
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(9),
                      ),
                      border: Border.all(color: ApiGatewayPreview.border),
                    ),
                    child: const StrokeIcon(
                      '<path d="M9 5l7 7-7 7"/>',
                      size: 10,
                      color: ApiGatewayPreview.text3,
                      strokeWidth: 3.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 1,
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            color: ApiGatewayPreview.line,
          ),
          item(
            '<rect x="9" y="2" width="6" height="5" rx="1"/><rect x="2" y="17" width="6" height="5" rx="1"/><rect x="16" y="17" width="6" height="5" rx="1"/><path d="M12 7v5"/><path d="M5 17v-2a3 3 0 0 1 3-3h8a3 3 0 0 1 3 3v2"/>',
            active: true,
          ),
          item(
            '<circle cx="6" cy="19" r="3"/><path d="M9 19h8.5a3.5 3.5 0 0 0 0-7h-11a3.5 3.5 0 0 1 0-7H15"/><circle cx="18" cy="5" r="3"/>',
          ),
          item(
            '<path d="M15 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V7Z"/><path d="M14 2v4a2 2 0 0 0 2 2h4"/><path d="M10 9H8"/><path d="M16 13H8"/><path d="M16 17H8"/>',
          ),
          const Spacer(),
          Container(
            width: 56,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ApiGatewayPreview.raised,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF49454F)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 4,
              children: [
                app.assets.icons.language.en.build(size: 18),
                const Text(
                  'EN',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ApiGatewayPreview.line,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const StrokeIcon(
              '<path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><path d="m16 17 5-5-5-5"/><path d="M21 12H9"/>',
              size: 18,
              color: ApiGatewayPreview.text,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'v6.x.x',
            style: ApiGatewayPreview.mono(
              11,
              color: ApiGatewayPreview.text3,
            ).copyWith(height: 16 / 11),
          ),
        ],
      ),
    );
  }
}

/// The title, the legend of the wires, the zoom and "Create route"
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    Widget legend(String label, Color color, double dash, double gap) => Row(
      spacing: 6,
      children: [
        CustomPaint(
          size: const Size(24, 6),
          painter: _WiresPainter([
            _Wire.line(
              const Offset(1, 3),
              const Offset(23, 3),
              color: color,
              dash: dash,
              gap: gap,
            ),
          ]),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            height: 16 / 12,
            color: ApiGatewayPreview.text2,
          ),
        ),
      ],
    );
    Widget zoom(String body) => SizedBox.square(
      dimension: 34,
      child: Center(
        child: StrokeIcon(body, size: 16, color: ApiGatewayPreview.text2),
      ),
    );
    return Container(
      height: 56,
      padding: const EdgeInsets.fromLTRB(20, 0, 16, 0),
      decoration: const BoxDecoration(
        color: ApiGatewayPreview.rail,
        border: Border(bottom: BorderSide(color: ApiGatewayPreview.divider)),
      ),
      child: Row(
        spacing: 14,
        children: [
          const Expanded(
            child: Text(
              'Gateway map',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 18,
                height: 24 / 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          legend('Redirect only', ApiGatewayPreview.plain, 7, 6),
          legend('Maintenance', ApiGatewayPreview.maintenance, 2, 5),
          Container(width: 1, height: 24, color: ApiGatewayPreview.line),
          Row(
            spacing: 2,
            children: [
              zoom('<path d="M5 12h14"/>'),
              const SizedBox(
                width: 44,
                child: Text(
                  '90%',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: ApiGatewayPreview.text2,
                  ),
                ),
              ),
              zoom('<path d="M5 12h14"/><path d="M12 5v14"/>'),
              Container(
                height: 34,
                margin: const EdgeInsets.only(left: 4),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: ApiGatewayPreview.borderStrong),
                ),
                child: const Text(
                  'Fit',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          Container(
            height: 38,
            padding: const EdgeInsets.fromLTRB(12, 0, 16, 0),
            decoration: BoxDecoration(
              color: ApiGatewayPreview.lilac,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              spacing: 8,
              children: [
                StrokeIcon(
                  '<path d="M5 12h14"/><path d="M12 5v14"/>',
                  size: 18,
                  color: Color(0xFF381E72),
                  strokeWidth: 2.2,
                ),
                Text(
                  'Create route',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF381E72),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The map at its 90 % zoom, centered over its grid
class _Map extends StatelessWidget {
  static const double _zoom = 0.9;

  /// The design's world, cut so the map is at its center
  static const Size _world = Size(1440, 570);

  const _Map();

  // under the gateway, 44 apart; the routes are 248 wide with a gap of 48
  static final List<_Wire> _redirects = [
    _Wire.route(const Offset(676, 242), const Offset(424, 388)),
    _Wire.route(const Offset(720, 242), const Offset(720, 388)),
  ];
  static final _Wire _paused = _Wire.route(
    const Offset(764, 242),
    const Offset(1016, 388),
    color: ApiGatewayPreview.maintenance,
    dash: 2,
  );

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: CustomPaint(
        painter: const _GridPainter(),
        child: Stack(
          fit: StackFit.expand,
          children: [
            OverflowBox(
              minWidth: 0,
              minHeight: 0,
              maxWidth: _world.width,
              maxHeight: _world.height,
              child: Transform.scale(
                scale: _zoom,
                child: SizedBox.fromSize(
                  size: _world,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: LoopAnimation(
                          duration: const Duration(milliseconds: 900),
                          builder: (context, t, _) => CustomPaint(
                            painter: _WiresPainter(_redirects, phase: t * 13),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: CustomPaint(painter: _WiresPainter([_paused])),
                      ),
                      const Positioned(left: 500, top: 38, child: _Entry()),
                      const Positioned(left: 545, top: 130, child: _Gateway()),
                      const _PathLabel(x: 550, path: '/auth/**'),
                      const _PathLabel(x: 720, path: '/service-a/**'),
                      const _PathLabel(
                        x: 890,
                        path: '/notify/**',
                        maintenance: true,
                      ),
                      const Positioned(
                        left: 300,
                        top: 392,
                        child: _RouteCard(
                          name: 'auth',
                          description: 'Login, tokens and sessions',
                          host: 'auth.internal.url',
                        ),
                      ),
                      const Positioned(
                        left: 596,
                        top: 392,
                        child: _RouteCard(
                          name: 'service-a',
                          host: 'service-a.internal.url',
                        ),
                      ),
                      const Positioned(
                        left: 892,
                        top: 392,
                        child: _RouteCard(
                          name: 'notifications',
                          description: 'Push and email delivery',
                          host: 'notify.internal.url',
                          maintenance: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Positioned(
              left: 16,
              bottom: 12,
              child: Text(
                'Drag to move · scroll to zoom · click a route to configure it',
                style: TextStyle(
                  fontSize: 12,
                  height: 16 / 12,
                  color: ApiGatewayPreview.text4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The map's grid: lilac lines every 48, at its zoom
class _GridPainter extends CustomPainter {
  const _GridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const step = 48 * _Map._zoom;
    final paint = Paint()..color = const Color(0x0DD0BCFF);
    for (double x = 0; x < size.width; x += step) {
      canvas.drawRect(Rect.fromLTWH(x, 0, 1, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawRect(Rect.fromLTWH(0, y, size.width, 1), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _GridPainter oldDelegate) => false;
}

/// A dashed line, with its arrow when it goes to a route
class _Wire {
  final Path path;
  final Path? arrow;
  final Color color;
  final double dash;
  final double gap;

  _Wire.line(
    Offset a,
    Offset b, {
    required this.color,
    required this.dash,
    required this.gap,
  }) : path = Path()
         ..moveTo(a.dx, a.dy)
         ..lineTo(b.dx, b.dy),
       arrow = null;

  _Wire.route(
    Offset a,
    Offset b, {
    this.color = ApiGatewayPreview.plain,
    this.dash = 7,
  }) : gap = 6,
       path = Path()
         ..moveTo(a.dx, a.dy)
         ..cubicTo(a.dx, a.dy + 90, b.dx, b.dy - 90, b.dx, b.dy),
       arrow = Path()
         ..moveTo(b.dx - 6, b.dy - 9)
         ..lineTo(b.dx, b.dy)
         ..lineTo(b.dx + 6, b.dy - 9);
}

class _WiresPainter extends CustomPainter {
  final List<_Wire> wires;
  final double phase;

  const _WiresPainter(this.wires, {this.phase = 0});

  @override
  void paint(Canvas canvas, Size size) {
    for (final wire in wires) {
      final paint = Paint()
        ..color = wire.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      drawDashedPath(
        canvas,
        wire.path,
        paint,
        dash: wire.dash,
        gap: wire.gap,
        phase: phase,
      );
      if (wire.arrow case final arrow?) canvas.drawPath(arrow, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WiresPainter old) => old.phase != phase;
}

/// The public URL, and its arrow to the gateway
class _Entry extends StatelessWidget {
  const _Entry();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 440,
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: ApiGatewayPreview.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: ApiGatewayPreview.borderStrong,
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,
            children: [
              const StrokeIcon(
                ApiGatewayPreview.globe,
                size: 16,
                color: ApiGatewayPreview.text3,
              ),
              Text(
                'https://cool-api-gateway.com',
                style: ApiGatewayPreview.mono(13),
              ),
            ],
          ),
        ),
        const StrokeIcon(
          '<path d="M12 0v23"/><path d="M9 19l3 4 3-4"/>',
          size: 48,
          color: ApiGatewayPreview.text3,
          strokeWidth: 1,
        ),
      ],
    );
  }
}

/// A small outlined tag: an icon and its text, tinted when [color] is given
class _Chip extends StatelessWidget {
  final String icon;
  final String label;
  final Color? color;

  const _Chip(this.icon, this.label, {this.color});

  @override
  Widget build(BuildContext context) {
    final foreground = color ?? ApiGatewayPreview.text2;
    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 7),
      decoration: BoxDecoration(
        color: color?.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: color?.withValues(alpha: 0.5) ?? ApiGatewayPreview.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 5,
        children: [
          StrokeIcon(icon, size: 12, color: foreground, strokeWidth: 2.2),
          Text(
            label,
            style: TextStyle(fontSize: 11, height: 16 / 11, color: foreground),
          ),
        ],
      ),
    );
  }
}

/// The add-ons at the bottom of a node, over a thin line
class _AddOns extends StatelessWidget {
  final List<Widget> children;

  const _AddOns({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 33,
      padding: const EdgeInsets.only(top: 8),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: ApiGatewayPreview.divider)),
      ),
      child: Row(spacing: 6, children: children),
    );
  }
}

class _Gateway extends StatelessWidget {
  const _Gateway();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: 152,
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
      decoration: BoxDecoration(
        color: ApiGatewayPreview.raised,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: ApiGatewayPreview.borderStrong),
        boxShadow: const [
          BoxShadow(
            offset: Offset(0, 12),
            blurRadius: 32,
            color: Color(0x66000000),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Row(
              spacing: 14,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0x1FD0BCFF),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const StrokeIcon(
                    ApiGatewayPreview.mark,
                    size: 30,
                    color: ApiGatewayPreview.lilac,
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    ApiGatewayPreview.name(19),
                    const Text(
                      '3 routes · 1 in maintenance',
                      style: TextStyle(
                        fontSize: 12,
                        height: 16 / 12,
                        color: ApiGatewayPreview.text3,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const _AddOns(
            children: [
              _Chip(ApiGatewayPreview.wrench, 'Maintenance · OFF'),
              _Chip(
                ApiGatewayPreview.gauge,
                'Rate limit · ON',
                color: ApiGatewayPreview.rate,
              ),
              _Chip(ApiGatewayPreview.globe, 'CORS'),
            ],
          ),
        ],
      ),
    );
  }
}

/// The path of a route, on the middle of its wire
class _PathLabel extends StatelessWidget {
  final double x;
  final String path;
  final bool maintenance;

  const _PathLabel({
    required this.x,
    required this.path,
    this.maintenance = false,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: x,
      top: 321,
      child: FractionalTranslation(
        translation: const Offset(-0.5, -0.5),
        child: Container(
          height: 26,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: ApiGatewayPreview.rail,
            borderRadius: BorderRadius.circular(13),
            border: Border.all(
              color: maintenance
                  ? ApiGatewayPreview.maintenance
                  : ApiGatewayPreview.border,
            ),
          ),
          child: Text(
            path,
            style: ApiGatewayPreview.mono(
              12,
              color: maintenance
                  ? ApiGatewayPreview.maintenance
                  : ApiGatewayPreview.text,
            ),
          ),
        ),
      ),
    );
  }
}

/// A route; in [maintenance], a dashed orange border and its tag
class _RouteCard extends StatelessWidget {
  static const double _radius = 16;

  final String name;
  final String? description;
  final String host;
  final bool maintenance;

  const _RouteCard({
    required this.name,
    required this.host,
    this.description,
    this.maintenance = false,
  });

  @override
  Widget build(BuildContext context) {
    const small = TextStyle(fontSize: 12, height: 16 / 12);
    final card = Container(
      width: 248,
      height: 140,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      decoration: BoxDecoration(
        color: maintenance
            ? const Color(0xFF1F1916)
            : ApiGatewayPreview.surface,
        borderRadius: BorderRadius.circular(_radius),
        border: Border.all(
          color: maintenance
              ? const Color(0x00000000)
              : ApiGatewayPreview.border,
        ),
        boxShadow: const [
          BoxShadow(
            offset: Offset(0, 6),
            blurRadius: 18,
            color: Color(0x47000000),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 22 / 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (maintenance)
                Container(
                  height: 22,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: const Color(0x29FFB68A),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Row(
                    spacing: 6,
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: ApiGatewayPreview.maintenance,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const Text(
                        'MAINT',
                        style: TextStyle(
                          fontSize: 11,
                          height: 1.2,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                          color: ApiGatewayPreview.maintenance,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            description ?? 'No description',
            style: small.copyWith(
              color: description == null
                  ? ApiGatewayPreview.text4
                  : const Color(0xFFAFAFAF),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '→ $host',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ApiGatewayPreview.mono(12).copyWith(height: 16 / 12),
          ),
          const Spacer(),
          _AddOns(
            children: [
              if (maintenance)
                const _Chip(
                  ApiGatewayPreview.wrench,
                  'On',
                  color: ApiGatewayPreview.maintenance,
                )
              else
                Text(
                  'Redirect only',
                  style: small.copyWith(color: ApiGatewayPreview.text3),
                ),
            ],
          ),
        ],
      ),
    );
    if (!maintenance) return card;
    return DashedBorder(
      color: const Color(0xB3FFB68A),
      radius: _radius,
      child: card,
    );
  }
}
