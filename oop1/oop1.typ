#import "/template/cheatsheet.typ": *
#show: cheatsheet.with(cols: 4)
#show raw.where(block: true): set block(breakable: false)
#show table: set block(breakable: false)

= Primitive Datentypen
#table(
  columns: (auto, auto, 1fr),
  table.header([*Typ*], [*Bit*], [*Werte*]),
  [boolean], [], [true, false],
  [char], [16], [`'a'`, `'7'`, `'\n'`],
  [byte], [8], [-128 bis 127],
  [short], [16], [-32'768 bis 32'767],
  [int], [32], [$-2^31$ bis $2^31 - 1$],
  [long], [64], [$-2^63$ bis $2^63 - 1$, `5L`],
  [float], [32], [`1.5f`],
  [double], [64], [`1.5`],
)

= Casting: primitive Typen
`byte` → `short` → `int` → `long` → `float` → `double` \
_Nach rechts:_ kein Cast nötig. \
_Nach links:_ Cast nötig, Verlust möglich.
```java
int i = 7;
long l = i;          // kein Cast
float f = l;         // kein Cast
short s = (short) i; // Cast nötig
int j = (int) 3.9;   // 3, schneidet ab
var x = 5L;          // x ist long
```
_Division:_ zwei `int` ergeben einen `int`.
```java
7 / 2            // 3
(double) 7 / 2   // 3.5
7 / 2.0          // 3.5
```

= Variablen und Sichtbarkeit
_Instanzvariable:_ Default `0`, `false`, `null`. \
_final:_ nur einmal zuweisbar. \
_static:_ gehört zur Klasse, nicht zum Objekt.
#table(
  columns: (auto, 1fr),
  [`private`], [nur eigene Klasse],
  [(nichts)], [gleiches Package],
  [`protected`], [Package und Subklassen],
  [`public`], [überall],
)

= Strings und Arrays
Inhalt immer mit `equals()` vergleichen, nie mit `==`.
```java
s.equals("ab");  s.length();  s.isEmpty();
String.format("%.2f", 5.5);  // "5.50"

int[] a = {3, 1, 2};
a.length;             // ohne Klammern
for (int i = 0; i < a.length; i++) { }
for (int value : a) { }
```

= Vererbung
Die Subklasse übernimmt Variablen und Methoden der Basisklasse. Nur eine Basisklasse möglich.
```java
abstract class Animal {
  private final String name;
  Animal(String name) { this.name = name; }
  public String getName() { return name; }
  public void print() {
    System.out.println(getName());
  }
}
class Dog extends Animal {
  private final boolean trained;
  Dog(String name, boolean trained) {
    super(name);        // immer zuerst
    this.trained = trained;
  }
  void fetch() { }
}
class Puppy extends Dog {
  Puppy(String name) {
    super(name, false); // fixer Wert
  }
  @Override
  public String getName() {
    return super.getName() + ", Welpe";
  }
}
```
`new Puppy("Rex").print()` gibt «Rex, Welpe» aus: `print()` ruft das überschriebene `getName()` auf. \
`private` Variablen der Basisklasse nur über Getter lesen.

= Statischer und dynamischer Typ
```java
Animal a = new Dog("Rex", true);
```
_Statisch_ (`Animal`): Typ der Variable. Bestimmt, was man *aufrufen darf*. \
_Dynamisch_ (`Dog`): Typ des Objekts. Bestimmt, was *ausgeführt wird*.

= Casting bei Vererbung
_Upcast_ (Dog → Animal): automatisch, denn jeder Dog ist ein Animal. \
_Downcast_ (Animal → Dog): Cast nötig, denn nicht jedes Animal ist ein Dog.
```java
a.fetch();        // Compiler-Fehler
Dog d = (Dog) a;  // ok, ist ein Dog
d.fetch();        // jetzt erlaubt
Puppy p = (Puppy) a;  // ClassCastException
```
Das Objekt ändert sich dabei nicht. Sicher mit `instanceof`, z.B. nur bestimmte Objekte einer Liste:
```java
for (Animal x : animals) {
  if (x instanceof Dog dog) {
    dog.fetch();
  }
}
```
= Overriding vs. Overloading
#table(
  columns: (auto, 1fr, 1fr),
  table.header([], [*Overriding*], [*Overloading*]),
  [Name], [gleich], [gleich],
  [Parameter], [gleich], [verschieden],
  [Typ zählt], [dynamisch], [statisch],
  [Entscheidet], [Laufzeit], [Compiler],
)

