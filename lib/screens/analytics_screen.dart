import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class AnalyticsScreen extends StatelessWidget {
	const AnalyticsScreen({super.key});

	static const List<double> _heartsPerDay = [5, 3, 7, 10, 6, 4, 9];
	static const List<String> _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			backgroundColor: Colors.transparent,
			body: Container(
				decoration: const BoxDecoration(
					gradient: LinearGradient(
						begin: Alignment.topCenter,
						end: Alignment.bottomCenter,
						colors: [Color(0xFFF8F3FF), Color(0xFFFDFBFF)],
					),
				),
				child: SafeArea(
					child: SingleChildScrollView(
						padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
						child: Column(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								IconButton(
									icon: const Icon(Icons.arrow_back_ios_new_rounded),
									color: const Color(0xFF1D1B20),
									onPressed: () => Navigator.maybePop(context),
								),
								const SizedBox(height: 4),
								_buildCard(
									context: context,
									title: 'Hearts Earned Over Time',
									trailing: const Icon(Icons.tune_rounded, color: Color(0xFF1D1B20)),
									child: SizedBox(height: 260, child: _BarChart()),
								),
								const SizedBox(height: 20),
								_buildCard(
									context: context,
									title: 'Prompt Completion',
									child: const _DonutSection(),
								),
								const SizedBox(height: 12),
							],
						),
					),
				),
			),
		);
	}

	Widget _buildCard({
		required BuildContext context,
		required String title,
		Widget? trailing,
		required Widget child,
	}) {
		return Container(
			width: double.infinity,
			padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
			decoration: BoxDecoration(
				color: Colors.white,
				borderRadius: BorderRadius.circular(14),
				boxShadow: const [
					BoxShadow(
						color: Color(0x1A000000),
						blurRadius: 10,
						offset: Offset(0, 4),
					),
				],
			),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					Row(
						children: [
							Expanded(
								child: Text(
									title,
									style: const TextStyle(
										fontSize: 18,
										fontWeight: FontWeight.w600,
										color: Color(0xFF1D1B20),
									),
								),
							),
							if (trailing != null) trailing!,
						],
					),
					const SizedBox(height: 16),
					child,
				],
			),
		);
	}
}

class _BarChart extends StatelessWidget {
	@override
	Widget build(BuildContext context) {
		return BarChart(
			BarChartData(
				alignment: BarChartAlignment.spaceAround,
				maxY: 10,
				minY: 0,
				gridData: FlGridData(
					show: true,
					drawVerticalLine: false,
					getDrawingHorizontalLine: (value) => FlLine(
						color: const Color(0xFF9C9C9C).withOpacity(0.3),
						strokeWidth: 1,
						dashArray: [4, 4],
					),
					checkToShowHorizontalLine: (value) => value % 1 == 0,
				),
				borderData: FlBorderData(show: false),
				titlesData: FlTitlesData(
					leftTitles: AxisTitles(
						sideTitles: SideTitles(
							showTitles: true,
							reservedSize: 28,
							getTitlesWidget: (value, meta) {
								if (value % 2 != 0) return const SizedBox.shrink();
								return Text(
									value.toInt().toString(),
									style: TextStyle(
										fontSize: 11,
										color: Colors.black.withOpacity(0.6),
									),
								);
							},
						),
					),
					rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
					topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
					bottomTitles: AxisTitles(
						sideTitles: SideTitles(
							showTitles: true,
							getTitlesWidget: (value, meta) {
								final int index = value.toInt();
								final String label = (index >= 0 && index < AnalyticsScreen._days.length)
									? AnalyticsScreen._days[index]
									: '';
								return Padding(
									padding: const EdgeInsets.only(top: 6),
									child: Text(
										label,
										style: const TextStyle(fontSize: 12, color: Color(0xFF6B6B6B)),
									),
								);
							},
						),
					),
				),
				barGroups: List.generate(AnalyticsScreen._heartsPerDay.length, (index) {
					return BarChartGroupData(
						x: index,
						barRods: [
							BarChartRodData(
								toY: AnalyticsScreen._heartsPerDay[index],
								width: 18,
								borderRadius: const BorderRadius.only(
									topLeft: Radius.circular(8),
									topRight: Radius.circular(8),
								),
								color: const Color(0xFFB996F1),
								backDrawRodData: BackgroundBarChartRodData(
									show: true,
									fromY: 0,
									toY: 10,
									color: const Color(0xFFEDE7FB),
								),
							),
						],
					);
				}),
			),
		);
	}
}

class _DonutSection extends StatelessWidget {
	const _DonutSection();

	@override
	Widget build(BuildContext context) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				const Text(
					"You've Completed 87 Prompts Together!",
					style: TextStyle(
						fontSize: 14,
						color: Color(0xFF6B6B6B),
					),
				),
				const SizedBox(height: 16),
				Center(
					child: SizedBox(
						height: 260,
						child: Stack(
							alignment: Alignment.center,
							children: [
								PieChart(
									PieChartData(
										sectionsSpace: 2,
										centerSpaceRadius: 70,
										startDegreeOffset: -90,
										sections: const [
											PieChartSectionData(
												color: Color(0xFFB996F1),
												value: 50,
												title: '',
												radius: 90,
											),
											PieChartSectionData(
												color: Color(0xFFFF95B3),
												value: 20,
												title: '',
												radius: 90,
											),
											PieChartSectionData(
												color: Color(0xFF7EB9F8),
												value: 30,
												title: '',
												radius: 90,
											),
										],
									),
								),
								Positioned(
									child: Column(
										mainAxisSize: MainAxisSize.min,
										children: const [
											Text(
												'50%',
												style: TextStyle(
													fontSize: 22,
													fontWeight: FontWeight.w700,
													color: Color(0xFF1D1B20),
												),
											),
											SizedBox(height: 2),
											Text(
												'Communication',
												style: TextStyle(fontSize: 12, color: Color(0xFF6B6B6B)),
											),
										],
									),
								),
							],
						),
					),
				),
				const SizedBox(height: 18),
				const _Legend(),
			],
		);
	}
}

class _Legend extends StatelessWidget {
	const _Legend();

	@override
	Widget build(BuildContext context) {
		return Wrap(
			spacing: 20,
			runSpacing: 8,
			children: const [
				_LegendItem(color: Color(0xFFB996F1), label: 'Communication'),
				_LegendItem(color: Color(0xFFFF95B3), label: 'Gratitude'),
				_LegendItem(color: Color(0xFF7EB9F8), label: 'Fun'),
			],
		);
	}
}

class _LegendItem extends StatelessWidget {
	final Color color;
	final String label;
	const _LegendItem({required this.color, required this.label});

	@override
	Widget build(BuildContext context) {
		return Row(
			mainAxisSize: MainAxisSize.min,
			children: [
				Container(
					width: 12,
					height: 12,
					decoration: BoxDecoration(color: color, shape: BoxShape.circle),
				),
				const SizedBox(width: 8),
				Text(
					label,
					style: const TextStyle(fontSize: 13, color: Color(0xFF6B6B6B)),
				),
			],
		);
	}
}