class Versenyzo
{
  int ev;
  String nev;
  String orszag;
  String sportag;
  int helyezes;

  Versenyzo(this.ev, this.nev, this.orszag, this.sportag, this.helyezes);

  int pont() {
    if (helyezes == 1) return 7;
    if (helyezes == 2) return 5;
    if (helyezes == 3) return 4;
    return 0;
  }
}