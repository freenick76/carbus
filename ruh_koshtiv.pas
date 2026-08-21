unit ruh_koshtiv;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, base_class, Data.DB, Vcl.Menus,
  System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList, Vcl.Grids,
  Vcl.DBGrids, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.ToolWin, FireDAC.Stan.Intf,
  zmini,my_lib,zaprosi, MyDBGrid,MemDS, DBAccess, MyAccess,
  Vcl.StdCtrls, Vcl.DBCtrls;
type
  Tfmruh_koshtiv = class(Tfmbase_class)
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    DBText5: TDBText;
    DBText6: TDBText;
    DBText7: TDBText;
    DBText8: TDBText;
    DBText9: TDBText;
    DBText10: TDBText;
    DBText11: TDBText;
    DBText12: TDBText;
    DBText13: TDBText;
    DBText14: TDBText;
    DBText15: TDBText;
    DBText16: TDBText;
    Залишок: TLabel;
    Label1: TLabel;
    Query1Id: TLongWordField;
    Query1id_plan_fakt: TShortintField;
    Query1id_vid_ruhu: TShortintField;
    Query1forma: TShortintField;
    Query1id_pidrozdili: TShortintField;
    Query1id_p_vo: TShortintField;
    Query1id_platnik_oderjuvach: TIntegerField;
    Query1id_statti: TIntegerField;
    Query1id_priznach_plat: TIntegerField;
    Query1summa: TFloatField;
    Query1tijden: TStringField;
    Query1misyac: TStringField;
    Query1data: TDateField;
    Query1p_del: TShortintField;
    Query1id_banki: TSmallintField;
    Query1flag: TShortintField;
    Query1id_user_vn: TShortintField;
    Query1data_vn: TDateField;
    Query1data_zm: TDateField;
    Query1id_user_zm: TShortintField;
    Query1time_vn: TTimeField;
    Query1time_zm: TTimeField;
    Query1id_vidpovidal: TSmallintField;
    Query1zalishok: TFloatField;
    Query1summa_dolar: TFloatField;
    Query1id_kontr: TIntegerField;
    Query1id_rahunok: TSmallintField;
    Query1rahunok: TStringField;
    Query1id_rahunok_r: TSmallintField;
    Query1rahunok_r: TStringField;
    Query1id_obyedn: TIntegerField;
    Query1p_f: TStringField;
    Query1vid_ruhu: TStringField;
    Query1pidrozdili: TStringField;
    Query1pidpriemstva: TStringField;
    Query1platnik_oderjuvach: TStringField;
    Query1statti: TStringField;
    Query1vpliv: TStringField;
    Query1prior: TStringField;
    Query1id_tab: TShortintField;
    Query1priznach_plat: TStringField;
    Query1banki: TStringField;
    Query1grupa: TStringField;
    Query1vidpovidal: TStringField;
    Query1kontragent: TStringField;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;

    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmruh_koshtiv: Tfmruh_koshtiv;

implementation
 uses dbmodul;
{$R *.dfm}

procedure zmina_ruh_koshtiv(w:integer);
var query2:TmyQuery;
begin
        query2:=tmyquery.Create(nil) ;
        query2.Connection:=_alias;
        with query2 do begin
           if active then close;
           sql.Clear;
           sql.Add('update ruh_koshtiv set data_zm=:0,time_zm=:1,id_user_zm=:2 where id=:3');
           params[0].AsDate:=date();
           params[1].AsTime:=time();
           params[2].AsInteger:=ruser.id_user;
           params[3].AsInteger:=w;
           execsql;
           if active then close;
           sql.Clear;
           sql.Add('update provodki set p_del=1 where id_vid_doc=3 and id_doc=:0');
           params[0].AsInteger:=w;
           execsql;
        end;
end;

procedure Tfmruh_koshtiv.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
//action:=cafree;
end;

procedure Tfmruh_koshtiv.FormShow(Sender: TObject);
var i:integer;
begin
  inherited;


end;

end.
