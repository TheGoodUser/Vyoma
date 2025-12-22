import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';

import 'package:vyoma/features/home/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/editor/providers/data_converter_provider.dart';
import 'package:vyoma/features/home/editor/widgets/ai_summary_card.dart';
import 'package:vyoma/features/home/editor/widgets/preview_screen/datetime_widget.dart';
import 'package:vyoma/features/home/editor/widgets/preview_screen/ps_author_details.dart';
import 'package:vyoma/features/home/editor/widgets/preview_screen/ps_thumbnail_image.dart';
import 'package:vyoma/features/home/editor/widgets/preview_screen/time_and_controls.dart';
import 'package:vyoma/features/home/editor/widgets/preview_screen/translate_button.dart';
import 'package:vyoma/features/home/editor/widgets/publish_button.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PreviewScreen extends StatefulWidget {
  const PreviewScreen({super.key});

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  bool _htmlLoaded = false;
  late final WebViewController _webViewController;

  @override
  void initState() {
    super.initState();
    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000)) // transparent
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            if (progress == 100) debugPrint("Html Loading Complete");
          },
        ),
      );
  }

  @override
  void dispose() {
    _webViewController.clearCache();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<DataConverterProvider, ArticleContentProvider>(
      builder: (context, converterProvider, articleProvider, child) {
        if (converterProvider.isHtmlLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (converterProvider.htmlErrorMessage != null &&
            articleProvider.articleModel == null) {
          return Scaffold(
            body: Center(
              child: Text(
                kDebugMode
                    ? converterProvider.htmlErrorMessage!
                    : "Something went wrong!",
              ),
            ),
          );
        }

        final articleModel = articleProvider.articleModel!;

        // Load article to controller when its ready
        if (converterProvider.html != null && !_htmlLoaded) {
          WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            _webViewController.loadHtmlString(
              AppStrings.htmlBody(converterProvider.html!),
            );
            setState(() => _htmlLoaded = true);
          });
        }

        return Scaffold(
          floatingActionButton: PublishButton(),
          body: SafeArea(
            child: Container(
              width: double.infinity,
              margin: EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(color: Theme.of(context).highlightColor),
              ),
              child: ListView(
                shrinkWrap: false,
                children: [
                  // horizontal line
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Divider(color: Theme.of(context).highlightColor),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 35,
                      vertical: 30,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 15,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // title
                        Text(
                          style: Theme.of(context).textTheme.titleMedium,
                          articleModel.title ?? "",
                        ),
                        Divider(color: Colors.grey.shade400),
                        // time and controls
                        TimeAndControls(),

                        // thumbnail image
                        PsThumbnailImage(
                          imagePath: articleModel.thumbnailImage ?? "",
                        ),

                        // author
                        PreviewScreenAuthorDetails(
                          authorName: articleModel.author ?? "",
                          authorProfileUrl: articleModel.authorImage ?? "",
                        ),
                        // date time
                        DatetimeWidget(datetime: DateTime.now()),
                        // translate button
                        TranslateButton(),

                        // summary by ai
                        AISummaryCard(),

                        // content
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 7,
                          child: WebViewWidget(controller: _webViewController),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
