import 'dart:convert';

import 'package:exodus_diver/core/constants/app/app_colors.dart';
import 'package:exodus_diver/core/constants/app/app_gap.dart';
import 'package:exodus_diver/core/constants/app/app_sizes.dart';
import 'package:exodus_diver/core/routes/app_routes.dart';
import 'package:exodus_diver/core/services/navigation_service.dart';
import 'package:exodus_diver/core/theme/text_style.dart';
import 'package:exodus_diver/core/utils/debug_logger.dart';
import 'package:exodus_diver/core/utils/extensions/string_extensions.dart';
import 'package:exodus_diver/data/models/driver/schedule_model.dart';
import 'package:exodus_diver/data/models/driver/trip_details_model.dart';
import 'package:exodus_diver/presentation/theme/app_styles.dart';
import 'package:flutter/material.dart';

import '../../../../../core/di/service_locator.dart';
import '../../../../../core/services/location_service.dart';

class TripDetailsScreen extends StatefulWidget {
  final List<TripDetailsModel> tripDetails;
  final ScheduleModel schedule;
  const TripDetailsScreen({
    super.key,
    required this.tripDetails,
    required this.schedule,
  });

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen>
    with TickerProviderStateMixin {
  late ScheduleModel schedule;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    schedule = widget.schedule;
    // Initialize location service
    _initLocationService();
  }

  Future<void> _initLocationService() async {
    await sl<LocationService>().init(widget.schedule.busId);
  }

  @override
  Widget build(BuildContext context) {
    List<TripDetailsModel> passengers =
        widget.tripDetails
            .where((t) => t.seatNumber.toLowerCase() != 'standing')
            .toList();
    List<TripDetailsModel> standing =
        widget.tripDetails
            .where((t) => t.seatNumber.toLowerCase() == 'standing')
            .toList();
    // final seatedPassengers =
    //     widget.tripDetails.where((trip) => trip.seatNumber.isNotEmpty).toList();
    // final standingPassengers =
    //     widget.tripDetails.where((trip) => trip.seatNumber.isEmpty).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Trip Details')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildScheduleTile(schedule),

            Gap.h16,

            _shareAndMapButton(),

            Gap.h16,

            tabPassengersAndStanding(passengers, standing),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleTile(ScheduleModel schedule) {
    return Padding(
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
                      Text(
                        "Bus Info : ${schedule.busName} (${schedule.busNumber})",
                        style: AppText.bodySemiBold,
                      ),
                    ],
                  ),

                  Gap.h8,
                  Divider(color: AppColors.secondary, thickness: 0.5),

                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Capacity", style: AppText.smallRegular),
                          Gap.h8,
                          Text(
                            "${schedule.totalSeatBooked}/${schedule.totalSeat}",
                            style: AppText.smallRegular,
                          ),
                        ],
                      ),

                      const Spacer(),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Standing Capacity",
                            style: AppText.smallRegular,
                          ),
                          Gap.h8,
                          Text(
                            "${schedule.totalStandingBooked}/${schedule.totalStanding} ",
                            style: AppText.bodySemiBold,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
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

  Widget _shareAndMapButton() {
    return Padding(
      padding: AppSizes.paddingHorizontalExtraMedium,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              NavigationService().sailTo(AppRoutes.scanPassenger);
            },
            child: _containerButton(Icons.qr_code, "Scan QR Code"),
          ),
          _containerButton(Icons.map_outlined, 'View Route Map'),
        ],
      ),
    );
  }

  Widget _containerButton(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.secondary, // Adjust color to match your design
        borderRadius: AppSizes.borderRadiusMedium,
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.background, size: 32),
            Gap.h8,
            Text(
              label,
              style: AppText.bodyRegular.copyWith(color: AppColors.background),
            ),
          ],
        ),
      ),
    );
  }

  Widget tabPassengersAndStanding(
    List<TripDetailsModel> tripDetails,
    List<TripDetailsModel> standingList,
  ) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.card,
      child: Column(
        children: [
          // Tab Bar
          TabBar(
            controller: _tabController,
            indicator: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(8),
            ),
            dividerColor: Colors.transparent,
            labelColor: AppColors.background,
            unselectedLabelColor: AppColors.secondary,
            tabs: const [Tab(text: 'Passengers'), Tab(text: 'Standing')],
            indicatorSize: TabBarIndicatorSize.tab,
          ),

          Gap.h16,

          // Seat capacity display
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Seat Capacity', style: AppText.bodyRegular),
          ),

          Gap.h22,

          // Tab content - Removed Expanded and replaced with SizedBox with fixed height
          SizedBox(
            height:
                MediaQuery.of(context).size.height *
                0.4, // Adjust height dynamically based on device size
            child: TabBarView(
              controller: _tabController,
              children: [
                buildPassengerList(tripDetails),
                buildStandingList(standingList),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPassengerList(List<TripDetailsModel> tripDetails) {
    return ListView.builder(
      itemCount: tripDetails.length,
      itemBuilder: (context, index) {
        return buildListTile(
          tripDetails[index].busNumber.name,
          tripDetails[index].source,
          tripDetails[index].status,
        );
      },
    );
  }

  Widget buildStandingList(List<TripDetailsModel> tripDetails) {
    return ListView.builder(
      itemCount: tripDetails.length,
      itemBuilder: (context, index) {
        return buildListTile(
          tripDetails[index].busNumber.name,
          tripDetails[index].source,
          tripDetails[index].status,
        );
      },
    );
  }

  Widget buildListTile(String name, String stop, String status) {
    IconData icon;

    switch (status) {
      case 'running':
        icon = Icons.check;
        break;

      case 'pending':
        icon = Icons.access_time;
        break;

      default:
        icon = Icons.help_outline;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Name and stop
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: AppText.smallMedium,
                overflow: TextOverflow.ellipsis,
              ),
              Gap.h8,
              Text(stop, style: AppText.tinyRegular),
            ],
          ),

          // Status
          Row(
            children: [
              Icon(icon, color: AppColors.secondary, size: 16),
              const SizedBox(width: 6),
              Text(status, style: AppText.tinyRegular),
            ],
          ),
        ],
      ),
    );
  }
}
