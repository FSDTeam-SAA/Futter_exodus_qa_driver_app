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

import '../../../../../core/utils/snackbar_utils.dart';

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
                  // TitleTextWidget(
                  //   title: "My Trips",
                  //   icon: Icons.calendar_today_outlined,
                  //   // schedules: schedules,
                  //   onIconTap: () => _showCustomCalendar(context),
                  // ),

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

  void _showEnhancedCalendar(
    BuildContext context,
    List<ScheduleModel> schedules,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (context) => Container(
            height: MediaQuery.of(context).size.height * 0.8,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Handle bar
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                Text('Trip Schedule Calendar', style: AppText.bodySemiBold),
                const SizedBox(height: 8),
                Text(
                  '${schedules.length} total trips scheduled',
                  style: AppText.smallRegular.copyWith(
                    color: AppColors.secondary,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(child: _buildScheduleCalendarView(context, schedules)),
              ],
            ),
          ),
    );
  }

  Widget _buildScheduleCalendarView(
    BuildContext context,
    List<ScheduleModel> schedules,
  ) {
    // Group schedules by date
    final Map<String, List<ScheduleModel>> schedulesByDate = {};
    for (final schedule in schedules) {
      final dateKey =
          '${schedule.date.year}-${schedule.date.month}-${schedule.date.day}';
      schedulesByDate[dateKey] = schedulesByDate[dateKey] ?? [];
      schedulesByDate[dateKey]!.add(schedule);
    }

    return ListView.builder(
      itemCount: schedulesByDate.keys.length,
      itemBuilder: (context, index) {
        final dateKey = schedulesByDate.keys.elementAt(index);
        final dateSchedules = schedulesByDate[dateKey]!;
        final date = dateSchedules.first.date;

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            iconColor: AppColors.secondary,
            collapsedIconColor: AppColors.secondary,
            title: Text(
              '${date.day}/${date.month}/${date.year}',
              style: AppText.bodySemiBold,
            ),
            subtitle: Text(
              '${dateSchedules.length} trip(s)',
              style: AppText.smallRegular.copyWith(color: AppColors.secondary),
            ),
            children:
                dateSchedules
                    .map(
                      (schedule) => ListTile(
                        leading: Icon(
                          Icons.directions_bus,
                          color: AppColors.secondary,
                        ),
                        title: Text(
                          '${schedule.source} → ${schedule.destination}',
                          style: AppText.bodyRegular,
                        ),
                        subtitle: Text(
                          '${schedule.departureTime} - ${schedule.arrivalTime}',
                          style: AppText.bodyRegular,
                        ),
                        trailing: Text(
                          '${schedule.totalSeatBooked}/${schedule.totalSeat}',
                          style: AppText.smallMedium,
                        ),
                        onTap: () {
                          Navigator.pop(context);
                          // Navigate to trip details or filter by this specific trip
                        },
                      ),
                    )
                    .toList(),
          ),
        );
      },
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

        // Update the TitleTextWidget to include schedules
        return Column(
          children: [
            // Move TitleTextWidget here and pass schedules
            TitleTextWidget(
              title: "My Trips",
              icon: Icons.calendar_today_outlined,
              schedules: schedules, // Pass the schedules here
              onIconTap: () => _showEnhancedCalendar(context, schedules),
            ),
            const SizedBox(height: 16),

            // Show loading indicator while building schedule tiles
            if (schedules.isEmpty)
              const Center(child: CircularProgressIndicator())
            else
              ...schedules.map(
                (schedule) => Column(
                  children: [
                    _buildScheduleTile(schedule),
                    if (schedules.last != schedule) Gap.h16,
                  ],
                ),
              ),
          ],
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

          if (schedule.totalSeatBooked == 0 && mounted) {
            SnackbarUtils.showSnackbar(
              context,
              message: 'No passengers booked for this trip yet',
              type: SnackbarType.info,
            );
          }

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
                                Text(schedule.arrivalTime),
                                Gap.w8,
                                Image.asset(
                                  height: 15,
                                  "assets/icons/from_to.png",
                                ),
                                Gap.w8,
                                Text(schedule.departureTime),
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
          ///`?` [Todo: Check if need]
          // ListTile(
          //   leading: Image.asset(
          //     "assets/icons/password.png",
          //     width: 18,
          //     height: 18,
          //     color: AppColors.secondary,
          //   ),
          //   title: Text('Change Password', style: AppText.smallMedium),
          //   onTap: () {
          //     Navigator.pop(context); // Close the drawer
          //     NavigationService().sailTo(AppRoutes.changePassword);
          //   },
          // ),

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