== Overloading: Welche Methode passt?
Der Compiler sucht in dieser Reihenfolge: \
*1.* genau gleicher Typ \
*2.* grösserer primitiver Typ (`int` → `long`) \
*3.* Wrapper (`int` → `Integer`)
```java
void f(long x)    { }  // A
void f(Integer x) { }  // B
void f(Double x)  { }  // C

f(5);      // A, grösser vor Wrapper
f('a');    // A
f(Integer.valueOf(5));  // B
f(2.5);    // C, kein f(double) da
f(2.5f);   // Compiler-Fehler
```

#line(length: 100%, stroke: (paint: blue, thickness: 1pt, dash: "dashed"))

== Overriding und Overloading kombiniert
```java
class A {
  void m(A o) { print("1"); }
}
class B extends A {
  @Override
  void m(A o) { print("2"); }
  void m(B o) { print("3"); }  // Overload
}
A a = new B();  B b = new B();
a.m(b);        // 2, A kennt nur m(A)
b.m(a);        // 2, a ist statisch A
b.m(b);        // 3
b.m((A) b);    // 2, Argument statisch A
((B) a).m(b);  // 3
((A) b).m(b);  // 2
```
*Schritt 1:* Statischer Typ links vom Punkt: Welche Methoden gibt es dort, eigene und geerbte? \
*Schritt 2:* Statischer Typ des Arguments: Welche davon passt am besten? \
*Schritt 3:* Dynamischer Typ links: Ist genau diese überschrieben? Dann läuft die neue Version.

= Abstrakte Klasse vs. Interface
_Gemeinsam:_ kein `new` möglich, beide dürfen abstrakte Methoden haben.
#table(
  columns: (auto, 1fr, 1fr),
  table.header([], [*abstract class*], [*interface*]),
  [Variablen], [ja], [nur Konstanten],
  [Konstruktor], [ja], [nein],
  [Pro Klasse], [eine, `extends`], [viele, `implements`],
)
```java
interface Shape { double area(); }
class Circle implements Shape {
  private double r;
  @Override  // public ist nötig
  public double area() {
    return Math.PI * r * r;
  }
}
```

= Records und Enums
_Record:_ unveränderbar. Konstruktor, Getter, `equals`, `hashCode`, `toString` automatisch. Kann nicht erben (`extends`).
```java
record Song(String title, int year) {
  @Override
  public String toString() {
    return title + " (" + year + ")";
  }
}
var s = new Song("Hey", 2020);
s.title();   // nicht getTitle()

enum Color { RED, BLUE }
if (c == Color.RED) { }   // == ist ok
```

= equals und hashCode
Immer beide, mit den gleichen Variablen. Sonst funktionieren `HashSet` und `HashMap` nicht.
```java
class Car {
  private int id;
  @Override
  public boolean equals(Object o) {
    return o instanceof Car c && id == c.id;
  }
  @Override
  public int hashCode() {
    return Objects.hash(id);
  }
}
```
Parameter ist `Object`, nicht `Car`! Strings darin mit `equals` vergleichen.

= Exceptions
_Checked_ (`IOException`): `catch` oder `throws` nötig. \
_Unchecked_ (`RuntimeException`): freiwillig, z.B. `IllegalArgumentException`, `IllegalStateException`, `NullPointerException`.

== Input validation
```java
Person(String name, int age) {
  if (name == null || name.isEmpty()) {
    throw new IllegalArgumentException(
      "Name fehlt");
  }
  if (age < 0 || age > 150) {
    throw new IllegalArgumentException(
      "Alter ungültig");
  }
  this.name = name;
  this.age = age;
}
```
Zuerst auf `null` prüfen, dann erst Methoden aufrufen. Falscher Zeitpunkt statt falscher Wert: `IllegalStateException`.

