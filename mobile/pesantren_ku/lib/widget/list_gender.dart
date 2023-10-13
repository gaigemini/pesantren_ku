class ListGender {
  ListGender();
  final List<Map<String, dynamic>> _listGender = <Map<String, dynamic>>[
    <String, dynamic>{'id': 1, 'list_gender': 'Laki-laki'},
    <String, dynamic>{'id': 2, 'list_gender': 'Perempuan'},
  ];
  String getListChordById(int id) => _listGender
      .firstWhere((Map<String, dynamic> e) => e['id'] == id)['list_gender']
      .toString();
  List<Map<String, dynamic>> get getListGender => _listGender;
}
