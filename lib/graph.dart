import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:fl_chart/fl_chart.dart';

import 'mood_entry.dart';

class Grafik extends StatelessWidget {
  const Grafik({super.key, required this.daftar});

  final List<MoodEntry> daftar;

  @override
  Widget build(BuildContext context) {
    final hariIni = hanyaTanggal(DateTime.now()); //perhitungan
    final minggu = [for (var i = 6; i >= 0; i--) DateTime(hariIni.year, hariIni.month, hariIni.day - i)];

    // 1. Batang tertinggi minggu ini (jumlah mood terbanyak dalam satu hari).
    final tertinggi = minggu.map(_jumlah).reduce(max);
    // 2. Jarak antar angka di sumbu Y: paling banyak ±5 angka, berapa pun datanya.
    final jarak = _jarakRapi(tertinggi);
    // 3. Puncak grafik dibulatkan ke kelipatan jarak, supaya angka teratas tidak menempel.
    final puncak = max(1, (tertinggi / jarak).ceil()) * jarak;

    return SizedBox( height: 180, //a
      child: BarChart(
        BarChartData(
          minY: 0,
          maxY: puncak,
          barGroups: [for (var i = 0; i < 7; i++) _batang(i, minggu[i])],
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: jarak,
                reservedSize: 28, // ruang untuk angka 2 digit
                getTitlesWidget: (nilai, meta) => Text('${nilai.toInt()}', style: const TextStyle(fontSize: 11)),
              ),
            ),
            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (x, meta) => Text('${minggu[x.toInt()].day}'))),
          ),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
        ),
      ),
    );
  }

  int _jumlah(DateTime hari) => daftar.where((e) => hanyaTanggal(e.waktu) == hari).length;

  // Pilih jarak "rapi" (1, 2, 5, 10, ...) supaya sumbu Y berisi sekitar 5 angka.
  double _jarakRapi(int tertinggi) {
    final kasar = tertinggi / 5;
    for (final j in [1, 2, 5, 10, 20, 50, 100]) {
      if (j >= kasar) return j.toDouble();
    }
    return (kasar / 100).ceil() * 100;
  }

  BarChartGroupData _batang(int x, DateTime hari) { //bb
    final isi = daftar.reversed.where((e) => hanyaTanggal(e.waktu) == hari).toList();
    final warna = [for (var i = 0; i < isi.length; i++) BarChartRodStackItem(i.toDouble(), i + 1, isi[i].mood.color)];
    return BarChartGroupData(x: x, barRods: [BarChartRodData(toY: isi.length.toDouble(), width: 20, color: Colors.transparent, borderRadius: BorderRadius.circular(4), rodStackItems:  warna)],
    );
  }
}
