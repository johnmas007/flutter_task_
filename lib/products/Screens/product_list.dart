import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:http/http.dart' as http;

import '../../utils/app_urls.dart';

class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {

  @override
  void initState() {
    getProduct();
    // TODO: implement initState
    super.initState();
  }
  List<dynamic> products = [];
  getProduct(){
    try {
      var result = http.get(Uri.parse(AppUrls().getProductsUrl));
        result.then((value) {
          if (value.statusCode == 200) {
            setState(() {
              products=jsonDecode(value.body) as List<dynamic>;
            });
          }
          else {
            debugPrint("Failed to fetch");
          }
        } );
    }
    catch(error){
      debugPrint(error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:const Text("Product List",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 20),),
      ),
      body: ListView.builder(
        itemCount: products.length,
          itemBuilder: (context,index){
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Material(
                elevation: 2,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 300,
                          height: 400,
                          color: Colors.grey,
                          child: Image.network(products[index]["image_link"],fit: BoxFit.fill,),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(products[index]["name"],style: const TextStyle(fontWeight: FontWeight.w700,fontSize: 20),),
                              Text(products[index]["brand"],style: const TextStyle(fontWeight: FontWeight.w500,fontSize: 16),),
                              Text("₹ ${products[index]["price"]}",style: const TextStyle(fontWeight: FontWeight.w700,fontSize: 20),),
                              SizedBox(
                                  width: 120,
                                  child: StarRating(rating: products[index]["rating"] ?? 0)),
                              SizedBox(
                                  width: 300,
                                  child: Text(products[index]["description"],style: const TextStyle(fontWeight: FontWeight.w500,fontSize: 16),overflow: TextOverflow.ellipsis,)),
                            ],
                          ),
                        ),



                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
    );
  }
}
