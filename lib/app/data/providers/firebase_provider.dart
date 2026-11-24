import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseProvider {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get barangCollection {
    return _firestore.collection('barang');
  }

  Future<Map<String, dynamic>?> getBarangByKode(String kodeBarang) async {
    final query = await barangCollection
        .where('kodeBarang', isEqualTo: kodeBarang)
        .limit(1)
        .get();

    if (query.docs.isNotEmpty) {
      final document = query.docs.first;

      return {'documentId': document.id, ...document.data()};
    }

    final document = await barangCollection.doc(kodeBarang).get();

    if (!document.exists) {
      return null;
    }

    return {'documentId': document.id, ...document.data()!};
  }
}
