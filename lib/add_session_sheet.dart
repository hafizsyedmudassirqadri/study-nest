import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_nest/controller/session_controller.dart';

class AddSessionSheet extends StatefulWidget {
  const AddSessionSheet({super.key});

  @override
  State<AddSessionSheet> createState() => _AddSessionSheetState();
}

class _AddSessionSheetState extends State<AddSessionSheet> {
  TextEditingController titleController = TextEditingController();

  TextEditingController descriptionController = TextEditingController();

  SessionController controller = Get.find<SessionController>();

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),

      child: Container(
        height: height * 0.65,
        padding: EdgeInsets.all(width * 0.06),

        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),

        child: SafeArea(
          top: false,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top handle
              Center(
                child: Container(
                  width: width * 0.12,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Heading
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'New study session',
                      style: TextStyle(
                        fontSize: width * 0.05,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  InkWell(
                    onTap: () {
                      Get.back();
                    },

                    child: CircleAvatar(
                      radius: width * 0.045,
                      backgroundColor: const Color(0xFFF0EDF9),

                      child: Icon(
                        Icons.close,
                        size: width * 0.045,
                        color: const Color(0xFF41358C),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Title TextField
                      TextField(
                        controller: titleController,
                        decoration: inputDecoration('TITLE'),
                      ),

                      const SizedBox(height: 12),

                      // Description TextField
                      TextField(
                        controller: descriptionController,
                        maxLines: 3,
                        decoration: inputDecoration('Description'),
                      ),

                      const SizedBox(height: 15),

                      // Date and Time
                      Row(
                        children: [
                          // Date Picker
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                controller.pickDate(context);
                              },

                              child: Obx(
                                () => pickerCard(
                                  Icons.calendar_today_outlined,

                                  MaterialLocalizations.of(context)
                                      .formatShortDate(
                                        controller.selectedDate.value,
                                      ),

                                  width,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          // Time Picker
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                controller.pickTime(context);
                              },

                              child: Obx(
                                () => pickerCard(
                                  Icons.access_time,

                                  controller.selectedTime.value.format(context),

                                  width,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Add Session Button
              SizedBox(
                width: double.infinity,
                height: 48,

                child: ElevatedButton(
                  onPressed: () async {
                    bool success = await controller.addSession(
                      titleController.text,
                      descriptionController.text,
                    );

                    if (success && context.mounted) {
                      Navigator.pop(context);
                    }
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF41358C),
                    foregroundColor: Colors.white,
                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),

                  child: const Text(
                    'Add session',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // TextField decoration
  InputDecoration inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color(0xFFF6F5FA),
      contentPadding: const EdgeInsets.all(16),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: BorderSide.none,
      ),
    );
  }

  // Date and Time widget
  Widget pickerCard(IconData icon, String title, double width) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),

      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF41358C)),

        borderRadius: BorderRadius.circular(30),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: width * 0.04, color: const Color(0xFF41358C)),

          const SizedBox(width: 6),

          Text(
            title,
            style: TextStyle(
              fontSize: width * 0.032,
              color: const Color(0xFF41358C),
            ),
          ),
        ],
      ),
    );
  }
}
