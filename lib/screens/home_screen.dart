import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 23, 108, 255),
        title: 
      Text("SHOWROOM DITS MOTOR",),),
      body: Container(
        width: double.infinity,
        child: ListView(
          children: [
            Container(
              width: double.infinity,
              height: 300,
              padding: EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage('https://i0.wp.com/rpmsuper.com/wp-content/uploads/2017/10/showroom-mobil-bekas-1-700x350.jpg'))
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    color: Colors.lightBlueAccent,
                    child: Text("JUAL BELI MOBIL ANDA DENGAN HARGA YANG MANTAP!!!",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,),
                  )
                  )
                ],
              ),
            ),
          Container(
            width: double.infinity,
            height: 200,
            margin: EdgeInsets.only(left: 20),
            child: Row(
              children: [
                SizedBox(
                  width: 150,
                  height: 160,
                  child: Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQcoZVJKsvI2uqbzcGIbHjB5ejQwVE7IZuB1A&s',
                  fit: BoxFit.fitHeight,),),
                  SizedBox(
                    width: 10,),
                    Expanded(child:Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Cabang Pertama",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                  SizedBox(height: 5,),
                  Text("Menara Standard Chartered, RT.4/RW.4, Karet Semanggi, Kecamatan Setiabudi, Kota Jakarta Selatan, Daerah Khusus Ibukota Jakarta 12930",
                  style: TextStyle(fontSize: 14,color: Colors.grey),
                  maxLines: 2,overflow: TextOverflow.ellipsis,),
                  ],
                )
                    )
              ],
            ),
          ),
          Container(
            width: double.infinity,
            height: 200,
            margin: EdgeInsets.only(left: 20),
            child: Row(
              children: [
                SizedBox(
                  width: 150,
                  height: 160,
                  child: Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxvafObI5yTUEXB_2_Rz05xhLYPsDH6JlpDA&s',
                  fit: BoxFit.fitHeight ,), ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Cabang Kedua",style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                      SizedBox(
                        height: 5,
                      ),
                      Text("Jalan Sultan Agung No.153 A, Kecamatan Medan Satria, Kota Bekasi, Jawa Barat 17132 (Seberang RS. Ananda Bekasi)",
                      style: TextStyle(fontSize: 14,color: Colors.grey),
                      maxLines: 3,overflow: TextOverflow.ellipsis,)
                    ],
                  ))
              ],
            ),

          )
          ],
        ),
      ),
    );
  }
}