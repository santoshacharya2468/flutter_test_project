import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppSearchBox extends StatefulWidget {
  final String hintText;

  final void Function(String? query) onSearch;
  const AppSearchBox({
    super.key,
    required this.hintText,
    required this.onSearch,
  });

  @override
  State<AppSearchBox> createState() => _AppSearchBoxState();
}

class _AppSearchBoxState extends State<AppSearchBox> {
  final _focusNode = FocusNode();
  String? query;
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        Expanded(
          child: Container(
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.all(Radius.circular(28)),
            ),
            child: TextField(
              textAlignVertical: TextAlignVertical.center,
              focusNode: _focusNode,
              scrollPadding: EdgeInsets.zero,
              controller: _controller,
              onChanged: (q) {
                setState(() {
                  query = q;
                });
              },
              decoration: InputDecoration(
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(top: 06),
                  child: Icon(CupertinoIcons.search, size: 18),
                ),
                hintText: widget.hintText,
                suffixIcon: query?.isNotEmpty == true
                    ? GestureDetector(
                        child: const Icon(CupertinoIcons.xmark_circle_fill),
                        onTap: () {
                          setState(() {
                            query = null;
                          });
                          widget.onSearch(null);
                          _controller.clear();
                          _focusNode.unfocus();
                        },
                      )
                    : null,
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              ),
            ),
          ),
        ),

        Container(
          height: 46,
          width: 46,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: InkWell(
            onTap: () {
              widget.onSearch(query);

              _focusNode.unfocus();
            },
            child: Icon(Icons.search, color: Colors.white),
          ),
        ),
      ],
    );
  }
}
