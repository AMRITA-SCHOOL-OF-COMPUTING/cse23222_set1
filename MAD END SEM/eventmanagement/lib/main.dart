import 'package:flutter/material.dart';
import 'add.dart';
import 'edit.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main(){
  WidgetsFlutterBinding.ensureInitialized();
  Firebase.initializeApp(options: FirebaseOptions(apiKey: "AIzaSyA0xNILAWo9zihNxsaObIVAQ7SSVtHlHHw",
  authDomain: "endsembackend.firebaseapp.com",
  projectId: "endsembackend",
  storageBucket: "endsembackend.firebasestorage.app",
  messagingSenderId: "423656928311",
  appId: "1:423656928311:web:e526becf46e27afe533bb2",
  measurementId: "G-S6584XF1NX"));
  runApp(MaterialApp(
    home: myApp(),
    debugShowCheckedModeBanner: false,
  ));
}

class myApp extends StatefulWidget {
  const myApp({super.key});

  @override
  _myApp createState() => _myApp();
}

class _myApp extends State<myApp> {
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Event Manager')),
      drawer: Drawer(
        child: 
        ListView(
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
      floatingActionButton: FloatingActionButton(onPressed: ()=>{
        Navigator.push(context,MaterialPageRoute(builder: (context)=>add()))
      },child: Text("Add"),),
      body: Padding(padding: EdgeInsets.all(16.0),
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
                  onTap: ()=>Navigator.push(context,MaterialPageRoute(builder: (context)=>eventDetails(eventName: event['name'], venue: event['venue']))),
                );
              },) ),
        ],
      ),)
    );
  }
}
class eventDetails extends StatelessWidget{
  String eventName;
  String venue;
  eventDetails({required this.eventName,required this.venue});
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text(eventName),),
      body: Padding(padding: EdgeInsets.all(16.0),
      child: Column(
        children: [
          Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEfG4owot6a6iKo7zexk0C1IPmR9IkQGxccg&s"),
          SizedBox(height: 10,),
          Text(venue),
          SizedBox(height: 10,),
          Text("There was a time in his life when her rudeness would have set him over the edge. He would have raised his voice and demanded to speak to the manager. That was no longer the case. He barely reacted at all, letting the rudeness melt away without saying a word back to her. He had been around long enough to know where rudeness came from and how unhappy the person must be to act in that way. All he could do was feel pity and be happy that he didn't feel the way she did to lash out like that.")
        ],
      ),),
    );
  }
}