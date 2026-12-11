import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'stagger_in.dart';

const _darkGreen = Color(0xFF3E4E1D);
const _green = Color(0xFF7E9D43);
const _lightGreen = Color(0xFFA6CB5C);
const _background = Color(0xFFF4F6EF);
const _ink = Color(0xFF15170F);
const _grey = Color(0xFFA0A398);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _category = 0;
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _background,
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Stack(
                children: [
                  // Green backdrop that ends behind the banner.
                  _GreenBackdrop(height: top + 149, fullHeight: top + 149),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: top + 61),
                      const StaggerIn(delay: 110, child: _Banner()),
                      const SizedBox(height: 22),
                      const StaggerIn.left(
                        delay: 220,
                        child: _SectionTitle('Categories', seeAll: true),
                      ),
                      const SizedBox(height: 10),
                      StaggerIn(delay: 330, child: _buildCategories()),
                      const SizedBox(height: 22),
                      const StaggerIn.left(
                        delay: 440,
                        child: _SectionTitle('Order again'),
                      ),
                      const SizedBox(height: 12),
                      const StaggerIn(delay: 500, child: _OrderAgain()),
                      const SizedBox(height: 22),
                      const StaggerIn.left(
                        delay: 560,
                        child: _SectionTitle('Deals for you', seeAll: true),
                      ),
                      const SizedBox(height: 12),
                      const StaggerIn(delay: 620, child: _Deals()),
                      const SizedBox(height: 22),
                      const _SectionTitle('Popular restaurants near you'),
                      const SizedBox(height: 12),
                      const _Restaurants(),
                      const SizedBox(height: 22),
                      const _SectionTitle('Fast delivery · 15 min or less'),
                      const SizedBox(height: 12),
                      const _FastDelivery(),
                      const SizedBox(height: 22),
                      const _SectionTitle('Best Sellers', seeAll: true),
                      const SizedBox(height: 12),
                      const _BestSellers(),
                      const SizedBox(height: 24),
                    ],
                  ),
                ],
              ),
            ),
            // Stays on top while the page scrolls. It paints the same gradient
            // as the backdrop, so the two look like one shape at the top.
            Stack(
              children: [
                _GreenBackdrop(height: top + 64, fullHeight: top + 149),
                Padding(
                  padding: EdgeInsets.only(top: top + 5),
                  child: const StaggerIn(
                    delay: 0,
                    from: Offset(0, -0.5),
                    child: _AddressBar(),
                  ),
                ),
              ],
            ),
          ],
        ),
        bottomNavigationBar: _BottomBar(
          current: _tab,
          onTap: (index) => setState(() => _tab = index),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    const categories = [
      ('All', 'cat_all'),
      ('Burger', 'cat_burger'),
      ('Pizza', 'cat_pizza'),
      ('Sushi', 'cat_sushi'),
      ('Chicken', 'cat_chicken'),
      ('Meat', 'cat_meat'),
      ('Noodles', 'cat_noodles'),
      ('Pasta', 'cat_pasta'),
      ('Dessert', 'cat_dessert'),
      ('Drinks', null),
    ];

    return _HorizontalList(
      height: 80,
      gap: 11,
      children: [
        for (final (index, (label, image)) in categories.indexed)
          GestureDetector(
            onTap: () => setState(() => _category = index),
            child: _CategoryTile(
              label: label,
              image: image,
              selected: index == _category,
            ),
          ),
      ],
    );
  }
}

class _HorizontalList extends StatelessWidget {
  const _HorizontalList({
    required this.height,
    required this.children,
    this.gap = 12,
  });

  final double height;
  final double gap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: children.length,
        separatorBuilder: (_, _) => SizedBox(width: gap),
        itemBuilder: (_, index) => children[index],
      ),
    );
  }
}

