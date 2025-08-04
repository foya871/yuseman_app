import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/utils/consts.dart';

class AppBarView extends StatelessWidget implements PreferredSizeWidget {
  final double? appBarHeight; // AppBar的高度
  final Color? backgroundColor; // AppBar背景颜色
  final Color? foregroundColor; // 前景颜色
  final IconThemeData? iconTheme; // 图标主题
  // final bool? isShowBackButton; // 是否显示返回按钮
  final Widget? leadingWidget; // 自定义导航栏前导组件
  final double? leadingWidth; // 自定义导航栏前导组件宽度
  final Color? leadingIconColor; // 图标颜色(和leadingWidget不同时生效)
  // final double? leadingIconSize; // 返回按钮图标大小
  // final bool canNavigateBack; // 是否可以返回
  // final VoidCallback? backButtonCallback; // 返回按钮回调
  final bool automaticallyImplyLeading; // 是否自动显示返回按钮
  final double? titleSpacing; // 标题左侧间距
  final Widget? titleWidget; // 自定义标题组件
  final String? titleText; // 标题文本
  final double? titleFontSize; // 标题字体大小
  final Color? titleTextColor; // 标题颜色
  final bool? centerTitle; // 是否居中标题
  final Widget? flexibleSpace; // 自定义扩展空间
  final Color? shadowColor; // 阴影颜色
  final SystemUiOverlayStyle? systemOverlayStyle; // 系统覆盖样式
  final List<Widget>? actions; // 自定义操作按钮
  final PreferredSizeWidget? bottom; // 底部部件
  final bool isShowBottomLine; //是否在AppBar下显示横线
  final ShapeBorder? shape; // AppBar的形状
  final double? elevation; // AppBar阴影高度

  const AppBarView({
    super.key,
    this.appBarHeight,
    this.backgroundColor,
    this.foregroundColor,
    this.iconTheme,
    this.leadingWidget,
    this.leadingWidth,
    this.leadingIconColor,
    this.automaticallyImplyLeading = true,
    this.titleSpacing,
    this.titleWidget,
    this.titleText,
    this.titleFontSize,
    this.titleTextColor,
    this.centerTitle,
    this.flexibleSpace,
    this.shadowColor,
    this.systemOverlayStyle,
    this.actions,
    this.bottom,
    this.isShowBottomLine = false,
    this.shape,
    this.elevation,
  });

  @override
  Size get preferredSize =>
      Size.fromHeight(appBarHeight ?? kToolbarHeight); // 你可以根据需要设置AppBar的高度

  @override
  Widget build(BuildContext context) {
    Widget? leading;
    if (leadingWidget == null && leadingIconColor != null) {
      leading = IconButton(
        icon: Icon(
          Consts.defaultBackButtonIcon,
          color: leadingIconColor,
        ),
        onPressed: () => Get.back(),
      );
    }
    return AppBar(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      iconTheme: iconTheme,
      leadingWidth: leadingWidth,
      leading: leadingWidget ?? leading,
      automaticallyImplyLeading: automaticallyImplyLeading,
      titleSpacing: titleSpacing,
      title: titleWidget ??
          Text(
            titleText ?? "",
            style: TextStyle(
              fontSize: titleFontSize,
              color: titleTextColor,
            ),
          ),
      centerTitle: centerTitle,
      flexibleSpace: flexibleSpace,
      shadowColor: shadowColor,
      systemOverlayStyle: systemOverlayStyle,
      actions: actions,
      bottom: bottom,
      shape: shape,
      elevation: elevation,
    );
  }
}
