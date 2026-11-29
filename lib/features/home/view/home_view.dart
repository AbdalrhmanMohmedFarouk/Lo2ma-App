import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/home/widgets/custom_card.dart';
import 'package:api/features/home/widgets/custom_text_filed.dart';
import 'package:api/features/home/widgets/food_list.dart';
import 'package:api/features/home/widgets/user_header.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final TextEditingController searchController = TextEditingController();

  final List<String> category = ["All", "Combos", "Sliders", "Classic"];

  int selectedItem = 0;

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.r19),
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  backgroundColor: Colors.white,
                  surfaceTintColor: Colors.white,
                  pinned: true,
                  floating: false,
                  scrolledUnderElevation: 0,
                  toolbarHeight: 185,
                  automaticallyImplyLeading: false,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Padding(
                      padding: EdgeInsets.only(top: AppSizes.h8),
                      child: Column(
                        children: [
                          UserHeader(),
                          SizedBox(height: AppSizes.h20),
                          CustomTextFiled(searchController: searchController),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizes.w15,
                      vertical: AppSizes.h5,
                    ),
                    child: FoodList(
                      foodCategory: category,
                      selectedItem: selectedItem,
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.all(AppSizes.r15),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      return CustomCard(
                        name: "Cheeseburger",
                        description: "Wendy's Burger",
                        image: "assets/images/test.png",
                        rate: "4.9",
                      );
                    }, childCount: 10),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.7,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