class _AddressBar extends StatelessWidget {
  const _AddressBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage('assets/avatar.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 11),
          const Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.location_on, size: 13, color: Color(0xFFC5E583)),
                    SizedBox(width: 4),
                    Text(
                      'Deliver to',
                      style: TextStyle(fontSize: 12, color: Color(0xCCFFFFFF)),
                    ),
                  ],
                ),
                SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      'Home',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 6),
                    Flexible(
                      // Shrinks slightly on narrow screens instead of cutting off.
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Block 64, Arkaweet, Khartoum',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xDDFFFFFF),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 18,
                      color: Colors.white,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0x1FFFFFFF),
            ),
            child: const Center(
              child: Badge(
                smallSize: 7,
                backgroundColor: Color(0xFFE5483B),
                child: Icon(
                  Icons.notifications_none_rounded,
                  size: 21,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: const AspectRatio(
          aspectRatio: 591 / 248,
          child: Image(
            image: AssetImage('assets/banner.png'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.seeAll = false});

  final String title;
  final bool seeAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: _ink,
              ),
            ),
          ),
          if (seeAll)
            const Text(
              'See All',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: _green,
              ),
            ),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.label,
    required this.image,
    required this.selected,
  });

  final String label;

  /// Asset name, or null to show the drink emoji.
  final String? image;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 69,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned.fill(
            top: 22,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: selected
                      ? const [_lightGreen, _darkGreen]
                      : const [Colors.white, Colors.white],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          Positioned(
            top: 0,
            height: 48,
            child: image != null
                ? Image.asset('assets/$image.png')
                : const FittedBox(child: Text('🥤')),
          ),
          Positioned(
            bottom: 9,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? Colors.white : const Color(0xFF55584F),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderAgain extends StatelessWidget {
  const _OrderAgain();

  @override
  Widget build(BuildContext context) {
    return const _HorizontalList(
      height: 66,
      children: [
        _OrderCard('cheese_burger', 'Cheese Burger', 'Yesterday · \$4.99'),
        _OrderCard('ramen', 'Tonkotsu Ramen', '3 days ago · \$7.50'),
      ],
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard(this.image, this.name, this.details);

  final String image;
  final String name;
  final String details;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Image.asset('assets/$image.png', width: 48, height: 48),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  details,
                  style: const TextStyle(fontSize: 11.5, color: _grey),
                ),
              ],
            ),
          ),
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF2DA),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.repeat_rounded, size: 17, color: _green),
          ),
        ],
      ),
    );
  }
}

class _Deals extends StatelessWidget {
  const _Deals();

  @override
  Widget build(BuildContext context) {
    return const _HorizontalList(
      height: 108,
      children: [
        _DealCard(
          label: 'YOUR WHOLE ORDER',
          title: '30% OFF',
          code: 'FOODIE30',
          image: 'assets/deal_pizza.png',
        ),
        _DealCard(label: 'DELIVERY FEE', title: 'FREE', code: 'FREESHIP'),
      ],
    );
  }
}

class _DealCard extends StatelessWidget {
  const _DealCard({
    required this.label,
    required this.title,
    required this.code,
    this.image,
  });

  final String label;
  final String title;
  final String code;
  final String? image;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        width: 243,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: Color(0xFF1F2415)),
            if (image != null) Image.asset(image!, fit: BoxFit.cover),
            // Keeps the text readable over the photo.
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xE615180E),
                    Color(0xB315180E),
                    Color(0x0015180E),
                  ],
                  stops: [0, 0.42, 0.7],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Color(0xCCFFFFFF),
                    ),
                  ),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 24,
                      height: 1.2,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      _Chip(
                        code,
                        color: const Color(0x33FFFFFF),
                        textColor: Colors.white,
                      ),
                      const SizedBox(width: 7),
                      const _Chip(
                        'Apply',
                        color: _lightGreen,
                        textColor: _darkGreen,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.text, {required this.color, required this.textColor});

  final String text;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }
}

class _GreenBackdrop extends StatelessWidget {
  const _GreenBackdrop({required this.height, required this.fullHeight});

  final double height;
  final double fullHeight;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(36)),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: OverflowBox(
          alignment: Alignment.topCenter,
          minHeight: fullHeight,
          maxHeight: fullHeight,
          child: const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF445621), _green, _lightGreen],
              ),
            ),
            child: SizedBox.expand(),
          ),
        ),
      ),
    );
  }
}

class _Restaurants extends StatelessWidget {
  const _Restaurants();

  @override
  Widget build(BuildContext context) {
    return const _HorizontalList(
      height: 168,
      children: [
        _RestaurantCard(
          name: 'Burger Hunt',
          cuisine: 'Burgers · American',
          delivery: 'Free delivery',
          rating: '4.8',
          time: '15–20 min',
          distance: '1.2 km',
          image: 'burger_fries',
        ),
        _RestaurantCard(
          name: 'Pizza Italiano',
          cuisine: 'Pizza · Italian',
          delivery: '\$2.50 delivery',
          rating: '4.6',
          time: '20–30 min',
          distance: '2.4 km',
          image: 'pizza_pepper',
        ),
      ],
    );
  }
}

class _RestaurantCard extends StatelessWidget {
  const _RestaurantCard({
    required this.name,
    required this.cuisine,
    required this.delivery,
    required this.rating,
    required this.time,
    required this.distance,
    required this.image,
  });

  final String name;
  final String cuisine;
  final String delivery;
  final String rating;
  final String time;
  final String distance;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 206,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 90,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF1DA),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 10,
                  bottom: 8,
                  left: 0,
                  right: 0,
                  child: Image.asset('assets/$image.png'),
                ),
                Positioned(
                  left: 9,
                  top: 9,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: _IconText(
                      Icons.local_shipping_rounded,
                      delivery,
                      iconColor: _green,
                      textColor: _ink,
                      weight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(5, 9, 5, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: _ink,
                        ),
                      ),
                    ),
                    _IconText(
                      Icons.star_rounded,
                      rating,
                      iconColor: const Color(0xFFF5A623),
                      textColor: _ink,
                      weight: FontWeight.w700,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  cuisine,
                  style: const TextStyle(fontSize: 11.5, color: _grey),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    _IconText(Icons.schedule_rounded, time),
                    const SizedBox(width: 12),
                    _IconText(Icons.location_on_outlined, distance),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IconText extends StatelessWidget {
  const _IconText(
    this.icon,
    this.text, {
    this.iconColor = _grey,
    this.textColor = _grey,
    this.weight = FontWeight.w500,
  });

  final IconData icon;
  final String text;
  final Color iconColor;
  final Color textColor;
  final FontWeight weight;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: iconColor),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(fontSize: 11, fontWeight: weight, color: textColor),
        ),
      ],
    );
  }
}

