import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class UserEntity {
  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.address,
  });

  final int id;
  final String name;
  final String email;
  final String password;
  final String address;

  factory UserEntity.fromMap(Map<String, Object?> map) {
    return UserEntity(
      id: map['id'] as int,
      name: map['name'] as String,
      email: map['email'] as String,
      password: map['password'] as String,
      address: map['address'] as String,
    );
  }
}

class ProductEntity {
  const ProductEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.category,
    required this.imageUrl,
  });

  final int id;
  final String name;
  final String description;
  final int price;
  final double rating;
  final String category;
  final String imageUrl;

  factory ProductEntity.fromMap(Map<String, Object?> map) {
    return ProductEntity(
      id: map['id'] as int,
      name: map['name'] as String,
      description: map['description'] as String,
      price: map['price'] as int,
      rating: map['rating'] as double,
      category: map['category'] as String,
      imageUrl: map['image_url'] as String,
    );
  }
}

class CartEntity {
  const CartEntity({
    required this.id,
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
    required this.imageUrl,
  });

  final int id;
  final int productId;
  final String name;
  final int price;
  final int quantity;
  final String imageUrl;

  int get lineTotal => price * quantity;

  factory CartEntity.fromMap(Map<String, Object?> map) {
    return CartEntity(
      id: map['id'] as int,
      productId: map['product_id'] as int,
      name: map['name'] as String,
      price: map['price'] as int,
      quantity: map['quantity'] as int,
      imageUrl: map['image_url'] as String,
    );
  }
}

class OrderEntity {
  const OrderEntity({
    required this.id,
    required this.userId,
    required this.title,
    required this.itemCount,
    required this.amount,
    required this.status,
    required this.createdAt,
  });

  final int id;
  final int userId;
  final String title;
  final int itemCount;
  final int amount;
  final String status;
  final DateTime createdAt;

