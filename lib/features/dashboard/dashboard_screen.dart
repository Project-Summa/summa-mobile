import 'package:material_ui/material_ui.dart';

import '../../core/format/money.dart';
import '../../core/theme/tokens.dart';

/// MVP dashboard skeleton — layout follows Figma `MVP — Dashboard`.
/// Hero budget card, category chips, activity list, chart slot, bottom nav.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Main account'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _BudgetHeroCard(theme: theme),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Categories',
            trailing: TextButton(onPressed: () {}, child: const Text('See all')),
            child: Wrap(
              spacing: 8,
              children: [
                for (final label in const ['All', 'Expense', 'Income', 'Transfer'])
                  Chip(label: Text(label)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'All activity',
            child: Column(
              children: [
                _ActivityRow(
                  icon: Icons.arrow_downward,
                  iconColor: AppColors.expenseIcon,
                  title: 'Restaurant',
                  subtitle: 'Expense',
                  amount: formatMoney(-2500, currencyCode: 'EUR', signed: true),
                  amountColor: AppColors.expenseText,
                ),
                _ActivityRow(
                  icon: Icons.swap_horiz,
                  iconColor: AppColors.incomeIcon,
                  title: 'Savings account',
                  subtitle: 'Transfer',
                  amount: formatMoney(-12000, currencyCode: 'EUR', signed: true),
                  amountColor: theme.textTheme.bodyMedium?.color,
                ),
                _ActivityRow(
                  icon: Icons.arrow_upward,
                  iconColor: AppColors.incomeIcon,
                  title: 'August Paycheck',
                  subtitle: 'Income',
                  amount: formatMoney(250000, currencyCode: 'EUR', signed: true),
                  amountColor: AppColors.incomeText,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _ChartPlaceholder(),
          const SizedBox(height: 80),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.arrow_downward), label: 'Add expense'),
          NavigationDestination(
              icon: Icon(Icons.arrow_upward), label: 'Add income'),
          NavigationDestination(icon: Icon(Icons.swap_horiz), label: 'Transfer'),
        ],
        selectedIndex: 0,
        onDestinationSelected: (i) {},
      ),
    );
  }
}

class _BudgetHeroCard extends StatelessWidget {
  const _BudgetHeroCard({required this.theme});
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppColors.purple800, AppColors.purple700],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Monthly Budget',
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: Colors.white70)),
          const SizedBox(height: 4),
          Text(
            '${formatMoney(14500, currencyCode: 'EUR')} / ${formatMoney(350000, currencyCode: 'EUR')}',
            style: theme.textTheme.titleLarge?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: const LinearProgressIndicator(
              value: 0.04,
              minHeight: 6,
              backgroundColor: Colors.white24,
              valueColor: AlwaysStoppedAnimation(Colors.white),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('4% Spent',
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
              Text('96% Remaining',
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: Colors.white70)),
            ],
          ),
          const SizedBox(height: 12),
          Text('Daily average: ${formatMoney(483, currencyCode: 'EUR')}',
              style: theme.textTheme.bodySmall?.copyWith(color: Colors.white70)),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child, this.trailing});
  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const Spacer(),
                ?trailing,
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.amountColor,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String amount;
  final Color? amountColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: iconColor.withValues(alpha: 0.15),
        child: Icon(icon, color: iconColor, size: 18),
      ),
      title: Text(title, style: Theme.of(context).textTheme.titleMedium),
      subtitle: Text(subtitle),
      trailing: Text(amount,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(color: amountColor)),
    );
  }
}

class _ChartPlaceholder extends StatelessWidget {
  const _ChartPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('Daily')),
                ButtonSegment(value: 1, label: Text('Monthly')),
                ButtonSegment(value: 2, label: Text('Yearly')),
              ],
              selected: const {0},
              onSelectionChanged: (s) {},
            ),
            const SizedBox(height: 16),
            Text('Oct 1-7, 2025',
                style: Theme.of(context).textTheme.bodySmall),
            Text(
              formatMoney(4875000, currencyCode: 'USD'),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Container(
              height: 80,
              alignment: Alignment.center,
              child: const Text('Chart'),
            ),
          ],
        ),
      ),
    );
  }
}
