import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<XFile> photolist = [];
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Photo List"),
        centerTitle: true,
        backgroundColor: Colors.blue,

        actions: [
          IconButton(onPressed: _cameraFunctionality, icon: Icon(Icons.camera, color: Colors.black, size: 25)),
        ],
      ),
      body: photolist.isEmpty ? 
          Center(child: Text("No images"))
          : GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1 ,
              ),
              itemCount: photolist.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    clipBehavior: Clip.hardEdge,
                    child: Image.file(File(photolist[index].path), fit: BoxFit.cover,),

                    ),
                );
              },
            )
    );
  }
  void _cameraFunctionality(){
    getImage().then((value) {
      setState(() {
        photolist.add(value!);
      });
    });
  }
  Future<XFile?> getImage() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
    return photo;
  }
}