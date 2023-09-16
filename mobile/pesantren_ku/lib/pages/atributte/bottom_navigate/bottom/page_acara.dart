import 'package:flutter/material.dart';

class PageAcara extends StatefulWidget {
  const PageAcara({super.key});

  @override
  State<PageAcara> createState() => _PageAcaraState();
}

class _PageAcaraState extends State<PageAcara> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: const Center(
        child: Text('Anda Tidak Memiliki Acara'),
      ),
    );
  }
}
