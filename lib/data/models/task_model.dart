import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

@freezed
class TaskModel with _$TaskModel {
  const factory TaskModel({
    required String id,
    required String title,
    @Default('') String description,
    @Default(false) bool isDone,
    required DateTime createdAt,
    required String userId,
  }) = _TaskModel;

  // fromJson untuk JSON biasa
  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(json);

  // fromFirestore: konversi dari DocumentSnapshot Firestore
  factory TaskModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TaskModel(
      id: doc.id,
      title: data['title'] as String,
      description: data['description'] as String? ?? '',
      isDone: data['isDone'] as bool? ?? false,
      // Firestore Timestamp → DateTime
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      userId: data['userId'] as String,
    );
  }
}

// Extension untuk konversi ke Map (untuk write ke Firestore)
extension TaskModelX on TaskModel {
  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'isDone': isDone,
      // DateTime → Firestore Timestamp
      'createdAt': Timestamp.fromDate(createdAt),
      'userId': userId,
      // Catatan: 'id' tidak disimpan sebagai field,
      // karena sudah jadi Document ID
    };
  }
}
