import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gofit_fitness_application/Controller/selection_controller.dart';
import 'package:sizer/sizer.dart';

import '../Controller/page_view_controller.dart';
import '../helpers/constants.dart';

class ListScroll extends StatefulWidget {
  final int index;
  final int initial;
  final int start;
  final String type;
  const ListScroll({
    super.key,
    required this.index,
    required this.initial,
    required this.start,
    required this.type,
  });

  @override
  State<ListScroll> createState() => _ListScrollState();
}

class _ListScrollState extends State<ListScroll> {
  late final SelectionController controller;
  late final PageController pageController;

  @override
  void initState() {
    super.initState();

    controller = Get.find();

    // controller.currentValue.value = widget.initial;

    pageController = PageController(
      viewportFraction: 0.2,
      initialPage: widget.initial,
    );
    if (widget.type == "age") {
      controller.age.value = widget.start + widget.initial;
    }
    else if (widget.type == "weight") {
      controller.weight.value = (widget.start + widget.initial).toDouble();
    }
    else if (widget.type == "height") {
      controller.height.value = (widget.start + widget.initial).toDouble();
    }
  }

  dynamic getSelectedValue() {
    if (widget.type == "age") return controller.age.value;
    if (widget.type == "weight") return controller.weight.value.toInt();
    if (widget.type == "height") return controller.height.value.toInt();
  }

  void updateValue(int index) {
    if (widget.type == "age") {
      controller.age.value = index;
    } else if (widget.type == "weight") {
      controller.weight.value = index.toDouble();
    } else if (widget.type == "height") {
      controller.height.value = index.toDouble();
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  Widget bars() {
    return Center(
      child: SizedBox(
        height: 14.h,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            2,
                (index) => Divider(
              thickness: 3.sp,
              color: AppColors.deepPurple,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50.h,
      width: 25.w,
      child: Stack(
        children: [
          bars(),

          PageView.builder(
            physics: const BouncingScrollPhysics(),
            controller: pageController,
            scrollDirection: Axis.vertical,
            onPageChanged: (index) {
              updateValue(widget.start + index);
            },
            itemCount: widget.index,
            itemBuilder: (context, index) {
              return Obx(() {
                int selected = getSelectedValue();
                int currentValue = widget.start + index;
                bool isSelected = selected == currentValue;
                bool isNear = (selected - currentValue).abs() == 1;

                double itemHeight = isSelected
                    ? 9.h
                    : isNear
                    ? 4.5.h
                    : 3.h;

                double fontSize = isSelected
                    ? 43.sp
                    : isNear
                    ? 27.sp
                    : 18.sp;

                Color color = isSelected
                    ? AppColors.deepPurple
                    : isNear
                    ? AppColors.grayDark
                    : AppColors.grayDark.withOpacity(0.7);

                return Center(
                  child: Container(
                    height: itemHeight,
                    alignment: Alignment.center,
                    child: Text(
                      (widget.start + index).toString(),
                      style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: fontSize,
                        color: color,)

                    ),
                  ),
                );
              });
            },
          ),
        ],
      ),
    );
  }
}