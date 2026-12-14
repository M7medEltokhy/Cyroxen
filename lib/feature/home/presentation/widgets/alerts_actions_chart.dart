import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../src/core/theme/app_colors.dart';
import '../../data/home_mock_data.dart';

/// Grouped bar chart for "Alerts & actions" (12 × 2h bins).
/// Cyan = alerts, purple = actions, with grid lines at 0/3/5 and
/// hour labels under bins 0/4/8/12.
class AlertsActionsChart extends StatelessWidget {
  const AlertsActionsChart({super.key, required this.bins});

  final List<TimelineBin> bins;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250.h,
      child: CustomPaint(
        size: Size.infinite,
        painter: _BinsPainter(bins: bins, colors: AppColors.of(context)),
      ),
    );
  }
}

class _BinsPainter extends CustomPainter {
  _BinsPainter({required this.bins, required this.colors});

  final List<TimelineBin> bins;
  final AppColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 34 || size.height <= 28) return;

    const labelGap = 22.0;
    final chartRect = Rect.fromLTWH(
      34,
      4,
      size.width - 34,
      size.height - labelGap - 6,
    );

    var peak = 5;
    for (final bin in bins) {
      peak = math.max(peak, math.max(bin.alerts, bin.actions));
    }
    final maxTick = peak;
    final midTick = (maxTick / 2).ceil();

    // Horizontal grid lines + y labels.
    final grid = Paint()
      ..strokeWidth = 1
      ..color = colors.border;
    final labelStyle = TextStyle(
      fontSize: 12,
      color: colors.textSecondary,
      fontWeight: FontWeight.w600,
    );
    for (final tick in [maxTick, midTick, 0]) {
      final y = chartRect.bottom - chartRect.height * tick / maxTick;
      canvas.drawLine(Offset(chartRect.left, y), Offset(chartRect.right, y), grid);
      final tp = TextPainter(
        text: TextSpan(text: '$tick', style: labelStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
        canvas,
        Offset(math.max(0, chartRect.left - tp.width - 8), y - tp.height / 2),
      );
    }

    // X labels helper: 00 / 08 / 16 / 24 UTC.
    void xLabel(String text, double centerX) {
      final tp = TextPainter(
        text: TextSpan(text: text, style: labelStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
        canvas,
        Offset(
          (centerX - tp.width / 2).clamp(0.0, size.width - tp.width),
          chartRect.bottom + 6,
        ),
      );
    }

    if (bins.isEmpty) {
      final emptyTp = TextPainter(
        text: TextSpan(
          text: 'No activity data',
          style: labelStyle.copyWith(fontWeight: FontWeight.w500),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      emptyTp.paint(
        canvas,
        Offset(
          chartRect.center.dx - emptyTp.width / 2,
          chartRect.center.dy - emptyTp.height / 2,
        ),
      );
      xLabel('00', chartRect.left + 8);
      xLabel('08', chartRect.left + chartRect.width / 3);
      xLabel('16', chartRect.left + chartRect.width * 2 / 3);
      xLabel('24 UTC', chartRect.right - 16);
      return;
    }

    // Grouped bars.
    const barWidth = 7.0;
    const barGap = 3.0;
    const groupGap = 4.0;
    final groupWidth = barWidth * 2 + barGap;
    final slot = (chartRect.width - groupGap) / bins.length;

    final alertPaint = Paint()..color = colors.dataNetworkTraffic;
    final actionPaint = Paint()..color = colors.dataSuspiciousActivity;

    for (var i = 0; i < bins.length; i++) {
      final bin = bins[i];
      final groupLeft = chartRect.left + i * slot + groupGap / 2;
      final alertH = chartRect.height * bin.alerts / maxTick;
      final actionH = chartRect.height * bin.actions / maxTick;
      final bottom = chartRect.bottom;

      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(groupLeft, bottom - alertH, barWidth, alertH),
          topLeft: const Radius.circular(3),
          topRight: const Radius.circular(3),
        ),
        alertPaint,
      );
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(groupLeft + barWidth + barGap, bottom - actionH,
              barWidth, actionH),
          topLeft: const Radius.circular(3),
          topRight: const Radius.circular(3),
        ),
        actionPaint,
      );
    }

    final n = bins.length;
    xLabel('00', chartRect.left + slot * 0 + groupWidth / 2);
    xLabel('08', chartRect.left + slot * (n / 3) + groupWidth / 2);
    xLabel('16', chartRect.left + slot * (2 * n / 3) + groupWidth / 2);
    xLabel('24 UTC', chartRect.left + slot * n - 4);
  }

  @override
  bool shouldRepaint(covariant _BinsPainter oldDelegate) =>
      oldDelegate.bins != bins || oldDelegate.colors != colors;
}

/// Legend row below the chart.
class ChartLegend extends StatelessWidget {
  const ChartLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    Widget item(Color color, String label) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12.r,
          height: 12.r,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          label,
          style: TextStyle(fontSize: 15.sp, color: c.textPrimary),
        ),
      ],
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        item(c.dataNetworkTraffic, 'Alerts'),
        SizedBox(width: 32.w),
        item(c.dataSuspiciousActivity, 'Actions'),
      ],
    );
  }
}
