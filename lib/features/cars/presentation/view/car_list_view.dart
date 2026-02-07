import 'package:flutter/material.dart';
import 'package:vehify_car_rental/features/cars/presentation/widget/glass_serch_bar.dart';

class CarListView extends StatelessWidget {
  const CarListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            pinned: true,
            expandedHeight: 300,

            flexibleSpace: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              child: Container(
                color: Colors.blue,
                child: const FlexibleSpaceBar(
                  titlePadding: EdgeInsets.only(left: 16, bottom: 80),
                  title: Text("Cars", style: TextStyle(fontSize: 26)),
                ),
              ),
            ),

            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(80),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: GlassSearchBar(),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Container(
              color: Colors.green,
              width: double.infinity,
              height: 800,
            ),
          ),
        ],
      ),
    );
  }
}
