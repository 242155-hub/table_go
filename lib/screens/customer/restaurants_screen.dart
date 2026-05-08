import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../models/meal_model.dart';
import '../../providers/cart_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/table_provider.dart';
import '../../widgets/restaurant_card.dart';

class RestaurantsScreen extends StatefulWidget {
  const RestaurantsScreen({super.key});

  @override
  State<RestaurantsScreen> createState() => _RestaurantsScreenState();
}

class _RestaurantsScreenState extends State<RestaurantsScreen> {
  String selectedCategory = 'All';
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final tableProvider = context.watch<TableProvider>();
    final isArabic =
        context.watch<LanguageProvider>().isArabic;

    final categories = isArabic
        ? [
      'الكل',
      'بيتزا',
      'برغر',
      'مشروبات',
      'حلويات',
      'سوشي',
    ]
        : [
      'All',
      'Pizza',
      'Burgers',
      'Drinks',
      'Desserts',
      'Sushi',
    ];

    final query = searchQuery.toLowerCase().trim();

    final filteredRestaurants = restaurants.where((restaurant) {
      final selected = categories.indexOf(selectedCategory);

      final englishCategories = [
        'All',
        'Pizza',
        'Burgers',
        'Drinks',
        'Desserts',
        'Sushi',
      ];

      final currentCategory =
      selected >= 0 ? englishCategories[selected] : 'All';

      final matchesCategory =
          currentCategory == 'All' ||
              restaurant.categories.contains(currentCategory);

      final matchesSearch =
          query.isEmpty ||
              restaurant.name.toLowerCase().contains(query) ||
              restaurant.category.toLowerCase().contains(query);

      return matchesCategory && matchesSearch;
    }).toList();

    final filteredMeals = meals.where((meal) {
      final restaurant = restaurants.firstWhere(
            (r) => r.id == meal.restaurantId,
      );

      final selected = categories.indexOf(selectedCategory);

      final englishCategories = [
        'All',
        'Pizza',
        'Burgers',
        'Drinks',
        'Desserts',
        'Sushi',
      ];

      final currentCategory =
      selected >= 0 ? englishCategories[selected] : 'All';

      final matchesCategory =
          currentCategory == 'All' ||
              restaurant.categories.contains(currentCategory);

      final matchesSearch =
          query.isEmpty ||
              meal.name.toLowerCase().contains(query) ||
              restaurant.name.toLowerCase().contains(query);

      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding:
                const EdgeInsets.fromLTRB(20, 18, 20, 8),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 48,
                          width: 48,
                          decoration: BoxDecoration(
                            gradient: AppColors.gradient,
                            borderRadius:
                            BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.restaurant_menu_rounded,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Table Go',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 18,
                                  color: AppColors.text,
                                ),
                              ),
                              Text(
                                isArabic
                                    ? 'يافا، فلسطين'
                                    : 'Jaffa, Palestine',
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.customerNotifications,
                            );
                          },
                          child: Container(
                            height: 46,
                            width: 46,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius:
                              BorderRadius.circular(16),
                              border: Border.all(
                                color: AppColors.border,
                              ),
                            ),
                            child: const Icon(
                              Icons.notifications_none_rounded,
                              color: AppColors.text,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 26),

