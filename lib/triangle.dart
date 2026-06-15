enum MeasurementSystem { mm, cm, dm, m, inch, feet }

class Triangle {
  double? height;
  double? widht;
  MeasurementSystem measurementSystem;

  Triangle._(this.height, this.widht, this.measurementSystem);

  Triangle.mm(double height, double widht)
    : measurementSystem = MeasurementSystem.mm;

  factory Triangle.cm(double height, double widht) =>
      Triangle._(height = height * 10, widht, MeasurementSystem.cm);

  factory Triangle.dm(double height, double widht) => Triangle._(
    height = height * 100,
    widht = widht * 100,
    MeasurementSystem.dm,
  );
  factory Triangle.m(double height, double widht) => Triangle._(
    height = height * 1000,
    widht = widht * 1000,
    MeasurementSystem.m,
  );
  factory Triangle.inch(double height, double widht) =>
      Triangle._(height = height * 25.4, widht, MeasurementSystem.inch);

  factory Triangle.feet(double height, double widht) => Triangle._(
    height = height * 304.8,
    widht = widht * 304.8,
    MeasurementSystem.feet,
  );
}
