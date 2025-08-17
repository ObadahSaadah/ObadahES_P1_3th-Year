import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/Bloc/Cubits/AuthCubit.dart';
import 'package:project1/Bloc/Cubits/InKindDonationCubit.dart';
import 'package:project1/Bloc/States/InKindDonationStates.dart';
import 'package:project1/Models/Campaign.dart';
import 'package:project1/Pages/Donations/InKindDonationPageCompleted.dart';
import 'package:project1/Widgets/DonationFailedBottom.dart';
import 'package:project1/Widgets/InKindDonationContainer.dart';
import 'package:project1/Widgets/InKindDonationField.dart';

class InKindDonationPage extends StatelessWidget {
  static String id = "DonationDetailsPage";

  final _formKey = GlobalKey<FormState>();

  final TextEditingController bagsController = TextEditingController();
  final TextEditingController booksController = TextEditingController();
  final TextEditingController pensController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final campaign = ModalRoute.of(context)!.settings.arguments as Campaign;
    final token = context.read<AuthenticationCubit>().state.token;

    return BlocProvider(
      create: (context) => InKindDonationCubit(),
      child: Scaffold(
        appBar: AppBar(
          title:
              Text('Donation Details', style: TextStyle(color: Colors.black)),
          leading: BackButton(color: Colors.blue),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: BlocConsumer<InKindDonationCubit, InKindDonationState>(
          listener: (context, state) {
            if (state is InKindDonationSuccess) {
              Navigator.pushReplacementNamed(
                context,
                InKindDonationPageCompleted.id,
                arguments: [state.items],
              );
            } else if (state is InKindDonationFailure) {
              DonationFailedBottom(context);
            }
          },
          builder: (context, state) {
            return Stack(
              children: [
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Donation for', style: TextStyle(fontSize: 16)),
                          SizedBox(height: 10),
                          InKindDonationContainer(),
                          SizedBox(height: 20),
                          InKindDonationField(
                            controller: bagsController,
                            label: "Enter Amount of bags",
                            hint: "between 1 - 500",
                          ),
                          InKindDonationField(
                            controller: booksController,
                            label: "Enter Amount of books",
                            hint: "between 1 - 500",
                          ),
                          InKindDonationField(
                            controller: pensController,
                            label: "Enter Amount of pens",
                            hint: "between 1 - 500",
                          ),
                          SizedBox(height: 30),
                          Center(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green.shade100,
                                foregroundColor: Colors.green,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 40, vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  final items = <Map<String, dynamic>>[];

                                  if (int.tryParse(bagsController.text) !=
                                          null &&
                                      int.parse(bagsController.text) > 0) {
                                    items.add({
                                      "name": "bags",
                                      "quantity": int.parse(bagsController.text)
                                    });
                                  }
                                  if (int.tryParse(booksController.text) !=
                                          null &&
                                      int.parse(booksController.text) > 0) {
                                    items.add({
                                      "name": "books",
                                      "quantity":
                                          int.parse(booksController.text)
                                    });
                                  }
                                  if (int.tryParse(pensController.text) !=
                                          null &&
                                      int.parse(pensController.text) > 0) {
                                    items.add({
                                      "name": "pens",
                                      "quantity": int.parse(pensController.text)
                                    });
                                  }

                                  if (items.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("all is empty"),
                                      ),
                                    );
                                    return;
                                  }

                                  context
                                      .read<InKindDonationCubit>()
                                      .submitDonation(
                                          token: token,
                                          items: items,
                                          id: campaign.id);
                                }
                              },
                              child: Text('Confirm Donation',
                                  style: TextStyle(fontSize: 16)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (state is InKindDonationLoading)
                  Container(
                    color: Colors.black.withOpacity(0.3),
                    child: Center(
                        child: CircularProgressIndicator(
                      color: Colors.blue,
                    )),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
