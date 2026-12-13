
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_nest/add_session_sheet.dart';
import 'package:study_nest/controller/session_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  SessionController controller =
      Get.find<SessionController>();

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FA),

      body: SafeArea(
        child: GetBuilder<SessionController>(
          builder: (controller) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(width * 0.05),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF41358C),
                        Color(0xFF6250C7),
                        Color(0xFF9480E9),
                      ],
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height * 0.035),

                      Text(
                        'StudyNest',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: width * 0.035,
                        ),
                      ),

                      SizedBox(height: height * 0.005),

                      Text(
                        'Hello, Taba!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.065,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        'You have ${controller.pendingSessions} sessions planned.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: width * 0.032,
                        ),
                      ),

                      SizedBox(height: height * 0.025),

                      // Dynamic statistics
                      Row(
                        children: [
                          Expanded(
                            child: summaryCard(
                              controller.totalSessions.toString(),
                              'Total',
                              width,
                            ),
                          ),

                          SizedBox(width: width * 0.025),

                          Expanded(
                            child: summaryCard(
                              controller.pendingSessions.toString(),
                              'Pending',
                              width,
                            ),
                          ),

                          SizedBox(width: width * 0.025),

                          Expanded(
                            child: summaryCard(
                              controller.doneSessions.toString(),
                              'Done',
                              width,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: height * 0.025),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.045,
                  ),
                  child: Text(
                    'Upcoming sessions',
                    style: TextStyle(
                      fontSize: width * 0.045,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),

                SizedBox(height: height * 0.015),

                // Dynamic session list
                Expanded(
                  child: controller.sessions.isEmpty
                      ? const Center(
                          child: Text(
                            'No study sessions yet',
                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: EdgeInsets.only(
                            left: width * 0.045,
                            right: width * 0.045,
                            bottom: 80,
                          ),

                          itemCount: controller.sessions.length,

                          itemBuilder: (context, index) {
                            final session =
                                controller.sessions[index];

                            bool isDone = session.isDone;

                            return Container(
                              margin: EdgeInsets.only(
                                bottom: height * 0.018,
                              ),

                              padding: EdgeInsets.all(
                                width * 0.04,
                              ),

                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                    BorderRadius.circular(22),

                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 10,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),

                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                children: [
                                  // Title and status
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          session.title,
                                          style: TextStyle(
                                            fontSize: width * 0.039,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ),

                                      InkWell(
                                        onTap: () {
                                          controller.changeStatus(index);
                                        },

                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: width * 0.025,
                                            vertical: height * 0.005,
                                          ),

                                          decoration: BoxDecoration(
                                            color: isDone
                                                ? const Color(0xFFDDF5E8)
                                                : const Color(0xFFFFF0C7),

                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),

                                          child: Text(
                                            isDone ? 'Done' : 'Pending',

                                            style: TextStyle(
                                              fontSize: width * 0.028,
                                              fontWeight: FontWeight.w600,

                                              color: isDone
                                                  ? const Color(0xFF26845B)
                                                  : const Color(0xFF96701D),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  SizedBox(height: height * 0.006),

                                  // Description
                                  Text(
                                    session.description,
                                    style: TextStyle(
                                      fontSize: width * 0.032,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),

                                  SizedBox(height: height * 0.008),

                                  // Date and time
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_today_outlined,
                                        size: width * 0.035,
                                        color: Colors.grey,
                                      ),

                                      SizedBox(width: width * 0.015),

                                      Text(
                                        controller.formatDate(
                                          DateTime.parse(session.date),
                                        ),

                                        style: TextStyle(
                                          fontSize: width * 0.030,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),

                                      SizedBox(width: width * 0.035),

                                      Icon(
                                        Icons.access_time,
                                        size: width * 0.035,
                                        color: Colors.grey,
                                      ),

                                      SizedBox(width: width * 0.015),

                                      Text(
                                        session.time,
                                        style: TextStyle(
                                          fontSize: width * 0.030,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),

                                      const Spacer(),

                                      // Delete session
                                      InkWell(
                                        onTap: () {
                                          Get.defaultDialog(
                                            title: 'Delete session',
                                            middleText:
                                                'Are you sure?',
                                            textConfirm: 'Delete',
                                            textCancel: 'Cancel',
                                            confirmTextColor: Colors.white,
                                            buttonColor:
                                                const Color(0xFF6250C7),

                                            onConfirm: () async {
                                              await controller.deleteSession(index);
                                              Get.back();
                                            },
                                          );
                                        },

                                        child: Icon(
                                          Icons.delete_outline,
                                          size: width * 0.05,
                                          color: Colors.red,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),

      // Add session button
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFF4AC3D),
        shape: const CircleBorder(),

        onPressed: () {
          controller.resetForm();

          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,

            builder: (context) {
              return const AddSessionSheet();
            },
          );
        },

        child: const Icon(
          Icons.add,
          color: Colors.black87,
        ),
      ),
    );
  }

  // Summary card
  Widget summaryCard(
    String number,
    String title,
    double width,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: width * 0.035,
      ),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),

      child: Column(
        children: [
          Text(
            number,
            style: TextStyle(
              fontSize: width * 0.065,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF6250C7),
            ),
          ),

          Text(
            title,
            style: TextStyle(
              fontSize: width * 0.032,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
