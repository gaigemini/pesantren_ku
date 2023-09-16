// ignore_for_file: library_private_types_in_public_api, unused_element

import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

///class untuk menampilkan laman pemilihan suatu opsi.
class FullPageSelection extends StatefulWidget {
  final List<String> listTile;
  final String title;
  final bool searchField;
  const FullPageSelection({
    super.key,
    required this.listTile,
    required this.title,
    this.searchField = false,
  });
  @override
  _FullPageSelectionState createState() => _FullPageSelectionState();
}

class _FullPageSelectionState extends State<FullPageSelection> {
  late List<dynamic> listTile;
  //bool _searchClearBtn = false;
  //final TextEditingController _controllerFilter = TextEditingController();

  _FullPageSelectionState();

  Future<void> _onSearch(String term) async {
    setState(() {
      listTile = widget.listTile
          .where(
              (String item) => item.toLowerCase().contains(term.toLowerCase()))
          .toList();
    });
  }

  @override
  void initState() {
    super.initState();
    setState(() {
      listTile = widget.listTile;
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
        title: Text(
          widget.title,
          style: TextStyle(
            fontSize: 18,
            color: ConfigColor.colorWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: const ButtonBack(),
        backgroundColor: ConfigColor.colorGreen1,
        elevation: 0.0,
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 20),
              children: List<Widget>.generate(listTile.length, (int i) {
                return Card(
                  child: Container(
                    decoration: BoxDecoration(
                      color: ConfigColor.colorMenu.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: ConfigColor.colorWhite),
                    ),
                    child: ListTile(
                      title: Text(
                        listTile[i] as String,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                        textAlign: TextAlign.left,
                      ),
                      onTap: () {
                        Navigator.pop(context, listTile[i]);
                      },
                    ),
                  ),
                );
              }),
            ),
          )
        ],
      ),
    );
  }
}
