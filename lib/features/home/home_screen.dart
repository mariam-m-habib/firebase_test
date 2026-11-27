import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../login/login_screen.dart';
import '../product_details/product_details_screen.dart';
import 'home_cubit.dart';
import 'home_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getProducts(),
      child: Scaffold(
        appBar: AppBar(
          title: Text("Phone Store"),
          scrolledUnderElevation: 0,
          actions: [
          IconButton(icon: Icon(Icons.logout),
             onPressed: () async {
              await FirebaseAuth.instance.signOut();
                Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => LoginScreen()),);
              },),
            ],
        ),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            var cubit = context.read<HomeCubit>();
            return Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  TextField(decoration: InputDecoration(
                      hintText: "Search by name",
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      cubit.searchProducts(value);
                    },),
                  SizedBox(height: 10),
                  Expanded(
                    child: state is HomeLoading ? Center(child: CircularProgressIndicator())
                      : ListView.builder(
                        itemCount: cubit.filteredProducts.length,
                          itemBuilder: (context, index) {
                            var product = cubit.filteredProducts[index];
                              return Card(
                                child: ListTile(
                                title: Text(product["name"]),
                                 subtitle: Text("${product["price"]} EGP"),
                                trailing:Icon(Icons.arrow_forward_ios, size: 16),
                                  onTap: () {
                                    Navigator.push(context,MaterialPageRoute(builder: (context) =>ProductDetailsScreen(product: product),),);
                                  },),
                              );
                            },
                           ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}