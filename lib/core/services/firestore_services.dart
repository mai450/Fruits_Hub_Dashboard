import 'package:cloud_firestore/cloud_firestore.dart';

import 'data_base_services.dart';

class FirestoreServices implements DataBaseServices {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  @override
  Future<void> addData(
      {required String path,
      required Map<String, dynamic> data,
      String? docId}) async {
    if (docId != null) {
      await firestore.collection(path).doc(docId).set(data);
    } else {
      await firestore.collection(path).add(data);
    }
  }

  @override
  Future<dynamic> getData(
      {required String path,
      String? docId,
      Map<String, dynamic>? query}) async {
    if (docId != null) {
      var data = await firestore.collection(path).doc(docId).get();

      return data.data();
    } else {
      Query<Map<String, dynamic>> data = firestore.collection(path);

      if (query != null) {
        if (query['orderBy'] != null) {
          var queryField = query['orderBy'];
          var descending = query['descending'];
          data = data.orderBy(queryField, descending: descending);
        }
        if (query['limit'] != null) {
          var limit = query['limit'];

          data = data.limit(limit);
        }
      }

      var result = await data.get();
      return result.docs.map((e) => e.data()).toList();
    }
  }

  @override
  Future<bool> checkIfUserExists(
      {required String path, required String docId}) async {
    var data = await firestore.collection(path).doc(docId).get();
    return data.exists;
  }

  @override
  Stream streamData(
      {required String path,
      String? docId,
      Map<String, dynamic>? query}) async* {
    Query<Map<String, dynamic>> data = firestore.collection(path);

    if (query != null) {
      if (query['orderBy'] != null) {
        var queryField = query['orderBy'];
        var descending = query['descending'];
        data = data.orderBy(queryField, descending: descending);
      }
      if (query['limit'] != null) {
        var limit = query['limit'];

        data.limit(limit);
      }
    }

    await for (var result in data.snapshots()) {
      yield result.docs.map((e) {
        final data = e.data();
        data['id'] = e.id;
        return data;
      }).toList();
    }
  }

  @override
  Future updateData(
      {required String path, String? docId, Map<String, dynamic>? data}) async {
    await firestore.collection(path).doc(docId).update(data!);
  }

  @override
  Future<void> deleteData({required String path, required String docId}) async {
    await firestore.collection(path).doc(docId).delete();
  }
}
