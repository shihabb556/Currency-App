import 'package:code_apk/controller/crud_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = TextEditingController();
  final key = GlobalKey<FormState>();
  final CrudService crudService = CrudService();
  void openNoteBox({String? docID}) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Note Box"),
          content: Form(
            key: key,
            child: TextFormField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Enter a note",
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter a note";
                }
                return null;
              },
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                if (key.currentState!.validate()) {
                  if (docID == null) {
                    crudService.createNote(note: controller.text.trim());
                  } else {
                    crudService.updateNote(
                      docID: docID,
                      newNote: controller.text.trim(),
                    );
                  }
                  controller.clear();
                  Navigator.pop(context);
                }
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notes"),
        actions: [
          IconButton(
            onPressed: () => FirebaseAuth.instance.signOut(),
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: openNoteBox,
        child: Icon(Icons.add),
      ),
      body: StreamBuilder(
        stream: crudService.getNotes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
          }
          if (snapshot.hasError) {
            return Text(snapshot.error.toString());
          }
          if (snapshot.hasData) {
            final allList = snapshot.data!.docs;
            return ListView.builder(
              itemCount: allList.length,
              itemBuilder: (context, index) {
                final note = allList[index];

                String docID = note.id;
                final noteText = note['text'];
                return ListTile(
                  title: Text(noteText),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () => openNoteBox(docID: docID),
                        icon: Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed: () => crudService.deleteNote(docID: docID),
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return Text('No notes found');
        },
      ),
    );
  }
}
