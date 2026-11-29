import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/home/widgets/custom_card.dart';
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
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.r19),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Hungry?",
                            style: TextStyle(
                              fontFamily: "LuckiestGuy",
                              fontSize: AppSizes.f50,
                              fontWeight: FontWeight.w400,
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(
                            height: AppSizes.h60,
                            width: AppSizes.w60,
                            child: CircleAvatar(
                              radius: AppSizes.r90,
                              child: Image.asset("assets/images/image 1.png"),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Hello, Rich Sonic",
                        style: TextStyle(
                          fontFamily: "Poppins",
                          fontSize: AppSizes.f18,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF6A6A6A),
                        ),
                      ),
                      SizedBox(height: AppSizes.h17),
                      Material(
                        borderRadius: BorderRadius.circular(AppSizes.r30),
                        elevation: 10,
                        shadowColor: Colors.grey,
                        child: TextField(
                          controller: searchController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: EdgeInsets.fromLTRB(
                              AppSizes.w25,
                              AppSizes.h18,
                              AppSizes.w28,
                              AppSizes.h14,
                            ),
                            prefixIcon: Icon(
                              Icons.search_outlined,
                              size: AppSizes.r28,
                              color: const Color(0xFF3C2F2F),
                            ),
                            hint: Text(
                              "Search",
                              style: TextStyle(
                                fontFamily: "Roboto",
                                fontSize: AppSizes.f18,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF3C2F2F),
                              ),
                            ),
                            enabled: true,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppSizes.r30),
                              borderSide: const BorderSide(color: Colors.white),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppSizes.r20),
                              borderSide: const BorderSide(color: Colors.white),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppSizes.r20),
                              borderSide: BorderSide(color: AppColors.error),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: AppSizes.h42),

                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(category.length, (index) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedItem = index;
                                });
                              },
                              child: Container(
                                margin: EdgeInsets.only(right: AppSizes.w4),
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSizes.w28,
                                  vertical: AppSizes.h16,
                                ),
                                height: AppSizes.h50,
                                decoration: BoxDecoration(
                                  color: selectedItem == index
                                      ? AppColors.primary
                                      : const Color(0xFFF3F4F6),
                                  borderRadius: BorderRadius.circular(
                                    AppSizes.r22,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    category[index],
                                    style: TextStyle(
                                      fontFamily: "Poppins",
                                      fontSize: AppSizes.f16,
                                      fontWeight: FontWeight.w500,
                                      color: selectedItem == index
                                          ? const Color(0xFFF5F5F5)
                                          : const Color(0xFF6A6A6A),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),

                      SizedBox(height: AppSizes.h42),
                    ],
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
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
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
