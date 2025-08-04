/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-25 09:04:12
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-25 20:10:50
 * @FilePath: /yuseman_app/lib/common/components/home_comic_enters/view.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/pages/comics/free/free_comics.dart';
import 'package:yuseman_app/pages/comics/special/comics_special.dart';
import 'package:yuseman_app/pages/game/erotic_game.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/routes/routes.dart';

class HomeComicEntersView extends StatelessWidget {
  HomeComicEntersView({super.key});

  final List<String> enterNames = [
    '涩游',
    '许愿',
    '限免',
    '完结',
    '专题',
  ];

  final List<String> enterIcons = [
    'assets/comics/ic_game.png',
    'assets/comics/ic_dream.png',
    'assets/comics/ic_time_free.png',
    'assets/comics/ic_end.png',
    'assets/comics/ic_special_topic.png',
  ];

  void _onTap(int index, context) {
    switch (index) {
      case 0:
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const EroticGame()));
        break;
      case 1:
        Get.toNamed(Routes.home_wish);
        break;
      case 2:
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const FreeComics(
                      title: '限免',
                    )));
        break;
      case 3:
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const FreeComics(
                      title: '完结',
                    )));
        break;
      case 4:
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const ComicsSpecial()));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: List.generate(enterNames.length, (index) {
        return GestureDetector(
          onTap: () {
            _onTap(index, context);
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                enterIcons[index],
                width: 25.w,
                height: 25.w,
              ),
              SizedBox(
                height: 5.w,
              ),
              Text(enterNames[index],
                  style: TextStyle(
                      fontSize: 14.w, color: const Color(0xff000000))),
            ],
          ),
        );
      }),
    );
  }
}
