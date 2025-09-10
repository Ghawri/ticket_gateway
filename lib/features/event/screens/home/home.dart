// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:ticket_gateway/common/widgets/Events/cart/cart_menu_icon.dart';
import 'package:ticket_gateway/common/widgets/appbar/appbar.dart';

import 'package:ticket_gateway/common/widgets/custom_shapes/container/primary_header_container.dart';
import 'package:ticket_gateway/common/widgets/custom_shapes/container/search_container.dart';

import 'package:ticket_gateway/common/widgets/texts/section_heading.dart';
import 'package:ticket_gateway/features/event/models/must_attend_event_model.dart';
import 'package:ticket_gateway/features/event/screens/home/widget/best_events_cards.dart';
import 'package:ticket_gateway/features/event/screens/home/widget/event_lists.dart';

import 'package:ticket_gateway/features/event/screens/home/widget/home_categores.dart';
import 'package:ticket_gateway/features/event/screens/home/widget/home_events_by_category.dart';
import 'package:ticket_gateway/features/event/screens/home/widget/must_attend_events.dart';
import 'package:ticket_gateway/features/event/screens/home/widget/promo_slider.dart';
import 'package:ticket_gateway/features/event/screens/home/widget/ultimate_events_list.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';
import 'package:ticket_gateway/utils/constants/image_strings.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  TAppBar(
    
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Let's Find Events nearBy",
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.apply(color: TColors.grey),
          ),
    
          Text(
            "Ambala",
            style: Theme.of(context).textTheme.headlineSmall
                ?.apply(color: TColors.white),
          ),
        ],
      ),
      actions: [TCartCounterIcon(onPressed: (){}, iconColor: TColors.white,)],
    ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            //======================= header section ------------------------
            TPrimaryHeaderContainer(
              child: Column(
                children: [
                  // custom Appbar
                 
                  SizedBox(height: TSize.spaceBtwSections),

                  //Search Bar
                  TSearchContainer(
                    text:
                        "Movies, Events, Playes, Conserts, Sports & manymore ",
                  ),

                  SizedBox(height: TSize.spaceBtwSections),

                  //-- Categories
                  Padding(
                    padding: EdgeInsets.only(left: TSize.defaultSpace),
                    child: Column(
                      children: [
                        //Heading
                        TSectionHeading(
                          title: "Popular Categories",
                          textColor: TColors.white,
                          showActionButton: false,
                        ),

                        SizedBox(height: TSize.spaceBtwItems),

                        //categories
                        THomeCategores(
                          categories: [
                            {
                              "image": TImages.categoresImg1,
                              "title": "Sports",
                              "onTap": () {},
                            },
                            {
                              "image": TImages.categoresImg2,
                              "title": "Comedy Shows",
                              "onTap": () {},
                            },
                            {
                              "image": TImages.categoresImg3,
                              "title": "Music",
                              "onTap": () {},
                            },
                            {
                              "image": TImages.categoresImg4,
                              "title": "Movies",
                              "onTap": () {},
                            },
                            {
                              "image": TImages.categoresImg5,
                              "title": "Concerts",
                              "onTap": () {},
                            },
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            //===================== body area -------------------------------------
            // banners
            Padding(
              padding: const EdgeInsets.all(TSize.defaultSpace),
              child: Column(
                children: [
                  //promo banners
                  TPromoSlider(
                    banners: [
                      TImages.promoBanner1,
                      TImages.promoBanner2,
                      TImages.promoBanner3,
                    ],
                  ),

                  SizedBox(height: TSize.spaceBtwSections),

                  //Heading of recommeended events
                  TSectionHeading(
                    title: "Recommended Events",
                    textColor: TColors.black,
                  ),

                  SizedBox(height: TSize.spaceBtwItems),

                  // Recommended Events items
                  TEventsList(
                    categories: [
                      {
                        "image": TImages.recommended1,
                        "title": "Sports",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended2,
                        "title": "Comedy Shows",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended3,
                        "title": "Music",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended4,
                        "title": "Movies",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended5,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended6,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended7,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended8,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended9,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                    ],
                  ),

                  SizedBox(height: TSize.spaceBtwSections / 2),
                  //Best Events This week heading
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //Heading
                      TSectionHeading(
                        title: "Best Events This Week",
                        textColor: TColors.black,
                        showActionButton: false,
                      ),
                      Text(
                        "Monday to Sunday, we got you covered",
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ],
                  ),

                  SizedBox(height: TSize.spaceBtwItems),

                  //best events cards
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TBestEventCard(
                        imageUrl: TImages.bestevent1,
                        title: 'PLAN FOR TODAY',
                        numberOfEvents: '2 Events',
                        shadow: [
                          BoxShadow(color: Colors.black26, blurRadius: 10),
                        ],
                      ),
                      TBestEventCard(
                        imageUrl: TImages.bestevent2,
                        title: 'PLAN FOR TOMORROW',
                        numberOfEvents: '9 Events',
                        shadow: [
                          BoxShadow(color: Colors.black26, blurRadius: 10),
                        ],
                      ),
                      TBestEventCard(
                        imageUrl: TImages.bestevent3,
                        title: 'WEEKEND PLANS',
                        numberOfEvents: '25+ Events',
                        shadow: [
                          BoxShadow(color: Colors.black26, blurRadius: 10),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: TSize.spaceBtwSections / 2),
                  //Best Events This week heading
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //Heading
                      TSectionHeading(
                        title: "Browse Events By Category",
                        textColor: TColors.black,
                        showActionButton: false,
                      ),
                      Text(
                        "Live events for all your entertinment needs",
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ],
                  ),
                  SizedBox(height: TSize.spaceBtwItems),
                  TEventsByCategory(
                    categories: [
                      {
                        "image": TImages.eventByCategory1,
                        "numberofevent": "3 Events",
                        "title": "COMEDY SHOWS",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.eventByCategory2,
                        "numberofevent": "3 Events",
                        "title": "MUSIC SHOWS",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.eventByCategory3,
                        "numberofevent": "3 Events",
                        "title": "KIDS",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.eventByCategory1,
                        "numberofevent": "3 Events",
                        "title": "WORKSHOP & MORE",
                        "onTap": () {},
                      },
                    ],
                  ),
                ],
              ),
            ),

            //must-attend live events
            Container(
              color: Color(0xFF2B3148),
              padding: EdgeInsets.only(
                left: TSize.defaultSpace,
                right: TSize.defaultSpace,
              ),
              child: SizedBox(
                width: double.infinity,

                child: Stack(
                  children: [
                    Column(
                      children: [
                        SizedBox(height: TSize.spaceBtwItems),

                        //title heading
                        TSectionHeading(
                          title: "Must-Attend Live Events",
                          textColor: TColors.white,
                          showActionButton: false,
                        ),

                        //main area to display image and discription
                        TLiveAttendEventBannerAndDiscription(
                          banners: [
                            BannerModel(
                              image: TImages.recommended4,
                              title: "Superman",
                              time: "1h 53m",
                              genere: "Adventure",
                              rating: "UA16+",
                              language: "English, Hindi",
                              description:
                                  "In his signature style, James Gunn takes on the original superhero...",
                              onTap: () {},
                            ),
                            BannerModel(
                              image: TImages.recommended1,
                              title: "tatya bichu",
                              time: "1h 53m",
                              genere: "Adventure",
                              rating: "UA16+",
                              language: "English, Hindi",
                              description:
                                  "In his signature style, James Gunn takes on the original superhero...",
                              onTap: () {},
                            ),
                            BannerModel(
                              image: TImages.recommended2,
                              title: "Superman",
                              time: "1h 53m",
                              genere: "Adventure",
                              rating: "UA16+",
                              language: "English, Hindi",
                              description:
                                  "In his signature style, James Gunn takes on the original superhero...",
                              onTap: () {},
                            ),
                            BannerModel(
                              image: TImages.recommended3,
                              title: "Superman",
                              time: "1h 53m",
                              genere: "Adventure",
                              rating: "UA16+",
                              language: "English, Hindi",
                              description:
                                  "In his signature style, James Gunn takes on the original superhero...",
                              onTap: () {},
                            ),
                            BannerModel(
                              image: TImages.recommended8,
                              title: "Superman",
                              time: "1h 53m",
                              genere: "Adventure",
                              rating: "UA16+",
                              language: "English, Hindi",
                              description:
                                  "In his signature style, James Gunn takes on the original superhero...",
                              onTap: () {},
                            ),
                            BannerModel(
                              image: TImages.recommended6,
                              title: "Superman",
                              time: "1h 53m",
                              genere: "Adventure",
                              rating: "UA16+",
                              language: "English, Hindi",
                              description:
                                  "In his signature style, James Gunn takes on the original superhero...",
                              onTap: () {},
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            //================= The ultimate event lists by category ====================
             SizedBox(height: TSize.spaceBtwItems),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal : TSize.defaultSpace),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //Heading
                      TSectionHeading(
                        title: "The Ultimate Events list",
                        textColor: TColors.black,
                        showActionButton: false,
                      ),
                      Text(
                        "Good times are outdoor or at home",
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ],
                  ),
                  SizedBox(height: TSize.spaceBtwItems),

                  TUltimateEvents(
                    categories: [
                      {
                        "image": TImages.ultimateEventList1,
                        "numberofevent": "3 Events",
                        "title": "COMADY MUSIC & MORE",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.ultimateEventList2,
                        "numberofevent": "3 Events",
                        "title": "GROW YOUR HOBBYS",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.ultimateEventList3,
                        "numberofevent": "3 Events",
                        "title": "WELLNESS EVENTS",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.ultimateEventList4,
                        "numberofevent": "3 Events",
                        "title": "COURSES & MASTERCLASS",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.ultimateEventList5,
                        "numberofevent": "3 Events",
                        "title": "ENJOY PLAYS & PERFORMANCES",
                        "onTap": () {},
                      },
                    ],
                  ),
                  SizedBox(height: TSize.spaceBtwItems/2),

                  //Heading of recommeended events
                  TSectionHeading(
                    title: "Popular Events",
                    textColor: TColors.black,
                  ),

                  SizedBox(height: TSize.spaceBtwItems/2),
                   TEventsList(
                    categories: [
                      {
                        "image": TImages.recommended1,
                        "title": "Sports",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended2,
                        "title": "Comedy Shows",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended3,
                        "title": "Music",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended4,
                        "title": "Movies",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended5,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended6,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended7,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended8,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended9,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                    ],
                  ),



                  //Heading of recommeended events
                  TSectionHeading(
                    title: "Your music studio",
                    textColor: TColors.black,
                  ),

                  SizedBox(height: TSize.spaceBtwItems/2),
                   TEventsList(
                    categories: [
                      {
                        "image": TImages.recommended1,
                        "title": "Sports",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended2,
                        "title": "Comedy Shows",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended3,
                        "title": "Music",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended4,
                        "title": "Movies",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended5,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended6,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended7,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended8,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                      {
                        "image": TImages.recommended9,
                        "title": "Concerts",
                        "onTap": () {},
                      },
                    ],
                  ),
                ],
              ),
            ),

            //The ultimate event lists by category
          ],
        ),
      ),
    );
  }
}
