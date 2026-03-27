import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'models/member.dart';
import 'models/loan.dart';
import 'models/app_settings.dart';
import 'models/loan_payment.dart';
import 'models/cycle.dart';
import 'models/meeting.dart';
import 'models/deposit.dart';
import 'models/fine.dart';
import 'services/database_service.dart';
import 'screens/auth_gate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(MemberAdapter());
  Hive.registerAdapter(LoanAdapter());
  Hive.registerAdapter(AppSettingsAdapter());
  Hive.registerAdapter(LoanPaymentAdapter());
  Hive.registerAdapter(CycleAdapter());
  Hive.registerAdapter(MeetingAdapter());
  Hive.registerAdapter(DepositAdapter());
  Hive.registerAdapter(FineAdapter());

  await DatabaseService().init();

  runApp(const ProviderScope(child: EkibiinaApp()));
}

class EkibiinaApp extends StatelessWidget {
  const EkibiinaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ekibiina',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green, useMaterial3: true),
      home: const AuthGate(),
    );
  }
}
