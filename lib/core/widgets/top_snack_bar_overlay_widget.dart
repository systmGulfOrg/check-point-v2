import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../styles/app_colors.dart';
import '../styles/app_text_styles.dart';

class TopSnackBarOverlayWidget extends StatefulWidget {
  const TopSnackBarOverlayWidget({
    required this.message,
    required this.backgroundColor,
    required this.textColor,
    required this.onDismiss,
    this.accentColor = AppColors.brandPrimary,
    this.duration = const Duration(seconds: 3),
    this.icon,
    super.key,
  });

  final String message;
  final Color backgroundColor;
  final Color textColor;
  final Color accentColor;
  final Duration duration;
  final IconData? icon;
  final VoidCallback onDismiss;

  @override
  State<TopSnackBarOverlayWidget> createState() =>
      TopSnackBarOverlayWidgetState();
}

class TopSnackBarOverlayWidgetState extends State<TopSnackBarOverlayWidget>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final AnimationController _progressController;
  late final Animation<Offset> _offsetAnimation;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _progressController = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, -0.7),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
    _progressController.reverse(from: 1.0);
  }

  @override
  void dispose() {
    _controller.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        bottom: false,
        child: SlideTransition(
          position: _offsetAnimation,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
              child: Material(
                color: AppColors.transparent,
                child: Dismissible(
                  key: UniqueKey(),
                  direction: DismissDirection.up,
                  onDismissed: (_) => widget.onDismiss(),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18.r),
                    child: Container(
                      decoration: BoxDecoration(
                        color: widget.backgroundColor,
                        borderRadius: BorderRadius.circular(18.r),
                        border: Border.all(
                          color: widget.textColor.withValues(alpha: 0.08),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.brandInk.withValues(alpha: 0.28),
                            blurRadius: 18,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 12.h,
                            ),
                            child: Row(
                              children: [
                                if (widget.icon != null) ...[
                                  Container(
                                    width: 32.r,
                                    height: 32.r,
                                    decoration: BoxDecoration(
                                      color: widget.accentColor.withValues(
                                        alpha: 0.16,
                                      ),
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                    child: Icon(
                                      widget.icon,
                                      color: widget.accentColor,
                                      size: 19.r,
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                ],
                                Expanded(
                                  child: Text(
                                    widget.message,
                                    style: AppTextStyles.font13SemiBold.copyWith(
                                      color: widget.textColor,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                InkWell(
                                  onTap: widget.onDismiss,
                                  borderRadius: BorderRadius.circular(8.r),
                                  child: Padding(
                                    padding: EdgeInsets.all(4.r),
                                    child: Icon(
                                      Icons.close_rounded,
                                      color: widget.textColor.withValues(
                                        alpha: 0.65,
                                      ),
                                      size: 17.r,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          AnimatedBuilder(
                            animation: _progressController,
                            builder: (context, _) {
                              return LinearProgressIndicator(
                                value: _progressController.value,
                                minHeight: 2.5.h,
                                backgroundColor: AppColors.transparent,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  widget.accentColor,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
