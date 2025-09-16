import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Datasave extends StatefulWidget {
  const Datasave({super.key});

  @override
  State<Datasave> createState() => _DatasaveState();
}

class _DatasaveState extends State<Datasave> {
TextEditingController namecontroller=TextEditingController();
TextEditingController agecontroller=TextEditingController();
TextEditingController placecontroller=TextEditingController();
TextEditingController hobbiescontroller=TextEditingController(); 
String?username;
int?age;
String?place;
List<String>savedhobbies=[];
@override
void initState(){super.initState();loadusername();}
Future<void> saveusername()async{
  final dataprfe=await SharedPreferences.getInstance();
  await dataprfe.setString("username", namecontroller.text);
  await dataprfe.setInt("age", int.tryParse(agecontroller.text)??0);
  await dataprfe.setString("place", placecontroller.text);
  List<String>hobbielist=hobbiescontroller.text.split(",").map((e) => e.trim(),).where((element) => element.isNotEmpty,).toList();
  await dataprfe.setStringList('hobbies', hobbielist);
  loadusername();
}
Future<void>loadusername() async{
  final dataprfe=await SharedPreferences.getInstance();
  setState(() {
    username=dataprfe.getString("username")??"not saved";
    age=dataprfe.getInt("age")??0;
    place=dataprfe.getString("place")??"not saved";
   savedhobbies=dataprfe.getStringList("hobbies")??[];
  });
}
Future<void>deletusername()async{
  final dataprfe=await SharedPreferences.getInstance();
  await dataprfe.remove("username");
  await dataprfe.remove("age");
  await dataprfe.remove("place");
  await dataprfe.remove("hobbies");
  loadusername();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Saved Data",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 80),
            Text("Name:${username}",style: TextStyle(fontWeight: FontWeight.bold),),
            Text("Age:${age}",style: TextStyle(fontWeight: FontWeight.bold),),
            Text("Place:${place}",style: TextStyle(fontWeight: FontWeight.bold),),
            Text("Hobbies:${savedhobbies.join(",")}",style: TextStyle(fontWeight: FontWeight.bold),),
            SizedBox(height: 30),
            TextFormField(controller: namecontroller,
              decoration: InputDecoration(
                hintText: "Name",
                border: OutlineInputBorder(borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(18),
                ),filled: true,fillColor: const Color.fromARGB(255, 248, 201, 216),
              ),
            ),
            SizedBox(height: 10),
            TextFormField(controller: agecontroller,
              decoration: InputDecoration(
                hintText: "Age",
                border: OutlineInputBorder(borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(18),
                ),filled: true,fillColor: const Color.fromARGB(255, 248, 201, 216)
              ),
            ),
            SizedBox(height: 10),
            TextFormField(controller: placecontroller,
              decoration: InputDecoration(
                hintText: "Place",
                border: OutlineInputBorder(borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(18),
                ),filled: true,fillColor: const Color.fromARGB(255, 248, 201, 216),
              ),
            ),
            SizedBox(height: 10),
            TextFormField(controller: hobbiescontroller,
              decoration: InputDecoration(
                hintText: "Hobbies in comma separated",
                border: OutlineInputBorder(borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(18),
                ),filled: true,fillColor: const Color.fromARGB(255, 248, 201, 216)
              ),
            ),
            SizedBox(height: 30),
            Row(
              children: [SizedBox(width: 30,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.pink,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                  onPressed: () {saveusername();},
                  child: Text("Save"),
                ),
                SizedBox(width: 200),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                  onPressed: () {deletusername();},
                  child: Icon(Icons.delete, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
