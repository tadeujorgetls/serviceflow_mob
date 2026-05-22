import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  static final DbHelper _instance = DbHelper._internal();
  static Database? _database;

  factory DbHelper() => _instance;
  DbHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('serviceflow.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return openDatabase(
      path,
      version: 1,
      onConfigure: (db) async => db.execute('PRAGMA foreign_keys = ON'),
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute("CREATE TABLE IF NOT EXISTS usuarios (id INTEGER PRIMARY KEY AUTOINCREMENT, supabase_id TEXT UNIQUE, email TEXT NOT NULL UNIQUE, nome_completo TEXT NOT NULL, grupo_id TEXT NOT NULL DEFAULT 'demo', perfil TEXT DEFAULT 'tecnico', ultimo_login DATETIME, avatar_local_path TEXT, configuracoes TEXT, ativo INTEGER DEFAULT 1, is_sync INTEGER DEFAULT 0, created_at DATETIME DEFAULT CURRENT_TIMESTAMP)");
    await db.execute("CREATE TABLE IF NOT EXISTS clientes (id INTEGER PRIMARY KEY AUTOINCREMENT, nome TEXT NOT NULL, email TEXT NOT NULL, telefone TEXT NOT NULL, documento TEXT, endereco TEXT, cidade TEXT, estado TEXT, cep TEXT, ativo INTEGER DEFAULT 1, is_sync INTEGER DEFAULT 0, created_at DATETIME DEFAULT CURRENT_TIMESTAMP)");
    await db.execute("CREATE TABLE IF NOT EXISTS tecnicos (id INTEGER PRIMARY KEY AUTOINCREMENT, nome TEXT NOT NULL, especialidade TEXT, ativo INTEGER DEFAULT 1, is_sync INTEGER DEFAULT 0, created_at DATETIME DEFAULT CURRENT_TIMESTAMP)");
    await db.execute("CREATE TABLE IF NOT EXISTS servicos (id INTEGER PRIMARY KEY AUTOINCREMENT, descricao TEXT NOT NULL, preco REAL NOT NULL, tempo_estimado TEXT, ativo INTEGER DEFAULT 1, is_sync INTEGER DEFAULT 0, created_at DATETIME DEFAULT CURRENT_TIMESTAMP)");
    await db.execute("CREATE TABLE IF NOT EXISTS ordens_servico (id INTEGER PRIMARY KEY AUTOINCREMENT, cliente_id INTEGER NOT NULL, tecnico_id INTEGER NOT NULL, observacao TEXT, pecas_aplicadas TEXT, valor_pecas REAL DEFAULT 0, foto_antes TEXT, foto_depois TEXT, assinatura TEXT, ativo INTEGER DEFAULT 1, is_sync INTEGER DEFAULT 0, created_at DATETIME DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY (cliente_id) REFERENCES clientes(id), FOREIGN KEY (tecnico_id) REFERENCES tecnicos(id))");
    await db.execute("CREATE TABLE IF NOT EXISTS os_itens (id INTEGER PRIMARY KEY AUTOINCREMENT, os_id INTEGER NOT NULL, servico_id INTEGER NOT NULL, descricao_snapshot TEXT, preco_snapshot REAL, ativo INTEGER DEFAULT 1, is_sync INTEGER DEFAULT 0, created_at DATETIME DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY (os_id) REFERENCES ordens_servico(id), FOREIGN KEY (servico_id) REFERENCES servicos(id))");
    await db.execute("CREATE TABLE IF NOT EXISTS produtos (id INTEGER PRIMARY KEY AUTOINCREMENT, nome TEXT NOT NULL, descricao TEXT, quantidade INTEGER DEFAULT 0, quantidade_minima INTEGER DEFAULT 0, valor_unitario REAL DEFAULT 0, ativo INTEGER DEFAULT 1, is_sync INTEGER DEFAULT 0, created_at DATETIME DEFAULT CURRENT_TIMESTAMP)");
    await db.execute("CREATE TABLE IF NOT EXISTS system_logs (id INTEGER PRIMARY KEY AUTOINCREMENT, level TEXT NOT NULL, source TEXT NOT NULL, operation TEXT NOT NULL, message TEXT NOT NULL, metadata TEXT, timestamp DATETIME DEFAULT CURRENT_TIMESTAMP, is_sync INTEGER DEFAULT 0, created_at DATETIME DEFAULT CURRENT_TIMESTAMP)");
    await _seedInitialData(db);
  }

  Future<void> _seedInitialData(Database db) async {
    await db.insert('clientes', {
      'nome': 'Cliente Demonstração',
      'email': 'cliente@serviceflow.com',
      'telefone': '(62) 99999-0000',
      'documento': '000.000.000-00',
      'ativo': 1,
      'is_sync': 1,
    });
    await db.insert('tecnicos', {
      'nome': 'Técnico Demonstração',
      'especialidade': 'Atendimento Geral',
      'ativo': 1,
      'is_sync': 1,
    });
    await db.insert('servicos', {
      'descricao': 'Diagnóstico técnico',
      'preco': 120.0,
      'tempo_estimado': '1h',
      'ativo': 1,
      'is_sync': 1,
    });
  }
}
