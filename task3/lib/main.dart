import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CustomScrollViewExample(),
    ),
  );
}

class CustomScrollViewExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          // 1. SliverAppBar with Parallax Effect (Network Image)
          SliverAppBar(
            pinned: true,
            expandedHeight: 200.0,
            flexibleSpace: FlexibleSpaceBar(
              title: Text('Parallax Effect'),
              background: Image.network(
                'https://images.unsplash.com/photo-1506744038136-46273834b3fb', // example URL
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 2. SliverList (Rows)
          SliverList(
            delegate: SliverChildBuilderDelegate((
              BuildContext context,
              int index,
            ) {
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.green,
                  child: Text('${index + 1}'),
                ),
                title: Text('Row ${index + 1}'),
                subtitle: Text('Subtitle Row ${index + 1}'),
                trailing: Icon(Icons.star_border),
              );
            }, childCount: 3),
          ),

          // 3. SliverGrid (Grid Items)
          SliverGrid(
            delegate: SliverChildBuilderDelegate((
              BuildContext context,
              int index,
            ) {
              return Card(
                margin: EdgeInsets.all(8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_cart, size: 40, color: Colors.amber),
                    Text('Grid ${index + 1}'),
                  ],
                ),
              );
            }, childCount: 9),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10.0,
              crossAxisSpacing: 10.0,
            ),
          ),
        ],
      ),
    );
  }
}
