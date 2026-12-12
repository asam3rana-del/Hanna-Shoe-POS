import 'package:flutter/material.dart';

import '../db/shoe_repository.dart';
import '../models/shoe.dart';
import '../theme/theme_manager.dart';
import '../utils/loc.dart';
import 'shoe_article_screen.dart';

/// Size stock report: (1) kaunse article ke kaunse size khatam / kam hain — mangwane ki list,
/// (2) har size ke kul pairs (sab articles) — kaunsa size zyada para hai, kaunsa kam.
class ShoeSizeReportScreen extends StatefulWidget {
  const ShoeSizeReportScreen({super.key});

  @override
  State<ShoeSizeReportScreen> createState() => _ShoeSizeReportScreenState();
}

class _ShoeSizeReportScreenState extends State<ShoeSizeReportScreen> {
  List<ShoeVariant>? _all;
  String _gender = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final v = await ShoeRepository.instance.variants();
    if (mounted) setState(() => _all = v);
  }

  @override
  Widget build(BuildContext context) {
    final p = ThemeManager.palette;
    final all = _all;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: p.bg,
        appBar: AppBar(
          backgroundColor: p.navy,
          foregroundColor: Colors.white,
          title: Text(Loc.t('Size Stock Report', 'سائز سٹاک رپورٹ')),
          bottom: TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: Loc.t('To order', 'منگوانا ہے')),
              Tab(text: Loc.t('Pairs by size', 'سائز وار جوڑے')),
            ],
          ),
        ),
        body: all == null
            ? const Center(child: CircularProgressIndicator())
            : Column(children: [
                SizedBox(
                  height: 48,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                    children: [
                      for (final g in ['', ...ShoeGender.all])
                        Padding(
                          padding: const EdgeInsetsDirectional.only(end: 6),
                          child: ChoiceChip(
                            label: Text(g.isEmpty ? Loc.t('All', 'سب') : Loc.t(g, ShoeGender.urdu(g))),
                            selected: _gender == g,
                            onSelected: (_) => setState(() => _gender = g),
                          ),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(children: [
                    _toOrder(p, all.where((v) => _gender.isEmpty || v.gender == _gender).toList()),
                    _bySize(p, all),
                  ]),
                ),
              ]),
      ),
    );
  }

  Widget _toOrder(AppPalette p, List<ShoeVariant> list) {
    final articles = groupArticles(list).where((a) => a.outOfStock.isNotEmpty || a.low.isNotEmpty).toList();
    if (articles.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(Loc.t('All sizes are in stock 👍', 'سب سائز موجود ہیں 👍'),
              textAlign: TextAlign.center, style: TextStyle(color: p.textMuted)),
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(padding: const EdgeInsets.fromLTRB(12, 6, 12, 24), children: [
        for (final a in articles)
          Card(
            color: p.cardWhite,
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: BorderSide(color: p.border)),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () async {
                await Navigator.of(context).push(MaterialPageRoute(builder: (_) => ShoeArticleScreen(articleKey: a.key)));
                _load();
              },
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(a.title, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: p.textDark)),
                  const SizedBox(height: 8),
                  Wrap(spacing: 6, runSpacing: 6, children: [
                    for (final v in [...a.outOfStock, ...a.low]..sort((x, y) => compareSizes(x.size, y.size)))
                      _chip(p, v),
                  ]),
                ]),
              ),
            ),
          ),
      ]),
    );
  }

  Widget _chip(AppPalette p, ShoeVariant v) {
    final out = v.stock <= 0;
    final c = out ? p.red : p.amber;
    final label = [if (v.color.isNotEmpty) v.color, '#${v.size}', if (!out) '(${v.stock.round()})'].join(' ');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.withValues(alpha: 0.5)),
      ),
      child: Text(label, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: c)),
    );
  }

  Widget _bySize(AppPalette p, List<ShoeVariant> all) {
    final m = pairsBySize(all, gender: _gender);
    if (m.isEmpty) {
      return Center(child: Text(Loc.t('No shoe articles yet', 'ابھی کوئی آرٹیکل نہیں'), style: TextStyle(color: p.textMuted)));
    }
    final max = m.values.fold(0.0, (a, b) => b > a ? b : a);
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(padding: const EdgeInsets.fromLTRB(12, 6, 12, 24), children: [
        for (final e in m.entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(children: [
              SizedBox(
                width: 54,
                child: Text('#${e.key}', style: TextStyle(fontWeight: FontWeight.w900, color: p.textDark)),
              ),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: max <= 0 ? 0 : e.value / max,
                    minHeight: 18,
                    backgroundColor: p.fieldFill,
                    color: e.value <= 0 ? p.red : p.teal,
                  ),
                ),
              ),
              SizedBox(
                width: 64,
                child: Text('${e.value.round()} ${Loc.t('pr', 'جوڑے')}',
                    textAlign: TextAlign.end,
                    style: TextStyle(fontWeight: FontWeight.w800, color: e.value <= 0 ? p.red : p.textDark)),
              ),
            ]),
          ),
      ]),
    );
  }
}
