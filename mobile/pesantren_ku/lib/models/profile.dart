//ignore_for_file:non_constant_identifier_names

///class profile untuk menampung data profil pengguna.
class ProfileModel{
  String id;
  String? address;
  String? full_address;
  String? alasan_ditolak;
  String? email;
  int? first_update;
  String? hp;
  String? kabupaten;
  String? kode_pos;
  String? nama;
  String? no_ktp;
  String? no_ktp_type;
  String? no_va;
  String? org_id;
  int? province;
  String? r_id;
  int status;
  String? place_birth;
  String? date_Birth;
  String? username;
  int? setting_generate;
  String? image;
  ProfileModel({
    required this.id,
    required this.username,
    this.status = 0,
    this.address,
    this.full_address,
    this.alasan_ditolak,
    this.email,
    this.first_update,
    this.hp,
    this.kabupaten,
    this.kode_pos,
    this.nama,
    this.no_ktp,
    this.no_ktp_type,
    this.no_va,
    this.org_id,
    this.province,
    this.r_id,
    this.place_birth,
    this.date_Birth,
    this.setting_generate,
    this.image,
  });

  @override
  String toString(){
    return '{id: $id, address:$address, full_address:$full_address, alasan_ditolak:$alasan_ditolak, email:$email, first_update:$first_update, hp:$hp, kabupaten:$kabupaten, kode_pos:$kode_pos, nama:$nama, no_ktp:$no_ktp, no_ktp_type:$no_ktp_type, no_va:$no_va, org_id:$org_id, province:$province, r_id:$r_id, status:$status, place_birth:$place_birth, date_Birth:$date_Birth, username:$username, setting_generate:$setting_generate, image: $image}';
  }

  bool isComplete(){
    if(nama == '') return false;
    if(no_ktp_type == '') return false;
    if(no_ktp == '') return false;
    if(address == '') return false;
    if(full_address == '') return false;
    if(province == 0) return false;
    if(kabupaten == '') return false;
    if(place_birth == '') return false;
    if(date_Birth == '') return false;
    if(hp == '') return false;
    return true;
  }

}
