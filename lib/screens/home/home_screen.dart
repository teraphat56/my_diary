import 'package:flutter/material.dart';
import 'package:my_diary/models/nate.dart';
import 'package:my_diary/repository/note_repository.dart';
import 'package:my_diary/screens/home/widgets/item_note.dart';

import 'add_note/add_note_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor:Colors.indigo),
        useMaterial3: true,
      ),

      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Diary',style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),),
          backgroundColor: Colors.orangeAccent,
          centerTitle: true,
          actions: [
            IconButton(onPressed: () => setState(() {}),
            icon: const Icon(Icons.refresh),
            )
          ],
        ),
        body: FutureBuilder(
          future: NoteRepository.getNote(), 
          builder: (context,snapshort) {
            if(snapshort.connectionState==ConnectionState.done){
              if(snapshort.data==null||snapshort.data!.isEmpty){
              return const Center(
                child: Text("ไม่พบข้อมูล"),
              );
            }
            return ListView(
              padding: const EdgeInsets.all(15),
              children: [
                for (var Note in snapshort.data!)
                ItemNote(
                  note:Note,
                )
              ],
            );
            }
            return const SizedBox();

          },
          ),



          floatingActionButton: FloatingActionButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (_) => const AddNoteScreen()));
          },
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Colors.white,
          child: const Icon(Icons.add),
          )
          ),
    );
  }
}