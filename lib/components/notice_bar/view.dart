import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoticeBar extends StatefulWidget {
  final List<String> messages;

  final int? seconds;

  const NoticeBar({super.key, required this.messages, this.seconds = 10});

  @override
  State<NoticeBar> createState() => _NoticeBarState();
}

class _NoticeBarState extends State<NoticeBar>
    with SingleTickerProviderStateMixin {
  late ScrollController _scrollController;
  late AnimationController _animationController;

  bool _isClose = false;

  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _animationController = AnimationController(
      duration: Duration(seconds: widget.seconds!), // 设置滚动持续时间
      vsync: this,
    )..repeat(); // 循环动画

    // 监听动画进度
    _animationController.addListener(() {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_animationController.value *
            _scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _updateMessage() {
    _currentIndex += 1;
    setState(() {});
  }

  void _onClose() {
    if (_currentIndex == widget.messages.length - 1) {
      setState(() {
        _isClose = true;
      });
    } else {
      _updateMessage();
    }
  }

  Widget _buildNoticeBar() {
    return Padding(
      padding: EdgeInsets.only(left: 15.w, right: (15 - 6.5).w),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 6.5.w, left: 0.w, right: 6.5.w),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.w),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.w),
                border: Border.all(
                  color: const Color(0xff77a9d6),
                  width: 0.5.w,
                ),
                color: const Color(0xffeff3fe), // 设置背景颜色
              ),
              child: SingleChildScrollView(
                controller: _scrollController,
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.messages.isNotEmpty
                          ? widget.messages[_currentIndex]
                          : '',
                      style: TextStyle(
                        fontSize: 13.w,
                        color: const Color(0xff4882e7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            child: GestureDetector(
              onTap: _onClose,
              child: Image.asset(
                "assets/icon/ic_notice_close.png",
                width: 13.w,
                height: 13.w,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _isClose ? const SizedBox.shrink() : _buildNoticeBar();
  }
}
