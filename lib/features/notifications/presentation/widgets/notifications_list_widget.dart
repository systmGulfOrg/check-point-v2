import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';
import '../../data/models/notification_model.dart';
import '../cubit/notifications_cubit.dart';
import 'notification_card_widget.dart';

class NotificationsListWidget extends StatefulWidget {
  const NotificationsListWidget({required this.notifications, super.key});

  final List<NotificationModel> notifications;

  @override
  State<NotificationsListWidget> createState() => _NotificationsListWidgetState();
}

class _NotificationsListWidgetState extends State<NotificationsListWidget> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    if (currentScroll >= maxScroll - 200) {
      context.read<NotificationsCubit>().loadMore();
    }
  }

  Future<void> _handleNotificationTap(
    BuildContext context,
    NotificationModel notification,
  ) async {
    if (notification.readAt == null) {
      context.read<NotificationsCubit>().markRead(notification.id);
    }

    var isAdmin = false;
    if (sl.isRegistered<AuthSessionStorage>()) {
      isAdmin = await sl<AuthSessionStorage>().isCurrentRoleAdmin();
    }

    final route = PushRouteResolver.resolve(
      notification.type,
      notification.data,
      notification.key,
      isAdmin,
    );
    if (route == null || !context.mounted) return;
    await Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<NotificationsCubit>();
    final isLoadingMore = cubit.isLoadingMore;
    final itemCount = widget.notifications.length + (isLoadingMore ? 1 : 0);

    return ListView.separated(
      controller: _scrollController,
      padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
      itemCount: itemCount,
      separatorBuilder: (_, _) => hSpace(10),
      itemBuilder: (context, index) {
        if (index >= widget.notifications.length) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: const Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: AppColors.brandPrimary,
                ),
              ),
            ),
          );
        }
        final notification = widget.notifications[index];
        return NotificationCardWidget(
          typeKey: 'supervisor.notifications.info',
          titleKey: notification.title,
          messageKey: notification.body,
          isWarning: notification.readAt == null,
          onTap: () => _handleNotificationTap(context, notification),
        );
      },
    );
  }
}
