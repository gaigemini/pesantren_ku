part of 'config.dart';

enum Environment { production, development }
enum FetchDataMethod { get, post, put, delete }
enum TokenLabel { none, xa, tokenId }
enum ChatMessageStatus { me, other}
enum ChatMessageErrorStatus { error, noError}

enum EmailVerificationForm implements Comparable<EmailVerificationForm> {

  // 1 = Sudah lengkapi data diri (Calon Anggota)
  // 2 = Sudah Upload foto verifikasi (Calon Anggota)

  registration(value: 1),
  forgetPass(value: 2);

  const EmailVerificationForm({required this.value});

  final int value;

  int get getValue => value;

  @override
  int compareTo(EmailVerificationForm other) => getValue.compareTo(other.value);
}

enum AccountVerificationStatus implements Comparable<AccountVerificationStatus> {

  // 0 = not verified
  // 1 = verified

  notVerified(value: 0),
  verified(value: 1);

  const AccountVerificationStatus({required this.value});

  final int value;

  int get getValue => value;

  @override
  int compareTo(AccountVerificationStatus other) => getValue.compareTo(other.value);
}

enum LoginMethod implements Comparable<LoginMethod> {

  userNamePass(value: 1),
  google(value: 2);

  const LoginMethod({required this.value});

  final int value;

  int get getValue => value;

  @override
  int compareTo(LoginMethod other) => getValue.compareTo(other.value);
}

///status upload foto.
///- ready : foto sudah siap untuk di unggah.
///- onUpload : foto sedang diunggah.
///- uploaded : foto sudah diunggah.
///- failed : foto gagal diunggah.
enum FotoListTileState {ready, onUpload, uploaded, failed}

///source gambar yang ada di laman image viewer.
///- ktp : gambar ktp.
///- ktpFace : gambar ktp dan wajah.
enum ImageKtp {ktp, ktpFace}

enum ProfileStatus implements Comparable<ProfileStatus> {

  // 0 = Belum lengkapi data diri (Calon Anggota)
  // 1 = Sudah lengkapi data diri (Calon Anggota)
  // 2 = Sudah di verifikasi admin (Anggota)
  // 4 = Sudah di verifikasi admin (Anggota - sudah bayar)

  belumLengkap(value: 0),
  lengkap(value: 1),
  diverifikasiAdmin(value: 2),
  sudahBayar(value: 4);

  const ProfileStatus({required this.value});

  final int value;

  int get getValue => value;

  @override
  int compareTo(ProfileStatus other) => getValue.compareTo(other.value);
}

enum PencapaianOption implements Comparable<PencapaianOption> {


  update(value: 0, valueString : 'edit'),
  delete(value: 1, valueString : 'hapus');

  const PencapaianOption({required this.value, required this.valueString});

  final int value;
  final String valueString;

  int get getValue => value;

  @override
  int compareTo(PencapaianOption other) => getValue.compareTo(other.value);
}

///jenis ukuran font yang digunakan di detail berita.
///- small : ukuran font yang kecil (14px)
///- medium : ukuran font yang sedang (16px)
///- large : ukuran font yang besar (18px)
///- extraLarge : ukuran font yang sangat besar (20px)
enum PopupFontSizeState {small, medium, large, extraLarge}

enum EventType implements Comparable<EventType> {

  noNeedApprove(value: 0, valueString: 'approve'),
  needApprove(value: 1, valueString: 'noNeedApprove');

  const EventType({required this.value, required this.valueString});

  final int value;
  final String valueString;

  int get getValue => value;

  @override
  int compareTo(EventType other) => getValue.compareTo(other.value);
}
