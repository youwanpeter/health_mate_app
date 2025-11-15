import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import './features/ health_records/state/health_record_provider.dart';
import './features/ health_records/presentation/screens/dashboard_screen.dart';
import './features/ health_records/presentation/screens/add_record_screen.dart';
import './features/ health_records/presentation/screens/record_list_screen.dart';

void main() {
  runApp(const HealthMateApp());
}

class HealthMateApp extends StatelessWidget {
  const HealthMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => HealthRecordProvider()..loadRecords(),
        ),
      ],
      child: MaterialApp(
        title: 'HealthMate',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
        initialRoute: '/',
        routes: {
          '/': (_) => const DashboardScreen(),
          '/add': (_) => const AddRecordScreen(),
          '/list': (_) => const RecordListScreen(),
        },
      ),
    );
  }
}
