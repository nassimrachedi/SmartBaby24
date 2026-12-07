import 'package:flutter/material.dart';
import 'package:smartbaby/source/repository/authentification_repository/authentification_repository.dart';

/// Placeholder screen shown once the user is signed in.
///
/// The monitoring dashboard of SmartBaby is not part of this public version.
class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartBaby'),
        actions: [
          IconButton(
            tooltip: 'Log out',
            icon: const Icon(Icons.logout),
            onPressed: () => authenticationRepository.instance.logout(),
          ),
        ],
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'You are signed in.\n'
            'The monitoring dashboard is not part of this public version.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
