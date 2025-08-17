import 'package:flutter/material.dart';
import 'package:project1/Models/CompletedRecurringDonation.dart';
import 'package:project1/Pages/homePage.dart';
import 'package:project1/Widgets/CreateRow.dart';
import 'package:intl/intl.dart';

class RecurringDonationCompletedPage extends StatelessWidget {
  static String id = "RecurringDonationCompletedPage";

  @override
  Widget build(BuildContext context) {
    final RecurringResponseModel data =
        ModalRoute.of(context)!.settings.arguments as RecurringResponseModel;

    final formattedTime = DateFormat('HH:mm dd/MM/yyyy').format(data.time);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5),
          child: Icon(Icons.view_list, color: Colors.blue),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 40),
            Icon(Icons.check_circle, color: Colors.green, size: 80),
            SizedBox(height: 10),
            Text(
              " Recurring Donation Completed",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 30),
            Text(
              " Recurring Donation Receipt",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blueAccent),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    CreateRow("From", data.from),
                    CreateRow("To", data.to),
                    CreateRow("Amount", "\$${data.amount.toStringAsFixed(2)}"),
                    CreateRow("Payment method", data.paymentMethod),
                    CreateRow("Time", formattedTime),
                    CreateRow("Repetition", data.typeOfRepetition),
                    Divider(height: 20, thickness: 1),
                    Text(
                      "Thank you,",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.blueAccent,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Your donation will make a difference",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Spacer(),
            Padding(
              padding: EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, HomePage.id);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    side: BorderSide(color: Colors.blueAccent),
                    backgroundColor: Colors.blueAccent.withOpacity(0.1),
                  ),
                  child: Text(
                    "Back To Home",
                    style: TextStyle(
                      color: Colors.blueAccent,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
