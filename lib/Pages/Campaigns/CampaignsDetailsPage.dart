import 'package:flutter/material.dart';
import 'package:project1/Models/Campaign.dart';
import 'package:project1/Pages/Donations/InKindDonationPage.dart';
import 'package:project1/Pages/Donations/PaymentPage.dart';
import 'package:project1/Widgets/drawer.dart';

class CampaignsDetailsPage extends StatelessWidget {
  CampaignsDetailsPage({super.key});
  static String id = "CampaignsDetailsPage";

  int selectedIndex = 0;
  int bottomIndex = 0;

  void _onBottomTapped(int index) {
    bottomIndex = index;
  }

  @override
  Widget build(BuildContext context) {
    Campaign campaign = ModalRoute.of(context)!.settings.arguments as Campaign;

    return Scaffold(
      appBar: AppBar(
        title: Text('Campaigns'),
        leading: Padding(
            padding: EdgeInsets.symmetric(horizontal: 5),
            child: Icon(Icons.view_list, color: Colors.blue)),
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          Card(
            margin: EdgeInsets.all(16),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          '${campaign.image}',
                          // height: 180,
                          // width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 10,
                        left: 10,
                        child: CircleAvatar(
                          backgroundColor: Colors.white70,
                          child: IconButton(
                            icon: Icon(Icons.arrow_back, color: Colors.black),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                      ),
                      if (campaign.need_in_kind_donations)
                        Positioned(
                          bottom: 10,
                          right: 10,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  "In-Kind Donation",
                                  style: TextStyle(color: Colors.white),
                                ),
                                SizedBox(width: 4),
                                Icon(Icons.check,
                                    size: 16, color: Colors.white),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 12),
                  // Title and location
                  Text(
                    campaign.title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.red, size: 18),
                      SizedBox(width: 4),
                      Text(campaign.location),
                    ],
                  ),
                  SizedBox(height: 12),
                  // Description
                  Row(
                    children: [
                      Icon(Icons.description, color: Colors.grey, size: 18),
                      SizedBox(width: 4),
                      Text("Description :",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 4),
                  Text(campaign.description),
                  SizedBox(height: 12),
                  // Donation details
                  Row(
                    children: [
                      Icon(Icons.monetization_on, color: Colors.blue, size: 18),
                      SizedBox(width: 4),
                      Text("Donation Details :",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 4),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(color: Colors.black),
                      children: [
                        TextSpan(text: "Raised "),
                        TextSpan(
                          text: "\$${campaign.raised}",
                          style: TextStyle(
                              color: Colors.blue, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  Text("Target \$${campaign.target}"),
                  SizedBox(height: 8),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: campaign.progress,
                      minHeight: 8,
                      backgroundColor: Colors.grey.shade300,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "${(campaign.progress * 100).toStringAsFixed(2)}%  Target Reached",
                    style: TextStyle(
                        color: Colors.blue, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              if (campaign.need_in_kind_donations)
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, InKindDonationPage.id,
                        arguments: campaign);
                  },
                  child: Container(
                      margin: EdgeInsets.symmetric(vertical: 20),
                      height: 70,
                      width: MediaQuery.of(context).size.width * 0.4,
                      decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(30)),
                      child: Center(
                        child: Text(
                          "In-Kind Donation",
                          style: TextStyle(
                              color: Colors.green.shade700, fontSize: 16),
                        ),
                      )),
                ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, PaymentPage.id);
                },
                child: Container(
                    margin: EdgeInsets.symmetric(vertical: 20),
                    height: 70,
                    width: MediaQuery.of(context).size.width * 0.4,
                    decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(30)),
                    child: Center(
                      child: Text(
                        "Cash Donation",
                        style: TextStyle(
                            color: Colors.blue.shade900, fontSize: 16),
                      ),
                    )),
              ),
            ],
          )
        ]),
      ),
      drawer: DrawerApp(
        selectedIndex: selectedIndex,
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        backgroundColor: Colors.white,
        currentIndex: bottomIndex,
        onTap: _onBottomTapped,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
