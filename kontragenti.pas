unit kontragenti;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, base_tree_grid, Data.DB, DBAccess,
  MyAccess, MemDS, Vcl.Menus, System.ImageList, Vcl.ImgList, System.Actions,
  Vcl.ActnList, Vcl.Grids, Vcl.DBGrids, MyDBGrid, Vcl.ComCtrls, Vcl.ExtCtrls,
  Vcl.ToolWin;

type
  Tfmkontragenti = class(Tfmbase_tree_grid)
    Query1id: TLongWordField;
    Query1nazva: TStringField;
    Query1ipn: TStringField;
    Query1osoba: TStringField;
    Query1edrpou: TStringField;
    Query1pl_pdv: TByteField;
    Query1data_vn: TStringField;
    Query1data_redag: TStringField;
    Query1adres1: TStringField;
    Query1adres2: TStringField;
    Query1svidotstvo: TStringField;
    Query1telephone1: TStringField;
    Query1telephone2: TStringField;
    Query1p_del: TByteField;
    Query1korotkanazva: TStringField;
    Query1lich_elektro: TByteField;
    Query1lich_voda: TByteField;
    Query1active: TStringField;
    Query1direktor: TStringField;
    Query1buhgalter: TStringField;
    Query1diyalnist: TStringField;
    Query1bank: TStringField;
    Query1pasport: TStringField;
    Query1vidano: TStringField;
    Query1rahunok: TStringField;
    Query1MFO: TStringField;
    Query1kod_1c: TStringField;
    Query1kod_1c_f: TStringField;
    Query1mag: TStringField;
    Query1kod_1c_u: TStringField;
    Query1flag_f: TShortintField;
    Query1date_v: TDateField;
    Query1chas_v: TTimeField;
    Query1date_zm: TDateField;
    Query1chas_zm: TTimeField;
    Query1id_grupa: TShortintField;
    Query1yur_osoba: TShortintField;
    Query1vlasna: TShortintField;
    Query1id_platnik: TSmallintField;
    Query1id_kontr: TSmallintField;
    Query1mobtel: TStringField;
    Query1priz: TStringField;
    Query1nasp: TStringField;
    Query1obl: TStringField;
    Query1mt: TFloatField;
    Query1black: TShortintField;
    Query1prim: TStringField;
    Query1rayon: TStringField;
    Query1postiyniy: TShortintField;
    Query1iban: TStringField;
    Query1FirstName: TStringField;
    Query1MiddleName: TStringField;
    Query1LastName: TStringField;
    Query1privat: TShortintField;
    Query1ref: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmkontragenti: Tfmkontragenti;

implementation

{$R *.dfm}

end.
