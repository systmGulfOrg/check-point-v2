import 'package:check_point_v2/features/admin/presentation/cubit/pending_devices/admin_pending_devices_state.dart';
import 'package:check_point_v2/features/admin/presentation/cubit/pending_devices/admin_pending_devices_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:check_point_v2/core/core.dart';
import 'package:check_point_v2/features/auth/presentation/cubit/profile/auth_profile_cubit.dart';
import 'package:check_point_v2/features/auth/presentation/widgets/role_switch_dialog_widget.dart';

class AdminTopBarWidget extends StatelessWidget {
  const AdminTopBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: AppColors.border),
          ),
          child: Image.asset(
            AppAssets.logo,
            height: 36.h,
            fit: BoxFit.contain,
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            BlocBuilder<AuthProfileCubit, AuthProfileState>(
              builder: (context, state) {
                return switch (state) {
                  AuthProfileSuccess(:final roles, :final role)
                      when roles.length > 1 =>
                    Padding(
                      padding: EdgeInsetsDirectional.only(end: 8.w),
                      child: Container(
                        height: 40.r,
                        decoration: BoxDecoration(
                          color: AppColors.softBrandBackground,
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: AppColors.brandPrimary.withValues(
                              alpha: 0.3,
                            ),
                          ),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => RoleSwitchDialogWidget.show(
                              context,
                              currentRole: role,
                              availableRoles: roles,
                            ),
                            borderRadius: BorderRadius.circular(20.r),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.swap_horiz_rounded,
                                    color: AppColors.brandPrimary,
                                    size: 18.r,
                                  ),
                                  wSpace(4),
                                  Text(
                                    role,
                                    style: AppTextStyles.font12Bold.copyWith(
                                      color: AppColors.brandPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  _ => const SizedBox.shrink(),
                };
              },
            ),
            Container(
              width: 40.r,
              height: 40.r,
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.shadow,
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child:
                  BlocBuilder<
                    AdminPendingDevicesCubit,
                    AdminPendingDevicesState
                  >(
                    builder: (context, state) {
                      final pendingCount = state.maybeWhen(
                        success: (devices) => devices.length,
                        orElse: () => 0,
                      );

                      return Badge(
                        isLabelVisible: pendingCount > 0,
                        label: Text(pendingCount.toString()),
                        backgroundColor: AppColors.error,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.adminPendingDevices,
                            );
                          },
                          icon: Icon(
                            Icons.notifications_none_rounded,
                            color: AppColors.brandInk,
                            size: 20.r,
                          ),
                        ),
                      );
                    },
                  ),
            ),
          ],
        ),
      ],
    );
  }
}
