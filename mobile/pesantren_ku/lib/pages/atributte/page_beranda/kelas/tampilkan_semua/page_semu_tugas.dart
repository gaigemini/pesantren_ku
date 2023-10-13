import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/localization/localization_constans.dart';
import 'package:pesantren_ku/widget/custom_back_button.dart';

class PageSemuaTugas extends StatelessWidget {
  const PageSemuaTugas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: ConfigColor.colorGreen1,
        leading: const ButtonBack(),
        title: Text(
          getTranslated(context, 'semua_tugas'),
          style: TextStyle(
            color: ConfigColor.colorWhite,
          ),
        ),
      ),
      body: ListView(
        children: <Widget>[
          Card(
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: ConfigColor.colorMenu.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: ConfigColor.colorRed, width: 1.5),
              ),
              child: ListTile(
                trailing: Container(
                  width: 70,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: ConfigColor.colorRed,
                  ),
                  child: Center(
                    child: Text(
                      'Pending',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: ConfigColor.colorWhite,
                      ),
                    ),
                  ),
                ),
                title: const Text(
                  'Penjelasan Variabel',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Row(
                  children: <Widget>[
                    const Icon(
                      Icons.calendar_month,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '17 Des 2023',
                      style: TextStyle(
                        fontSize: 12,
                        color: ConfigColor.colorMenu,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Card(
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: ConfigColor.colorMenu.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.yellow, width: 1.5),
              ),
              child: ListTile(
                trailing: Container(
                  width: 70,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.yellow,
                  ),
                  child: Center(
                    child: Text(
                      'In Progress',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: ConfigColor.colorMenu,
                      ),
                    ),
                  ),
                ),
                title: const Text(
                  'Matematika',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Row(
                  children: <Widget>[
                    const Icon(
                      Icons.calendar_month,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '12 Des 2023',
                      style: TextStyle(
                        fontSize: 12,
                        color: ConfigColor.colorMenu,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Card(
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: ConfigColor.colorMenu.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: ConfigColor.colorGreen1, width: 1.5),
              ),
              child: ListTile(
                trailing: Container(
                  width: 70,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: ConfigColor.colorGreen1,
                  ),
                  child: Center(
                    child: Text(
                      'Done',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: ConfigColor.colorWhite,
                      ),
                    ),
                  ),
                ),
                title: const Text(
                  'B.Indonesia',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.calendar_month,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '17 Des 2023',
                        style: TextStyle(
                          fontSize: 12,
                          color: ConfigColor.colorMenu,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Card(
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: ConfigColor.colorMenu.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: ConfigColor.colorRed, width: 1.5),
              ),
              child: ListTile(
                trailing: Container(
                  width: 70,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: ConfigColor.colorRed,
                  ),
                  child: Center(
                    child: Text(
                      'Pending',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: ConfigColor.colorWhite,
                      ),
                    ),
                  ),
                ),
                title: const Text(
                  'Penjelasan Variabel',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Row(
                  children: <Widget>[
                    const Icon(
                      Icons.calendar_month,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '17 Des 2023',
                      style: TextStyle(
                        fontSize: 12,
                        color: ConfigColor.colorMenu,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Card(
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: ConfigColor.colorMenu.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.yellow, width: 1.5),
              ),
              child: ListTile(
                trailing: Container(
                  width: 70,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.yellow,
                  ),
                  child: Center(
                    child: Text(
                      'In Progress',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: ConfigColor.colorMenu,
                      ),
                    ),
                  ),
                ),
                title: const Text(
                  'Matematika',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Row(
                  children: <Widget>[
                    const Icon(
                      Icons.calendar_month,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '12 Des 2023',
                      style: TextStyle(
                        fontSize: 12,
                        color: ConfigColor.colorMenu,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Card(
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: ConfigColor.colorMenu.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: ConfigColor.colorGreen1, width: 1.5),
              ),
              child: ListTile(
                trailing: Container(
                  width: 70,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: ConfigColor.colorGreen1,
                  ),
                  child: Center(
                    child: Text(
                      'Done',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: ConfigColor.colorWhite,
                      ),
                    ),
                  ),
                ),
                title: const Text(
                  'B.Indonesia',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.calendar_month,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '17 Des 2023',
                        style: TextStyle(
                          fontSize: 12,
                          color: ConfigColor.colorMenu,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Card(
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: ConfigColor.colorMenu.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.yellow, width: 1.5),
              ),
              child: ListTile(
                trailing: Container(
                  width: 70,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.yellow,
                  ),
                  child: Center(
                    child: Text(
                      'In Progress',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: ConfigColor.colorMenu,
                      ),
                    ),
                  ),
                ),
                title: const Text(
                  'Matematika',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Row(
                  children: <Widget>[
                    const Icon(
                      Icons.calendar_month,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '12 Des 2023',
                      style: TextStyle(
                        fontSize: 12,
                        color: ConfigColor.colorMenu,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Card(
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: ConfigColor.colorMenu.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: ConfigColor.colorGreen1, width: 1.5),
              ),
              child: ListTile(
                trailing: Container(
                  width: 70,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: ConfigColor.colorGreen1,
                  ),
                  child: Center(
                    child: Text(
                      'Done',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: ConfigColor.colorWhite,
                      ),
                    ),
                  ),
                ),
                title: const Text(
                  'B.Indonesia',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.calendar_month,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '17 Des 2023',
                        style: TextStyle(
                          fontSize: 12,
                          color: ConfigColor.colorMenu,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
