///fungsi untuk mengecek apakah string yang dimaksud bersih dari 'white space' yang tidak perlu di awal dan di akhir kalimat.
bool chatChecker(String chat) {
  return chat.trim() != '' ? true : false;
}
