unit mashini;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, base_tree_grid, Data.DB, DBAccess,
  MyAccess, MemDS, Vcl.Menus, System.ImageList, Vcl.ImgList, System.Actions,
  Vcl.ActnList, Vcl.Grids, Vcl.DBGrids, MyDBGrid, Vcl.ComCtrls, Vcl.ExtCtrls,
  Vcl.ToolWin;

type
  Tfmmashini = class(Tfmbase_tree_grid)
    Query1Id: TIntegerField;
    Query1id_riven: TSmallintField;
    Query1p_del: TShortintField;
    Query1data_p: TDateField;
    Query1id_user_v: TShortintField;
    Query1id_user_e: TShortintField;
    Query1data_v: TDateField;
    Query1data_e: TDateField;
    Query1time_v: TTimeField;
    Query1time_e: TTimeField;
    Query1gonshik: TStringField;
    Query1id_gonshik: TSmallintField;
    Query1nazva: TStringField;
    Query1vartist_gr: TFloatField;
    Query1vartist_dol: TFloatField;
    Query1id_pidrozdil: TShortintField;
    Query1pr_zal: TShortintField;
    Query1zal_vartist: TFloatField;
    Query1data_poch_zal: TDateField;
    Query1primitka: TStringField;
    Query1dni: TShortintField;
    Query1data_r: TDateField;
    Query1dvigun: TStringField;
    Query1rest: TStringField;
    Query1rul: TStringField;
    Query1vinkod: TStringField;
    Query1farba: TStringField;
    Query1mark_dv: TStringField;
    Query1kompl: TStringField;
    Query1posilannya: TStringField;
    Query1rik: TStringField;
    Query1kolir: TStringField;
    Query1data_p_rozboru: TDateField;
    Query1data_k_rozboru: TDateField;
    Query1remont_gr: TFloatField;
    Query1remont_d: TFloatField;
    Query1probig: TStringField;
    Query1diz_benz: TStringField;
    Query1infosait: TStringField;
    Query1start_cina: TFloatField;
    Query1zvit: TShortintField;
    Query1korobka: TStringField;
    Query1tip_kuzova: TStringField;
    Query1tip_privoda: TStringField;
    Query1data_rozrahunku: TDateField;
    Query1magazin: TShortintField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmmashini: Tfmmashini;

implementation

{$R *.dfm}

end.
