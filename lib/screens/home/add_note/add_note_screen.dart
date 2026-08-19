import 'package:flutter/material.dart';
import 'package:my_diary/models/nate.dart';
import 'package:my_diary/repository/note_repository.dart';

class AddNoteScreen extends StatefulWidget {
  final Note? note;
  const AddNoteScreen({super.key, this.note});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final _title = TextEditingController();
  final _description = TextEditingController();
  @override
  void initState(){
    if(widget.note != null){
      _title.text = widget.note!.title;
      _description.text = widget.note!.description;
    }
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Note",style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,),
        ),
        backgroundColor: Colors.orangeAccent,
        centerTitle: true,

        actions: [
          widget.note != null
          ? IconButton.outlined(onPressed: (){
            showDialog(
              context: context, 
              builder: (context) => AlertDialog(
                content:const Text("คุณต้องการจะลบข้อมุลใช่หรือไม่") ,
                actions: [
                  TextButton(
                    onPressed: (){
                      Navigator.pop(context);

                  }, child: const Text("ไม่"),
                  ),
                  TextButton(onPressed:(){
                    Navigator.pop(context);
                    _deleteNote();

                  }, child: const Text("ใช่"))


                ],
              )
              );
          }, icon: (const Icon(Icons.delete_outline)))
          :const SizedBox(),



         IconButton(onPressed: widget.note == null ? _insertNote : updateNote,
         icon: const Icon(Icons.save),)
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              controller: _title,
              decoration: InputDecoration(
                hintText: "ระบุหัวข้อ",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                )
              ),
            SizedBox(height: 15,),

            Expanded(
              child: TextField(
                controller: _description,
                decoration: InputDecoration(
                  hintText: "ระบุลายละเอียด",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                maxLines: 50,
              ),
            ),
          ],

        ),
      ),
    );
  }
  _insertNote() async{
    final note = Note(
      title: _title.text,
      description: _description.text,
      createdAt: DateTime.now()
    );
    await NoteRepository.insert(note: note);
  }

updateNote() async{
  final note = Note(
    id: widget.note!.id!,
    title: _title.text,
    description: _description.text,
    createdAt: widget.note!.createdAt,
  );
  await NoteRepository.update(note: note);
}

_deleteNote() async{
  NoteRepository.delete(note: widget.note!).then((e){
    Navigator.pop(context);
  });
}

}