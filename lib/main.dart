import 'package:estate_plus/constants/size_constants.dart';
import 'package:estate_plus/gen/assets.gen.dart';
// import 'package:estate_plus/gen/assets.gen.dart';
import 'package:estate_plus/light_theme.dart';
import 'package:estate_plus/model/other_screen_model.dart';
import 'package:estate_plus/model/special_screen_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      locale: Locale('fa'),
      supportedLocales: [Locale('fa'), Locale('en')],
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
      home: Directionality(textDirection: TextDirection.rtl, child: HomePage()),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.white2Color,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Stack(
                children: [
                  Container(
                    height: MySize.heightMargin * 5,
                    width: double.infinity,
                    color: MyColor.blueColor,
                    // Use AssetImage if you have the image asset, or NetworkImage for URL
                    // image: DecorationImage(
                    //   image: AssetImage('assets/tower_background.png'),
                    //   fit: BoxFit.cover,
                    // ),
                  ),

                  Positioned(
                    right: MySize.widthtMargin * 11,
                    bottom: MySize.heightMargin - 30,
                    child: SvgPicture.asset(
                      height: MySize.heightMargin * 3,
                      Assets.images.azadi,
                      // ignore: deprecated_member_use
                      color: MyColor.whiteColor,
                    ),
                  ),
                  Positioned(
                    right: MySize.widthtMargin * 4,
                    bottom: MySize.heightMargin - 10,
                    child: SvgPicture.asset(
                      height: MySize.heightMargin * 3,
                      Assets.images.miladTower,
                      // ignore: deprecated_member_use
                      color: MyColor.whiteColor,
                    ),
                  ),
                  Positioned(
                    bottom: MySize.heightMargin - 25,
                    right: MySize.widthtMargin * 7,

                    child: SvgPicture.asset(
                      height: MySize.heightMargin * 3,
                      Assets.images.imamReza,
                      // ignore: deprecated_member_use
                      color: MyColor.whiteColor,
                    ),
                  ),

                  Positioned(
                    top: MySize.heightMargin / 3,
                    right: MySize.widthtMargin,
                    child: Text('املاک پلاس', style: MyTextStyle.header1),
                  ),

                  Positioned(
                    bottom: 0,
                    right: MySize.widthtMargin,
                    left: MySize.widthtMargin,
                    child: Container(
                      padding: EdgeInsets.fromLTRB(
                        MySize.widthtMargin,
                        0,
                        MySize.widthtMargin,
                        0,
                      ),
                      height: MySize.heightMargin * 1.5,
                      decoration: BoxDecoration(
                        color: MyColor.greenColor,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                        ),
                      ),
                      child: Row(
                        spacing: 5,
                        children: [
                          Icon(
                            Icons.diamond_outlined,
                            color: const Color.fromARGB(255, 17, 59, 53),
                            size: 24,
                          ),
                          Text('900 امتیاز', style: MyTextStyle.sub1),
                          Spacer(),
                          Column(
                            spacing: 5,
                            mainAxisAlignment: .center,
                            children: [
                              Text('اکانت 3 ماهه', style: MyTextStyle.sub1),
                              SizedBox(
                                width: MySize.widthtMargin * 6,
                                height: MySize.heightMargin / 6,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: LinearProgressIndicator(
                                    value: 0.4, // 40% progress
                                    backgroundColor: MyColor.blueColor,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.greenAccent,
                                    ),
                                    minHeight: 10,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              // search
              Center(
                child: SizedBox(
                  width: MySize.widthtMargin * 18,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      MySize.widthtMargin,
                      0,
                      MySize.widthtMargin,
                      0,
                    ),
                    height: MySize.heightMargin * 1.5,
                    decoration: BoxDecoration(
                      color: MyColor.whiteColor,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        bottomRight: Radius.circular(15),
                      ),
                    ),
                    child: SizedBox(
                      width: MySize.widthtMargin * 12,
                      child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'جستجوی ملک مورد نظر شما',
                          hintStyle: MyTextStyle.text1.copyWith(fontSize: 12),
                          suffixIcon: Icon(
                            CupertinoIcons.search,
                            color: MyColor.darkBlueTextColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // title
              Padding(
                padding: EdgeInsets.fromLTRB(
                  MySize.widthtMargin,
                  MySize.widthtMargin / 2,
                  MySize.widthtMargin,
                  MySize.widthtMargin / 2,
                ),
                child: Text('سبد فایل ها', style: MyTextStyle.header2),
              ),

              // special page
              Padding(
                padding: EdgeInsets.fromLTRB(
                  MySize.widthtMargin,
                  0,
                  MySize.widthtMargin,
                  0,
                ),
                child: Container(
                  height: MySize.heightMargin * 3,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: MyColor.whiteColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: listSpecialScreenModel.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.all(MySize.widthtMargin / 4),
                        child: SizedBox(
                          width: MySize.widthtMargin * 4,
                          child: Column(
                            spacing: 3,
                            children: [
                              Stack(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: listSpecialScreenModel[index]
                                          .backColor,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Icon(
                                      listSpecialScreenModel[index].iconData,
                                      color: Colors.white,
                                      size: 30,
                                    ),
                                  ),
                                  if (listSpecialScreenModel[index].numbers !=
                                      0) ...[
                                    Positioned(
                                      top: 0,
                                      left: 0,
                                      child: CircleAvatar(
                                        radius: 10,
                                        backgroundColor: MyColor.redColor,
                                        child: Text(
                                          listSpecialScreenModel[index].numbers
                                              .toString(),
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),

                              RichText(
                                textAlign: .center,
                                text: TextSpan(
                                  text: listSpecialScreenModel[index].title,
                                  style: MyTextStyle.text1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.all(MySize.widthtMargin),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: listOtherScreenModelHomePage.length,
                  // itemCount: 10,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 2.2,
                    crossAxisSpacing: MySize.widthtMargin,
                    mainAxisSpacing: MySize.widthtMargin / 2,
                  ),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {},
                      child: Container(
                        padding: EdgeInsets.all(MySize.widthtMargin / 3),
                        decoration: BoxDecoration(
                          color: MyColor.whiteColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          spacing: 5,
                          mainAxisAlignment: .start,
                          children: [
                            Icon(
                              listOtherScreenModelHomePage[index].iconData,
                              color: MyColor.greyColor,
                            ),
                            Flexible(
                              child: Text(
                                listOtherScreenModelHomePage[index].title,
                                style: MyTextStyle.text1,
                                softWrap: true,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
