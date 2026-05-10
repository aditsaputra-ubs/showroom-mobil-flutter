
import 'package:flutter/material.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 23, 108, 255),
        title: Text("SHOWROOM DITS MOTOR",),),
    body: ListView(
      children: [
    Container(
      width: double.infinity,
      height: 200,
      child: Row(
        children: [
          SizedBox(
            width: 200,
            height: 150,
            child: Image.network('https://upload.wikimedia.org/wikipedia/commons/7/73/2020_Toyota_Avanza_1.5_Veloz_%28front%29%2C_West_Surabaya_03.jpg',
            fit: BoxFit.fitHeight,),),
            SizedBox(width: 10,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("AVANZA VELOZ", style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,)),
                  SizedBox(width: 5,),
                  Text("mobil MPV keluarga yang tangguh dan irit bahan bakar,Mesin 1.5L,Transmisi Matic,RWD",style: TextStyle(fontSize: 10,color: Colors.grey),
                  maxLines: 3,overflow: TextOverflow.ellipsis),
                  SizedBox(
                    child: Text("RP.168.000.000",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                  ),
                ]
              )),
        ],
      ),
    ),
Row(children: [SizedBox(
  width: 200,
  height: 150,
  child: Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQU3mq1eI5s8VKZWg8_xNWeX62Uko8788eh8w&s',
   fit: BoxFit.fitHeight,)),
   SizedBox(width: 10,),
   Expanded(child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text("CHERY TIGGO 8",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
      SizedBox(width: 5,),
      Text( "SUV premium 7 penumpang yang memadukan kabin luas,Mesin: 1.6L,Transmisi: Otomatis 7 (7 Percepatan DCT),RWD, performa bertenaga, dan teknologi dan fitur yang canggih, kapasitas 7 Seater",
      style: TextStyle(fontSize: 10,color: Colors.grey),
      maxLines: 4,overflow: TextOverflow.ellipsis),
      SizedBox(child: Text("RP.320.000.000",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),)
    ],
   ))
   ],
  ),
  Row(
    children: [
      SizedBox(
        width: 200,
        height: 150, 
        child: Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfRj_pW59HS2PQOu5MV_WS5oyK8rjN_gF2GA&s',
        fit: BoxFit.fitHeight,),),
        SizedBox(width: 10,),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("TOYOTA KIJANG INNOVA REBORN", style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
            SizedBox(width: 5,),
            Text("MPV keluarga yang sangat populer di Indonesia, dikenal karena ketangguhan mesinnya, kenyamanan kabin, serta nilai jual kembali yang stabil. Mobil ini memiliki kapasitas 7 penumpang, dilengkapi fitur modern, Mesin Bensin ((1.998) cc Dual VVT-i) dan Mesin Diesel ((2.393) cc)GD-FTV VNT Intercooler)",
            style: TextStyle(fontSize: 10,color: Colors.grey),
            maxLines: 4,overflow: TextOverflow.ellipsis,),
            SizedBox(
              child: Text("RP.400.000.000",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),)
          ],
        ))
    ],
  ),
  Row(children: [
    SizedBox(
      width: 200,
    height: 150,
    child: Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWRSfUoLJV0tNfRChwGYAjcVDcTOhgiAoPnw&s',
    fit: BoxFit.fitHeight,),),
    SizedBox(width: 10,),
    Expanded(child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Toyota Camry",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
        SizedBox(width: 5,),
        Text("sedan kelas menengah atas yang diproduksi oleh Toyota dengan desain yang mewah, terkenal sebagai standar kenyamanan premium, mobil ini menawarkan kombinasi performa mesin yang tangguh, kabin yang sangat senyap,Mesin Hybrid tenaga 2.7 CC",
        style: TextStyle(fontSize: 10,color: Colors.grey),
        maxLines: 4,overflow: TextOverflow.ellipsis,),
        SizedBox(
          child: Text("RP.450.000.000",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
        )
      ],
    ))
  ],

  ),
  Row(
    children: [
      SizedBox(width: 200,
      height: 150,
      child: Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRF8Zun4bXJdXaNnXQsFJU2pCV-erMR4SNuyg&s',
      fit: BoxFit.fitHeight,),),
      SizedBox(width: 10,),
      Expanded(child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Toyota Fortuner",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
          SizedBox(width: 5,),
          Text("SUV (Sport Utility Vehicle) kelas menengah yang sangat populer karena bermesin Diesel 2.8 CC dan memadukan ketangguhan melibas berbagai medan dengan kenyamanan dan kemewahan untuk penggunaan sehari-hari",
          style: TextStyle(fontSize: 10, color: Colors.grey), 
          maxLines: 4,overflow: TextOverflow.ellipsis,),
          SizedBox(
            child: Text("RP.195.000.000",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
          )
        ],
      ))
    ],
  )
  ],
       
    )
    );
  }
}