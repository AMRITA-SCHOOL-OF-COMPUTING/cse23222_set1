import "package:flutter/material.dart";
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class add extends StatefulWidget{
  _add createState() =>_add();
}
class _add extends State<add>{
  Widget build(BuildContext context){
    DateTime selectedDate=DateTime.now();
    TimeOfDay selectedTime=TimeOfDay.now();
    String name="Event 1";
    String venue="Anugraha Hall";
    Future<void> selectdatetime() async{
      var dt =await showDatePicker(context: context, firstDate: DateTime(DateTime.now().year-5), lastDate: DateTime(DateTime.now().year+5));
      if(dt!=null){
        setState(() {
          selectedDate=dt;
        });
      }
    }
    var col=FirebaseFirestore.instance.collection('events');
    Future<void> addEvent() async{
      await col.add(
        {
          'name':name,
          'venue':venue,
          'date':selectedDate,
        }
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text("Add Event"),),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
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
            SizedBox(height: 20,),
                        TextField(
                         onChanged: (val) => setState(() {
                           venue=val;
                         }),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Venue"),
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: ()=>selectdatetime(), child: Text("Pick D&T")),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: ()=>addEvent(), child: Text("Add Event"))
          ],
        ),
      ),
    );
  }
}
