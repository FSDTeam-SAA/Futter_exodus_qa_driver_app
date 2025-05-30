import 'package:exodus_diver/core/constants/app/app_colors.dart';
import 'package:exodus_diver/core/constants/app/app_gap.dart';
import 'package:exodus_diver/core/constants/app/app_sizes.dart';
import 'package:exodus_diver/core/di/service_locator.dart';
import 'package:exodus_diver/core/routes/app_routes.dart';
import 'package:exodus_diver/core/services/navigation_service.dart';
import 'package:exodus_diver/core/theme/text_style.dart';
import 'package:exodus_diver/core/utils/debug_logger.dart';
import 'package:exodus_diver/core/utils/extensions/string_extensions.dart';
import 'package:exodus_diver/data/models/auth/user_data_response.dart';
import 'package:exodus_diver/data/models/driver/schedule_model.dart';
import 'package:exodus_diver/presentation/screens/driver/home/controller/get_list_of_schedule_controller.dart';
import 'package:exodus_diver/presentation/screens/driver/home/controller/trip_details_controller.dart';
import 'package:exodus_diver/presentation/screens/home/controller/home_controller.dart';
import 'package:exodus_diver/presentation/screens/profile/controllers/profile_controller.dart';
import 'package:exodus_diver/presentation/theme/app_styles.dart';
import 'package:exodus_diver/presentation/widgets/build_title.dart';
import 'package:exodus_diver/presentation/widgets/custom_cached_image.dart';
import 'package:flutter/material.dart';

class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> with RouteAware {
  final _controller = sl<HomeController>();
  final profileController = sl<ProfileController>();
  final _getListOfScheduleController = sl<GetListOfScheduleController>();
  final _tripDetailsController = sl<TripDetailsController>();

  @override
  void initState() {
    super.initState();
    _controller.getUserData();
  }

  @override
  void dispose() {
    _controller.dispose();
    // _getListOfScheduleController.dispose();
    super.dispose();
  }

