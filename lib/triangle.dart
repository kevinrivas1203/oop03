enum MeasurementSystem { mm, cm, dm, m, inch, feet }

class Triangle {
  double _height;
  double _widht;
  MeasurementSystem measurementSystem;

  Triangle._(this._height, this._widht, this.measurementSystem);

  double get cm => _height / 10;
  double get heightInM => _height / 1000;
  double get inchInInch => _height / 25.4;
  double get heightInFeet => _height / 304.8;
  double get heightcm => _height;
  double get widhtIn => _widht;
  double get widhtInCm => _widht / 10;
  double get widhtInDm => _widht / 100;
  double get widhtInM => _widht / 1000;
  double get widhtInInch => _widht / 25.4;
  double get widhtInFeet => _widht / 304.8;

  //  set cm => _height / 10;
  //  set dm => _height / 100;
  //  set heightInM => _height / 1000;
  //  set inchInInch => _height / 25.4;
  //  set heightInFeet => _height / 304.8;
  //  set widhtIn => _widht;
  //  set widhtInCm => _widht / 10;
  //  set widhtInDm => _widht / 100;
  //  set widhtInM => _widht / 1000;
  //  set widhtInInch => _widht / 25.4;
  //  set widhtInFeet => _widht / 304.8;

  factory Triangle.mm(double height, double widht) {
    //
    if (height < 0 || widht < 0) {
      print("El valor no puede ser negativo o un 0");
      return Triangle._(0, 0, MeasurementSystem.mm);
    }
    return Triangle._(height, widht, MeasurementSystem.mm);
  }

  double get height => _height;

  set height(double height) {
    if (height < 0) {
      print('El valor no puede ser negativo o un "0"');
    } else {
      _height = height;
    }
  }

  factory Triangle.cm(double height, double widht) {
    if (height < 0 || widht < 0) {
      print("El valor no puede ser negativo o un 0");
      return Triangle._(0, 0, MeasurementSystem.mm);
    }
    return Triangle._(height, widht, MeasurementSystem.mm);
  }

  set heightcm(double height) {
    if (height < 0) {
      print('El valor no puede ser negativo o un "0"');
    } else {
      _height = height;
    }
  }

  factory Triangle.dm(double height, double widht) => Triangle._(
    height = height * 100,
    widht = widht * 100,
    MeasurementSystem.dm,
  );
  double get dm => _height / 100;
  set hightdm(double height) {
    if (height < 0) {
      print('Der Zahl darf nicht 0 oder negative sein.');
    } else {
      _height = height;
    }
  }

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
