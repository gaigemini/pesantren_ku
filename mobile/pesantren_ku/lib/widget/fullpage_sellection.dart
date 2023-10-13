import 'package:pesantren_ku/utils/localization/localization_constants.dart';
import 'package:pesantren_ku/widget/search_field.dart';
import 'package:flutter/material.dart';

///class untuk menampilkan laman pemilihan suatu opsi.
class FullPageSelection extends StatefulWidget {
  final List<String> listTile;
  final String title;
  final bool searchField;
  const FullPageSelection({super.key, required this.listTile, required this.title, this.searchField = false});
  @override
  _FullPageSelectionState createState() => _FullPageSelectionState();
}
class _FullPageSelectionState extends State<FullPageSelection>{

  late List<dynamic> listTile;
  bool _searchClearBtn = false;
  final TextEditingController _controllerFilter = TextEditingController();

  _FullPageSelectionState();

  Future<void> _onSearch(String term) async {
    setState(() {
      listTile = widget.listTile.where((String item) => item.toLowerCase().contains(term.toLowerCase())).toList();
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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
        title: Text(
          widget.title,
          style: Theme.of(context).textTheme.displayLarge,
        ),
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.keyboard_arrow_left_rounded,
            color: Theme.of(context).iconTheme.color,
          ),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0.0,
      ),
      body: Column(
        children: <Widget>[
          Visibility(
            visible: widget.searchField,
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: SearchFieldCustom(
                  controller: _controllerFilter,
                  label: getTranslated(context,'cari'),
                  background: Colors.white,
                  textCapitalization: TextCapitalization.none,
                  onFieldSubmitted: (String text){
                    if(text.isNotEmpty) _onSearch(text);
                  },
                  onChanged: (String text){
                    if(text.isEmpty){
                      setState((){
                        _searchClearBtn = false;
                        listTile = widget.listTile;
                      });
                    } else {
                      setState(() => _searchClearBtn = true );
                    }
                  },
                  suffixIcon : Visibility(
                    visible: _searchClearBtn,
                    child: IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _controllerFilter.text = '';
                          listTile = widget.listTile;
                          _searchClearBtn = false;
                        },
                    ),
                  ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 20),
              children: List<Widget>.generate(listTile.length, (int i){
                return Card(
                  child: ListTile(
                    title: Text(
                      listTile[i] as String,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight : FontWeight.w300,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.left,
                    ),
                    onTap: (){
                      Navigator.pop(context, listTile[i]);
                    },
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
