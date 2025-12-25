import 'package:facebook/data.dart';
import 'package:flutter/material.dart';

class FirstStory extends StatelessWidget {
  const FirstStory({
    super.key,
    required this.index,
  });

  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
      width: 112,
      decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      ),
      child: Stack(
        children: [
          Column(
            children: [
              Container(
                height: 110,
                decoration: BoxDecoration(
                  borderRadius:const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                  image: DecorationImage(
                    image: AssetImage(Data.dataList[index].imgPath),
                    fit: BoxFit.cover
                    )
                ),
              ),
              const SizedBox(height: 15,),
             const Text(
                'Create a\nStory',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xff242527),
                  fontSize: 15,
                  fontWeight: FontWeight.w600
                ),
                ),    
            ],
          ),
          Positioned(
            top: 100,
            left: 43,
            child: Container(
              height: 30,
                width: 30,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(100),
                  ),
              child: Center(
                child: Container(
                  height: 26,
                  width: 26,
                  decoration: BoxDecoration(
                    color: const Color(0xff1877F2),
                    borderRadius: BorderRadius.circular(100)
                  ),
                child:const Center(
                  child: Icon(
                    Icons.add,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                ),
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}