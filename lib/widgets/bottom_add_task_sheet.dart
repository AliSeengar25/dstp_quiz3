import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_monday/models/session_model.dart';
import 'package:quiz_monday/widgets/date_picker.dart';
import 'package:quiz_monday/widgets/text_field.dart';
import 'package:quiz_monday/widgets/time_picker.dart';

import '../constants/colors.dart';

class AddSessionSheet extends StatefulWidget {
  final Function(Session) onCreateSession;

  const AddSessionSheet({super.key, required this.onCreateSession});

  @override
  State<AddSessionSheet> createState() => _AddSessionSheetState();
}

class _AddSessionSheetState extends State<AddSessionSheet> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double bottomPadding = MediaQuery.of(context).viewInsets.bottom + 10;
    void createTask() {
      if (titleController.text == "") {
        return;
      }

      widget.onCreateSession(
        Session(
          title: titleController.text,
          decription: descriptionController.text,
          dateTime: DateTime(
            selectedDate.year,
            selectedDate.month,
            selectedDate.day,
            selectedTime.hour,
            selectedTime.minute,
          ),
        ),
      );

      Navigator.pop(context);
    }

    return SafeArea(
      top: false,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.backgroundGrey,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        padding: EdgeInsets.fromLTRB(20, 10, 20, bottomPadding),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              Container(
                width: 60,
                height: 5,
                decoration: BoxDecoration(
                  color: Color(0xFFD5D4E8),
                  borderRadius: BorderRadius.circular(14),
                ),
                margin: const EdgeInsets.only(bottom: 5),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "New Study Session",
                    style: GoogleFonts.plusJakartaSans(
                      fontWeight: FontWeight.w700,
                      fontSize: 22,
                    ),
                  ),
                  IconButton(
                    color: Colors.black,
                    hoverColor: Colors.black,
                    padding: EdgeInsets.zero,
                    iconSize: 25,
                    tooltip: "Close",
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.close, color: AppColors.lightBlueText),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Column(
                spacing: 4,
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomTextField(
                    controller: titleController,
                    hint: "What do you need to do?",
                    autoFocused: true,
                    minLines: 1,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 5),
                  CustomTextField(
                    controller: descriptionController,
                    hint: "Add a few details...",
                    autoFocused: false,
                    minLines: 3,
                    maxLines: 3,
                  ),
                  const SizedBox(height: 7),
                ],
              ),
              Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: TaskDatePicker(
                      onDateSelected: (date) {
                        selectedDate = date;
                      },
                    ),
                  ),
                  Expanded(
                    child: TaskTimePicker(
                      onTimeSelected: (time) {
                        selectedTime = time;
                      },
                    ),
                  ),
                  // TaskTimePicker(),
                ],
              ),
              const SizedBox(height: 10),
              InkWell(
                onTap: createTask,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    color: Color(0xFF3F3D9E),
                  ),
                  width: double.infinity,
                  child: Center(
                    child: Text(
                      "Add Session",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: const FontWeight(500),
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
