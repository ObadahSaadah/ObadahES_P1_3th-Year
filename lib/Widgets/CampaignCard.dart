import 'package:flutter/material.dart';
import 'package:project1/Models/Campaign.dart';
import 'package:project1/Pages/Campaigns/CampaignsDetailsPage.dart';

class CampaignCard extends StatelessWidget {
  CampaignCard({required this.campaign});
  Campaign campaign;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          CampaignsDetailsPage.id,
          arguments: campaign,
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 2,
        margin: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16)),
                  child: Image.asset(
                    "${campaign.image}",
                    width: double.infinity,
                    height: 160,
                    fit: BoxFit.cover,
                  ),
                ),
                if (campaign.need_in_kind_donations)
                  Positioned(
                    right: 10,
                    top: 10,
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.green.withOpacity(0.1),
                        border: Border.all(color: Colors.green),
                      ),
                      child: Row(
                        children: [
                          Text(
                            'In–Kind Donation',
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(Icons.check, size: 16, color: Colors.green),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding:   EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      campaign.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.red),
                      SizedBox(width: 4),
                      Text(
                        campaign.location,
                        style: TextStyle(color: Colors.grey[600]),
                      )
                    ],
                  )
                ],
              ),
            ),
            Padding(
              padding:   EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text('Raised ',
                      style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                  Text(
                    '\$${campaign.raised}',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.blue),
                  ),
                  Spacer(),
                  Text('Target ',
                      style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                  Text(
                    '\$${campaign.target}',
                    style: TextStyle(color: Colors.blue),
                  ),
                ],
              ),
            ),
            Padding(
              padding:   EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LinearProgressIndicator(
                    value: campaign.progress,
                    backgroundColor: Colors.grey.shade200,
                    color: Colors.blue,
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  SizedBox(height: 6),
                  Text(
                    '${(campaign.progress * 100).toStringAsFixed(2)}% Target Reached',
                    style: TextStyle(color: Colors.blue, fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
