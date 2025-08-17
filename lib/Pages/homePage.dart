import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:project1/Models/Campaign.dart';
import 'package:project1/Pages/Campaigns/CampaignsPage.dart';
import 'package:project1/Pages/Donations/DonationHistoryPage.dart';
import 'package:project1/Pages/Donations/PaymentPage.dart';
import 'package:project1/Pages/Donations/RecurringDonationPage.dart';
import 'package:project1/Pages/NotificationsPage.dart';
import 'package:project1/Widgets/CustomContainer.dart';
import 'package:project1/Widgets/donationContainer.dart';
import 'package:project1/Widgets/drawer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});
  static String id = "HomePage";
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String balance = "805.00";
  int selectedIndex = 0;
  int bottomIndex = 0;

  void onBottomTapped(int index) {
    setState(() {
      bottomIndex = index;
    });
  }

  int sliderIndex = 0;
  final controller = PageController();
  final List<AssetImage> imageList = [
    AssetImage('assets/logo2.png'),
    AssetImage('assets/chatImage.png'),
    AssetImage('assets/logo3.png'),
    AssetImage('assets/note3.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Charity Name',
          style: TextStyle(color: Colors.black),
        ),
        leading: GestureDetector(
          onTap: () {},
          child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: Icon(Icons.view_list, color: Colors.blue)),
        ),
        actions: [
          Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: IconButton(
                onPressed: (){Navigator.pushNamed(context, NotificationsPage.id);},
                icon:Icon(Icons.notifications),
                color: Color.fromARGB(255, 238, 219, 47),
              ))
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(12),
              margin: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        child: Icon(
                          FontAwesomeIcons.moneyBill,
                          color: Colors.blue,
                          size: 35,
                        ),
                      ),
                      SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Your Balance:',
                            style: TextStyle(color: Colors.blue, fontSize: 18),
                          ),
                          Text(
                            '\$805.00',
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.blue),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(
                      'TOP UP',
                      style: TextStyle(color: Colors.blue.shade200),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 160,
              child: PageView.builder(
                controller: controller,
                itemCount: imageList.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image(
                        image: imageList[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 16),
            SmoothPageIndicator(
              controller: controller,
              count: imageList.length,
              effect: ExpandingDotsEffect(
                expansionFactor: 3,
                dotHeight: 8,
                dotWidth: 8,
                activeDotColor: Colors.blue,
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(color: Colors.grey.shade50),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        DonationContainer(
                          color: Colors.green.shade50,
                          text: "Join as volunteer",
                          icon: FontAwesomeIcons.handshake,
                          contentColor: Colors.green,
                        ),
                        SizedBox(width: 16),
                        DonationContainer(
                            onTap: () {
                              Navigator.pushNamed(context, PaymentPage.id);
                            },
                            color: Colors.blue.shade50,
                            text: "Donate with us",
                            icon: FontAwesomeIcons.handHoldingHeart,
                            contentColor: Colors.blue),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        DonationContainer(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, RecurringDonationPage.id);
                            },
                            color: Colors.blue.shade50,
                            text: "Recurring Donation",
                            contentColor: Colors.blue,
                            icon: FontAwesomeIcons.handshakeAngle),
                        SizedBox(
                          width: 16,
                        ),
                        DonationContainer(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, DonationHistoryPage.id);
                            },
                            color: Colors.purple.shade50,
                            text: "Help Request",
                            contentColor: Colors.purple,
                            icon: FontAwesomeIcons.handHoldingDroplet),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, CampaignsPage.id);
              },
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  child: Text(
                    "Show All Campaigns",
                    style: TextStyle(
                        color: Colors.blue,
                        fontSize: 12,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            CustomContainer(
              campaign: Campaign(
                  id: 2,
                  image: "assets/sleeping.png",
                  location: "Damascus",
                  title: "Help children with Education",
                  description:
                      "Join us in our fundraising campaign to provide school supplies for children from underprivileged families through our charitable organization’s app. The campaign aims to supply school bags, notebooks, pens, and uniforms to help children start their school year with hope and ambition.",
                  raised: "\$320,000",
                  target: "\$800,000",
                  progress: 0.4,
                  need_in_kind_donations: false),
            ),
            CustomContainer(
              campaign: Campaign(
                  id: 1,
                  image: "assets/sleeping.png",
                  location: "Damascus",
                  title: "Help children with Education",
                  description:
                      "Join us in our fundraising campaign to provide school supplies for children from underprivileged families through our charitable organization’s app. The campaign aims to supply school bags, notebooks, pens, and uniforms to help children start their school year with hope and ambition.",
                  raised: "\$320,000",
                  target: "\$800,000",
                  progress: 0.4,
                  need_in_kind_donations: true),
            ),
          ],
        ),
      ),
      drawer: DrawerApp(
        selectedIndex: selectedIndex,
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        backgroundColor: Colors.white,
        currentIndex: bottomIndex,
        onTap: onBottomTapped,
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
