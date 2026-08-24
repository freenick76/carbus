unit osform;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus,FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, zmini,my_lib,zaprosi, Vcl.ComCtrls, Vcl.Samples.Spin,
  MemDS, DBAccess, MyAccess, Data.DB, Vcl.ExtCtrls,System.Generics.Collections,userclass,
  Vcl.Grids, Vcl.DBGrids, uAccessManager,Module_Field_Manager,mydbgrid;

type
  Tfmosform = class(TForm)
    MainMenu1: TMainMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    Query1: TMyQuery;
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    N14: TMenuItem;
    N15: TMenuItem;
    OLX1: TMenuItem;
    N16: TMenuItem;
    N17: TMenuItem;
    N18: TMenuItem;
    N19: TMenuItem;
    N20: TMenuItem;
    N21: TMenuItem;
    N22: TMenuItem;
    N23: TMenuItem;
    N24: TMenuItem;
    N25: TMenuItem;
    N26: TMenuItem;
    N27: TMenuItem;
    N28: TMenuItem;
    N29: TMenuItem;
    N30: TMenuItem;
    N31: TMenuItem;
    N32: TMenuItem;
    N33: TMenuItem;
    N34: TMenuItem;
    N35: TMenuItem;
    procedure N2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure N4Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N12Click(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure N16Click(Sender: TObject);
    procedure N24Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure N32Click(Sender: TObject);
    procedure N29Click(Sender: TObject);
  private
  zap:string;
  term:integer;
  AccessManager:TAccessManager;
  procedure vibir_pidpriemstva;
//  procedure rozblokuvannya;



  function perevirka_perelimit:integer;
    { Private declarations }
  public
   block_proved:integer;
   user:Tuser;
   { Public declarations }
  end;

var
  fmosform: Tfmosform;
  block_:integer;
implementation

 uses  dbmodul,pasw,ruh_koshtiv,pidrozdili,sprav,kontragenti,vidpravki,mashini,base_tree_grid,roli,moduli;
{$R *.dfm}

procedure settype_vidpr(var type_v: TRTypeVidpravki;os,pov,stan,zamina,spis,man,kur,sklad,util:integer);
begin
   type_v.os:=os;
   type_v.povernennya:=pov;
   type_v.stan_povern:=stan;
   type_v.zamina:=zamina;
   type_v.spis:=spis;
   type_v.man:=man;
   type_v.kuryer:=kur;
   type_v.sklad:=sklad;
   type_v.util:=util;
end;



procedure Tfmosform.FormClose(Sender: TObject; var Action: TCloseAction);
begin
if term=1 then
 user.destroy;
end;

procedure Tfmosform.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if MessageDlg('Бажаєте припинити роботу з програмою?', mtConfirmation, mbOkCancel,0)= mrOK then
   canclose:=true
  else
   canclose:=false
end;

procedure Tfmosform.FormCreate(Sender: TObject);
var id_user:integer;
begin
   _alias:=fmdbmodul.MyCon;
    if not assigned(fmpasw) then begin
      try
         fmpasw := Tfmpasw.Create(fmosform);
         alias(fmpasw,_alias);
         fmpasw.status:=statusbar1.Panels[0].Text;
         fmpasw.ShowModal;
      finally
         term:=fmpasw.term;
         if term=1 then

         id_user:=fmpasw.dbl.KeyValue;
         freeandnil(fmpasw);
      end;
    if term<>1 then application.Terminate
    else begin
      user:=tuser.create(id_user);
      statusbar1.Panels[1].Text:='Користувач '+user.user_property.user+' '+' Україна';
      query1.Connection:=_alias;
      if (user.user_property.bl2=1) or (user.user_property.bl3=1) then block_proved:=1
      else  block_proved:=0;
      fmdbmodul.rozblokuvannya(user.user_property);
      fmdbmodul.read_kurs(date(),kurs);
      fmdbmodul.set_zmini;
      fmdbmodul.set_const(1);
      ruser:=user.user_property;
    end;
    end;
    AccessManager:=TAccessManager.Create(id_user,fmdbmodul.MyCon);
   end;

  procedure Tfmosform.FormDestroy(Sender: TObject);
begin
accessmanager.Destroy;
end;

procedure Tfmosform.FormShow(Sender: TObject);
begin
//accessmanager.Load;
end;

procedure Tfmosform.vibir_pidpriemstva;
  begin
   with query1 do begin
     if active then close;
     sql.Clear;
     sql.Add('select * from pidpriemstva where id=1');
     open;
     _id_p_vo_r:=1;
     _pidpriemstva_r:=query1.fieldbyname('nazva').asstring;
     close;
  end;
  end;

procedure Tfmosform.N10Click(Sender: TObject);
var
  fmsprav_d:Tfmsprav;
  sprav:TR_sprav;
begin
if user.proverka_prav('r',73,0)=FALSE then exit;
    sprav.spr:='gonshiki';
    sprav.pole:='nazva';
    sprav.tab_chek:='dov_mash';
    sprav.pole_chek:='id_gonshik';
    sprav.caption:='Гонщик';
    sprav.id_spr:=73;
    zap:='select * from gonshiki where p_del=0';
    fmsprav := Tfmsprav.Create(self,sprav,zap,0);
    alias(fmsprav_d,_alias);
    zap:=zap+' order by nazva';
    try
      open_q(fmsprav_d.Query1,zap);
      fmsprav_d.Show;

    except
     if assigned(fmsprav_d)  then
     freeandnil(fmsprav_d);
    end;

end;

procedure Tfmosform.N11Click(Sender: TObject);
var
  fmsprav_d:Tfmsprav;
  sprav:TR_sprav;
begin
if user.proverka_prav('r',10,0)=FALSE then exit;
    sprav.spr:='oblasti';
    sprav.pole:='nazva';
    sprav.tab_chek:='vidpravki';
    sprav.pole_chek:='oblast';
    sprav.caption:='Область';
    sprav.id_spr:=10;
    zap:='select * from oblasti where p_del=0';
    fmsprav_d := Tfmsprav.Create(self,sprav,zap,0);
    alias(fmsprav_d,_alias);
    zap:=zap+' order by nazva';
    try
      open_q(fmsprav_d.Query1,zap);
      fmsprav_d.Show;

    except
     if assigned(fmsprav_d)  then
     freeandnil(fmsprav_d);
    end;

end;

procedure Tfmosform.N12Click(Sender: TObject);
var
  fmsprav_d:Tfmsprav;
  sprav:TR_sprav;
begin
if user.proverka_prav('r',10,0)=FALSE then exit;
    sprav.spr:='platformi';
    sprav.pole:='nazva';
    sprav.tab_chek:='vidpravki';
    sprav.pole_chek:='prim2';
    sprav.caption:='Платформи';
    sprav.id_spr:=10;
    zap:='select * from platforma where p_del=0';
    fmsprav_d := Tfmsprav.Create(self,sprav,zap,0);
    alias(fmsprav_d,_alias);
    zap:=zap+' order by nazva';
    try
      open_q(fmsprav_d.Query1,zap);
      fmsprav_d.Show;

    except
     if assigned(fmsprav_d)  then
     freeandnil(fmsprav_d);
    end;
end;

procedure Tfmosform.N13Click(Sender: TObject);
var
  fmkontr_d:Tfmkontragenti;
  sprav:TR_sprav;
begin
if user.proverka_prav('r',10,0)=FALSE then exit;
    sprav.spr:='kontragenti';
    sprav.pole:='nazva';
    sprav.tab_chek:='vidpravki';
    sprav.pole_chek:='id_kontr';
    sprav.caption:='Контрагенти';
    sprav.id_spr:=2;
    zap:='select * from kontragenti where p_del=0';
    fmkontr_d :=Tfmkontragenti.Create(self,sprav,zap,fmdbmodul.MyCon);
    alias(fmkontr_d,_alias);
//    zap:=zap+' order by nazva';
    try
  //    open_q(fmsprav_d.Query1,zap);
      fmkontr_d.Show;

    except
     if assigned(fmkontr_d)  then
     freeandnil(fmkontr_d);
    end;
end;

function Tfmosform.perevirka_perelimit:integer;
var q1:TMyquery;
    perelim:integer;
begin
 try
    q1:=Tmyquery.Create(nil);
    q1.Connection:=_alias;
    with q1 do begin
          if active then close;
          sql.Clear;
          sql.Add('select * from block_system where id=1');
          open;
    end;
    perelim:=0;
    if (q1.FieldByName('block').asinteger=1) or (q1.FieldByName('block2').asinteger=1)  then
     perelim:=1;
 finally
         q1.close;
         freeandnil(q1);
 end;
 if perelim=1 then begin
     showmessage('Переліміт по підприємцю! Робота з внесенням даних не можлива! Зверніться в бухгалтерію!');
        result:=1;
 end else
      result:=0;
end;

procedure Tfmosform.N16Click(Sender: TObject);
var k,i:integer;
    ds:string;
    q1:TmyQuery;
    fmvidpravki_l:TFmvidpravki;
    sprav:TR_sprav;
    problem,perelim:integer;
    d:string;
    l2,l3:tlist<integer>;
begin
if   AccessManager.CanOpenModule('vidpravki')=false then begin
    showmessage('Не має права на роботу з модулем');
    exit;
end;
if fmosform.user.proverka_prav('r',12)=false then   exit;
if fmosform.user.proverka_prav('r',7)=false then   exit;
if fmosform.user.proverka_prav('w',28,2) then vibir_pidpriemstva; //? potim
try
   try
    sprav.spr:='vidpravki' ;
    sprav.pole:='nazva';
    sprav.tab_chek:='splati';
    sprav.pole_chek:='id_vidpravki';
    sprav.caption:='Відправки';
    sprav.id_spr:=12;
    d:=d_s(date());
    l2:=tlist<integer>.Create;
    l3:=tlist<integer>.Create;
    block_:=0;
    problem:=0;
    if  poperedjennya_zborgovanosti('6',d_s(date()),user.user_property.user,RSystem_znach.data_start_bl)=1  then
      showmessage('Є не закриті документи за 6 днів!!!');
    if  poperedjennya_zborgovanosti('9',d_s(date()),user.user_property.user,RSystem_znach.data_start_bl)=1  then
      showmessage('Є не закриті документи за 9 днів!!!Завтра відбудеться блокування!!!');
    if  poperedjennya_order('6',d_s(date()),user.user_property.user)=1 then
      showmessage('Є не роздруковані ордери по поверненням коштів!!! Відбудеться блокування');
    if  ((_kilkist_perevirok=0) or (_block=1)) then
     begin
       //perevirka_na_block(block_,user.user_property,l2);
      _kilkist_perevirok:=_kilkist_perevirok+1;
    end;
    if block_=0 then
    begin
       _block:=0;
         if (time()>constalias.time_block_nd) then begin
           if perevirka_nd(date(),l3,user.user_property) then
           begin
             problem:=1;
             showmessage('Є документи без декларації!!! Відбудеться блокування!!');
           end;
         end;
         if problem=0 then begin
            zap:='select * from vidpravki where p_del=0 and povern=0 and data="'+d_s(date())+'" and zayavka=0'+
          ' and id_pidpriemstva in '+list_p(user.user_property.pidpriemstva)+' and id_misce_zberigannya in '+list_p(user.user_property.misceznahodjennya) ;
           if user.user_property.owner=1 then
                zap:=zap+' and prodav="'+user.user_property.user+'"';
         end else begin
             zap:=' select * from vidpravki where id in '+list_p(l3);
         end;
    end else   begin
      zap:=' select * from vidpravki where id in '+list_p(l2);
    end;
   _last_date:=date();
     _block_system:=perevirka_perelimit;
      perevirka_proved(user.user_property,block_proved);
      fmvidpravki_l := Tfmvidpravki.Create(self,sprav,zap,fmdbmodul.MyCon);
      build_grid(fmvidpravki_l.Query1,fmvidpravki_l.DBGrid1,fmdbmodul.MyCon,2);
      if (block_=1) or (block_proved=1) or (_block_system=1) then fmvidpravki_l.insert_act.Enabled:=false;
        fmvidpravki_l.statusbar1.Panels[0].Text:=StatusBar1.Panels[0].Text;
        fmvidpravki_l.statusbar1.Panels[1].Text:=StatusBar1.Panels[1].Text;
        settype_vidpr(fmvidPRAVKI_L.type_vidpravki,1,0,0,0,0,0,0,0,0);
        open_q(fmvidpravki_l.Query1,zap);
        fmvidpravki_l.Show;
    except
      if  assigned(fmvidpravki_l)   then
        freeandnil(fmvidpravki_l)
    end;
  finally
     l3.Destroy;
     l2.Destroy;
  end;
 end;


procedure Tfmosform.N24Click(Sender: TObject);
var zap,zap1:string;
   fmmashini_l:TFmmashini;
   sprav:TR_sprav;
  fmbase_t:Tfmbase_tree_grid ;
begin


      sprav.spr:='dov_mash' ;
      sprav.pole:='nazva';
      sprav.tab_chek:='kartki';
      sprav.pole_chek:='id_mashini';
      sprav.caption:='';
      sprav.id_spr:=10;
      zap:='select * from dov_mash where p_del=0 ';
      fmbase_t := Tfmbase_tree_grid.Create(self,sprav,zap,fmdbmodul.MyCon);
    //  fmmashini_l := Tfmmashini.Create(self,sprav,zap);
    //  alias(  fmmashini_l,_alias) ;

    try
{        zap:='select * from nazvi where id_vid=:0 and p_del=0';
        fmmashini_l.baza_tree:='modeli';
        fmmashini_l.tree_open(zap);
        fmmashini_l.base_name:='nazvi';   }

        fmbase_t.ShowModal;
      //  fmmashini_l.ShowModal;
    except
        //  fmmashini_l.Free;
         // fmmashini_l:=nil;
    end;
  end;


procedure Tfmosform.N29Click(Sender: TObject);
 var
  fmmoduli_d:Tfmmoduli;
  sprav:TR_Sprav;
    FM: TModuleFieldManager;
//    q_m:TMyquery;
begin
    sprav.spr:='modules' ;
    sprav.pole:='name';
    sprav.tab_chek:='modules_roles';
    sprav.pole_chek:='id_moduls';
    sprav.caption:='Модулі';
    sprav.id_spr:=2;
    zap:='select * from modules where p_del=0';
    fmmoduli_d := Tfmmoduli.create(self,sprav,zap,fmdbmodul.MyCon);
    build_grid(fmmoduli_d.Query1,fmmoduli_d.DBGrid1,fmdbmodul.MyCon,3);
    build_grid(fmmoduli_d.Q_modules_field,fmmoduli_d.DBGr_module_fields,fmdbmodul.MyCon,4);
    zap:=zap+' order by id';
    try
      open_q(fmmoduli_d.Query1,zap);
      fmmoduli_d.Showmodal;

    except
     if assigned(fmmoduli_d)  then
     freeandnil(fmmoduli_d);
    end;


end;

procedure Tfmosform.N2Click(Sender: TObject);
var k,i:integer;
    ds:string;
    query1:TmyQuery;
    fmruh_koshtiv_l:Tfmruh_koshtiv;
    sprav:TR_sprav;
begin
if fmosform.user.proverka_prav('r',7)=false then   exit;

if fmosform.user.proverka_prav('w',28,2) then begin
  vibir_pidpriemstva;
  try
    sprav.spr:='ruh_koshtiv' ;
    sprav.pole:='nazva';
    sprav.tab_chek:='splati';
    sprav.pole_chek:='id_ruh';
    sprav.caption:='Рух коштів';
    sprav.id_spr:=10;
         zap:=zap_ruh_koshtiv+' and a.id_p_vo in '+list_p(fmosform.user.user_property.pidpriemstva)+
         ' and (a.data>'+ '"'+ds+'"'+'or a.data_vn="'+d_s(date())+'" or a.data_zm="'+
         d_s(date())+'") order by a.data,e.nazva,g.nazva ' ;
       fmruh_koshtiv_l := Tfmruh_koshtiv.Create(self,sprav,zap,fmdbmodul.MyCon);
       alias(fmruh_koshtiv_l,_alias);
       ds:=d_s((date()-3));
       open_q(fmruh_koshtiv_l.Query1,zap);
       fmruh_koshtiv_l.Query1.Last;
       fmruh_koshtiv_l.statusbar1.Panels[0].Text:=StatusBar1.Panels[0].Text;
       fmruh_koshtiv_l.statusbar1.Panels[1].Text:=StatusBar1.Panels[1].Text;
       fmruh_koshtiv_l.Show;
    except
      if  assigned(fmruh_koshtiv_l)   then
        freeandnil(fmruh_koshtiv_l)
    end;
end;

 end;


procedure Tfmosform.N32Click(Sender: TObject);
 var
  fmroli_d:Tfmroles;
  sprav:TR_sprav;
begin
//if user.proverka_prav('r',10,0)=FALSE then exit;
    sprav.spr:='roles';
    sprav.pole:='name';
    sprav.tab_chek:='user_roles';
    sprav.pole_chek:='roles_id';
    sprav.caption:='Ролі';
    zap:='select * from roles where p_del=0';
    fmroli_d := TfmRoles.create(self,sprav,zap,fmdbmodul.MyCon);
    alias(fmroli_d,_alias);
    zap:=zap+' order by id';
    try
      open_q(fmroli_d.Query1,zap);
      fmroli_d.Show;

    except
     if assigned(fmroli_d)  then
     freeandnil(fmroli_d);
    end;
end;



procedure Tfmosform.N4Click(Sender: TObject);
var
  fmsprav_d:Tfmsprav;
  sprav:TR_sprav;
begin
if user.proverka_prav('r',10,0)=FALSE then exit;
    sprav.spr:='viddili';
    sprav.pole:='nazva';
    sprav.tab_chek:='pidrozdili';
    sprav.pole_chek:='id_viddili';
    sprav.caption:='Відділи';
    sprav.id_spr:=10;
    zap:='select * from viddili where p_del=0';
    fmsprav_d := Tfmsprav.Create(self,sprav,zap,0);
    alias(fmsprav_d,_alias);
    zap:=zap+' order by nazva';
    try
      open_q(fmsprav_d.Query1,zap);
      fmsprav_d.Show;

    except
     if assigned(fmsprav_d)  then
     freeandnil(fmsprav_d);
    end;
end;

procedure Tfmosform.N5Click(Sender: TObject);
var
  fmpidr:Tfmpidrozdili;
  sprav:TR_sprav;
begin
if user.proverka_prav('r',10,0)=FALSE then exit;
    sprav.spr:='pidrozdili';
    sprav.pole:='nazva';
    sprav.tab_chek:='ruh_koshtiv';
    sprav.pole_chek:='id_pidrozdili';
    sprav.caption:='Підрозділи';
    sprav.id_spr:=10;
    zap:=zap_pidrozdili;

    fmpidr := Tfmpidrozdili.Create(self,sprav,zap ,fmdbmodul.MyCon) ;
    alias(fmpidr,_alias);
    zap:=zap+' order by nazva';
    try
      open_q(fmpidr.Query1,zap);
      fmpidr.Show;

    except
     if assigned(fmpidr)  then
     freeandnil(fmpidr);
    end;

end;

procedure Tfmosform.N6Click(Sender: TObject);
var
  fmsprav_d:Tfmsprav;
  sprav:TR_sprav;
begin
if user.proverka_prav('r',10,0)=FALSE then exit;
    sprav.spr:='priznach_plat';
    sprav.pole:='nazva';
    sprav.tab_chek:='ruh_koshtiv';
    sprav.pole_chek:='id_priznach_plat';
    sprav.caption:='Призначення платежу';
    sprav.id_spr:=6;
    zap:='select * from priznach_plat where p_del=0';
    fmsprav_d := Tfmsprav.Create(self,sprav,zap,0);
    alias(fmsprav_d,_alias);
    zap:=zap+' order by nazva';
    try
      open_q(fmsprav_d.Query1,zap);
      fmsprav_d.Show;

    except
     if assigned(fmsprav_d)  then
     freeandnil(fmsprav_d);
    end;
end;


procedure Tfmosform.N7Click(Sender: TObject);
var
  fmsprav_d:Tfmsprav;
  sprav:TR_sprav;
begin
if user.proverka_prav('r',10,0)=FALSE then exit;
    sprav.spr:='pidpriemstva';
    sprav.pole:='nazva';
    sprav.tab_chek:='ruh_koshtiv';
    sprav.pole_chek:='id_p_vo';
    sprav.caption:='Підприємства';
    sprav.id_spr:=1;
    zap:='select * from pidpriemstva where p_del=0';
    fmsprav_d := Tfmsprav.Create(self,sprav,zap,0);
    alias(fmsprav_d,_alias);
    zap:=zap+' order by nazva';
    try
      open_q(fmsprav_d.Query1,zap);
      fmsprav_d.Show;

    except
     if assigned(fmsprav_d)  then
     freeandnil(fmsprav_d);
    end;
end;

procedure Tfmosform.N8Click(Sender: TObject);
var
  fmsprav_d:Tfmsprav;
  sprav:TR_sprav;
begin
if user.proverka_prav('r',10,0)=FALSE then exit;
    sprav.spr:='pidpriemstva';
    sprav.pole:='nazva';
    sprav.tab_chek:='ruh_koshtiv';
    sprav.pole_chek:='id_platnik_oderjuvach';
    sprav.caption:='Платник-Одержувач';
    sprav.id_spr:=5;
    zap:='select * from platnik_oderjuvach where p_del=0';
    fmsprav_d := Tfmsprav.Create(self,sprav,zap,0);
    alias(fmsprav_d,_alias);
    zap:=zap+' order by nazva';
    try
      open_q(fmsprav_d.Query1,zap);
      fmsprav_d.Show;

    except
     if assigned(fmsprav_d)  then
     freeandnil(fmsprav_d);
    end;

end;

procedure Tfmosform.N9Click(Sender: TObject);
var
  fmsprav_d:Tfmsprav;
  sprav:TR_sprav;
begin
if user.proverka_prav('r',10,0)=FALSE then exit;
    sprav.spr:='banki';
    sprav.pole:='nazva';
    sprav.tab_chek:='ruh_koshtiv';
    sprav.pole_chek:='id_banki';
    sprav.caption:='Банк-Каса';
    sprav.id_spr:=13;
    zap:='select * from banki where p_del=0';
    fmsprav_d := Tfmsprav.Create(self,sprav,zap,0);
    alias(fmsprav_d,_alias);
    zap:=zap+' order by nazva';
    try
      open_q(fmsprav_d.Query1,zap);
      fmsprav_d.Show;

    except
     if assigned(fmsprav_d)  then
     freeandnil(fmsprav_d);
    end;

end;







 end.

