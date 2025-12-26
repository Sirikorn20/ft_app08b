
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ft_app08b/screens/car_screen.dart';

class CSHome extends StatefulWidget {
  const CSHome({super.key});

  @override
  State<CSHome> createState() => _CSHomeState();
}

class _CSHomeState extends State<CSHome> {
  int _index = 0;

  static const pages = <Widget>[
    CarScreen(),
    Icon(Icons.car_crash_outlined, size: 100,),
    Icon(Icons.bike_scooter, size: 100,),
    Icon(Icons.train, size: 100,),
    Icon(Icons.directions_boat_filled_outlined, size: 100,),
    Icon(Icons.airplanemode_active, size: 100,),
  ];

  void _selectTab(int index) {
    setState(() {
      _index = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('CSApp08b', style: TextStyle(color: Colors.blue),),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      endDrawer: Drawer(
        child: ListView(children: [
          DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.pinkAccent[200]
              ),
                child: Center(child: Column(
                  children: [
                    CircleAvatar(
                      backgroundImage: NetworkImage('https://picsum.photos/100/200?random=1'),
                    ),
                    SizedBox(height: 15,),
                    Text('Transport'),

                  ],
                )),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.car_crash),),
            title: Text('Car'),
            selected: _index == 0,
            onTap: (){
              _selectTab(0);
              //Navigator.of(context).pop();
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.bike_scooter_outlined),),
            title: Text('Bike'),
            selected: _index == 1,
            onTap: (){
              _selectTab(1);
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.train_sharp),),
            title: Text('Train'),
            selected: _index == 2,
            onTap: (){
              _selectTab(2);
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.directions_boat_filled_outlined),),
            title: Text('Boat'),
            selected: _index == 3,
            onTap: (){
              _selectTab(3);
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.airplanemode_active),),
            title: Text('Airplane'),
            selected: _index == 4,
            onTap: (){
              _selectTab(4);
              Navigator.pop(context);
            },
          ),

          ],
        ),
      ),
      body: Center(child: pages[_index] ),
      ),
    );
  }
}
