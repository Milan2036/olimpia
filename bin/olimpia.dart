import 'dart:io';
import '../lib/versenyzo.dart';

void main() {
  List<Versenyzo> lista = [];

  File f = File('olimpia.txt');
  List<String> sorok = f.readAsLinesSync();

  for (int i = 1; i < sorok.length; i++) {
    List<String> adat = sorok[i].split(';');
    lista.add(Versenyzo(
      int.parse(adat[0]),
      adat[1],
      adat[2],
      adat[3],
      int.parse(adat[4]),
    ));
  }

  print("3. feladat:");
  print("Összes adat: ${lista.length}");

  int hunDb = 0;
  for (var v in lista) {
    if (v.orszag == "HUN") hunDb++;
  }
  double szazalek = hunDb / lista.length * 100;
  print("Magyar versenyzők: $hunDb");
  print("Magyarok aránya: ${szazalek.toStringAsFixed(2)}%");

  int osszPont = 0;
  int db = 0;
  for (var v in lista) {
    if (v.orszag == "USA") {
      osszPont += v.pont();
      db++;
    }
  }
  double usaAtlag = db > 0 ? osszPont / db : 0;
  print("\n4. feladat: USA átlagpont: ${usaAtlag.toStringAsFixed(2)}");

  int maxEv = lista[0].ev;
  for (var v in lista) {
    if (v.ev > maxEv) maxEv = v.ev;
  }
  print("\n5. feladat: Utolsó év: $maxEv");
  for (var v in lista) {
    if (v.ev == maxEv) {
      print("  ${v.nev} – ${v.sportag}");
    }
  }

  stdout.write("\n6. feladat – adj meg sportágrészletet: ");
  String keres = stdin.readLineSync()!.toLowerCase();

  int talalat = 0;
  for (var v in lista) {
    if (v.sportag.toLowerCase().contains(keres)) {
      talalat++;
    }
  }
  print("Találatok száma: $talalat");

  File hunF = File("hun.txt");
  IOSink ki = hunF.openWrite();

  int hunDb2 = 0;
  for (var v in lista) {
    if (v.orszag == "HUN") {
      ki.writeln("${v.ev};${v.nev};${v.sportag};${v.helyezes}");
      hunDb2++;
    }
  }
  ki.writeln("Összesen magyar versenyző: $hunDb2");
  ki.close();

  print("\n8. feladat: hun.txt elkészült.");

  Map<String, int> orszagPont = {};

  for (var v in lista) {
    if (!orszagPont.containsKey(v.orszag)) {
      orszagPont[v.orszag] = 0;
    }
    orszagPont[v.orszag] = orszagPont[v.orszag]! + v.pont();
  }

  var rendezes = orszagPont.entries.toList();
  rendezes.sort((a, b) {
    if (b.value != a.value) return b.value.compareTo(a.value);
    return a.key.compareTo(b.key);
  });

  print("\n9. feladat – ország pontok:");
  int hely = 0;
  int elozoPont = -1;
  int sorszam = 0;

  for (var e in rendezes) {
    sorszam++;
    if (e.value != elozoPont) {
      hely = sorszam;
    }
    print("$hely. ${e.key}: ${e.value} pont");
    elozoPont = e.value;
  }

  Map<int, int> hunEvek = {};

  for (var v in lista) {
    if (v.orszag == "HUN") {
      if (!hunEvek.containsKey(v.ev)) {
        hunEvek[v.ev] = 0;
      }
      hunEvek[v.ev] = hunEvek[v.ev]! + v.pont();
    }
  }

  List<int> evek = hunEvek.keys.toList()..sort();
  int elso = hunEvek[evek.first]!;
  int utolso = hunEvek[evek.last]!;
  int kulonbseg = (utolso - elso).abs();

  print("\n10. feladat: Magyar pontkülönbség: $kulonbseg pont");
}