import 'package:bcc_fetch/model/product_model.dart';
import 'package:flutter/material.dart';

import '../services/api_service.dart';

class HomePageModel extends StatefulWidget {
  const HomePageModel({Key? key}) : super(key: key);

  @override
  State<HomePageModel> createState() => _HomePageModelState();
}

class _HomePageModelState extends State<HomePageModel> {
  @override
  Widget build(BuildContext context) {
    final ApiService apiService = ApiService();
    return Scaffold(
      appBar: AppBar(title: Text("Home Page Model")),
      body: FutureBuilder<List<ProductModel>>(
      future: apiService.getProductswithModel(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            print(snapshot.error.toString());
            return Center(child: Text(snapshot.error.toString()));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(snapshot.data![index].rating!.rate.toString()),
                  subtitle: Text(snapshot.data![index].description.toString()),
                );
              },
            );
          }
        },
      ),
    );
  }
}
