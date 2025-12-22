import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/enums/article_category_enum.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/extensions/string_extension.dart';
import 'package:vyoma/features/home/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/editor/widgets/box_title.dart';

class ArticleCategory extends StatelessWidget {
  const ArticleCategory({super.key});

  @override
  Widget build(BuildContext context) {
    final ref = context.watch<ArticleContentProvider>();
    final articleObj = ref.articleModel;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BoxTitle(title: AppStrings.categoryTitle),
        DropdownMenu(
          inputDecorationTheme: InputDecorationTheme(
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.black, width: 1.5),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          textStyle: Theme.of(
            context,
          ).textTheme.headlineSmall!.copyWith(fontSize: 15),
          trailingIcon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Colors.grey,
          ),
          width: double.infinity,
          menuStyle: MenuStyle(
            alignment: Alignment.center,
            fixedSize: WidgetStatePropertyAll(Size(500, 600)),
            elevation: WidgetStatePropertyAll(2),
            backgroundColor: WidgetStatePropertyAll(Colors.white),
            side: WidgetStatePropertyAll(
              BorderSide(color: Colors.black, width: 1.5),
            ),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: BorderSide(color: Colors.black),
              ),
            ),
          ),
          dropdownMenuEntries: ArticleCategoryEnum.values.map((e) {
            Color? color;
            if (articleObj != null && articleObj.category != null) {
              if (articleObj.category?.toLowerCase() == e.name.toLowerCase()) {
                color = Colors.pink;
              }
            }
            return DropdownMenuEntry(
              labelWidget: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: color ?? Colors.white,
                ),
                child: Row(
                  children: [
                    if (color != null) Icon(Icons.check),
                    if (color == null) SizedBox(width: 25),
                    SizedBox(width: 8),
                    Text(
                      e.name.toTitle(),
                      style: Theme.of(
                        context,
                      ).textTheme.headlineSmall!.copyWith(fontSize: 15),
                    ),
                  ],
                ),
              ),
              label: '',
              value: e.name.toLowerCase(),
            );
          }).toList(),
          label: Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.greenAccent,
            ),
            child: Text(
              articleObj?.category?.toTitle() ?? "Pick your category",
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.copyWith(fontSize: 15),
            ),
          ),
          keyboardType: TextInputType.text,
          onSelected: (value) {
            if (articleObj != null && value != null) {
              articleObj.category = value.toLowerCase();
              ref.updateArticleModel(articleObj);
            }
          },
        ),
      ],
    );
  }
}
