import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/Bloc/Cubits/HistoryItemCubit.dart';
import 'package:project1/Bloc/States/HistoryItemStates.dart';
import 'package:project1/Models/DonationHistory.dart';

class DonationHistoryItem extends StatelessWidget {
  final DonationHistory donation;
  final String token;

  DonationHistoryItem({required this.donation, required this.token});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HistoryItemCubit(isActive: donation.is_active),
      child: BlocConsumer<HistoryItemCubit, HistoryItemStates>(
        listener: (context, state) {
          if (state is StopDonationError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<HistoryItemCubit>();
          final isActive = cubit.isActive;
          final isLoading = state is StopDonationLoading;

          return Container(
            margin: EdgeInsets.only(bottom: 16),
            padding: EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade200,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.star_border, color: Colors.blue),
                    SizedBox(width: 6),
                    Text(
                      '${donation.type} campaigns',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Spacer(),
                    if (isActive && !isLoading)
                      InkWell(
                        onTap: () {
                          cubit.cancelRecurringDonation(
                            token: token,
                            id: donation.id,
                          );
                        },
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.red.shade100,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.stop, size: 14, color: Colors.red),
                              SizedBox(width: 4),
                              Text("Stop", style: TextStyle(color: Colors.red)),
                            ],
                          ),
                        ),
                      ),
                    if (isLoading)
                      Padding(
                        padding: EdgeInsets.only(right: 8),
                        child: SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.attach_money, size: 18, color: Colors.grey),
                    SizedBox(width: 4),
                    Text('${donation.amount}', style: TextStyle(fontSize: 14)),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      isActive ? Icons.check_circle : Icons.cancel,
                      size: 18,
                      color: isActive ? Colors.green : Colors.grey,
                    ),
                    SizedBox(width: 4),
                    Text(
                      isActive ? "Active" : "Canceled",
                      style: TextStyle(
                        color: isActive ? Colors.green : Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.calendar_today, size: 18, color: Colors.grey),
                    SizedBox(width: 4),
                    Text('Start: ${donation.start_date}',
                        style: TextStyle(fontSize: 13)),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.refresh, size: 18, color: Colors.grey),
                    SizedBox(width: 4),
                    Text('${donation.period}', style: TextStyle(fontSize: 14)),
                    Spacer(),
                    Icon(Icons.calendar_today, size: 18, color: Colors.grey),
                    SizedBox(width: 4),
                    Text('Next: ${donation.next_run}',
                        style: TextStyle(fontSize: 13)),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
