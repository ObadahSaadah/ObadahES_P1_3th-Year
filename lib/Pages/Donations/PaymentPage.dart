import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/Bloc/Cubits/AuthCubit.dart';
import 'package:project1/Bloc/Cubits/PaymentCubit.dart';
import 'package:project1/Bloc/States/PaymentStates.dart';
import 'package:project1/Pages/Donations/DonationCompletedPage.dart';
import 'package:project1/Widgets/DonationFailedBottom.dart';

class PaymentPage extends StatefulWidget {
  static String id = "Payment1Page";

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String selectedCurrency = 'USD';
  final List<String> currencies = ['USD', 'EUR', 'GBP', 'AED'];

  final TextEditingController amountController =
      TextEditingController(text: '150.00');
  final List<TextEditingController> pinControllers =
      List.generate(4, (_) => TextEditingController());

  final List<FocusNode> pinFocusNodes = List.generate(4, (_) => FocusNode());

  bool obscurePin = true;

  @override
  void dispose() {
    for (final controller in pinControllers) {
      controller.dispose();
    }
    for (final node in pinFocusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (_) => PaymentCubit(),
        child: BlocConsumer<PaymentCubit, PaymentState>(
            listener: (context, state) {
          if (state is PaymentLoading) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => Center(child: CircularProgressIndicator()),
            );
          } else if (state is PaymentSuccess) {
            Navigator.pop(context);
            Navigator.pushNamed(
              context,
              DonationCompletedPage.id,
              arguments: state.data,
            );
          } else if (state is PaymentFailure) {
            Navigator.pop(context);
            DonationFailedBottom(context);
          }
        }, builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              titleSpacing: 0,
              title: Text(
                'Payment',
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
            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Donation for",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10),
                                bottomLeft: Radius.circular(10)),
                            child: Image.asset(
                              'assets/sleeping.png',
                              height: 70,
                              width: 90,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              "Help children with Education",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Text("Enter Amount",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: amountController,
                            keyboardType:
                                TextInputType.numberWithOptions(decimal: true),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: selectedCurrency,
                              onChanged: (value) {
                                setState(() {
                                  selectedCurrency = value!;
                                });
                              },
                              items: currencies
                                  .map((currency) => DropdownMenuItem<String>(
                                        value: currency,
                                        child: Text(currency),
                                      ))
                                  .toList(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Text("Payment method",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.account_balance_wallet_outlined,
                              color: Colors.blue),
                          SizedBox(width: 10),
                          Expanded(child: Text("My Donation wallet")),
                          Icon(Icons.arrow_forward_ios, size: 16),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Enter Your Wallet PIN",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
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
                        )
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(4, (index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4),
                          child: SizedBox(
                            width: 45,
                            child: TextField(
                              controller: pinControllers[index],
                              focusNode: pinFocusNodes[index],
                              obscureText: obscurePin,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly
                              ],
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
                                    FocusScope.of(context)
                                        .requestFocus(pinFocusNodes[index + 1]);
                                  } else {
                                    FocusScope.of(context).unfocus();
                                  }
                                } else {
                                  if (index > 0) {
                                    FocusScope.of(context)
                                        .requestFocus(pinFocusNodes[index - 1]);
                                  }
                                }
                              },
                            ),
                          ),
                        );
                      }),
                    ),
                    SizedBox(height: 50),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          String fullPin =
                              pinControllers.map((c) => c.text).join();

                          if (RegExp(r'^\d{4}$').hasMatch(fullPin)) {
                            context.read<PaymentCubit>().payment(
                                  amount: double.parse(amountController.text),
                                  wallet_pin: int.parse(fullPin),
                                  token: context
                                      .read<AuthenticationCubit>()
                                      .state
                                      .token,
                                );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "Please enter a valid 4-digit numeric PIN."),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          side: BorderSide(
                            color: Colors.blue.shade500,
                            width: 1,
                          ),
                          backgroundColor: Color.fromARGB(255, 232, 242, 250),
                          padding: EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          "Confirm Donation",
                          style: TextStyle(
                              color: Colors.blue.shade500, fontSize: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }));
  }
}
