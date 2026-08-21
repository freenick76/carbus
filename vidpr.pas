unit vidpr;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, base_class, Data.DB, DBAccess, MyAccess,
  MemDS, Vcl.Menus, System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList,
  Vcl.Grids, Vcl.DBGrids, MyDBGrid, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.ToolWin,
  Vcl.Buttons, Vcl.DBCtrls, Vcl.StdCtrls,zaprosi,zmini,my_lib,gr_lib;

type
  Tfmvidpr = class(Tfmbase_class)
    Query1Id: TIntegerField;
    Query1nazva: TStringField;
    Query1p_del: TShortintField;
    Query1id_mashini: TIntegerField;
    Query1id_vidpravki: TIntegerField;
    Query1cina: TFloatField;
    Query1id_zapch: TIntegerField;
    Query1id_user_v: TShortintField;
    Query1id_user_ed: TShortintField;
    Query1data: TDateField;
    Query1data_v: TDateField;
    Query1data_ed: TDateField;
    Query1time: TTimeField;
    Query1time_v: TTimeField;
    Query1time_ed: TTimeField;
    Query1kil: TFloatField;
    Query1summa: TFloatField;
    Query1povern: TShortintField;
    Query1cina_dolar: TFloatField;
    Query1summa_dolar: TFloatField;
    Query1pomitka: TShortintField;
    Query1id_povern: TIntegerField;
    Query1id_user_mash: TShortintField;
    Query1date_mash: TDateField;
    Query1time_mash: TTimeField;
    Query1nazva_chek: TStringField;
    Query1primitka: TStringField;
    Query1src: TIntegerField;
    Query1artikul: TStringField;
    Query1komirka: TStringField;
    Query1dst: TIntegerField;
    Query1id_ruh_vid: TIntegerField;
    Query1id_mashini_vidatok: TSmallintField;
    Query1cina_aparat: TFloatField;
    Query1summa_aparat: TFloatField;
    Query1druk_chek: TShortintField;
    Query1znijka_gr: TFloatField;
    Query1znijka_d: TFloatField;
    Query1model: TStringField;
    Query1pr_new_mash: TShortintField;
    Query1id_pr_poslugi: TShortintField;
    Query1id_tip_poslugi: TShortintField;
    Query1rozbivka: TShortintField;
    Query1zavdatok: TFloatField;
    Query1id_riven: TIntegerField;
    Query1id_maket_zapch: TSmallintField;
    Query1id_rod_maket_zapch: TSmallintField;
    Query1rozkomplekt: TShortintField;
    Query1id_rod_kartki: TIntegerField;
    Query1suputka: TShortintField;
    Query1scan: TShortintField;
    Query1barkod_k: TStringField;
    Query1barkod_pr: TStringField;
    Query1dvigun: TShortintField;
    Query1weight: TStringField;
    Query1height: TStringField;
    Query1width: TStringField;
    Query1length: TStringField;
    Query1znyati_rozkomplekt: TShortintField;
    Query1perevirka_pak: TShortintField;
    Query1zapch: TStringField;
    Query1avto: TStringField;
    Query1pr_posl: TStringField;
    Query1tip_poslugi: TStringField;
    Query1nomer: TStringField;
    Query1nomer_sklad: TStringField;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    Panel10: TPanel;
    Image1: TImage;
    SpeedButton1: TSpeedButton;
    SpeedButton3: TSpeedButton;
    Edit1: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    DBText1: TDBText;
    Query1suputka2: TStringField;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    DBText5: TDBText;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    DBText6: TDBText;
    DBText7: TDBText;
    Label7: TLabel;
    Memo1: TMemo;
    Query11: TMyQuery;
    Query11Id: TIntegerField;
    Query11id_kartki: TIntegerField;
    Query11foto: TBlobField;
    Query11p_del: TShortintField;
    Query11pn: TSmallintField;
    Query11data_zm: TDateField;
    Query11time_zm: TTimeField;
    Query11dt_zm: TDateTimeField;
    Query11sait: TShortintField;
    Query11pn1: TSmallintField;
    Query11fn: TStringField;
    Query11dt_stv: TDateTimeField;
    Query11id_mashini: TIntegerField;
    procedure Query1CalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
   pomis, povern:integer;
   id_pidr,id_vidpr,zmina_nazvi_chek,zamina:integer;
   kurs_v,zavdatok:double;
   dat_:tdatetime;
   vvedennya,zakaz:integer;
   scan,znijka:integer;
   old_model:string;
   shtrih,art:integer;
   procedure foto_vivid(id_f:integer);
    { Public declarations }
  end;

var
  fmvidpr: Tfmvidpr;

implementation

uses dbmodul;
{$R *.dfm}

procedure ed_zapch_v(shtrih:string;id_avto,id_mashini,id_poz_v,id_poz_r:integer);
var q:tMyquery;
begin
 try
    q:=tMyquery.Create(nil);
    q.Connection:=_alias;
    with q do begin
       q.SQL.Add('update zapch_v set id_mashini=:0,id_mashini_vidatok=:1,barkod_pr=:2,scan=:3,perevirka_pak=1 where id=:4');
         params[0].AsInteger:=id_avto;
       if id_avto<>0 then begin
         params[1].AsInteger:=id_mashini;
         params[2].AsString:=shtrih;
         params[3].AsInteger:=1;
      end  else begin
         params[1].AsInteger:=0;
         params[2].AsString:='';
         params[3].AsInteger:=0;
       end;
       params[4].AsInteger:=id_poz_v;
       execsql;
       if id_avto<>0 then begin
        sql.Clear;
        sql.Add('update ruh_vidatok set id_mashini=:0,barkod=:1 where id=:2');
        params[0].AsInteger:=id_mashini;
        params[1].AsString:=shtrih;
        params[2].AsInteger:=id_poz_r;
        execsql;
       end;
    end;
 finally
     freeandnil(q);
 end;
end;

 procedure Tfmvidpr.foto_vivid(id_f:integer);
  begin
    with query11 do begin
       if active then close;
       sql.Clear;
       sql.Add(zap_foto(id_f,1));
       open;
       last;
       if RecordCount>0 then
         LoadPictureFromBLOB(image1.Picture,query11foto)
       else
         image1.Picture.Graphic:=nil;
     end;
 end;


procedure Tfmvidpr.Query1CalcFields(DataSet: TDataSet);
begin
  inherited;
if query1suputka.AsInteger=1 then query1suputka2.AsString:='Супутній товар' else query1suputka2.AsString:='';
end;

end.
