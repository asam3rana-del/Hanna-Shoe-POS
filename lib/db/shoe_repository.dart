import '../models/product.dart';
import '../models/shoe.dart';
import 'app_database.dart';
import 'product_repository.dart';

/// Shoe articles: har size / color ek alag product (apna barcode, apna stock) — is liye Sale, Purchase,
/// Return, Stock, Sync aur Backup sab pehle jaise chalte hain. Article ki maloomat product ke `searchTag`
/// mein ([ShoeTag]) rehti hai, jo pehle se cloud sync aur backup mein jata hai — alag table / migration nahi.
class ShoeRepository {
  ShoeRepository._();
  static final ShoeRepository instance = ShoeRepository._();

  /// Saare shoe variants (jin products ka tag `shoe|` se shuru).
  Future<List<ShoeVariant>> variants() async {
    final db = await AppDatabase.instance.database;
    final rows = await db.query('products', where: 'searchTag LIKE ?', whereArgs: ['${ShoeTag.prefix}%']);
    return [
      for (final r in rows)
        if (ShoeVariant.fromProduct(Product.fromMap(r)) case final v?) v,
    ];
  }

  Future<List<ShoeArticle>> articles() async => groupArticles(await variants());

  Future<ShoeArticle?> article(String key) async {
    for (final a in await articles()) {
      if (a.key == key) return a;
    }
    return null;
  }

  /// Naya article: har color x size ka product. [opening] = 'color|size' -> pairs (khali = 0).
  /// Wapas: kitne naye variants bane (jo pehle se maujood the wo chhor diye).
  Future<int> createArticle(ShoeArticleDraft d, {Map<String, double> opening = const {}}) async {
    final existing = {for (final v in await variants()) if (v.articleKey == d.key) '${v.color}|${v.size}'};
    final used = await _allBarcodes();
    var made = 0;
    for (final color in d.colors) {
      for (final size in d.sizes) {
        final cell = '$color|$size';
        if (existing.contains(cell)) continue;
        final code = _newBarcode(used);
        used.add(code);
        final qty = opening[cell] ?? 0;
        final p = Product(
          barcode: code,
          name: shoeVariantName(d.article, color, size),
          category: d.category,
          cost: d.cost,
          salePrice: d.salePrice,
          wholesalePrice: d.wholesalePrice,
          stock: qty,
          openingStock: qty,
          reorderLevel: d.reorderLevel,
          unit: 'pair',
          searchTag: ShoeTag.build(
              article: d.article, color: color, size: size, gender: d.gender, brand: d.brand),
        );
        await ProductRepository.instance.upsert(p, isNew: true);
        made++;
      }
    }
    return made;
  }

  /// Article ke saare sizes / colors ka rate ek saath (0 / null = na badlo).
  Future<int> updatePrices(ShoeArticle a, {double? cost, double? salePrice, double? wholesalePrice, double? reorderLevel}) async {
    var n = 0;
    for (final v in a.variants) {
      final cur = await ProductRepository.instance.find(v.product.barcode);
      if (cur == null) continue;
      final next = cur.copyWith(
        cost: (cost != null && cost > 0) ? cost : cur.cost,
        salePrice: (salePrice != null && salePrice > 0) ? salePrice : cur.salePrice,
        wholesalePrice: (wholesalePrice != null && wholesalePrice >= 0) ? wholesalePrice : cur.wholesalePrice,
        reorderLevel: (reorderLevel != null && reorderLevel >= 0) ? reorderLevel : cur.reorderLevel,
      );
      await ProductRepository.instance.upsert(next);
      n++;
    }
    return n;
  }

  Future<Set<String>> _allBarcodes() async {
    final db = await AppDatabase.instance.database;
    final rows = await db.query('products', columns: ['barcode']);
    return {for (final r in rows) '${r['barcode']}'};
  }

  int _seq = 0;

  /// Chhota, scan-friendly barcode: S + waqt ke 8 hindse + 2 hindse ginti (jaise S4821930712).
  /// Is device par maujood barcode se kabhi nahi takrata.
  String _newBarcode(Set<String> used) {
    var t = DateTime.now().millisecondsSinceEpoch ~/ 10;
    while (true) {
      _seq = (_seq + 1) % 100;
      final code = 'S${(t % 100000000).toString().padLeft(8, '0')}${_seq.toString().padLeft(2, '0')}';
      if (!used.contains(code)) return code;
      if (_seq == 99) t++;
    }
  }
}
