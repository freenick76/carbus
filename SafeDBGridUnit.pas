unit SafeDBGridUnit;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.Classes,
  System.SysUtils,
  Vcl.Controls,
  Vcl.Grids,
  Vcl.DBGrids;

type
  // Наследник стандартного TDBGrid с защитой от Range Check Error при скролле
  TSafeDBGrid = class(TDBGrid)
  protected
    procedure WMVScroll(var Msg: TWMVScroll); message WM_VSCROLL;
    procedure WMHScroll(var Msg: TWMHScroll); message WM_HSCROLL;
  end;

procedure Register;

implementation

{ TSafeDBGrid }

procedure TSafeDBGrid.WMVScroll(var Msg: TWMVScroll);
begin
  try
    inherited;
  except
    on E: ERangeError do
    begin
      // Игнорируем Range Check Error при прокрутке вниз
    end;
  end;
end;

procedure TSafeDBGrid.WMHScroll(var Msg: TWMHScroll);
begin
  try
    inherited;
  except
    on E: ERangeError do
    begin
      // Игнорируем Range Check Error при прокрутке вбок
    end;
  end;
end;

{ Регистрация компонента в палитре }

procedure Register;
begin
  RegisterComponents('Samples', [TSafeDBGrid]);
end;


end.
