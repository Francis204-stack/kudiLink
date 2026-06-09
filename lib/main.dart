import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'widgets/app_header.dart';
import 'widgets/account_card.dart';
import 'widgets/section_label.dart';
import 'widgets/action_button.dart';

void main() {
  runApp(const Kudilink());
}



class Kudilink extends StatelessWidget {
  const Kudilink({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'sans-serif'),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AppHeader(),
              Container(
                color: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('✦ ', style: TextStyle(color: AppColors.amber, fontSize: 14)),
                    Text(
                      'Tap any button to continue',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // YOUR ACCOUNTS 
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sectionLabel('YOUR ACCOUNTS'),
                    const SizedBox(height: 12),
                    accountCard(
                      label: 'Savings Balance',
                      amount: 'GH¢ 4,280.00',
                      tag: 'HEALTHY ✓',
                      dotColor: AppColors.greenBorder,
                      amountColor: AppColors.green,
                      tagColor: AppColors.green,
                      bg: AppColors.greenBg,
                      borderColor: AppColors.greenBorder,
                    ),
                    const SizedBox(height: 12),
                    accountCard(
                      label: 'Loan Balance',
                      amount: 'GH¢ 1,150.00',
                      tag: 'OVERDUE • REPAY SOON',
                      dotColor: AppColors.red,
                      amountColor: AppColors.red,
                      tagColor: AppColors.red,
                      bg: AppColors.redBg,
                      borderColor: AppColors.redBorder,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // ACTIONS
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sectionLabel('WHAT WOULD YOU LIKE TO DO?'),
                    const SizedBox(height: 12),
                    actionButton(
                      icon: Icons.bar_chart_rounded,
                      title: 'Check Balance',
                      subtitle: 'View savings & loan details',
                      bg: AppColors.green,
                    ),
                    const SizedBox(height: 10),
                    actionButton(
                      icon: Icons.attach_money_rounded,
                      title: 'Apply for Loan',
                      subtitle: 'Quick approval at your branch',
                      bg: AppColors.amberDark,
                    ),
                    const SizedBox(height: 10),
                    actionButton(
                      icon: Icons.keyboard_return_rounded,
                      title: 'Make Repayment',
                      subtitle: 'Pay down your outstanding loan',
                      bg: AppColors.orange,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Footer 
              const Padding(
                padding: EdgeInsets.only(bottom: 24),
                child: Center(
                  child: Text(
                    'Connected to Central Banking System  •  Branch: Teshie-Nungua',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.footerText,
                      letterSpacing: 0.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
