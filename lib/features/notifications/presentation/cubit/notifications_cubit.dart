import 'package:check_point_v2/core/core.dart';
import '../../domain/repos/notifications_repo.dart';
import 'notifications_state.dart';

class NotificationsCubit extends SafeCubit<NotificationsState> {
  NotificationsCubit({required this.notificationsRepo})
    : super(const NotificationsState.initial());

  final NotificationsRepo notificationsRepo;
  int _pageIndex = 0;
  bool _hasMore = true;
  bool _isLoadingMore = false;

  bool get hasMore => _hasMore;
  bool get isLoadingMore => _isLoadingMore;

  Future<void> load() async {
    _pageIndex = 0;
    _hasMore = true;
    _isLoadingMore = false;
    emit(const NotificationsState.loading());
    final result = await notificationsRepo.getNotifications(
      index: 0,
      itemCount: 50,
    );
    result.when(
      success: (page) {
        if (page.items.isEmpty || page.items.length < 50) {
          _hasMore = false;
        }
        safeEmit(NotificationsState.success(page.items, page.unreadCount));
      },
      failure: (failure) =>
          safeEmit(NotificationsState.error(failure.messageKey)),
    );
  }

  Future<void> loadMore() async {
    if (!_hasMore || _isLoadingMore) return;
    final current = state;
    if (current is! NotificationsSuccess) return;

    _isLoadingMore = true;
    final nextIndex = _pageIndex + 1;
    final result = await notificationsRepo.getNotifications(
      index: nextIndex,
      itemCount: 50,
    );
    result.when(
      success: (page) {
        _isLoadingMore = false;
        if (page.items.isEmpty || page.items.length < 50) {
          _hasMore = false;
        }
        _pageIndex = nextIndex;
        final merged = [...current.notifications, ...page.items];
        safeEmit(NotificationsState.success(merged, page.unreadCount));
      },
      failure: (_) {
        _isLoadingMore = false;
      },
    );
  }

  Future<void> markRead(String id) async {
    final result = await notificationsRepo.markRead(id);
    result.when(
      success: (_) {
        final current = state;
        if (current is NotificationsSuccess) {
          final updated = current.notifications.map((n) {
            if (n.id == id && n.readAt == null) {
              return n.copyWith(readAt: DateTime.now());
            }
            return n;
          }).toList();
          final newUnread = (current.unreadCount - 1).clamp(
            0,
            current.notifications.length,
          );
          safeEmit(NotificationsState.success(updated, newUnread));
        }
      },
      failure: (failure) {
        AppLogger.error(
          'Failed to mark notification as read: ${failure.messageKey}',
        );
      },
    );
  }

  Future<void> markAllRead() async {
    final result = await notificationsRepo.markAllRead();
    result.when(
      success: (_) {
        final current = state;
        if (current is NotificationsSuccess) {
          final now = DateTime.now();
          final updated = current.notifications.map((n) {
            if (n.readAt == null) {
              return n.copyWith(readAt: now);
            }
            return n;
          }).toList();
          safeEmit(NotificationsState.success(updated, 0));
        }
      },
      failure: (failure) {
        AppLogger.error(
          'Failed to mark all notifications as read: ${failure.messageKey}',
        );
      },
    );
  }
}
