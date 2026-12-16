import 'package:flutter/material.dart';
import 'inventory_screen.dart';

class MenuInformes extends StatelessWidget {
  const MenuInformes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Informes')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.inventory_2),
            title: const Text('Informe de inventario'),
            subtitle: const Text('Categorías y stock bajo'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(context, MaterialPageRoute(
              builder: (_) => const InventoryScreen())),
          ),

        ],
      ),
    );
  }
}
