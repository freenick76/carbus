unit pidrozdili;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, base_class, Data.DB, DBAccess, MyAccess,
  MemDS, Vcl.Menus, System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList,
  Vcl.Grids, Vcl.DBGrids, MyDBGrid, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.ToolWin;

type
  Tfmpidrozdili = class(Tfmbase_class)
    Query1Id: TShortintField;
    Query1id_viddili: TSmallintField;
    Query1nazva: TStringField;
    Query1p_del: TShortintField;
    Query1kerivnik: TStringField;
    Query1prodaj: TShortintField;
    Query1nazva_zvit_mash: TStringField;
    Query1id_misce_zberigannya: TShortintField;
    Query1id_pidpriemstva: TShortintField;
    Query1viddil: TStringField;
    Query1pidpriemstvo: TStringField;
    Query1misce_zberigannya: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmpidrozdili: Tfmpidrozdili;

implementation

{$R *.dfm}

end.
