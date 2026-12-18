program IntegralCalculation;

uses Crt;

var
  a, b, step: real;
  k: integer;


// Функция заданной кривой
function Curve(x: real): real;
begin
  Curve := 2*x*x*x + 2*x + 17;
end;


// Определение количества промежутков
function GetIntervals(x, y, h: real): integer;
var
  q: real;
  n: integer;
begin
  q := (y - x) / h;
  n := Trunc(q);

  if q > n then
    Inc(n);

  if n < 1 then
    n := 1;

  GetIntervals := n;
end;


// Функция вычисления интеграла методом левых прямоугольников
function IntegralLeftRectangles(x, y: real; n: integer): real;
var
  i: integer;
  dx, s: real;
begin
  dx := (y - x) / n;
  s := 0;

  for i := 0 to n - 1 do
    s := s + Curve(x + i * dx);

  IntegralLeftRectangles := s * dx;
end;


// Проверка введенных параметров
function ParametersValid(x, y, h: real): boolean;
begin
  ParametersValid := false;

  if x >= y then
    Writeln('Error: B must be greater than A.')
  else if h <= 0 then
    Writeln('Error: step must be positive.')
  else if Curve(x) < 0 then
    Writeln('Error: The integration interval must be in the positive Y region.')
  else
    ParametersValid := true;
end;


// Отображение интерактивного меню
procedure ShowMenu(selected: integer);
var
  i: integer;
begin
  ClrScr;

  TextColor(LightCyan);
  Writeln('==============================');
  Writeln('      INTEGRAL CALCULATOR     ');
  Writeln('==============================');
  Writeln;

  for i := 1 to 6 do
  begin
    if i = selected then
      TextColor(Yellow)
    else
      TextColor(White);

    if i = selected then
      Write(' > ')
    else
      Write('   ');

    case i of
      1: Writeln('Enter A');
      2: Writeln('Enter B');
      3: Writeln('Enter step');
      4: Writeln('Calculate integral');
      5: Writeln('Calculate error');
      6: Writeln('Exit');
    end;
  end;

  TextColor(LightGray);
  Writeln;
  Writeln('Use UP/DOWN arrows to navigate');
  Writeln('Press ENTER to select');
  Writeln('Press ESC to exit');

  TextColor(White);
end;


// Обработка нажатий клавиш и переключение меню

function SelectMenuItem: integer;
var
  selected: integer;
  key: char;
begin
  selected := 1;

  repeat
    ShowMenu(selected);

    key := ReadKey;

    if key = #0 then
    begin
      key := ReadKey;

      case Ord(key) of
        38:
          begin
            Dec(selected);
            if selected < 1 then
              selected := 6;
          end;

        40:
          begin
            Inc(selected);
            if selected > 6 then
              selected := 1;
          end;
      end;
    end
    else
    begin
      case key of
        #13:
          begin
            SelectMenuItem := selected;
            Exit;
          end;

        #27:
          begin
            SelectMenuItem := 6;
            Exit;
          end;
      end;
    end;
  until false;
end;



// Ввод нижнего предела
procedure EnterA(var x: real);
begin
  Write('Enter A: ');
  Readln(x);
end;


// Ввод верхнего предела
procedure EnterB(var x: real);
begin
  Write('Enter B: ');
  Readln(x);
end;


// Ввод шага
procedure EnterStep(var x: real);
begin
  Write('Enter step: ');
  Readln(x);
end;


// Вычисление интеграла
procedure CalcIntegral(x, y, h: real);
var
  n: integer;
  result, dx: real;
begin
  if ParametersValid(x, y, h) then
  begin
    n := GetIntervals(x, y, h);
    dx := (y - x) / n;

    result := IntegralLeftRectangles(x, y, n);

    Writeln('Integral value: ', result:0:10);
    Writeln('Actual step: ', dx:0:10);
  end;
end;


// Оценка погрешности
procedure CalcError(x, y, h: real);
var
  n: integer;
  coarse, fine, errorValue: real;
begin
  if ParametersValid(x, y, h) then
  begin
    n := GetIntervals(x, y, h);

    coarse := IntegralLeftRectangles(x, y, n);
    fine := IntegralLeftRectangles(x, y, 2*n);

    errorValue := Abs(fine - coarse);

    Writeln('Integral with step h: ', coarse:0:10);
    Writeln('Integral with step h/2: ', fine:0:10);
    Writeln('Estimated error: ', errorValue:0:10);
  end;
end;


// Основная программа
begin
  a := 0;
  b := 0;
  step := 0;

  while true do
  begin
    k := SelectMenuItem;

    ClrScr;

    case k of
      1: EnterA(a);
      2: EnterB(b);
      3: EnterStep(step);
      4: CalcIntegral(a, b, step);
      5: CalcError(a, b, step);

      6:
        begin
          ClrScr;
          Writeln('Program terminated.');
          Halt;
        end;
    end;

    Writeln;
    Writeln('Press any key to return to menu...');
    ReadKey;
  end;
end.
