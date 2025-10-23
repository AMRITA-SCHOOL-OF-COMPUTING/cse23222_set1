import 'package:flutter/material.dart';
import 'add.dart';
import 'main.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class edit extends StatefulWidget {
  const edit({super.key});

  @override
  _edit createState() => _edit();
}

class _edit extends State<edit> {
  var col=FirebaseFirestore.instance.collection('events');
  var events;
  Future<void> getEvents() async{
    var data = await col.get();
    if(data!=null){
      setState(() {
        events=data;
      });
    }
  }
  @override
  String name="Event 2";
  String venue="Seminar Hall";
    DateTime selectedDate=DateTime.now();
    Future<void> selectdatetime() async{
      var dt =await showDatePicker(context: context, firstDate: DateTime(DateTime.now().year-5), lastDate: DateTime(DateTime.now().year+5));
      if(dt!=null){
        setState(() {
          selectedDate=dt;
        });
      }
      var tt=await showTimePicker(context: context, initialTime: TimeOfDay.now());
    }
    Future<void> editEvent(var docId) async{
      col.doc(docId).update({
        'name':name,
        'venue':venue,
        'date':selectedDate,
      });
    }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Events')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Navigator', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
             ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                setState(() {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>myApp()));
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.add),
              title: const Text('Add Event'),
              onTap: () {
                setState(() {
                   Navigator.push(context,MaterialPageRoute(builder: (context)=>add()));
                });
              },
            ),
                        ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Edit Event'),
              onTap: () {
                setState(() {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>edit()));
                });
              },
            ),
          ],
        ),
      ),
      body:Padding(padding: EdgeInsets.all(16.0),
      child: Column(
        children: [
          ElevatedButton(onPressed: ()=>getEvents(), child: Text("Get Events")),
          Expanded(
            child: events==null?Text("No Events"):ListView.builder(
              itemCount: events.docs.length,
              itemBuilder: (context,index){
                final event=events.docs[index];
                return ListTile(
                  title: Text(event['name']),
                  subtitle: Text(event['venue']),
                   onTap: ()=>showDialog(context: context, 
            builder: (BuildContext context){
              return AlertDialog(
                content: Column(
                  children: [
            TextField(
              onChanged: (value) => setState(() {
                name=value;
              }),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Name"),
              ),
            ),
            SizedBox(height: 5,),
                        TextField(
                          onChanged: (val) => setState(() {
                            venue=val;
                          }),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Venue"),
              ),
            ),
            SizedBox(height: 5,),
            ElevatedButton(onPressed: ()=>selectdatetime(), child: Text("Pick D&T")),
            SizedBox(height: 5,),]
                ),
                actions: [ElevatedButton(onPressed: ()=>editEvent(event.id), child: Text("Update Event")),
                ElevatedButton(onPressed: ()=>Navigator.of(context).pop(), child: Text("Cancel"))],
              );
            }),
                );
              },) ),
        ],
      ),)
    );
  }
}