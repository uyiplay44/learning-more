import 'package:firebase_auth/constant/color.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  List<String> get items => List.generate(10, (index) => 'Items # $index');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome'),
        centerTitle: true,
        toolbarHeight: 120,
        backgroundColor: bgColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: Colors.deepPurple,
            flexibleSpace: FlexibleSpaceBar(
              title: Text('Learning Customer'),
              background: Image.asset(
                'lib/assets/img_6.jpg',
                fit: BoxFit.cover,
                height: 200,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Text('Welcome Home'),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate((
              BuildContext context,
              int index,
            ) {
              return Container(
                margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors
                      .primaries[index % Colors.primaries.length]
                      .shade500,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(offset: Offset(0, 10), color: Colors.black87),
                  ],
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.all(20),
                  title: Text(items[index]),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
