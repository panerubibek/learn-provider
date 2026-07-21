import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_learn/user_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // watch() = listen to the provider, rebuild this widget when it changes.
    final provider = context.watch<UserProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: Column(
        children: [
          const SizedBox(height: 20),
          ElevatedButton(
            // read() = just call a method, don't listen for changes.
            onPressed: provider.isLoading
                ? null // disable the button while loading
                : () => context.read<UserProvider>().fetchUsers(),
            child: const Text('Load Users'),
          ),
          const SizedBox(height: 20),
          // The body changes depending on the provider's state.
          Expanded(child: _buildBody(provider)),
        ],
      ),
    );
  }

  Widget _buildBody(UserProvider provider) {
    // 1. Loading -> spinner
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // 2. Error -> message
    if (provider.error != null) {
      return Center(child: Text(provider.error!));
    }

    // 3. Nothing fetched yet -> hint
    if (provider.users.isEmpty) {
      return const Center(child: Text('Press the button to load data'));
    }

    // 4. Data -> list
    return ListView.builder(
      itemCount: provider.users.length,
      itemBuilder: (context, index) {
        final user = provider.users[index];
        return ListTile(
          leading: CircleAvatar(child: Text('${index + 1}')),
          title: Text(user.name),
          subtitle: Text('${user.email}\n${user.city}'),
          isThreeLine: true,
        );
      },
    );
  }
}
