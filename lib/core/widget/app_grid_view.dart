import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppGridView extends StatefulWidget {
  final VoidCallback? onScrollEnd;
  final int itemCount;
  final Axis scrollDirection;
  final EdgeInsets? padding;
  final bool reverse;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final Widget Function(BuildContext, int) itemBuilder;
  final String? noDataText;
  final ScrollController? scrollController;
  final bool? loadingMore;
  final EdgeInsets? itemPadding;
  final int crossAxisCount;
  final double crossAxisSpacing;
  final double mainAxisSpacing;
  final double childAspectRatio;

  const AppGridView({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.scrollDirection = Axis.vertical,
    this.padding,
    this.reverse = false,
    this.shrinkWrap = false,
    this.physics,
    this.loadingMore,
    this.scrollController,
    this.noDataText,
    this.itemPadding,
    this.onScrollEnd,
    this.crossAxisCount = 2,
    this.crossAxisSpacing = 12,
    this.mainAxisSpacing = 12,
    this.childAspectRatio = 1.0,
  });

  @override
  State<AppGridView> createState() => _AppGridViewState();
}

class _AppGridViewState extends State<AppGridView> {
  late final ScrollController _scrollController;
  @override
  void initState() {
    super.initState();
    _scrollController = widget.scrollController ?? ScrollController();
    if (widget.onScrollEnd != null) {
      _scrollController.addListener(() {
        if (_scrollController.position.pixels ==
            _scrollController.position.maxScrollExtent) {
          widget.onScrollEnd?.call();
        }
      });
    }
  }

  @override
  void dispose() {
    if (widget.scrollController == null) _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (widget.itemCount > 0)
          GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: widget.crossAxisCount,
              crossAxisSpacing: widget.crossAxisSpacing,
              mainAxisSpacing: widget.mainAxisSpacing,
              childAspectRatio: widget.childAspectRatio,
            ),
            itemCount: widget.itemCount,
            reverse: widget.reverse,
            padding: widget.padding,
            scrollDirection: widget.scrollDirection,
            controller: _scrollController,
            itemBuilder: (context, index) {
              final item = widget.itemBuilder(context, index);
              return Padding(
                padding: widget.itemPadding ?? EdgeInsets.zero,
                child: item,
              );
            },
            shrinkWrap: widget.shrinkWrap,
            physics: widget.physics,
          )
        else if (widget.noDataText != null)
          Center(
            child: Text(
              widget.noDataText!,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        if (widget.loadingMore == true)
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
              ),
              padding: EdgeInsets.all(8.0),
              child: CupertinoActivityIndicator(color: Colors.white),
            ),
          ),
      ],
    );
  }
}
