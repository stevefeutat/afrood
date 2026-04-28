import 'package:afrood/components/categorie_item.dart';
import 'package:afrood/components/custom_text_button.dart';
import 'package:afrood/components/custom_textbox.dart';
import 'package:afrood/components/feature_item.dart';
import 'package:afrood/components/notification_box.dart';
import 'package:afrood/components/popular_item.dart';
import 'package:afrood/models/data.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.centerLeft,
              child: Icon(
                Icons.clear_all_rounded,
                size: 28,
              ),
            ),
          ),
          NotificationBox(
            number: 1,
          )
        ],
      ),
    );
  }

  _buildBody() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 15, right: 15),
            child:
             /* FirebaseAuth.instance.currentUser != null
                ? Text(
                    'Hello ${FirebaseAuth.instance.currentUser!.displayName}',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  )
                : */
                 Text(
                    'Hello Eric!',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
          ),
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsets.only(left: 15, right: 15),
            child: Text(
              "Find Your Meals",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Padding(
            padding: EdgeInsets.only(left: 15, right: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Popular",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                CustomTextButton(
                  text: "See all",
                  style: TextStyle(fontSize: 14, color: Color(0xFF3E4249)),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          _buildPopulars(),
          const SizedBox(
            height: 25,
          ),
          _buildSearch(),
          const SizedBox(
            height: 25,
          ),
          _buildCategories(),
          const SizedBox(
            height: 20,
          ),
          Padding(
            padding: EdgeInsets.only(left: 15, right: 15),
            child: _buildFeatured(),
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }

  _buildSearch() {
    return Padding(
      padding: EdgeInsets.only(left: 15, right: 15),
      child: CustomTextBox(
        hint: "Search",
        prefix: Icon(Icons.search, color: Color(0xFF3E4249)),
        suffix: Icon(
          Icons.filter_list_outlined,
          color: Color(0xFFFF7D31),
        ),
      ),
    );
  }

  _buildCategories() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.only(bottom: 5, left: 15),
      child: Row(
        children: [
          ...List.generate(
            categories.length,
            (index) => CategoryItem(
              data: categories[index],
              seleted: categories[index]['isSelected'],
              onTap: () {
                setState(() {
                  categories[index]['isSelected'] =
                      !categories[index]['isSelected'];
                });
              },
            ),
          )
        ],
      ),
    );
  }

  _buildPopulars() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.only(left: 15),
      child: Row(
        children: List.generate(
          populars.length,
          (index) => PopularItem(
            data: populars[index],
          ),
        ),
      ),
    );
  }

  _buildFeatured() {
    return Column(
      children: List.generate(
        featured.length,
        (index) => FeaturedItem(data: featured[index]),
      ),
    );
  }
}
