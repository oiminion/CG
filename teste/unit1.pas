unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, Menus,
  StdCtrls, Windows;

type

  { TForm1 }

  TForm1 = class(TForm)
    Image1: TImage;
    Label1: TLabel;
    Label2: TLabel;
    MainMenu1: TMainMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure Image1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Image1MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer
      );
    procedure Image1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Label1Click(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure MenuItem4Click(Sender: TObject);
    procedure MenuItem5Click(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;
  MousePressed: Boolean;
  Operation: Integer;
  OriginX: Integer;
  OriginY: Integer;
implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
     MousePressed := false;
     Label1.Caption := 'F';
     Operation := -1;
     Label2.Caption := IntToStr(Operation);
end;

procedure TForm1.Image1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
     MousePressed := true;
     Label1.Caption := 'T';
     OriginX := X;
     OriginY := Y;
end;

procedure TForm1.Image1MouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
  if (Operation = 2) and (MousePressed) then
  begin
       Image1.Canvas.Pixels[X,Y] := RGB(255,0,0);
  end;
  Label2.Caption := IntToStr(Operation);
end;

procedure TForm1.Image1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  dX: Integer;
  dy: Integer;
  fX: double;
  fY: double;
  r: Integer;
  i: Integer;
begin
     MousePressed := false;
     Label1.Caption := 'F';
     if(Operation = 3) then
     begin

     end
     else if(Operation = 5) then
     begin
          r := OriginX - X;
          r := abs(r);
          for i := OriginX - r to OriginX + r do
          begin
              fY := sqrt(r*r-(i-OriginX)*(i-OriginX));
              dY := round(fY) + OriginY;
              Image1.Canvas.Pixels[i,dY] := RGB(255,0,0);
              dY := -round(fY) + OriginY;
              Image1.Canvas.Pixels[i,dY] := RGB(255,0,0);
          end;

          for i := OriginY - r to OriginY + r do
          begin
              fX := sqrt(r*r-(i-OriginY)*(i-OriginY));
              dX := round(fx) + OriginX;
              Image1.Canvas.Pixels[dX,i] := RGB(255,0,0);
              dX := -round(fx) + OriginX;
              Image1.Canvas.Pixels[dX,i] := RGB(255,0,0);
          end;
     end;
end;

procedure TForm1.Label1Click(Sender: TObject);
begin

end;

procedure TForm1.MenuItem1Click(Sender: TObject);
begin
     Operation := 1;
     Label2.Caption := IntToStr(Operation);
end;

procedure TForm1.MenuItem2Click(Sender: TObject);
begin
     Operation := 2;
     Label2.Caption := IntToStr(Operation);
end;

procedure TForm1.MenuItem3Click(Sender: TObject);
begin
     Operation := 3;
     Label2.Caption := IntToStr(Operation);
end;

procedure TForm1.MenuItem4Click(Sender: TObject);
begin
     Operation := 4;
     Label2.Caption := IntToStr(Operation);
end;

procedure TForm1.MenuItem5Click(Sender: TObject);
begin
     Operation := 5;
     Label2.Caption := IntToStr(Operation);
end;

end.