  factory OrderEntity.fromMap(Map<String, Object?> map) {
    return OrderEntity(
      id: map['id'] as int,
      userId: map['user_id'] as int,
      title: map['title'] as String,
      itemCount: map['item_count'] as int,
      amount: map['amount'] as int,
      status: map['status'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}

class LocalDatabase {
  LocalDatabase._();

  static final LocalDatabase instance = LocalDatabase._();
  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    final fullPath = p.join(dbPath, 'amazon_like_store.db');
    _db = await openDatabase(
      fullPath,
      version: 3,
      onCreate: (db, version) async {
        await _ensureSchema(db);
        await _seedDefaults(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        await _ensureSchema(db);
        await _seedDefaults(db);
      },
      onOpen: (db) async {
        await _ensureSchema(db);
        await _seedDefaults(db);
      },
    );
    return _db!;
  }

  Future<void> _ensureSchema(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        address TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS products(
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT NOT NULL,
        price INTEGER NOT NULL,
        rating REAL NOT NULL,
        category TEXT NOT NULL,
        image_url TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS cart_items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        product_id INTEGER NOT NULL,
        name TEXT NOT NULL,
        price INTEGER NOT NULL,
        quantity INTEGER NOT NULL DEFAULT 1,
        image_url TEXT NOT NULL,
        UNIQUE(user_id, product_id)
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS orders(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        title TEXT NOT NULL,
        item_count INTEGER NOT NULL,
        amount INTEGER NOT NULL,
        status TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
  }

  Future<void> _seedDefaults(Database db) async {
    final userCount = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM users'),
    );
    if ((userCount ?? 0) == 0) {
      await db.insert('users', {
        'name': 'Demo Customer',
        'email': 'demo@amazonclone.com',
        'password': '123456',
        'address': '221B Baker Street, London',
      });
    }

    final productCount = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM products'),
    );
    if ((productCount ?? 0) > 0) return;

    const products = <Map<String, Object?>>[
      {
        'id': 1,
        'name': 'Noise Cancelling Headphones',
        'description': 'Premium wireless headphones with 40-hour battery life.',
        'price': 24999,
        'rating': 4.7,
        'category': 'Electronics',
        'image_url':
            'https://images.unsplash.com/photo-1505740420928-5e560c06d30e',
      },
      {
        'id': 2,
        'name': 'Smart Fitness Watch',
        'description': 'Track heart rate, sleep, and workouts with GPS.',
        'price': 18999,
        'rating': 4.5,
        'category': 'Electronics',
        'image_url':
            'https://images.unsplash.com/photo-1523275335684-37898b6baf30',
      },
      {
        'id': 3,
        'name': 'Running Shoes',
        'description': 'Lightweight shoes for daily training and marathons.',
        'price': 8999,
        'rating': 4.4,
        'category': 'Fashion',
        'image_url':
            'https://images.unsplash.com/photo-1542291026-7eec264c27ff',
      },
      {
        'id': 4,
        'name': 'Coffee Machine',
        'description': 'Brew cafe-style espresso in your home kitchen.',
        'price': 15499,
        'rating': 4.3,
        'category': 'Home',
        'image_url':
            'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085',
      },
      {
        'id': 5,
        'name': 'Gaming Keyboard',
        'description':
            'Mechanical keyboard with RGB lighting and hot-swap keys.',
        'price': 10999,
        'rating': 4.6,
        'category': 'Computers',
        'image_url':
            'https://images.unsplash.com/photo-1511467687858-23d96c32e4ae',
      },
      {
        'id': 6,
        'name': 'Backpack 35L',
        'description':
            'Water-resistant backpack ideal for travel and daily use.',
        'price': 4999,
        'rating': 4.2,
        'category': 'Fashion',
        'image_url':
            'https://images.unsplash.com/photo-1491637639811-60e2756cc1c7',
      },
    ];

    for (final product in products) {
      await db.insert('products', product);
    }
  }

  Future<UserEntity?> login(String email, String password) async {
    final db = await database;
    final rows = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email.trim(), password],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return UserEntity.fromMap(rows.first);
  }

  Future<List<ProductEntity>> products({
    String search = '',
    String? category,
  }) async {
    final db = await database;
    final whereClauses = <String>[];
    final args = <Object?>[];

    if (search.trim().isNotEmpty) {
      whereClauses.add('(name LIKE ? OR description LIKE ?)');
      args.add('%${search.trim()}%');
      args.add('%${search.trim()}%');
    }

    if (category != null && category != 'All') {
      whereClauses.add('category = ?');
      args.add(category);
    }

    final rows = await db.query(
      'products',
      where: whereClauses.isEmpty ? null : whereClauses.join(' AND '),
      whereArgs: args,
      orderBy: 'rating DESC, price ASC',
    );
    return rows.map(ProductEntity.fromMap).toList();
  }

  Future<List<String>> categories() async {
    final db = await database;
    final rows = await db.rawQuery(
      'SELECT DISTINCT category FROM products ORDER BY category',
    );
    return ['All', ...rows.map((r) => r['category'] as String)];
  }

  Future<List<CartEntity>> cartItems(int userId) async {
    final db = await database;
    final rows = await db.query(
      'cart_items',
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'id DESC',
    );
    return rows.map(CartEntity.fromMap).toList();
  }

  Future<void> addToCart(int userId, ProductEntity product) async {
    final db = await database;
    final existing = await db.query(
      'cart_items',
      where: 'user_id = ? AND product_id = ?',
      whereArgs: [userId, product.id],
      limit: 1,
    );
    if (existing.isNotEmpty) {
      final row = existing.first;
      await db.update(
        'cart_items',
        {'quantity': (row['quantity'] as int) + 1},
        where: 'id = ?',
        whereArgs: [row['id']],
      );
      return;
    }

    await db.insert('cart_items', {
      'user_id': userId,
      'product_id': product.id,
      'name': product.name,
      'price': product.price,
      'quantity': 1,
      'image_url': product.imageUrl,
    });
  }

  Future<void> incrementCartItem(int itemId) async {
    final db = await database;
    await db.rawUpdate(
      'UPDATE cart_items SET quantity = quantity + 1 WHERE id = ?',
      [itemId],
    );
  }

  Future<void> decrementCartItem(int itemId) async {
    final db = await database;
    final rows = await db.query(
      'cart_items',
      columns: ['quantity'],
      where: 'id = ?',
      whereArgs: [itemId],
      limit: 1,
    );
    if (rows.isEmpty) return;
    final qty = rows.first['quantity'] as int;
    if (qty <= 1) {
      await db.delete('cart_items', where: 'id = ?', whereArgs: [itemId]);
      return;
    }
    await db.update(
      'cart_items',
      {'quantity': qty - 1},
      where: 'id = ?',
      whereArgs: [itemId],
    );
  }

  Future<void> removeCartItem(int itemId) async {
    final db = await database;
    await db.delete('cart_items', where: 'id = ?', whereArgs: [itemId]);
  }

  Future<void> checkout(int userId) async {
    final db = await database;
    final items = await cartItems(userId);
    if (items.isEmpty) return;
    final subtotal = items.fold<int>(0, (sum, item) => sum + item.lineTotal);
    final title = items.length == 1
        ? items.first.name
        : '${items.first.name} + ${items.length - 1} more';

    await db.insert('orders', {
      'user_id': userId,
      'title': title,
      'item_count': items.length,
      'amount': subtotal,
      'status': 'Placed',
      'created_at': DateTime.now().toIso8601String(),
    });
    await db.delete('cart_items', where: 'user_id = ?', whereArgs: [userId]);
  }

  Future<List<OrderEntity>> orders(int userId) async {
    final db = await database;
    final rows = await db.query(
      'orders',
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'id DESC',
    );
    return rows.map(OrderEntity.fromMap).toList();
  }
}
