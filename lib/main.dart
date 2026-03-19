import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Senac Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    final List<DashboardCard> cards = [
      const DashboardCard(
        title: 'Vendas Totais',
        value: 'R\$ 15.250,00',
        icon: Icons.account_balance_wallet_rounded,
        color: Color(0xFF1E88E5), 
      ),
      const DashboardCard(
        title: 'Novos Usuários',
        value: '1.284',
        icon: Icons.group_add_rounded,
        color: Color(0xFF43A047), 
      ),
      const DashboardCard(
        title: 'Alertas Sistema',
        value: '03',
        icon: Icons.notifications_active_rounded,
        color: Color(0xFFE53935),
      ),
      const DashboardCard(
        title: 'Taxa de Conversão',
        value: '18.5%',
        icon: Icons.auto_graph_rounded,
        color: Color(0xFF8E24AA), 
      ),
    ];

    return Scaffold( 
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar( 
        title: const Text('Dashboard do João', 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.indigo[900],
        elevation: 4,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: _buildResponsiveLayout(width, cards),
      ),
    );
  }

  Widget _buildResponsiveLayout(double width, List<DashboardCard> cards) {
    if (width < 600) {
      return Column(
        children: cards.map((card) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: card,
        )).toList(),
      );
    } else if (width < 900) {
      return Center(
        child: Wrap(
          spacing: 16,
          runSpacing: 16,
          children: cards.map((card) => SizedBox(
            width: (width / 2) - 30, 
            child: card,
          )).toList(),
        ),
      );
    } else {
      return Row(
        children: cards.map((card) => Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: card,
          ),
        )).toList(),
      );
    }
  }
}

class DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const DashboardCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20), 
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: Colors.white, size: 32),
              const Icon(Icons.more_vert, color: Colors.white70),
            ],
          ),
          const SizedBox(height: 20),
          Text(title, 
            style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text(value, 
            style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}