import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/Bloc/Cubits/AuthCubit.dart';
import 'package:project1/Bloc/Cubits/DonationHistory.dart';
import 'package:project1/Bloc/States/DonationHistory.dart';
import 'package:project1/Models/DonationHistory.dart';
import 'package:project1/Pages/homePage.dart';
import 'package:project1/Widgets/DonationHistoryItem.dart';

class DonationHistoryPage extends StatefulWidget {
  static String id = "DonationHistoryPage";

  @override
  State<DonationHistoryPage> createState() => _DonationHistoryPageState();
}

class _DonationHistoryPageState extends State<DonationHistoryPage> {
  @override
  void initState() {
    super.initState();
    context.read<DonationHistoryCubit>().getAllRecurringDonations(
        token:
            context.read<AuthenticationCubit>().state.token);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        titleSpacing: 0,
        title: Text(
          'My Recurring Donations',
          style: TextStyle(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.normal),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.blue,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocBuilder<DonationHistoryCubit, DonationHistoryState>(
        builder: (context, state) {
          if (state is DonationHistoryLoading) {
            return Center(
                child: CircularProgressIndicator(
              color: Colors.blue,
            ));
          } else if (state is DonationHistoryError) {
            return Center(
              child: Text(
                state.message,
                style: TextStyle(color: Colors.red),
              ),
            );
          } else if (state is DonationHistorySuccess) {
            if (state.history.isEmpty) {
              return Center(
                child: Text("No Donations Found"),
              );
            }
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.all(16),
                    itemCount: state.history.length,
                    itemBuilder: (context, index) {
                      final DonationHistory donation = state.history[index];
                      return DonationHistoryItem(
                          donation: donation,
                          token:
                              context.read<AuthenticationCubit>().state.token);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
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
            );
          } else {
            return Center(child: Text("Processing ..."));
          }
        },
      ),
    );
  }
}
