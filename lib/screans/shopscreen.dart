import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Shopscreen extends StatefulWidget {
  const Shopscreen({super.key});

  @override
  State<Shopscreen> createState() => _ShopscreenState();
}

class _ShopscreenState extends State<Shopscreen> {
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.27),
      child: Column(
        children: [
          Center(child: Image.asset("assests/images/Carrot.png", width: 30)),

          SizedBox(height: 7.6),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.location_on),
              Text(
                "Dhaka, Banassre",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff4C4F4D),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),

          TextFormField(
            cursorColor: Color(
              0xff53B175,
            ), //الي هو ده |دي عشان لون الخط الي بيكتب

            onTapOutside: (v) {
              FocusScope.of(context).unfocus();
            },

            decoration: InputDecoration(
              fillColor: Color(0xffF2F3F2),
              filled: true,
              hintText: "Search Store",
              prefixIcon: Icon(Icons.search),

              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(15),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),

          Stack(
            children: [
              CarouselSlider(
                options: CarouselOptions(
                  height: 114.99,
                  autoPlay: true,
                  viewportFraction: 1,
                  onPageChanged: (i, r) {
                    setState(() {
                      activeIndex = i;
                    });
                  },
                ),
                items: images
                    .map(
                      (i) => Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 12),
                        alignment: Alignment.bottomCenter,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),

                          image: DecorationImage(
                            fit: BoxFit.fill,
                            image: Image.network(i).image,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              Positioned(
                bottom: 10,
                left: 80,

                child: AnimatedSmoothIndicator(
                  activeIndex: activeIndex,
                  count: images.length,
                  effect: ExpandingDotsEffect(
                    activeDotColor: Color(0xff53B175),
                    dotHeight: 8,
                    dotWidth: 8,
                    spacing: 4,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 20),
          Container(
            width: 173,
            height: 248,
            padding: EdgeInsets.only(top: 25),
            decoration: BoxDecoration(
              border: Border.all(color: Color(0xffE2E2E2)),
              borderRadius: BorderRadius.circular(18),
            ),

            child: Column(
              children: [
                Image.asset("assests/images/Applesss.png"),
                Text(
                  "Red Apple",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

List<String> images = [
  'https://tse1.mm.bing.net/th/id/OIP.RUOu19qzCV6vu0QkmK8GvAHaEJ?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
  'https://tse3.mm.bing.net/th/id/OIP.ZqP-v8u1tHcmPbzO6cz-4QHaEJ?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
  'https://demo.pluginic.com/product-slider-carousel/wp-content/uploads/sites/5/2023/05/slider-6-min.png',
];
