import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:project1/Models/InKindDonationForm.dart';
import 'package:project1/Pages/homePage.dart';
import 'package:project1/Widgets/CreateRow.dart';

class InKindDonationPageCompleted extends StatelessWidget {
  static String id = "InKindDonationPageCompleted";

  @override
  Widget build(BuildContext context) {
    final List<InKindDonationItemModel> items = ModalRoute.of(context)!
        .settings
        .arguments as List<InKindDonationItemModel>;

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
              "Donation Completed",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 30),
            Text(
              "Donation Receipt",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            SizedBox(height: 15),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  final formattedTime =
                      DateFormat('HH:mm dd/MM/yyyy').format(item.time);

                  return Container(
                    margin: EdgeInsets.only(bottom: 16),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blueAccent),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CreateRow("From", item.from),
                        CreateRow("To", item.to),
                        CreateRow("Time", formattedTime),
                        SizedBox(height: 10),
                        Text(
                          "Donated Items:",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 5),
                        ...item.items.map((e) => Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 4.0),
                              child: CreateRow(
                                  "• ${e.item}", "Qty: ${e.quantity}"),
                            )),
                      ],
                    ),
                  );
                },
              ),
            ),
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
