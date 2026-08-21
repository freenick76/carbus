unit roli;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, base_class, Data.DB, DBAccess, MyAccess,
  MemDS, Vcl.Menus, System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList,
  Vcl.Grids, Vcl.DBGrids, MyDBGrid, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls;

type
  Tfmroles = class(Tfmbase_class)
    Query1Id: TIntegerField;
    Query1name: TStringField;
    Query1description: TStringField;
    Query1p_del: TBooleanField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmroles: Tfmroles;

implementation

{$R *.dfm}

end.
