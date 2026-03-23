import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/features/home/screens/dashboard/models/search_results_model.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/search_results_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/article_small_preview.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/search_results_shimmer.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class SearchField extends StatefulWidget {
  const SearchField({super.key});

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  late TextEditingController _searchTextController;
  late OverlayPortalController _portalController;

  final FocusNode _focusNode = FocusNode();

  /// Focus ID (using random id for now)
  final String _focusId = "focusId001122";

  @override
  void initState() {
    super.initState();
    _searchTextController = TextEditingController();
    _portalController = OverlayPortalController();
  }

  @override
  void dispose() {
    _searchTextController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TapRegion(
        groupId: _focusId,
        onTapOutside: (event) {
          _portalController.hide();
          _focusNode.unfocus();
        },
        child: OverlayPortal(
          controller: _portalController,
          overlayChildBuilder: (context) {
            return Consumer2<AccDetailsMgmtProvider, SearchResultsProvider>(
              builder: (context, accProvider, searchProvider, child) {
                if (accProvider.isLoading || searchProvider.isLoading) {
                  return _wrapperBuilder(child: SearchResultsShimmer());
                }

                if (searchProvider.hasError) {
                  return _wrapperBuilder(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 15,
                      ),
                      child: Text(searchProvider.error!),
                    ),
                  );
                }

                if (accProvider.hasData && searchProvider.hasResults) {
                  return _wrapperBuilder(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header for context
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                            child: Text(
                              "SUGGESTIONS",
                              style: TextStyle(
                                color: Colors.grey.shade400,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),

                          ...List.generate(searchProvider.results!.length, (
                            index,
                          ) {
                            final SearchResult result =
                                searchProvider.results![index];
                            return Material(
                              color: Colors.transparent,
                              // Keeps the container color visible
                              child: InkWell(
                                splashColor: Colors.brown.shade200,
                                highlightColor: Colors.white10,
                                onTap: () {
                                  _searchTextController.text = result.title!;
                                  _portalController.hide();
                                  _focusNode.unfocus();
                                  showDialog(
                                    context: context,
                                    builder: (context) => ArticleSmallPreview(
                                      articleId: result.id,
                                      channelId: accProvider.details.channelId,
                                    ),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: Colors.white.withValues(
                                          alpha: 0.05,
                                        ),
                                        width: 1,
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.history,
                                        color: Colors.grey.shade500,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Text(
                                          result.title!,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineMedium
                                              ?.copyWith(
                                                color: Colors.black,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                              ),
                                        ),
                                      ),
                                      Icon(
                                        Icons.north_west,
                                        color: Colors.grey.shade700,
                                        size: 16,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  );
                }

                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 15,
                    ),
                    child: Text('Search with your title...'),
                  ),
                );
              },
            );
          },

          child: Consumer<AccDetailsMgmtProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return LinearProgressIndicator();
              }

              if (provider.hasData) {
                return TextField(
                  focusNode: _focusNode,
                  controller: _searchTextController,
                  decoration: InputDecoration(
                    hintText: 'Search Your Article...',
                    hintStyle: Theme.of(context).textTheme.headlineSmall!
                        .copyWith(color: Colors.grey.shade500),
                    suffixIcon: _searchTextController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () => _searchTextController.clear(),
                          )
                        : null,
                  ),
                  onTap: () async {
                    _portalController.show();
                  },
                  onChanged: (value) async {
                    if (value.isNotEmpty) {
                      _portalController.show();
                      await context.read<SearchResultsProvider>().fetchMatches(
                        _searchTextController.text.trim(),
                        provider.details.channelId!,
                      );
                    } else {
                      _portalController.hide();
                    }
                  },
                  style: Theme.of(context).textTheme.headlineLarge,
                );
              }

              return TextField(
                focusNode: _focusNode,
                controller: _searchTextController,
                decoration: InputDecoration(
                  hintText: 'Search Your Article...',
                  hintStyle: Theme.of(context).textTheme.headlineSmall!
                      .copyWith(color: Colors.grey.shade500),
                  suffixIcon: _searchTextController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () => _searchTextController.clear(),
                        )
                      : null,
                ),
                onTap: () async {
                  if (!provider.hasError && provider.hasData) {
                    _portalController.show();
                  }
                },
                onChanged: (value) async {
                  if (!provider.hasError && provider.hasData) {
                    if (value.isNotEmpty) {
                      _portalController.show();
                      await context.read<SearchResultsProvider>().fetchMatches(
                        _searchTextController.text.trim(),
                        provider.details.channelId!,
                      );
                    } else {
                      _portalController.hide();
                    }
                  }
                },
                style: Theme.of(context).textTheme.headlineLarge,
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _wrapperBuilder({required Widget child}) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Positioned(
      top: 110,
      left: 10,
      child: TapRegion(
        groupId: _focusId,
        child: Material(
          color: Colors.transparent,
          // Add Material so InkWell/shadows work
          elevation: 8,
          child: Container(
            constraints: BoxConstraints(maxHeight: height * .55),
            width: width * .4,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
