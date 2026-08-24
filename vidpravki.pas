unit vidpravki;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, base_class, Data.DB, DBAccess, MyAccess,
  MemDS, Vcl.Menus, System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList,
  Vcl.Grids, Vcl.DBGrids, MyDBGrid, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.ToolWin,
  Vcl.DBCtrls, Vcl.StdCtrls,System.Generics.Collections,zmini,my_lib,zaprosi,dbmodul;

type
  Tfmvidpravki = class(Tfmbase_class)
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    Panel6: TPanel;
    Panel7: TPanel;
    MyDBGrid1: TMyDBGrid;
    MyDBGrid2: TMyDBGrid;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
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
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    DBText16: TDBText;
    DBText17: TDBText;
    DBText18: TDBText;
    DBText19: TDBText;
    DBText20: TDBText;
    DBText21: TDBText;
    Label20: TLabel;
    Label21: TLabel;
    DBText22: TDBText;
    DBText23: TDBText;
    DBText24: TDBText;
    DBText25: TDBText;
    DBText26: TDBText;
    DBText27: TDBText;
    DBText28: TDBText;
    DBText29: TDBText;
    DBText30: TDBText;
    DBText31: TDBText;
    DBText32: TDBText;
    Label22: TLabel;
    DBText33: TDBText;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label23: TLabel;
    proved_act: TAction;
    mash_act: TAction;
    filtr_act: TAction;
    procedure Query1AfterScroll(DataSet: TDataSet);
    procedure insert_actExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Query1CalcFields(DataSet: TDataSet);
  private
  function prov_otkr(var nom:integer):integer;
  procedure set_calc(DataSet: TDataSet);
    { Private declarations }
  public
  type_vidpravki:TRTypeVidpravki;  { Public declarations }

  end;

var
  fmvidpravki: Tfmvidpravki;

implementation

uses osform,v_vidpravki,vidpr;
{$R *.dfm}

procedure Tfmvidpravki.FormCreate(Sender: TObject);
begin
  inherited;
  label16.Caption:='';
  label12.Caption:='';
  label17.Caption:='';
  label23.Caption:='';
end;

procedure Tfmvidpravki.FormShow(Sender: TObject);
begin
  inherited;
  label18.Caption:=''; label19.Caption:='';
end;

procedure Tfmvidpravki.insert_actExecute(Sender: TObject);
var nom, ok :integer;
    zap,zap1:string;
    fmv_vidpravki:Tfmv_vidpravki;
    fmvidpr_l:Tfmvidpr;
    sprav_v:TR_sprav;
begin
  inherited;
  if type_vidpravki.povernennya=1 then begin
   showmessage('Повернення можна створити лише через відправки');
   exit;
end;
if prov_otkr(nom)=1 then begin
   showmessage('Є не закритий документ № '+inttostr(nom));
   exit;
end;
 if fmosform.user.proverka_prav('w',12)=FALSE then exit;
  try
    fmv_vidpravki := Tfmv_vidpravki.Create(self,1,0,0,fmdbmodul.MyCon);
     fmv_vidpravki.rec:='new';
   // alias(fmv_vidpravki,_alias);
    _pereglyad:=0;
    fmv_vidpravki.m_z:=fmosform.user.user_property.id_misce_zberigannya;
    fmv_vidpravki.n_m_z:=fmosform.user.user_property.name_misce_zberigannya;
    if pc.ActivePageIndex=1 then fmv_vidpravki.chb1.Checked:=true ;
    fmv_vidpravki.chb1.Enabled:=false;
    fmv_vidpravki.Show;
    fmv_vidpravki.OnV_vidpravkSaved:=procedure(lr:TRzap;isedit:boolean)
    {var fmvidpr_l:Tfmvidpr;
        sprav_v:TR_sprav;}
    begin
        if isedit then begin
           q_op(query1,'id',lr.id);
           zap:=zap_vidpr(lr.id);
           fmvidpr_l := Tfmvidpr.Create(self,sprav_v,zap,fmdbmodul.MyCon);
           fmvidpr.show;

        {  if (query1post.AsString='Делівері') and (query1summa.AsCurrency>0) then
             showmessage('Отправка на делівері!!! Потрібно зняти наложку!!!');
          if (query1post.AsString='Укрпошта') and (query1summa.AsCurrency>49999) then
             Showmessage('Отправка на Укрпошту!!! Сума наложки більше 50000!!!');}

        end;

    end;
  except
    fmv_vidpravki.Free;
    fmv_vidpravki:=nil;
  end;

end;

function Tfmvidpravki.prov_otkr(var nom:integer):integer;
var q:tMyquery;
begin
try
  q:=tMyquery.Create(nil);
  q.Connection:=_alias;
  with q do begin
   sql.Add('select * from vidpravki where p_del=0 and id_user_v=:0 and pr_ed=0 and data=:1');
   params[0].AsInteger:=ruser.id_user;
   params[1].AsDate:=date();
   open;
  end;
  q.Last;
  nom:=q.fieldbyname('id').asinteger;
  result:=q.RecordCount;
 finally
  q.close;
  freeandnil(q);
 end;
end;

procedure Tfmvidpravki.Query1AfterScroll(DataSet: TDataSet);
begin
  inherited;
