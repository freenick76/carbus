unit SafedbgridForm;
interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Grids, Vcl.DBGrids, Data.DB;

type
  // --- наследник DBGrid ---
  TSafeDBGrid = class(TDBGrid)
  protected
    procedure WMVScroll(var Msg: TWMVScroll); message WM_VSCROLL;
    procedure WMHScroll(var Msg: TWMHScroll); message WM_HSCROLL;
  end;

implementation
  procedure TSafeDBGrid.WMVScroll(var Msg: TWMVScroll);
begin
  try
    inherited;
  except
    on E: ERangeError do
      OutputDebugString(PChar('TSafeDBGrid: RangeCheckError в WM_VSCROLL'));
  end;
end;

procedure TSafeDBGrid.WMHScroll(var Msg: TWMHScroll);
begin
  try
    inherited;
  except
    on E: ERangeError do
      OutputDebugString(PChar('TSafeDBGrid: RangeCheckError в WM_HSCROLL'));
  end;
end;
procedure Register;
begin
  RegisterComponents('Samples', [TSafeDBGrid]);
end;
end.