  @override
  void didPopNext() {
    // _controller.getUserData();
    _getListOfScheduleController.fetchSchedules();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      drawer: _buildDrawer(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Get screen dimensions
          final screenWidth = constraints.maxWidth;
          final isMobile = screenWidth < 600;

          return ValueListenableBuilder<UserData?>(
            valueListenable: _controller.scheduledNotifier,

            builder: (context, value, _) {
              if (value == null) {
                return Center(child: CircularProgressIndicator());
              }
              return ListView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 0 : screenWidth * 0.1,
                  vertical: 16.0,
                ),
                children: [
                  /// [Title Text Widget]
                  TitleTextWidget(
                    title: "My Trips",
                    icon: Icons.calendar_today_outlined,
                  ),

                  /// [Scheduled]
                  ///
                  _buildScheduledCard(),
                  // Gap.bottomAppBarGap,
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildScheduledCard() {
    return FutureBuilder<List<ScheduleModel>>(
      future: _getListOfScheduleController.fetchSchedules(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("No schedules available."));
        }

        final schedules = snapshot.data!;
        return Column(
          children:
              schedules
                  .map(
                    (schedule) => Column(
                      children: [
                        _buildScheduleTile(schedule),
                        if (schedules.last != schedule) Gap.h16,
                      ],
                    ),
                  )
                  .toList(),
        );
      },
    );
  }

  Widget _buildScheduleTile(ScheduleModel schedule) {
    return GestureDetector(
      onTap: () async {
        try {
          final data = await _tripDetailsController.fetchTripDetails(
            schedule.busId,
            schedule.source,
            schedule.destination,
            schedule.date.toString(),
            schedule.departureTime,
          );

          if (data.isNotEmpty) {
            NavigationService().sailTo(
              AppRoutes.tripDetails,
              arguments: {'schedule': schedule, 'tripDetails': data},
            );
          } else {
            // ScaffoldMessenger.of(context).showSnackBar(
            //   SnackBar(
            //     content: Text("No trip details found for this schedule."),
            //   ),
            // );
          }
        } catch (e) {
          dPrint(e);
        }

        // NavigationService().sailTo(
        //   AppRoutes.tripDetails,
        //   arguments: schedule,
        // );
      },
      child: Padding(
        padding: AppSizes.paddingAllExtraMedium,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: AppSizes.borderRadiusMedium,
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 4.0),
            child: Container(
              decoration: AppDecorations.card,
              child: Padding(
                padding: AppSizes.paddingAllRegular,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.access_time, color: AppColors.secondary),
                            Gap.w8,

                            Row(
                              children: [
                                Text(schedule.departureTime),
                                Gap.w8,
                                Image.asset(
                                  height: 15,
                                  "assets/icons/from_to.png",
                                ),
                                Gap.w8,
                                Text(schedule.arrivalTime),
                              ],
                            ),
                            // Text(
                            //   '${schedule.departureTime}

                            //    ${schedule.arrivalTime}',
                            //   style: AppText.bodySemiBold,
                            // ),
                          ],
                        ),
                        const Spacer(),
                        _goldButton("Scheduled"),
                      ],
                    ),

                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          color: AppColors.secondary,
                        ),
                        Gap.w8,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              schedule.source.capitalizeFirstOfEach,
                              style: AppText.bodySemiBold,
                            ),
                            Image.asset(
                              height: 15,
                              "assets/icons/destination_lines.png",
                            ),
                            Text(
                              schedule.destination.capitalizeFirstOfEach,
                              style: AppText.bodySemiBold,
                            ),
                          ],
                        ),
                      ],
                    ),

                    Gap.h24,

                    Row(
                      children: [
                        Icon(Icons.group_outlined, color: AppColors.secondary),
                        Gap.w8,
                        Text(
                          "${schedule.totalSeatBooked}/${schedule.totalSeat} Passengers",
                          style: AppText.bodySemiBold,
                        ),
                      ],
                    ),

                    Gap.h8,

                    Row(
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.group_outlined,
                              color: AppColors.secondary,
                            ),
                            Gap.w8,
                            Text(
                              "${schedule.totalStandingBooked}/${schedule.totalStanding} Standing Passengers",
                              style: AppText.bodySemiBold,
                            ),
                          ],
                        ),
                        const Spacer(),
                        Icon(Icons.arrow_forward, color: AppColors.secondary),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _goldButton(String text) {
    return Container(
      padding: AppSizes.paddingAllSmall,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: AppColors.primaryGradient,
      ),
      child: Text(
        text.capitalizeFirstLetter(),
        style: AppText.tinyRegular.copyWith(color: AppColors.background),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Drawer Header
          ValueListenableBuilder<UserData?>(
            valueListenable: _controller.scheduledNotifier,
            builder: (context, userData, _) {
              return DrawerHeader(
                decoration: BoxDecoration(
                  color: AppColors.secondary, // Use your app's primary color
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomCachedImage.avatarLarge(
                      userData?.user.avatar.url ?? '',
                    ),
                    Gap.h16,
                    Text(
                      userData?.user.name.capitalizeFirstOfEach ?? 'User Name',
                      style: AppText.bodySemiBold.copyWith(
                        color: AppColors.background,
                      ),
                    ),
                    Text(
                      userData?.user.username.startsWithAt ?? "@username",
                      style: AppText.smallRegular.copyWith(
                        color: AppColors.background,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          /// [Change Password] ListTile
          ///
          ListTile(
            leading: Image.asset(
              "assets/icons/password.png",
              width: 18,
              height: 18,
              color: AppColors.secondary,
            ),
            title: Text('Change Password', style: AppText.smallMedium),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              NavigationService().sailTo(AppRoutes.changePassword);
            },
          ),

          /// [About App] ListTile
          ///
          ListTile(
            leading: Image.asset(
              "assets/icons/about.png",
              width: 18,
              height: 18,
              color: AppColors.secondary,
            ),
            title: Text('About App', style: AppText.smallMedium),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              NavigationService().sailTo(AppRoutes.aboutApp);
            },
          ),

          /// [Privacy Policy] ListTile
          ///
          ListTile(
            leading: Image.asset(
              "assets/icons/privacy.png",
              width: 18,
              height: 18,
              color: AppColors.secondary,
            ),
            title: Text('Privacy Policy', style: AppText.smallMedium),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              NavigationService().sailTo(AppRoutes.privacyPolicy);
            },
          ),

          /// [Term & Condition] ListTile
          ///
          ListTile(
            leading: Image.asset(
              "assets/icons/terms.png",
              width: 18,
              height: 18,
              color: AppColors.secondary,
            ),
            title: Text('Term & Condition', style: AppText.smallMedium),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              NavigationService().sailTo(AppRoutes.termsAndCondition);
            },
          ),

          /// [Log Out] ListTile
          ///
          ListTile(
            leading: Image.asset(
              "assets/icons/logout.png",
              width: 18,
              height: 18,
              color: AppColors.error,
            ),
            title: Text('Log Out', style: TextStyle(color: AppColors.error)),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              profileController.logout();
            },
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: ValueListenableBuilder<UserData?>(
        valueListenable: _controller.scheduledNotifier,
        builder: (context, userData, _) {
          return AppBar(
            // leadingWidth: 60.0,
            // leading: Builder(
            //   builder: (context) {
            //     return IconButton(
            //       padding: EdgeInsets.zero,
            //       icon: Padding(
            //         padding: const EdgeInsets.only(left: 18.0),
            //         child: CustomCachedImage.avatarSmall(
            //           userData?.user.avatar.url ?? '',
            //         ),
            //       ),
            //       onPressed: () {
            //         Scaffold.of(context).openDrawer();
            //       },
            //     );
            //   },
            // ),
            title: Row(
              children: [
                CustomCachedImage.avatarSmall(userData?.user.avatar.url ?? ''),
                Gap.w12,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userData?.user.name.capitalizeFirstOfEach ?? 'User Name',
                      style: AppText.bodySemiBold.copyWith(
                        color: AppColors.secondary,
                      ),
                    ),
                    Text(
                      userData?.user.username.startsWithAt ?? "@username",
                      style: AppText.smallRegular,
                    ),
                  ],
                ),
              ],
            ),
            // actions: [
            //   InkWell(
            //     child: const Icon(
            //       Icons.notifications_none_outlined,
            //       color: AppColors.secondary,
            //     ),
            //     onTap: () {
            //       NavigationService().sailTo(AppRoutes.notification);
            //     },
            //   ),
            //   const SizedBox(width: 18.0),
            // ],
          );
        },
      ),
    );
  }
}