#line(length: 100%, stroke: (paint: blue, thickness: 1pt, dash: "dashed"))


== Throwing
```java
try {
  load("a.txt");
} catch (IOException e) {
  print(e.getMessage());
} finally { }   // läuft immer
```

= Collections
#table(
  columns: (auto, 1fr),
  [`List`], [Reihenfolge, Duplikate erlaubt],
  [`Set`], [keine Duplikate],
  [`Map`], [Schlüssel → Wert],
)
Nur Referenztypen: `Integer` statt `int`.
```java
List<String> list = new ArrayList<>();
Set<String> set = new HashSet<>();
Map<String, Integer> map = new HashMap<>();
```

#line(length: 100%, stroke: (paint: blue, thickness: 1pt, dash: "dashed"))

== Zählen mit Map
```java
for (String w : words) {
  if (!map.containsKey(w)) {
    map.put(w, 1);
  } else {
    map.put(w, map.get(w) + 1);
  }
}
```

#line(length: 100%, stroke: (paint: blue, thickness: 1pt, dash: "dashed"))

== Grössten Eintrag suchen
```java
String best = null;
int max = 0;
for (var e : map.entrySet()) {
  if (e.getValue() > max) {
    best = e.getKey();
    max = e.getValue();
  }
}
```

#line(length: 100%, stroke: (paint: blue, thickness: 1pt, dash: "dashed"))

== Duplikate finden mit Set
`add` gibt `false` zurück, wenn es schon drin ist.
```java
Set<String> seen = new HashSet<>();
for (String w : words) {
  if (!seen.add(w)) { return false; }
}
return true;   // alle verschieden
```

#line(length: 100%, stroke: (paint: blue, thickness: 1pt, dash: "dashed"))

== Alle Paare vergleichen
```java
for (int i = 0; i < a.length; i++) {
  for (int j = i + 1; j < a.length; j++) {
    // a[i] und a[j]
  }
}
```

#line(length: 100%, stroke: (paint: blue, thickness: 1pt, dash: "dashed"))

== Immer zwei nebeneinander
```java
for (int i = 0; i + 1 < n; i += 2) {
  // list.get(i) und list.get(i + 1)
}
```

#line(length: 100%, stroke: (paint: blue, thickness: 1pt, dash: "dashed"))

== Durchschnitt
```java
double sum = 0;
int count = 0;
for (Car c : cars) {
  if (c.getOwner().equals(owner)) {
    sum += c.getPrice();
    count++;
  }
}
if (count == 0) { return 0; }
return sum / count;
```

#line(length: 100%, stroke: (paint: blue, thickness: 1pt, dash: "dashed"))

= Lambdas und Streams
`p -> p.age()` heisst: nimm `p`, gib `p.age()` zurück. Kurzform: `Person::age`
#table(
  columns: (auto, 1fr),
  [`filter`], [behält, was passt],
  [`map`], [wandelt jedes Element um],
  [`mapToInt`], [zu Zahlen, für `sum`, `average`],
  [`flatMap`], [Listen in Objekten zu einem Stream],
  [`forEach`], [macht etwas mit jedem],
  [`toList`], [Resultat als Liste],
)
```java
record Pupil(String name, int age) { }
record Team(String city,
            List<Pupil> pupils) { }

teams.stream()             // Stream<Team>
  .filter(t -> t.city().equals("Bern"))
                           // Stream<Team>
  .flatMap(t -> t.pupils().stream())
                           // Stream<Pupil>
  .map(p -> p.name())      // Stream<String>
  .forEach(System.out::println);

OptionalDouble avg = pupils.stream()
  .filter(p -> p.age() > 10)
  .mapToInt(p -> p.age())  // IntStream
  .average();
avg.ifPresent(System.out::println);
```
`average()` gibt ein Optional, weil der Stream leer sein kann.