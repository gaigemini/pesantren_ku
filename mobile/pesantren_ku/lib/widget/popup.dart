import 'package:flutter/material.dart';

///fungsi untuk menampilkan popup.
Future<void> popup({
  required BuildContext context,
  String? title,
  String? subTitle,
  required VoidCallback onYes,
}) {
  return showDialog(
    context: context,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(5.0))),
        title: title != null ? Text(
          title,
          style: Theme.of(context).textTheme.displayLarge!.copyWith(
            fontWeight: FontWeight.w400,
            fontSize: 20,
          ),
          textAlign: TextAlign.left,
        ) : null ,
        content: Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: Text(
            subTitle ?? '',
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w300,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: (){
              Navigator.of(dialogContext).pop();
            },
            child: const Text('Cancel',style: TextStyle(color: Colors.black87)),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              onYes();
            },
            child: const Text('Ya',style: TextStyle(color: Colors.red)),
          ),
        ],
      );
    },
  );
}
