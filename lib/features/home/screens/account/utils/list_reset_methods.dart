import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/features/auth/providers/auth_labels_provider.dart';
import 'package:vyoma/features/auth/providers/auth_provider.dart';
import 'package:vyoma/features/home/screens/account/providers/id_card_transfer_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/article_by_id_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/article_deletion_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/article_filter_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/articles_by_filter_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/channel_analytics_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/latest_article_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/search_results_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_upload_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/delta_to_html_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/html_to_delta_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/providers.dart';
import 'package:vyoma/features/home/providers/bottom_navigation_provider.dart';
import 'package:vyoma/features/home/providers/net_conn_validator_provider.dart';
import 'package:vyoma/features/local_storage/articles/providers/article_store_provider.dart';
import 'package:vyoma/features/local_storage/onboard_status/providers/onboard_status_provider.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';
import 'package:vyoma/features/onboard/providers/onboard_wrapper_provider.dart';

class ResetMethods {
  final BuildContext context;

  ResetMethods({required this.context});

  List<VoidCallback> get methods => [
    Provider.of<LatestArticleProvider>(context, listen: false).reset,
    Provider.of<AccDetailsMgmtProvider>(context, listen: false).reset,
    Provider.of<ArticleFilterProvider>(context, listen: false).reset,
    Provider.of<ArticlesByFilterProvider>(context, listen: false).reset,
    Provider.of<ArticleContentProvider>(context, listen: false).reset,
    Provider.of<DeltaToHtmlProvider>(context, listen: false).reset,
    Provider.of<HtmlToDeltaProvider>(context, listen: false).reset,
    Provider.of<ArticleByIdProvider>(context, listen: false).reset,
    Provider.of<ArticleUploadProvider>(context, listen: false).reset,
    Provider.of<AuthLabelsProvider>(context, listen: false).reset,
    Provider.of<AuthProvider>(context, listen: false).reset,
    Provider.of<BottomNavigationProvider>(context, listen: false).reset,
    Provider.of<SearchResultsProvider>(context, listen: false).reset,
    Provider.of<ToolbarFocusProvider>(context, listen: false).reset,
    Provider.of<OnboardWrapperProvider>(context, listen: false).reset,
    Provider.of<IdCardTransferProvider>(context, listen: false).reset,
    Provider.of<ChannelAnalyticsProvider>(context, listen: false).reset,
    Provider.of<ArticleStoreProvider>(context, listen: false).reset,
    Provider.of<ArticleDeletionProvider>(context, listen: false).reset,
    Provider.of<NetConnValidatorProvider>(context, listen: false).reset,
    Provider.of<OnboardStatusProvider>(context, listen: false).reset,
  ];
}
