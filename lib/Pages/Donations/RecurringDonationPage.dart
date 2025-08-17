import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/Bloc/Cubits/AuthCubit.dart';
import 'package:project1/Bloc/Cubits/DonationCubit.dart';
import 'package:project1/Bloc/States/RecurringDonationStates.dart';
import 'package:project1/Pages/Donations/RecurringDonationCompletedPage.dart';
import 'package:project1/Widgets/CustomBox.dart';
import 'package:project1/Widgets/DonationFailedBottom.dart';

class RecurringDonationPage extends StatefulWidget {
  static String id = "RecurringDonationPage";
  @override
  _RecurringDonationPageState createState() => _RecurringDonationPageState();
}

class _RecurringDonationPageState extends State<RecurringDonationPage> {
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  final TextEditingController amountController =
      TextEditingController(text: '90.00');
  final TextEditingController startDateController =
      TextEditingController(text: '18/06/2425');

  Map<String, bool> reminderOptions = {
    "One Day Before": false,
    "When The Time Comes": true,
  };

  String selectedCurrency = 'USD';
  String? selectedRepetition = 'Monthly';
  String? selectedCampaigns = 'Health';

  final List<TextEditingController> pinControllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> pinFocusNodes = List.generate(4, (_) => FocusNode());

  bool obscurePin = true;
  String? pinError;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DonationCubit, DonationState>(
      listener: (context, state) {
        if (state is DonationSuccess) {
          Navigator.pushNamed(
            context,
            RecurringDonationCompletedPage.id,
            arguments: state.data,
          );
        } else if (state is DonationFailure) {
          DonationFailedBottom(context);
        } else {
          return;
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            titleSpacing: 0,
            title: Text(
              'Recurring Donation',
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.normal),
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
          body: SingleChildScrollView(
            padding: EdgeInsets.all(10),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Text("Make your Donation as regular as you like",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                  CustomBox(
                    label: Text("Enter Amount",
                        style: TextStyle(color: Colors.grey.shade600)),
                    icon: Icon(
                      Icons.monetization_on_outlined,
                      color: Colors.blue,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: amountController,
                            keyboardType: TextInputType.number,
                            decoration:
                                InputDecoration(border: InputBorder.none),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Amount is required';
                              }
                              return null;
                            },
                          ),
                        ),
                        DropdownButton<String>(
                          value: selectedCurrency,
                          underline: SizedBox(),
                          items: ['USD', 'EUR', 'GBP'].map((e) {
                            return DropdownMenuItem(value: e, child: Text(e));
                          }).toList(),
                          onChanged: (value) {
                            if (value != null)
                              setState(() => selectedCurrency = value);
                          },
                        ),
                      ],
                    ),
                  ),
                  CustomBox(
                    label: Text("Select The type of repetition",
                        style: TextStyle(color: Colors.grey.shade600)),
                    icon: Icon(
                      Icons.real_estate_agent_outlined,
                      color: Colors.blue,
                    ),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: ['Daily', 'Weekly', 'Monthly', 'Yearly']
                            .map((type) {
                          return Padding(
                            padding: EdgeInsets.only(right: 8.0),
                            child: FilterChip(
                              label: Text(type),
                              selected: selectedRepetition == type,
                              onSelected: (selected) {
                                setState(() {
                                  selectedRepetition = type;
                                });
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  CustomBox(
                    label: Text("Enter start date",
                        style: TextStyle(color: Colors.grey.shade600)),
                    icon: Icon(
                      Icons.date_range,
                      color: Colors.blue,
                    ),
                    child: TextFormField(
                      controller: startDateController,
                      readOnly: true,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        suffixIcon: Icon(Icons.calendar_today),
                      ),
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2025),
                          lastDate: DateTime(2100),
                        );
                        if (pickedDate != null) {
                          String formattedDate =
                              "${pickedDate.day.toString().padLeft(2, '0')}/"
                              "${pickedDate.month.toString().padLeft(2, '0')}/"
                              "${pickedDate.year}";
                          setState(() {
                            startDateController.text = formattedDate;
                          });
                        }
                      },
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Start date is required';
                        }
                        return null;
                      },
                    ),
                  ),
                  CustomBox(
                    label: Text("Select The type of campaigns",
                        style: TextStyle(color: Colors.grey.shade600)),
                    icon: Icon(
                      Icons.star_border,
                      color: Colors.blue,
                    ),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: ['Health', 'Food', 'Education', 'Most Need']
                            .map((type) {
                          return Padding(
                            padding: EdgeInsets.only(right: 8.0),
                            child: FilterChip(
                              label: Text(type),
                              selected: selectedCampaigns == type,
                              onSelected: (selected) {
                                setState(() {
                                  selectedCampaigns = type;
                                });
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  CustomBox(
                    label: Text("Payment method",
                        style: TextStyle(color: Colors.grey.shade600)),
                    icon: Icon(
                      Icons.payment,
                      color: Colors.blue,
                    ),
                    child: TextField(
                      controller:
                          TextEditingController(text: 'My Donation wallet'),
                      readOnly: true,
                      decoration: InputDecoration(border: InputBorder.none),
                    ),
                  ),
                  CustomBox(
                    label: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Enter your wallet PIN",
                              style: TextStyle(color: Colors.grey.shade600)),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                obscurePin = !obscurePin;
                              });
                            },
                            icon: Icon(
                              obscurePin
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.grey,
                            ),
                          ),
                        ]),
                    icon: Icon(
                      Icons.pin,
                      color: Colors.blue,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(4, (index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 4, vertical: 5),
                              child: SizedBox(
                                width: 45,
                                height: 45,
                                child: TextFormField(
                                  controller: pinControllers[index],
                                  focusNode: pinFocusNodes[index],
                                  obscureText: obscurePin,
                                  maxLength: 1,
                                  textAlign: TextAlign.center,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    counterText: '',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  onChanged: (value) {
                                    if (value.isNotEmpty) {
                                      if (index < 3) {
                                        FocusScope.of(context).requestFocus(
                                            pinFocusNodes[index + 1]);
                                      } else {
                                        FocusScope.of(context).unfocus();
                                      }
                                    } else {
                                      if (index > 0) {
                                        FocusScope.of(context).requestFocus(
                                            pinFocusNodes[index - 1]);
                                      }
                                    }
                                  },
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                  if (pinError != null)
                    Padding(
                      padding: EdgeInsets.only(top: 0, left: 5, bottom: 10),
                      child: Text(
                        pinError!,
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    ),
                  CustomBox(
                    label: Text("Reminder notification",
                        style: TextStyle(color: Colors.grey.shade600)),
                    icon: Icon(Icons.notifications_none, color: Colors.blue),
                    child: Column(
                      children: reminderOptions.keys.map((key) {
                        return RadioListTile<bool>(
                          title: Text(key),
                          value: true,
                          groupValue: reminderOptions[key],
                          onChanged: (val) {
                            setState(() {
                              reminderOptions.updateAll((k, v) => false);
                              reminderOptions[key] = true;
                            });
                          },
                          controlAffinity: ListTileControlAffinity.leading,
                        );
                      }).toList(),
                    ),
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        String fullPin =
                            pinControllers.map((c) => c.text).join();
                        setState(() {
                          pinError = fullPin.length < 4
                              ? 'Enter at least 4 digits for PIN'
                              : null;
                        });

                        if (_formKey.currentState!.validate() &&
                            pinError == null) {
                          String reminderSelected = reminderOptions.entries
                              .firstWhere((entry) => entry.value)
                              .key;

                          context.read<DonationCubit>().sendRecurringDonation(
                                amount: amountController.text,
                                period: selectedRepetition ?? 'monthly',
                                startDate: startDateController.text,
                                type: selectedCampaigns ?? 'health',
                                walletPin: fullPin,
                                reminderNotification: reminderSelected,
                                token: context
                                    .read<AuthenticationCubit>()
                                    .state
                                    .token,
                              );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        side: BorderSide(color: Colors.blue.shade500, width: 1),
                        backgroundColor: Color.fromARGB(255, 232, 242, 250),
                        padding: EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                      ),
                      child: Text(
                        state is DonationVerifying
                            ? "Verifying..."
                            : "Confirm Donation",
                        style: TextStyle(
                            color: Colors.blue.shade500, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
