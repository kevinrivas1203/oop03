enum MeasurementSystem { mm, cm, dm, m, inch, feet }

class Triangle {
  double _height;
  double _widht;
  MeasurementSystem measurementSystem;

  Triangle._(this._height, this._widht, this.measurementSystem);

  double get height => _height;
  double get cm => _height / 10;
  double get dm => _height / 100;
  double get heightInM => _height / 1000;
  double get inchInInch => _height / 25.4;
  double get heightInFeet => _height / 304.8;
  double get widhtIn => _widht;
  double get widhtInCm => _widht / 10;
  double get widhtInDm => _widht / 100;
  double get widhtInM => _widht / 1000;
  double get widhtInInch => _widht / 25.4;
  double get widhtInFeet => _widht / 304.8;
  factory Triangle.mm(double height, double widht) =>
      Triangle._(height, widht, MeasurementSystem.mm);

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
