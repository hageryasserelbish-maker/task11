import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int quantity = 1;
  bool detailsOpened = true;
  bool isFavorite = false;

  final double unitPrice = 4.99;

  static const Color mainGreen = Color(0xff53B175);
  static const Color primaryText = Color(0xff181725);
  static const Color secondaryText = Color(0xff7C7C7C);

  @override
  Widget build(BuildContext context) {
    final double totalPrice = quantity * unitPrice;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    _productImage(),

                    _productInformation(),

                    _quantityAndPrice(totalPrice),

                    const Divider(
                      height: 1,
                      thickness: 0.7,
                      indent: 20,
                      endIndent: 20,
                    ),

                    _productDetails(),

                    const Divider(
                      height: 1,
                      thickness: 0.7,
                      indent: 20,
                      endIndent: 20,
                    ),

                    _nutrition(),

                    const Divider(
                      height: 1,
                      thickness: 0.7,
                      indent: 20,
                      endIndent: 20,
                    ),

                    _reviews(),

                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),

            _addToBasket(),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // PRODUCT IMAGE
  // ==========================================================

  Widget _productImage() {
    return Container(
      width: double.infinity,
      height: 300,
      decoration: const BoxDecoration(
        color: Color(0xffF2F3F2),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: Stack(
        children: [
          /// Apple
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(42, 50, 42, 30),
              child: Image.asset(
                'assests/images/Apple1.webp',
                fit: BoxFit.contain,
              ),
            ),
          ),

          /// Back
          Positioned(
            left: 14,
            top: 15,
            child: IconButton(
              onPressed: () {
                Navigator.maybePop(context);
              },
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 20,
                color: primaryText,
              ),
            ),
          ),

          /// Share
          Positioned(
            right: 14,
            top: 15,
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.ios_share_outlined,
                size: 23,
                color: primaryText,
              ),
            ),
          ),

          /// Slider indicator
          Positioned(
            bottom: 14,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 13,
                  height: 3,
                  decoration: BoxDecoration(
                    color: mainGreen,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                const SizedBox(width: 3),
                Container(
                  width: 4,
                  height: 3,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                const SizedBox(width: 3),
                Container(
                  width: 4,
                  height: 3,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // PRODUCT INFO
  // ==========================================================

  Widget _productInformation() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 10, 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Naturel Red Apple',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: primaryText,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '1kg, Price',
                  style: TextStyle(fontSize: 12, color: secondaryText),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {
              setState(() {
                isFavorite = !isFavorite;
              });
            },
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : secondaryText,
              size: 26,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // QUANTITY + PRICE
  // ==========================================================

  Widget _quantityAndPrice(double totalPrice) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 20, 18),
      child: Row(
        children: [
          IconButton(
            onPressed: quantity > 1
                ? () {
                    setState(() {
                      quantity--;
                    });
                  }
                : null,
            icon: Icon(
              Icons.remove,
              size: 22,
              color: quantity > 1 ? primaryText : Colors.grey.shade400,
            ),
          ),

          Container(
            width: 46,
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xffE2E2E2)),
            ),
            child: Text(
              '$quantity',
              style: const TextStyle(
                color: primaryText,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          IconButton(
            onPressed: () {
              setState(() {
                quantity++;
              });
            },
            icon: const Icon(Icons.add, color: mainGreen, size: 27),
          ),

          const Spacer(),

          Text(
            '\$${totalPrice.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: primaryText,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // PRODUCT DETAILS
  // ==========================================================

  Widget _productDetails() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {
                detailsOpened = !detailsOpened;
              });
            },
            child: Row(
              children: [
                const Text(
                  'Product Detail',
                  style: TextStyle(
                    color: primaryText,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),

                const Spacer(),

                Icon(
                  detailsOpened
                      ? Icons.keyboard_arrow_down
                      : Icons.keyboard_arrow_right,
                  color: primaryText,
                ),
              ],
            ),
          ),

          if (detailsOpened) ...[
            const SizedBox(height: 8),

            const Text(
              'Apples Are Nutritious. Apples May Be Good For Weight Loss. '
              'Apples May Be Good For Your Heart. As Part Of A Healthful '
              'And Varied Diet.',
              style: TextStyle(fontSize: 11, height: 1.6, color: secondaryText),
            ),
          ],
        ],
      ),
    );
  }

  // ==========================================================
  // NUTRITION
  // ==========================================================

  Widget _nutrition() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        children: [
          const Text(
            'Nutritions',
            style: TextStyle(
              fontSize: 14,
              color: primaryText,
              fontWeight: FontWeight.w600,
            ),
          ),

          const Spacer(),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xffEBEBEB),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              '100gr',
              style: TextStyle(color: secondaryText, fontSize: 9),
            ),
          ),

          const SizedBox(width: 13),

          const Icon(Icons.arrow_forward_ios, size: 15, color: primaryText),
        ],
      ),
    );
  }

  // ==========================================================
  // REVIEW
  // ==========================================================

  Widget _reviews() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        children: [
          const Text(
            'Review',
            style: TextStyle(
              fontSize: 14,
              color: primaryText,
              fontWeight: FontWeight.w600,
            ),
          ),

          const Spacer(),

          ...List.generate(
            5,
            (index) => const Padding(
              padding: EdgeInsets.only(right: 2),
              child: Icon(Icons.star, color: Color(0xffF3603F), size: 17),
            ),
          ),

          const SizedBox(width: 10),

          const Icon(Icons.arrow_forward_ios, color: primaryText, size: 15),
        ],
      ),
    );
  }

  // ==========================================================
  // ADD TO BASKET
  // ==========================================================

  Widget _addToBasket() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$quantity item(s) added to basket')),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: mainGreen,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(17),
            ),
          ),
          child: const Text(
            'Add To Basket',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
