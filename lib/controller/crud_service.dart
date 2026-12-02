import 'package:cloud_firestore/cloud_firestore.dart';

class CrudService {
  //create a collection of note
  CollectionReference notes = FirebaseFirestore.instance.collection('notes');

  //create: create a new note
  Future<void> createNote({required String note}) {
    return notes.add({'text': note, 'timeStamp': Timestamp.now()});
  }

  //read: read all the note
  Stream<QuerySnapshot> getNotes(){
    final noteQuery = notes.snapshots();

    return noteQuery;
  }

  //update: update a note
  Future<void> updateNote({required String docID,required String newNote}){
    return notes.doc(docID).update({
      'text':newNote
    });
  }

  //delete: delete a note
  Future<void> deleteNote({required String docID}){
    return notes.doc(docID).delete();
  }
}