if query1.FieldByName('vipl').AsInteger=1 then begin
      label18.caption:='Виплачено';
      label19.Caption:=datetostr(query1.FieldByName('data_vipl').asdatetime);
      label18.Refresh; label19.Refresh;
  end else begin
      label18.Caption:='' ;
      label19.Caption:='';
      label13.Refresh; label14.Refresh;

  end;
  if (query1.FieldByName('druk_chek').AsInteger=0) and (query1.FieldByName('nomer_chek').AsString='') then begin
     label12.Caption:='';
     label12.Refresh;
   end else begin
    if (query1.FieldByName('druk_chek').AsInteger=0) and (query1.FieldByName('nomer_chek').AsString='Без чека') then begin
       label12.Caption:=query1.FieldByName('nomer_chek').AsString;
       label12.Refresh;
    end;
  end;
   if (query1.fieldbyname('druk_chek').AsInteger=1) then begin
       label12.Caption:='Чек роздруковано. № '+query1.FieldByName('nomer_chek').AsString;
       label12.Refresh;
   end;
 if query1.FieldByName('povern').AsInteger=0 then label11.Caption:='Відправки ' else
  if query1.FieldByName('kuryer').AsInteger=0 then  label11.Caption:='Журнал менеджера '
  else   label11.Caption:='Журнал курєра ' ;
  label11.Refresh;
  if query1.FieldByName('borg').AsCurrency>0 then begin
    if (query1.FieldByName('zabrano_p').AsInteger=1)  then label13.Caption:='Кошти ще не рознесені в програмі ' else
      if query1.FieldByName('data_zab').AsDateTime<>0 then   label13.Caption:='Продовжено до  '+datetostr(query1.FieldByName('data_zab').asdatetime) else
        label13.Caption:='' ;
   end else label13.Caption:='' ;
  label13.Refresh;
{   if perevirka_dod_dan(_alias,query1id.AsInteger) then
      label23.Caption:='Є додаткові дані'
   else label23.Caption:='' ;   }

end;

 procedure Tfmvidpravki.Query1CalcFields(DataSet: TDataSet);
begin
  inherited;
set_calc(dataset);
end;

procedure  Tfmvidpravki.set_calc(DataSet: TDataSet);
 begin
   if dataset.FieldByName('borg').AsFloat>0 then
   dataset.FieldByName('dni').asinteger:=trunc(dataset.fieldbyname('data').asfloat)+trunc(dataset.fieldbyname('vidterm').asfloat)-trunc(date())
  else
   dataset.FieldByName('dni').asinteger:=0;
   if dataset.FieldByName('proved').AsInteger=0 then dataset.FieldByName('status').AsString:='Не проведенний' else  dataset.FieldByName('status').AsString:='Проведенний'   ;
   if dataset.fieldbyname('zibr').asinteger=1 then dataset.FieldByName('zibr_s').AsString:='Зібрано' else dataset.FieldByName('zibr_s').AsString:='';
   if dataset.FieldByName('pomis').AsInteger=1 then dataset.FieldByName('pomis_status').AsString:='По місцю'
   else   dataset.FieldByName('pomis_status').AsString:='' ;
   if (dataset.FieldByName('dano_borg').AsInteger=1) then begin
     if dataset.FieldByName('pidtv_borg').AsInteger=1 then dataset.FieldByName('pidtv_borgu').AsString:='Надання у борг підтверджено'
        else  dataset.FieldByName('pidtv_borgu').AsString:='Надання у борг не підтверджено' ;
   end  else  dataset.FieldByName('pidtv_borgu').AsString :=''  ;
   if dataset.FieldByName('dosilka').AsInteger=1 then   dataset.FieldByName('satus_doc').AsString:='Досилання' else
    if dataset.FieldByName('zamina').AsInteger=1 then   dataset.FieldByName('status_doc').AsString:='Заміна' else
    if (dataset.fieldbyname('povern').AsInteger=1) then begin
        if dataset.FieldByName('stan_povern').AsInteger=1
        then dataset.FieldByName('status_doc').AsString:='Повернення підтверджено'
        else  dataset.FieldByName('status_doc').AsString:='Повернення не підтверджено' ;
    end  else  dataset.FieldByName('status_doc').AsString :=''  ;
   if  ( dataset.FieldByName('vidpravka').asinteger=1 )then dataset.FieldByName('status_vidpravki').asstring:='Відправлено '+datetostr(dataset.fieldbyname('data_vidpravki').asdatetime) else
   dataset.FieldByName('status_vidpravki').asstring:='Не відправлено! ' ;
   if (dataset.FieldByName('povern').AsInteger=0) then dataset.FieldByName('p_naloj').AsString:='' else
      if dataset.FieldByName('nalojka').AsCurrency<=_min_shef then
      dataset.FieldByName('p_naloj').AsString:='Не потрібно підверджувати наложку'
      else
        if dataset.FieldByName('pidtv_nalojki').AsInteger=0 then dataset.FieldByName('p_naloj').AsString:='Наложка не підверджена'
        else
        dataset.FieldByName('p_naloj').asstring:='Наложка підверджена з '+datetostr(dataset.FieldByName('data_naloj').AsDateTime);
    if (dataset.FieldByName('pr_zayavki').AsInteger=1) and ((dataset.FieldByName('data').asdatetime-dataset.FieldByName('data_zayavki').asdatetime)>=2 ) and (dataset.FieldByName('zayavka').AsInteger=0)
    then dataset.FieldByName('pr_zayavka').AsString:='+'  else   dataset.FieldByName('pr_zayavka').AsString:='';
   if dataset.FieldByName('pidtv_povern_ker').AsInteger=1 then dataset.FieldByName('pog_p_k').AsString:='Погоджено керівником'
    else  dataset.FieldByName('pog_p_k').AsString:='' ;
   if dataset.FieldByName('avto_skald').AsInteger=0 then dataset.FieldByName('avto_sklad_calc').AsString:='З машини' else dataset.FieldByName('avto_sklad_calc').AsString:='Зі складу';

 end;
end.
