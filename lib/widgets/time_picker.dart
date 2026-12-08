import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/colors.dart';

class TaskTimePicker extends StatefulWidget {
  final Function(TimeOfDay) onTimeSelected;
  const new({super.key, required this.onTimeSelected});

  @override
  State<TaskTimePicker> createState() => _TaskTimePickerState();
}

class _TaskTimePickerState extends State<TaskTimePicker> {
  TimeOfDay selectedTime = TimeOfDay.now();

  Future<void> pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );

    if (time != null) {
      setState(() {
        selectedTime = time;
      });

      widget.onTimeSelected(time);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: pickTime,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(50),
          border: BoxBorder.all(color: AppColors.selectedItemPurple, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.access_time, size: 20, color: AppColors.lightBlueText),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Time",
                  style: GoogleFonts.googleSansFlex(
                    fontSize: 11,
                    fontWeight: const FontWeight(500),
                    color: AppColors.lightBlueText,
                  ),
                ),
                Text(
                  selectedTime.format(context),
                  style: GoogleFonts.googleSansFlex(
                    fontSize: 14,
                    fontWeight: const FontWeight(500),
                    color: AppColors.darkBlueText,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