                    Text(
                      isArabic
                          ? 'اطلب\nطعامك المفضل'
                          : 'Order your\nfavorite food',
                      style: const TextStyle(
                        fontSize: 34,
                        height: 1.1,
                        fontWeight: FontWeight.w900,
                        color: AppColors.text,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      isArabic
                          ? 'وجبات طازجة، توصيل سريع، وطلب ذكي للطاولات.'
                          : 'Fresh meals, fast delivery, and smart table ordering.',
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 22),

                    Container(
                      height: 56,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius:
                        BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.border,
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search_rounded,
                            color: AppColors.muted,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              onChanged: (value) {
                                setState(() {
                                  searchQuery = value;
                                });
                              },
                              decoration: InputDecoration(
                                hintText: isArabic
                                    ? 'ابحث عن مطاعم أو وجبات...'
                                    : 'Search restaurants or meals...',
                                border: InputBorder.none,
                                hintStyle: const TextStyle(
                                  color: AppColors.muted,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(),
                        ],
                      ),
                    ),

                    const SizedBox(height: 22),

                    SizedBox(
                      height: 44,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        separatorBuilder: (_, __) =>
                        const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final category =
                          categories[index];

                          final selected =
                              selectedCategory == category;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedCategory = category;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(
                                milliseconds: 250,
                              ),
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal: 18,
                              ),
                              decoration: BoxDecoration(
                                gradient: selected
                                    ? AppColors.gradient
                                    : null,
                                color: selected
                                    ? null
                                    : AppColors.white,
                                borderRadius:
                                BorderRadius.circular(18),
                                border: Border.all(
                                  color: selected
                                      ? Colors.transparent
                                      : AppColors.border,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  category,
                                  style: TextStyle(
                                    color: selected
                                        ? Colors.white
                                        : AppColors.text,
                                    fontWeight:
                                    FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 22),

                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.qrScanner,
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: AppColors.gradient,
                          borderRadius:
                          BorderRadius.circular(28),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    isArabic
                                        ? 'امسح QR للطاولة'
                                        : 'Scan table QR',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight:
                                      FontWeight.w900,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  Text(
                                    isArabic
                                        ? 'اطلب مباشرة من الطاولة بدون انتظار.'
                                        : 'Order directly from your table without waiting.',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              height: 66,
                              width: 66,
                              decoration: BoxDecoration(
                                color: Colors.white
                                    .withOpacity(0.2),
                                borderRadius:
                                BorderRadius.circular(22),
                              ),
                              child: const Icon(
                                Icons.qr_code_scanner_rounded,
                                color: Colors.white,
                                size: 34,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius:
                        BorderRadius.circular(18),
                        border: Border.all(
                          color: AppColors.border,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            tableProvider.tableNumber != null
                                ? Icons.table_bar_rounded
                                : Icons.qr_code_rounded,
                            color:
                            tableProvider.tableNumber !=
                                null
                                ? AppColors.primary
                                : AppColors.muted,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              tableProvider.tableNumber !=
                                  null
                                  ? isArabic
                                  ? 'أنت تطلب من الطاولة ${tableProvider.tableNumber}'
                                  : 'You are ordering from Table ${tableProvider.tableNumber}'
                                  : isArabic
                                  ? 'امسح QR قبل الطلب.'
                                  : 'Scan table QR before ordering.',
                              style: TextStyle(
                                fontWeight:
                                FontWeight.w900,
                                color:
                                tableProvider.tableNumber !=
                                    null
                                    ? AppColors.text
                                    : AppColors.muted,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(
                      isArabic
                          ? 'الوجبات المشهورة'
                          : 'Popular Meals',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: AppColors.text,
                      ),
                    ),

                    const SizedBox(height: 14),

                    SizedBox(
                      height: 230,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: filteredMeals.length,
                        separatorBuilder: (_, __) =>
                        const SizedBox(width: 14),
                        itemBuilder: (context, index) {
                          return _HomeMealCard(
                            meal: filteredMeals[index],
                            isArabic: isArabic,
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 26),

                    Text(
                      isArabic
                          ? 'المطاعم المشهورة'
                          : 'Popular Restaurants',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: AppColors.text,
                      ),
                    ),

                    const SizedBox(height: 14),
                  ],
                ),
              ),
            ),

            SliverPadding(
              padding:
              const EdgeInsets.fromLTRB(20, 0, 20, 110),
              sliver: SliverList.separated(
                itemCount: filteredRestaurants.length,
                separatorBuilder: (_, __) =>
                const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return RestaurantCard(
                    restaurant:
                    filteredRestaurants[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeMealCard extends StatelessWidget {
  final Meal meal;
  final bool isArabic;

  const _HomeMealCard({
    required this.meal,
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();

    final restaurant = restaurants.firstWhere(
          (r) => r.id == meal.restaurantId,
    );

    return Container(
      width: 170,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
            BorderRadius.circular(20),
            child: Image.network(
              meal.image,
              height: 96,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            meal.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.text,
              fontWeight: FontWeight.w900,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            restaurant.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          Row(
            children: [
              Text(
                '\$${meal.price.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  cart.addToCart(meal);

                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    SnackBar(
                      content: Text(
                        isArabic
                            ? 'تمت إضافة ${meal.name}'
                            : '${meal.name} added to cart',
                      ),
                    ),
                  );
                },
                child: Container(
                  height: 34,
                  width: 34,
                  decoration: BoxDecoration(
                    gradient: AppColors.gradient,
                    borderRadius:
                    BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}