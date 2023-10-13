import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';

class PageUpdate extends StatelessWidget {
  const PageUpdate({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      children: <Widget>[
        Card(
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              color: ConfigColor.colorMenu.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: ConfigColor.colorWhite),
            ),
            child: ListTile(
              trailing: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/images/man.png'),
                    fit: BoxFit.cover,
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
              border: Border.all(color: ConfigColor.colorWhite),
            ),
            child: ListTile(
              trailing: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/images/human.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              title: const Text(
                'Materi Pembekalan',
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
                      '21 Des 1023',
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
              border: Border.all(color: ConfigColor.colorWhite),
            ),
            child: ListTile(
              trailing: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/images/human.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              title: const Text(
                'Sejarah Islam',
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
                      '02 Des 2023',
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
    );
  }
}
