import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/components/image_view.dart';

import 'controller.dart';

class ComicsScoredPage extends StatefulWidget {
  const ComicsScoredPage({super.key});

  @override
  State<ComicsScoredPage> createState() => _ComicsScoredPageState();
}

class _ComicsScoredPageState extends State<ComicsScoredPage> {
  final controller = Get.find<ComicsScoredController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: 173.w + 92.w,
              ),
              Positioned(
                top: 0,
                width: 134.5.w,
                height: 188.w,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5.w),
                  child: Obx(() {
                    return ImageView(
                      controller.comicDetail.value?.coverImg ?? '',
                    );
                  }),
                ),
              ),
              Positioned(
                  bottom: 0,
                  width: 198.w,
                  child: Image.asset("assets/comics/bg_scored.png"))
            ],
          ),
          Obx(() {
            return Text(
              controller.comicDetail.value?.comicsTitle ?? '',
              style: TextStyle(
                  fontSize: 18.w,
                  color: const Color(0xff000000),
                  fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            );
          }),
          Obx(() {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                  5,
                  (index) => GestureDetector(
                        onTap: () {
                          controller.setStarRating(index);
                        },
                        child: Icon(Icons.star,
                            size: 22.w,
                            color: index <= (controller.starRating.value ?? 0)
                                ? const Color(0xffff776a)
                                : const Color(0xff000000)),
                      )),
            );
          }),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0.w),
            child: Container(
                height: 222, // 高度
                decoration: BoxDecoration(
                  color: Colors.grey[100], // 输入框背景色
                  borderRadius: BorderRadius.circular(12), // 圆角
                ),
                padding: const EdgeInsets.all(12.0), // 内边距
                child: TextField(
                  controller: controller.commentController,
                  maxLines: null, // 支持多行
                  expands: true, // 填满容器
                  decoration: InputDecoration(
                    hintText: '请详细描述您的意见问题，非常感谢您对我们的支持！',
                    hintStyle: TextStyle(
                      color: const Color(0xff9f9f9f),
                      fontSize: 12.w,
                    ),
                    border: InputBorder.none, // 无边框
                    labelStyle: TextStyle(
                      color: const Color(0xff9f9f9f),
                      fontSize: 12.w,
                    ),
                  ),
                )),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0.w),
            child: ElevatedButton(
              onPressed: () {
                // 点击事件
                controller.submitComment();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange, // 按钮背景色
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24), // 圆角
                ),
                minimumSize: const Size(double.infinity, 50), // 按钮大小
              ),
              child: const Text(
                '发布',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          SizedBox(height: 12.h)
        ],
      ),
    );
  }
}
