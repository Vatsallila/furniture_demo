//360 degree
import 'package:flutter/material.dart';
import 'package:furniture_demo/chair_page.dart';
import 'package:imageview360/imageview360.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({Key? key}) : super(key: key);

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DetailScreen> {

  List<ImageProvider> imageList = <ImageProvider>[];
  bool autoRotate = false;
  int rotationCount = 22;
  int swipeSensitivity = 2;
  bool allowSwipeToRotate = true;
  bool imagePrecached = true;

  @override
  void initState() {
    super.initState();
    updateImageList(context);
  }

  void updateImageList(BuildContext context) {
    for (int i = 1; i <= 6; i++) {
      imageList.add(AssetImage('images/images$i.png',));
    }
  }


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          color: Colors.white,
          child: Column(
            children: [Container(child:Text(''),height: 150),
              Container(

                child: Stack(
                  children: [ Container(child: Image.asset('images/layout1.png',fit: BoxFit.cover, height: 500,),),
                    ImageView360(
                      key: UniqueKey(),
                      imageList: imageList,
                      autoRotate: autoRotate,
                      rotationCount: rotationCount,
                      swipeSensitivity: swipeSensitivity,
                      allowSwipeToRotate: allowSwipeToRotate,
                      onImageIndexChanged: (currentImageIndex) {
                        print("currentImageIndex: $currentImageIndex");
                      },
                    ),
                  ],
                ),
              ),

              Container(
                  width: size.width,
                  decoration: new BoxDecoration(
                      color: Colors.pink,
                      borderRadius: new BorderRadius.only(
                        topLeft: const Radius.circular(40.0),
                        topRight: const Radius.circular(40.0),
                      )
                  ),
              ),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

buildColorWidgets() {
}