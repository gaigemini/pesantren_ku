class JenisUser {
  JenisUser();
  final List<Map<String, dynamic>> _listUser = <Map<String, dynamic>>[
    <String, dynamic>{'id': 1, 'list_user': 'TK'},
    <String, dynamic>{'id': 2, 'list_user': 'SMP'},
    <String, dynamic>{'id': 3, 'list_user': 'SMA'},
    <String, dynamic>{'id': 4, 'list_user': 'GURU'},
    <String, dynamic>{'id': 5, 'list_user': 'Karyawan'},
    <String, dynamic>{'id': 6, 'list_user': 'Orang Tua'},
  ];
  String getListChordById(int id) => _listUser
      .firstWhere((Map<String, dynamic> e) => e['id'] == id)['list_user']
      .toString();
  List<Map<String, dynamic>> get getListUser => _listUser;
}
