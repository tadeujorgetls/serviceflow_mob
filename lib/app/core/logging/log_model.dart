import '../base/base_model.dart';

class LogEntry extends BaseModel<LogEntry> {
  final String level;
  final String source;
  final String operation;
  final String message;
  final String? metadata;
  final DateTime timestamp;

  LogEntry({
    super.id,
    required this.level,
    required this.source,
    required this.operation,
    required this.message,
    this.metadata,
    DateTime? timestamp,
    super.isSync,
    super.createdAt,
  }) : timestamp = timestamp ?? DateTime.now();

  factory LogEntry.create({required String level, required String source, required String operation, required String message, String? metadata}) {
    return LogEntry(level: level, source: source, operation: operation, message: message, metadata: metadata, timestamp: DateTime.now(), createdAt: DateTime.now());
  }

  factory LogEntry.fromMap(Map<String, dynamic> map) => LogEntry(
        id: map['id'] as int?,
        level: map['level']?.toString() ?? 'info',
        source: map['source']?.toString() ?? '-',
        operation: map['operation']?.toString() ?? '-',
        message: map['message']?.toString() ?? '-',
        metadata: map['metadata']?.toString(),
        timestamp: DateTime.tryParse(map['timestamp']?.toString() ?? '') ?? DateTime.now(),
        isSync: map['is_sync'] as int? ?? 0,
        createdAt: DateTime.tryParse(map['created_at']?.toString() ?? ''),
      );

  @override
  Map<String, dynamic> toMap() => {
        'id': id,
        'level': level,
        'source': source,
        'operation': operation,
        'message': message,
        'metadata': metadata,
        'timestamp': timestamp.toIso8601String(),
        'is_sync': isSync,
        'created_at': createdAt?.toIso8601String(),
      };

  @override
  LogEntry copyWith({int? id, int? isSync, DateTime? createdAt, String? level, String? source, String? operation, String? message, String? metadata, DateTime? timestamp}) {
    return LogEntry(
      id: id ?? this.id,
      isSync: isSync ?? this.isSync,
      createdAt: createdAt ?? this.createdAt,
      level: level ?? this.level,
      source: source ?? this.source,
      operation: operation ?? this.operation,
      message: message ?? this.message,
      metadata: metadata ?? this.metadata,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