class _Product {
  const _Product(
    this.name,
    this.price,
    this.calories,
    this.time, {
    this.image,
    this.emoji,
  });

  final String name;
  final String price;
  final int calories;
  final String time;
  final String? image;
  final String? emoji;
}

class _FastDelivery extends StatelessWidget {
  const _FastDelivery();

  static const _products = [
    _Product('Classic Cola', '\$1.90', 140, '5 min', image: 'cola'),
    _Product('Iced Caramel Latte', '\$4.90', 190, '6 min', image: 'latte'),
    _Product('Strawberry Shake', '\$5.20', 260, '8 min', emoji: '🥤'),
  ];

  @override
  Widget build(BuildContext context) {
    return _HorizontalList(
      height: 216,
      children: [
        for (final product in _products)
          SizedBox(width: 154, child: _ProductCard(product)),
      ],
    );
  }
}

class _BestSellers extends StatelessWidget {
  const _BestSellers();

  static const _products = [
    _Product('Cheese Burger', '\$4.99', 520, '15 min', image: 'cat_burger'),
    _Product(
      'Burger & Fries Combo',
      '\$7.99',
      780,
      '18 min',
      image: 'burger_fries',
    ),
    _Product('Pepperoni Feast', '\$11.99', 310, '20 min', image: 'pepperoni'),
    _Product(
      'Cheesy Garlic Bread',
      '\$3.90',
      280,
      '12 min',
      image: 'garlic_bread',
    ),
    _Product('Sushi Bento Box', '\$14.90', 610, '25 min', image: 'bento'),
    _Product('Salmon Avocado Maki', '\$13.90', 420, '20 min', image: 'maki'),
    _Product('Prawn Tempura', '\$11.90', 390, '18 min', image: 'prawn'),
    _Product('Crispy Fried Chicken', '\$8.49', 540, '22 min', image: 'chicken'),
    _Product('Hot & Spicy Bucket', '\$18.90', 1240, '20 min', image: 'bucket'),
    _Product('Crispy Chicken Wrap', '\$6.49', 520, '12 min', image: 'wrap'),
    _Product('Herb Roast Chicken', '\$13.90', 980, '35 min', image: 'roast'),
    _Product('Grilled Ribeye Steak', '\$24.90', 690, '35 min', image: 'steak'),
    _Product('Classic Hot Dog', '\$3.99', 450, '10 min', image: 'hotdog'),
    _Product('Beef Kebab Skewers', '\$10.90', 560, '25 min', image: 'kebab'),
  ];

  @override
  Widget build(BuildContext context) {
    // Two columns; the page itself does the scrolling.
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 216,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
      ),
      itemCount: _products.length,
      itemBuilder: (_, index) => _ProductCard(_products[index]),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard(this.product);

  final _Product product;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: _ink,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            product.price,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: _grey),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: product.image != null
                  ? Image.asset('assets/${product.image}.png')
                  : FittedBox(child: Text(product.emoji!)),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _IconText(
                      Icons.local_fire_department_rounded,
                      '${product.calories} Calories',
                      iconColor: const Color(0xFFEF6C2F),
                      textColor: _ink,
                      weight: FontWeight.w600,
                    ),
                    const SizedBox(height: 8),
                    _IconText(Icons.schedule_rounded, product.time),
                  ],
                ),
              ),
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: _lightGreen,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Icon(Icons.add, size: 18, color: _darkGreen),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.current, required this.onTap});

  final int current;
  final ValueChanged<int> onTap;

  static const _items = [
    ('Home', Icons.home_outlined, Icons.home_rounded),
    ('Saved', Icons.favorite_border_rounded, Icons.favorite_rounded),
    ('Cart', Icons.shopping_bag_outlined, Icons.shopping_bag_rounded),
    (
      'Offers',
      Icons.confirmation_number_outlined,
      Icons.confirmation_number_rounded,
    ),
    ('Profile', Icons.account_circle_outlined, Icons.account_circle),
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.white,
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
          child: Row(
            children: [
              for (final (index, (label, icon, activeIcon)) in _items.indexed)
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onTap(index),
                    child: Column(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          width: index == current ? 32 : 0,
                          height: 3,
                          color: _green,
                        ),
                        const SizedBox(height: 9),
                        Icon(
                          index == current ? activeIcon : icon,
                          size: 24,
                          color: index == current ? _green : _grey,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          label,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: index == current
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: index == current ? _green : _grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
