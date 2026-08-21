unit v_vidpravki;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, v_zap, Vcl.DBCtrls, Vcl.StdCtrls,
  Data.DB, MemDS, DBAccess, MyAccess, Vcl.ComCtrls, Vcl.ExtCtrls,System.Generics.Collections,zmini,my_lib,zaprosi,work_vidpravki,work_kontragenti;

type
    Tyur_os = record
    fn,ln,mn,tel,erd :string;
end;

type
   TOnV_vidpravkiSaved = reference to procedure(lr:TRzap;isedit:boolean);

type
  Tfmv_vidpravki = class(Tfmv_zap)
    Chb: TCheckBox;
    L_post: TLabel;
    DBL2: TDBLookupComboBox;
    Label1: TLabel;
    ChB3: TCheckBox;
    Label2: TLabel;
    ChB_yur: TCheckBox;
    Label3: TLabel;
    CB1: TComboBox;
    Label4: TLabel;
    CB2: TComboBox;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label5: TLabel;
    DBL1: TDBLookupComboBox;
    CB_fop: TComboBox;
    lb_obl: TLabel;
    Edit4: TEdit;
    ChB_d_d: TCheckBox;
    Cb_rayon: TComboBox;
    Label6: TLabel;
    Cb_naspunkt: TComboBox;
    Label7: TLabel;
    Label8: TLabel;
    Edit6: TEdit;
    Label9: TLabel;
    Cb_adres: TComboBox;
    Label10: TLabel;
    Edit9: TEdit;
    RG1: TRadioGroup;
    Label11: TLabel;
    Edit10: TEdit;
    DTP1: TDateTimePicker;
    Label12: TLabel;
    Edit13: TEdit;
    Label13: TLabel;
    Edit14: TEdit;
    Label14: TLabel;
    Edit12: TEdit;
    DBL: TDBLookupComboBox;
    Label15: TLabel;
    Edit2: TEdit;
    Label16: TLabel;
    Edit3: TEdit;
    Label17: TLabel;
    Edit7: TEdit;
    ChB1: TCheckBox;
    Query9: TMyQuery;
    MyDataSource1: TMyDataSource;
    Query5: TMyQuery;
    MyDataSource2: TMyDataSource;
    Query3: TMyQuery;
    MyDataSource3: TMyDataSource;
    Query5Id: TShortintField;
    Query5nazva: TStringField;
    Query5p_del: TShortintField;
    Query9Id: TIntegerField;
    Query9nazva: TStringField;
    Query9p_del: TShortintField;
    Query3Id: TShortintField;
    Query3id_viddili: TSmallintField;
    Query3nazva: TStringField;
    Query3p_del: TShortintField;
    Query3kerivnik: TStringField;
    Query3prodaj: TShortintField;
    Query3nazva_zvit_mash: TStringField;
    Query3id_misce_zberigannya: TShortintField;
    Query3id_pidpriemstva: TShortintField;
    DBL3: TDBLookupComboBox;
    Query12: TMyQuery;
    MyDataSource4: TMyDataSource;
    Query12id: TByteField;
    Query12pib: TStringField;
    Query7: TMyQuery;
    Label23: TLabel;
    Q_nasp: TMyQuery;
    q_adres: TMyQuery;
    procedure FormShow(Sender: TObject);
    procedure ChbKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure CB1KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure CB1Click(Sender: TObject);
    procedure CB1DblClick(Sender: TObject);
    procedure CB1Exit(Sender: TObject);
    procedure CB1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure CB2Enter(Sender: TObject);
    procedure CB2Exit(Sender: TObject);
    procedure CB2KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Edit4Exit(Sender: TObject);
    procedure Cb_rayonExit(Sender: TObject);
    procedure Cb_rayonEnter(Sender: TObject);
    procedure Cb_rayonKeyPress(Sender: TObject; var Key: Char);
    procedure Cb_rayonKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Cb_naspunktEnter(Sender: TObject);
    procedure Cb_naspunktExit(Sender: TObject);
    procedure Cb_naspunktClick(Sender: TObject);
    procedure Cb_naspunktDblClick(Sender: TObject);
    procedure Cb_naspunktKeyPress(Sender: TObject; var Key: Char);
    procedure Cb_naspunktKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Edit14Exit(Sender: TObject);
    procedure Edit6DblClick(Sender: TObject);
    procedure Edit6Exit(Sender: TObject);
    procedure Cb_adresClick(Sender: TObject);
    procedure Cb_adresDblClick(Sender: TObject);
    procedure Cb_adresEnter(Sender: TObject);
    procedure Cb_adresExit(Sender: TObject);
    procedure Cb_adresKeyPress(Sender: TObject; var Key: Char);
    procedure Cb_adresKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCloseUp(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
   id_kontr_v,v_kontr_vidpr,postiyniy,kil,kartki,kil_cb_nasp,pos_k,id_platforma:integer;
   id_vidpravki_v,id_vidpravki_old:integer;
   pr_dbl,p_nom,kil_cb,id_pidpriemec:integer;
   zapchastini,avto2:string;
   borg:double;
   yur_os:tyur_os;
   list_kartki:tlist<integer>;
   RVidpravki:TRVidpravki;
   FOnV_vidpravkiSaved: TOnV_vidpravkiSaved;
   vidpravka: TClVidpravka;
   kontragent:TClKontragenti;
   procedure vibir_pidpr(id_pidrizdil:integer);
   procedure perevirka_danih(out flag:boolean);
   procedure insert_kontragent(out id_kontr_v:integer);
   procedure ed_yur(id_kontr_v:integer);
   procedure update_kontragent(id_kontr_v:integer);
   procedure insert_vidpravki;
   procedure update_zayavki;
   procedure zapis_poziciy;
   procedure update_vidpravki;
   procedure zapis_vidpravka;
   function get_cb(cb:TCombobox):string;
   procedure  set_postiyniy;
   procedure set_kontragent;
    { Private declarations }
  public
   sch:integer;
   m_z:integer;
   n_m_z:string;
   pr_zayavki,pomistu,id_dod_dan:integer;
   data_zayavki,data:tdatetime;
   index,region:string;
   { Public declarations }
   property OnV_vidpravkSaved: TOnv_vidpravkiSaved read FOnV_vidpravkiSaved write FOnv_vidpravkiSaved;
   constructor Create(AOwner: TComponent;rejim,id_vidpr,kart:integer;MyCon:TMyConnection);
   destructor Destroy; override;
  end;

var
  fmv_vidpravki: Tfmv_vidpravki;
  id_region:integer;

implementation

uses dbmodul,osform,v_yur_os,sprav;
{$R *.dfm}

function borg_n(id_doc:integer):currency;
var q:tMyquery;
begin
 try
  q:=tMyquery.Create(nil);
  q.Connection:=_alias;
  openq(q,'vidpravki',id_doc);
  result:=q.fieldbyname('borg').AsFloat;
 finally
  q.close;
  freeandnil(q);
 end;
end;

procedure rozdilennya_region(znach:string;var index:string;var region:string);
var i,pos_space:integer;
begin
   i:=length(znach);
   pos_space:=pos(' ',znach);
   if pos_space<>0 then begin
      index:=copy(znach,1,pos_space-1);
      region:=copy(znach,pos_space+1,i-pos_space+1);
   end else begin
      if prov_ch(znach,1) then begin
        index:=znach;
        region:='';
       end else begin
        index:='';
        region:=znach;
      end;
   end;
end;

function prov_region(index,region:string;var id_region:integer):boolean;
var
 zap3:string;
 QueryS:TMyQuery;
begin
  zap3:='select * from region where index_r="'+index+'" and nazva="'+region+'" and p_del=0';
  QueryS:=TMyQuery.Create(nil);
  Querys.Connection:=_alias;
  with Querys do begin
     close;
     sql.Add(zap3);
     open;
     if RecordCount>0 then begin
         id_region:=querys.fieldbyname('id').asinteger;
         result:=true;
      end  else begin
        id_region:=0;
        result:=false;
      end;
     close;
   end;
   QueryS.free;
end;


procedure v_region(index,region:string);
var
zap,zap3 : string;
QueryS:TMyQuery;
t:boolean;
i:integer;
begin
try
  i:=0;
  zap:='insert into region (data_v,index_r,nazva,data_zm,user_v,user_zm) values(:0,:1,:2,:3,:4,:5)';
  QueryS:=TMyQuery.Create(nil);
  Querys.Connection:=_alias;
  t:=prov_region(index,region,id_region);
  if t=false then begin
     with Querys do begin
       sql.Clear;
       sql.Add(zap);
       params[0].AsDateTime:=now();
       params[1].AsString:=index;
       params[2].AsString:=region;
       params[3].AsDateTime:=now();
       params[4].AsInteger:=fmosform.user.user_property.id_user;
       params[5].AsInteger:=fmosform.user.user_property.id_user;
       execsql;
     end;
  end;
  except
   QueryS.free;
end;
   QueryS.free;
end;


function pr_perenosu(alias:TMyConnection):boolean;
var q:tMyquery;
begin
   try
     q:=tMyquery.Create(nil);
     q.Connection:=alias;
     with q do begin
        sql.Add('select * from systemdata where id=1');
        open;
     end;
     q.last;
     if q.FieldByName('pr_chas_d').AsInteger=0 then result:=false
     else result:=true;
   finally
     q.close;
     freeandnil(q);
   end;
end;


function perevirka_pidpr(pidpr:string;id_pidrozdil:integer;dtp:tdatetime):boolean;
 var q:tMyquery;
 begin
   result:=true;
    q:=tMyquery.Create(nil);
   q.Connection:=_alias;
    with q do begin
     sql.Add('select a.* from pidpriemci_pidrozdili a,pidpriemci b where a.p_del=0 and id_pidrozdili=:0 and data_doc<=:1 and data_doc>data_k and id_pidpriemci=b.id and b.activ=0 and b.nazva=:2');
     params[0].AsInteger:=id_pidrozdil;
     params[1].AsDate:=dtp;
     params[2].AsString:=pidpr;
     open;
    end;
   if q.RecordCount=1 then result:=false;
   freeandnil(q);
end;


procedure rozdilennya_nasp(const s:string;  rayon:tcombobox);
var s1:string;
 i,pr:integer;
begin
s1:=trim(s);
rayon.Text:='';
if pos(':',s1)<>0 then
    delete(s1,1,pos(':',s1));
  rayon.Text:=copy(s1,1,pos(':',s1)-1)

end;

function rozdilennya_number(const s:string):string;
var s1:string;
 i,pr:integer;
begin
s1:=trim(s);
result:='';
if pos(';',s1)<>0 then
    delete(s1,1,pos(';',s1));
result:=s1;
end;

procedure rozdilennya_rayon(const s:string;  rayon:tcombobox;out typecity:string);
var s1:string;
    i,pr:integer;
begin
s1:=trim(s);
rayon.Text:='';
if pos(':',s1)<>0 then begin
  typecity:=copy(s1,1,pos(':',s1)-1);
  delete(s1,1,pos(':',s1));
end;
if pos(':',s1)<>0 then
    delete(s1,1,pos(':',s1));
rayon.Text:=s1;
end;


function pidrah_postiynogo(id_kontr:integer):integer;
var
q:tMyquery;
begin
      try
        q:=tMyquery.Create(nil);
        q.Connection:=_alias;
        with q do begin
           sql.Add('select count(id_kontr) as kil from vidpravki  where p_del=0 and id_kontr=:0');
           params[0].asinteger:=id_kontr;
           open;
        end;
        result:=q.fieldbyname('kil').AsInteger+1;
      finally
        q.close   ;
        freeandnil(q);
      end;
end;

procedure Tfmv_vidpravki.zapis_vidpravka;
begin


end;

procedure Tfmv_vidpravki.set_postiyniy;
begin
 if   kontragent.q.FieldByName('postiyniy').asinteger=1 then begin
      l_post.Caption:='Постійний';
      l_post.Refresh;
      postiyniy:=1;
 end else begin
     if pidrah_postiynogo(kontragent.q.fieldbyname('id').asinteger)>=4 then begin
        l_post.Caption:='Постійний';
        l_post.Refresh;
        postiyniy:=1;
      end;
 end;
end;

function Tfmv_vidpravki.get_cb(cb:TCombobox):string;
var s:string;
    i,k:integer;
begin
      s:=cb.items[cb.itemindex];
      k:=length(s);
      i:=pos(' ',s);
      cb.Items.Clear;
      cb.Items.Add(copy(s,1,i-1)) ;
      s:=copy(s,1,i-1);
      cb.ItemIndex:=0;
      result:=s;
end;
procedure Tfmv_vidpravki.set_kontragent;
begin
      label19.Caption:=query7.fieldbyname('lastname').asstring;
      label20.Caption:=query7.fieldbyname('firstname').asstring;
      label21.Caption:=query7.fieldbyname('middlename').asstring;
      CB_naspunkt.Text:=query7.fieldbyname('nasp').asstring;
      edit4.Text:=query7.fieldbyname('obl').asstring;
      cb_rayon.Text:=query7.fieldbyname('rayon').asstring;
      v_kontr_vidpr:=1;
      id_kontr_v:=query7.fieldbyname('id').asinteger;
end;

 procedure Tfmv_vidpravki.zapis_poziciy;
  var query4,query8:Tmyquery;
 begin
    try
      query4:=TMyQuery.Create(nil);
      query4.Connection:=_alias;
      query8:=TMyQuery.Create(nil);
      query8.Connection:=_alias;
      open_q(query4,zap_vidpr(id_vidpravki_old));
      while not query4.eof do begin
         with query8 do begin
          if active then close;
          sql.Clear;
          sql.Add('insert into zapch_v (nazva,id_mashini,id_vidpravki,cina,id_zapch,id_user_v,id_user_ed,data,data_v,data_ed,time,time_v,time_ed,kil,summa,pomitka,primitka, nazva_chek,');
          sql.Add(' src,artikul,komirka,id_ruh_vid,id_mashini_vidatok,model,pr_new_mash,rozbivka,id_pr_poslugi,id_tip_poslugi,zavdatok,id_riven)');
          sql.Add(' values(:0,:1,:2,:3,:4,:5,:6,:7,:8,:9,:10,:11,:12,:13,:14,:15,:16,:17,:18,:19,:20,:21,:22,:23,:24,:25,:26,:27,:28,:29)');
          params[0].AsString:=query4.fieldbyname('nazva').asstring;
          params[1].AsInteger:=query4.fieldbyname('id_mashini').asinteger;
          params[2].AsInteger:=id_vidpravki_v;
          params[3].AsFloat:=query4.fieldbyname('cina').asfloat;
          params[4].AsInteger:=query4.fieldbyname('id_zapch').asinteger;
          params[5].AsInteger:=fmosform.user.user_property.id_user;
          params[6].AsInteger:=fmosform.user.user_property.id_user;
          params[7].Asdate:=dtp1.date;
          params[8].Asdate:=date();
          params[9].Asdate:=date();
          params[10].AsTime:=time();
          params[11].AsTime:=time();
          params[12].AsTime:=time();
          params[13].AsInteger:=query4.fieldbyname('kil').asinteger;
          params[14].asfloat:= query4.fieldbyname('kil').asinteger*query4.fieldbyname('cina').asfloat; ;
          params[15].AsInteger:=query4.fieldbyname('pomitka').asinteger;
          params[16].Asstring:=query4.fieldbyname('primitka').asstring;;
          params[17].Asstring:=query4.fieldbyname('nazva_chek').asstring;;
          params[18].AsInteger:=query4.fieldbyname('src').asinteger;
          params[19].Asstring:=query4.fieldbyname('artikul').asstring;
          params[20].Asstring:=query4.fieldbyname('komirka').asstring;
          params[21].AsInteger:=query4.fieldbyname('id_ruh_vid').asinteger;
          params[22].AsInteger:=query4.fieldbyname('id_mashini_vidatok').asinteger;
          params[23].Asstring:=query4.fieldbyname('model').asstring;
          params[24].AsInteger:=query4.fieldbyname('pr_new_mash').asinteger;
          params[25].AsInteger:=query4.fieldbyname('rozbivka').asinteger;
          params[26].AsInteger:=query4.fieldbyname('id_pr_poslugi').asinteger;
          params[27].AsInteger:=query4.fieldbyname('id_tip_poslugi').asinteger;
          params[28].AsInteger:=query4.fieldbyname('zavdatok').asinteger;
          params[29].AsInteger:=query4.fieldbyname('id_riven').asinteger;
          execsql;
          ed_zap(_alias,'zapch_v','id_ruh_vid','id',0,query4.fieldbyname('id').asinteger,1);
          ed_zap(_alias,'ruh_vidatok','id_doc','id',id_vidpravki_v,query4.fieldbyname('id_ruh_vid').AsInteger,1);
         end;
       query4.Next;
      end;
    finally
      query4.Close;
      freeandnil(query4);
      freeandnil(query8);
    end;
    end;

 procedure Tfmv_vidpravki.update_zayavki;
 begin
        with Myquery1 do begin
          if active then close;
          sql.Clear;
          sql.Add('update vidpravki set data_ed=:0,time_ed=:1,pr_zayavki=1 where id='+inttostr(id_vidpravki_v));
          params[0].AsDate:=date();
          params[1].astime:=time();
          execsql;
          id_vidpravki_old:=id_vidpravki_v;
          sql.Clear;
          sql.Add('insert into vidpravki (mobtel,prizv,naspunkt,oblast,avto,avto2,zapch,prodav,summa,zavd,data, primitka,prim2,posta,nd,borg,vidterm,id_kontr,id_user_v,id_user_ed,data_v,data_ed,');
          sql.add(' id_pidrozdil,pidrozdil,pomis,zabr,time_v,time_ed,post,viddil,adres,id_misce_zberigannya,name_misce_zberigannya,zayavka,pr_zayavki,data_zayavki,rayon,vidpr,id_pidpriemec,bud,kv)');
          sql.Add('values (:0,:1,:2,:3,:4,:5,:6,:7,:8,:9,:10,:11,:12,:13,:14,:15,:16,:17,:18,:19,:20,:21,:22,:23,:24,:25,:26,:27,:28,:29,:30,:31,:32,:33,:34,:35,:36,:37,:38,:39,:40)');
          params[0].asstring:=trim(cb1.Text);
          params[1].asstring:=trim(cb2.Text);
          params[2].AsString:=trim(CB_naspunkt.Text);
          params[3].asstring:=trim(edit4.Text);
          params[4].AsString:='';
          params[5].AsString:='';
          params[6].AsMemo:= '';
          params[7].asstring:=query12pib.AsString;
          params[8].asfloat:=strtofloat(edit9.text);
          params[9].Asfloat:=strtofloat(edit10.text);
          params[10].Asdate:=dtp1.Date;
          params[11].AsString:=trim(edit13.Text);
          params[12].AsString:=trim(edit14.Text);
          params[13].AsString:=query5nazva.AsString+' '+trim(edit6.text);
          params[14].asstring:=trim(edit12.Text);;
          params[15].Asfloat:=borg;
          params[16].AsInteger:=7;
          params[17].AsInteger:=id_kontr_v;
          params[18].AsInteger:=fmosform.user.user_property.id_user;
          params[19].AsInteger:=fmosform.user.user_property.id_user;
          params[20].AsDate:=date();
          params[21].AsDate:=date();
          params[22].asinteger:=query3id.AsInteger;
          params[23].asstring:=query3nazva.AsString;
          if chb.Checked then params[24].AsInteger:=1 else  params[24].AsInteger:=0;
          if chb.Checked then params[25].AsInteger:=1 else  params[25].AsInteger:=0;
          params[26].AsTime:=time();
          params[27].AsTime:=time();
          params[28].asstring:=query5.fieldbyname('nazva').asstring;
          params[29].AsString:=trim(edit6.text) ;
          params[30].AsString:=trim(edit2.text) ;
          params[31].AsInteger:=query9id.AsInteger;
          params[32].AsString:=query9nazva.Asstring;
          params[33].AsInteger:=0;
          params[34].AsInteger:=1;
          params[35].Asdate:=data_zayavki;
          params[36].AsString:=trim(cb_rayon.text) ;
          params[37].AsString:=cb_fop.Text;
          params[38].asinteger:=id_pidpriemec;
          params[39].asstring:=trim(edit3.Text);
          params[40].asstring:=trim(edit7.Text);
          execsql;
          id_vidpravki_v:=get_id(_alias,'vidpravki');
         sql.Clear;
         if active then close;
          sql.Clear;
           sql.Add('unlock tables');
          execsql;
         sql.Clear;
         sql.Add('insert into privyazki (id_src,id_dst) values (:0,:1)');
         params[0].AsInteger:=id_vidpravki_old;
         params[1].AsInteger:=id_vidpravki_v;
         execsql;
       end;
end;


 procedure Tfmv_vidpravki.vibir_pidpr(id_pidrizdil:integer);
 var q:tmyquery;
 begin
    q:=tMyquery.Create(nil);
   q.Connection:=_alias;
    with q do begin
     sql.Add('select a.* from pidpriemci_pidrozdili a,pidpriemci b where a.p_del=0 and id_pidrozdili=:0 and data_doc<=:1 and data_doc>data_k and id_pidpriemci=b.id and b.activ=0');
     params[0].AsInteger:=id_pidrizdil;
     params[1].AsDate:=dtp1.Date;
     open;
    end;
    id_pidpriemec:=q.fieldbyname('id_pidpriemci').asinteger;
    with q do begin
      if active then close;
      sql.Clear;
      sql.Add('select * from pidpriemci where id=:0');
      params[0].AsInteger:=id_pidpriemec;
      open;
    end;
   cb_fop.Text:=q.fieldbyname('nazva').AsString;
   q.close;
   freeandnil(q);
end;


procedure Tfmv_vidpravki.insert_kontragent(out id_kontr_v:integer);
var
  fn,mn,ln:string;
begin
       with Myquery1 do begin
          if active then close;
          SQL.Clear;
          sql.Add('lock tables kontragenti write');
          execsql;
          SQL.Clear;
          sql.Add('insert into kontragenti (mobtel,priz,nasp,obl,rayon,nazva,adres1,telephone1,id_grupa,firstname,middlename,lastname) values(:0,:1,:2,:3,:4,:5,:6,:7,:8,:9,:10,:11)' );
          params[0].asstring:= cb1.Text;
          params[1].asstring:=cb2.Text;
          params[2].asstring:=trim(CB_naspunkt.Text);
          params[3].asstring:=trim(edit4.Text);
          params[4].asstring:=trim(cb_rayon.Text);
          params[5].asstring:=cb2.Text;
          params[6].AsString:=trim(edit4.Text)+' обл. '+trim(cb2.Text);
          params[7].asstring:= cb1.Text;
          params[8].asinteger:=3;
          fml_name(cb2.Text,fn,ln,mn);
          params[9].AsString:=fn;
          params[10].AsString:=mn;
          params[11].AsString:=ln;
          execsql;
          sql.Clear;
          sql.Add('select max(id) as id from kontragenti where p_del=0')  ;
          open;
          id_kontr_v:=Myquery1.fieldbyname('id').asinteger;
          if active then close;
          SQL.Clear;
          sql.Add('unlock tables ');
          execsql;
      end;
end;


procedure Tfmv_vidpravki.perevirka_danih(out flag:boolean);
var q:TmyQuery;
begin
if (rg1.ItemIndex=-1) and (fmosform.user.user_property.pravilo=1) then begin
  showmessage('Не вибрано признак завдатку!!!');
  exit;
end;
if (rg1.ItemIndex=0) and (((length(trim(edit10.text))<3 )and (fmosform.user.user_property.pravilo=1)) or ((strtofloat(trim(edit10.text))<100) and (fmosform.user.user_property.pravilo=1))) then begin
  showmessage('Не має завдатку!!!');
  exit;
end;
if (rg1.ItemIndex=1) and (strtofloat(trim(edit10.text))>0) then begin
  showmessage('Не вибрано признак завдатку!!!');
  exit;
end;
 if (cb2.Text='') and (fmosform.user.user_property.pravilo=1) then begin
     showmessage('Не має клієнта!!!');
     exit;
 end;

 if edit12.Text<>'' then begin
   if perevika_ttn(_alias,trim(edit12.Text),dtp1.Date,id_vidpravki_v) then begin
     showmessage('Номер ТТН вже існує!!!');
     exit;
   end;
 end;

  if (pr_zayavki=0) and (trim(cb_fop.Text)='') and (fmosform.user.user_property.pravilo=1) and (chb.Checked=false) and (chb1.Checked=false)   then begin
     showmessage('Виберіть на кого йде відправка!');
     activecontrol:=dbl;
     exit;
  end;

  if (dbl1.Text='По місцю') and (chb.Checked=false) then begin
     showmessage('Не проставлена помітка "По місцю"!!! ');
     exit;
  end;

  if (dbl1.Text<>'По місцю') and (chb.Checked=true) then begin
     showmessage('Не вірна пошта');
     exit;
  end;

  if (prov_znach(_alias,'oblasti','nazva',trim(edit4.text))=false) and (fmosform.user.user_property.pravilo=1) then begin
     showmessage('Треба виправити область !!!');
     activecontrol:=edit4;
     exit;
  end;
  if  (trim(edit14.text)='') and (fmosform.user.user_property.pravilo=1) then begin
     showmessage('Поле платформа має бути заповнене!!!');
     activecontrol:=edit14;
     exit;
  end;
 if  query3id.AsInteger=0 then begin
    showmessage('Виберіть підрозділ!!!');
    exit;
 end;
 if (length(trim(cb1.Text))<12) and (fmosform.user.user_property.pravilo=1) then begin
    showmessage('Треба внести номер телефона!!!');
    exit;
 end;

  if (rec='new') and  (dtp1.date<date()) and (fmosform.user.user_property.pravilo=1) then begin
    showmessage('Дата не може бути меньша сьогодньошньої!');
    exit;
  end;

  if (fmosform.user.user_property.pravilo=1) and (perevirka_pidpr(cb_fop.Text,query3id.AsInteger,dtp1.Date)) then begin
     showmessage('Не вірний фоп!!! Перевиберіть підрозділ!!!');
    exit;
  end;
 if (rec='ed') and (chb1.Checked) and (data_zayavki>dtp1.date) then begin
     showmessage('Дата не може бути меньша попередньої!');
     exit;
 end;
 if (rec='ed') and (chb1.Checked=false) and (data_zayavki>dtp1.date) then begin
     showmessage('Дата заявки більше дати продажу!');
     exit;
 end;
if (rec='new') and (chb.Checked=false) and (chb1.Checked=false) and (fmosform.user.user_property.pravilo=1)   then begin
 if pr_perenosu(_alias) then begin
    if (datetostr(dtp1.Date)=datetostr(date())) then begin
      showmessage('Відправка на сьогодні не можлива!!!');
      exit;
    end;
 end;
end;

//---
  if (rec='ed')  then begin
    if pomistu=0 then begin
       if pr_perenosu(_alias) and (chb.Checked=false) and (chb1.Checked=false) and (fmosform.user.user_property.pravilo=1) then begin
          if (datetostr(data)>datetostr(dtp1.date))  then begin
            showmessage('Відправка на сьогодні не можлива!!!');
            exit;
          end;
       end;
    end else begin
      if pr_perenosu(_alias) and (chb.Checked=false) and (chb1.Checked=false)  and (fmosform.user.user_property.pravilo=1)  then begin
          if (datetostr(dtp1.date)=datetostr(date())) then begin
            showmessage('Відправка на сьогодні не можлива!!!');
            exit;
          end;
    end;
  end;
end;
 if (fmosform.user.user_property.pravilo=1) and (chb.Checked=false) and (query5nazva.AsString='Нова пошта')  then begin
    q:=tMyquery.Create(nil);
    q.Connection:=_alias;
    with q do begin
        sql.Add('select number,shortaddress from poshta_viddilennya where SettlementDescription=:0 and SettlementAreaDescription=:1 and SettlementRegionsDescription=:2 and number=:3 and SettlementTypeDescription=:4');
        params[0].AsString:=cb_naspunkt.Text;
        params[1].AsString:=edit4.Text;
        params[2].AsString:=cb_rayon.Text;
        params[3].AsString:=edit6.Text;
        params[4].AsString:=label23.Caption;
        open;
    end;
    if q.RecordCount<>1 then begin
           showmessage('Не має відділення!!!');
           cb_adres.Enabled:=true;
           activecontrol:=cb_adres;
           q.close;
           freeandnil(q);
           exit;
    end;
      q.close;
      freeandnil(q);
 end;

 if (fmosform.user.user_property.pravilo=1) and (id_pidpriemec=0) then begin
    showmessage('Не визначено підприємця!!!');
    activecontrol:=dbl;
    exit;
 end;



//---

flag:=true;
end;

procedure Tfmv_vidpravki.ed_yur(id_kontr_v:integer);
var q:TmyQuery;
begin
  try
    q:=TMyQuery.Create(nil);
    q.Connection:=_alias;
    with q do begin
              if active then close;
              sql.Clear;
              sql.Add('update kontragenti set privat=1,yur_osoba=1,firstname=:0,lastname=:1,middlename=:2,edrpou=:3,telephone2=:4 where id=:5');
              params[0].AsString:=yur_os.fn;
              params[1].AsString:=yur_os.ln;
              params[2].AsString:=yur_os.mn;
              params[3].AsString:=yur_os.erd;
              params[4].AsString:=yur_os.tel;
              params[5].Asinteger:=id_kontr_v;
              execsql;
    end;
  finally
   freeandnil(q);
  end;
end;

procedure Tfmv_vidpravki.update_vidpravki;
begin
    with Myquery1 do begin
        if active then close;
        sql.Clear;
        sql.Add('update vidpravki set mobtel=:0,prizv=:1,naspunkt=:2,oblast=:3,avto=:4,avto2=:5,zapch=:6,prodav=:7,summa=:8,zavd=:9,data=:10,');
        sql.Add( 'primitka=:11,prim2=:12,posta=:13,nd=:14,borg=:15,vidterm=:16,id_kontr=:17,id_user_ed=:18,data_ed=:19,id_pidrozdil=:20,pidrozdil=:21,time_ed=:22,post=:23,viddil=:24,pomis=:25,zabr=:26,adres=:27,');
        sql.Add('id_misce_zberigannya=:28,name_misce_zberigannya=:29,zayavka=:30,pr_zayavki=:31,perekup=:32,rayon=:33,pr_ed=0,vidpr=:34,yur_osoba=:35,id_pidpriemec=:36,bud=:37,kv=:38,SettlementTypeDescription=:39');
        sql.Add(' where id=:40');
        params[0].asstring:=trim(cb1.Text);
        params[1].asstring:=trim(cb2.Text);
        params[2].AsString:=trim(CB_naspunkt.Text);
        params[3].asstring:=trim(edit4.Text);
        params[4].AsString:='';
        params[5].AsString:=avto2;
        //trim(edit7.Text);
        params[6].AsString:=zapchastini;
        //trim(memo1.Text);
        params[7].asstring:=query12pib.AsString;
        params[8].asfloat:=strtofloat(edit9.text);
        params[9].Asfloat:=strtofloat(edit10.text);
        params[10].Asdate:=dtp1.Date;
        params[11].AsString:=trim(edit13.Text);
        params[12].AsString:=trim(edit14.Text);
        params[13].AsString:=query5.fieldbyname('nazva').asstring+' '+trim(edit6.text) ;//trim(edit11.Text);;
        params[14].asstring:=trim(edit12.Text);;
        //if fmvidpravki.query1povern.AsInteger=1 then
        params[15].asfloat:=borg;
        // else
       // params[15].Asfloat:=strtofloat(edit9.text)+strtofloat(edit10.text);
        params[16].AsInteger:=7;
        params[17].AsInteger:=id_kontr_v;
        params[18].AsInteger:=fmosform.user.user_property.id_user;
        params[19].AsDate:=date();
        params[20].AsInteger:=query3id.AsInteger;
        params[21].AsString:=query3nazva.AsString;
        params[22].AsTime:=time();
        params[23].asstring:=query5.fieldbyname('nazva').asstring;
        params[24].AsString:=trim(edit6.text) ;
        if chb.Checked then params[25].AsInteger:=1 else  params[25].AsInteger:=0;
        if chb.Checked then params[26].AsInteger:=1 else  params[26].AsInteger:=0;
        params[27].asstring:=trim(edit2.Text);
        params[28].asinteger:=query9id.AsInteger;
        params[29].AsString:=query9nazva.AsString;
        if chb1.Checked then params[30].AsInteger:=1 else params[30].AsInteger:=0;
        if chb1.Checked then params[31].AsInteger:=0 else begin
        if pr_zayavki=0 then
           params[31].AsInteger:=0 else params[31].AsInteger:=1;
        end;
       if chb3.Checked then params[32].AsInteger:=1 else params[32].AsInteger:=0;
         params[33].AsString:=trim(cb_rayon.text) ;
        params[34].AsString:=cb_fop.Text;
        if chb_yur.Checked then params[35].AsInteger:=1 else params[35].AsInteger:=0;
        params[36].AsInteger:=id_pidpriemec;
        params[37].asstring:=trim(edit3.Text);
        params[38].asstring:=trim(edit7.Text);
        params[39].asstring:=label23.Caption;
        params[40].AsInteger:=id_vidpravki_v;
        execsql;
      end;
END;


procedure Tfmv_vidpravki.insert_vidpravki;
begin
   {   with Myquery1 do begin
         if active then close;
         sql.Clear;
         sql.Add('lock tables vidpravki write');
         execsql;
         sql.Clear;
         sql.Add('insert into vidpravki (mobtel,prizv,naspunkt,oblast,avto,avto2,zapch,prodav,summa,zavd,data, primitka,prim2,posta,nd,borg,vidterm,id_kontr,id_user_v,id_user_ed,data_v,data_ed,');
         sql.add(' id_pidrozdil,pidrozdil,pomis,zabr,time_v,time_ed,post,viddil,adres,id_misce_zberigannya,name_misce_zberigannya,zayavka,data_zayavki,perekup,rayon,');
         sql.Add(' vidpr,postiyniy,id_pidpriemec,yur_osoba,bud,kv,SettlementTypeDescription,id_pidpriemstva)');
         sql.Add('values (:0,:1,:2,:3,:4,:5,:6,:7,:8,:9,:10,:11,:12,:13,:14,:15,:16,:17,:18,:19,:20,:21,:22,:23,:24,:25,:26,:27,:28,:29,:30,:31,:32,:33,:34,:35,:36,:37,:38,:39,:40,:41,:42,:43,:44)');
         params[0].asstring:=trim(cb1.Text);
         params[1].asstring:=trim(cb2.Text);
         params[2].AsString:=trim(CB_naspunkt.Text);
         params[3].asstring:=trim(edit4.Text);
         params[4].AsString:='';
         params[5].AsString:='';
         params[6].AsMemo:= '';
         params[7].asstring:=query12pib.AsString;;
         params[8].asfloat:=strtofloat(edit9.text);
         params[9].Asfloat:=strtofloat(edit10.text);
         params[10].Asdate:=dtp1.Date;
         params[11].AsString:=trim(edit13.Text);
         params[12].AsString:=trim(edit14.Text);
         params[13].AsString:=query5nazva.AsString+' '+trim(edit6.text);
         params[14].asstring:=trim(edit12.Text);;
         params[15].Asfloat:=borg;
         params[16].AsInteger:=7;
         params[17].AsInteger:=id_kontr_v;
         params[18].AsInteger:= fmosform.user.user_property.id_user;
         params[19].AsInteger:=fmosform.user.user_property.id_user;
         params[20].AsDate:=date();
         params[21].AsDate:=date();
         params[22].asinteger:=query3id.AsInteger;
         params[23].asstring:=query3nazva.AsString;
         if chb.Checked then params[24].AsInteger:=1 else  params[24].AsInteger:=0;
         if chb.Checked then params[25].AsInteger:=1 else  params[25].AsInteger:=0;
         params[26].AsTime:=time();
         params[27].AsTime:=time();
         params[28].asstring:=query5.fieldbyname('nazva').asstring;
         params[29].AsString:=trim(edit6.text) ;
         params[30].AsString:=trim(edit2.text) ;
         params[31].AsInteger:=query9id.AsInteger;
         params[32].AsString:=query9nazva.AsString ;
         if chb1.Checked then  params[33].AsInteger:=1 else params[33].AsInteger:=0;
         if chb1.Checked then  params[34].Asdate:=dtp1.date else params[34].asdate:=0;
         if chb3.Checked then  params[35].Asinteger:=1 else params[35].asinteger:=0;
         params[36].AsString:=trim(cb_rayon.text) ;
         params[37].AsString:=cb_fop.Text;
         params[38].AsInteger:=postiyniy;
         params[39].AsInteger:=id_pidpriemec;
         if chb_yur.Checked then
           params[40].AsInteger:=1
         else
           params[40].AsInteger:=0;
         params[41].asstring:=trim(edit3.Text);
         params[42].asstring:=trim(edit7.Text);
         params[43].asstring:=label23.Caption;
         params[44].AsInteger:=fmosform.user.user_property.id_pidpriemstvo;

         execsql;
         id_vidpravki_v:=get_id(_alias,'vidpravki');
         sql.Clear;
         sql.Add('unlock tables');
         execsql;
         if  chb1.Checked=false then begin
            if active then close;
            sql.Clear;
            sql.Add('update vidpravki set data_zayavki=null where id='+inttostr(id_vidpravki_v)) ;
            execsql;
         end;
      end;             }
   //   rzap.id:=id_vidpravki_v;
end;


procedure Tfmv_vidpravki.update_kontragent(id_kontr_v:integer);
 var
  q:tMyquery;
  fn,mn,ln:string;
begin
try
      q:=tMyquery.Create(nil);
      q.Connection:=_alias;
            with q do begin
              if active then close;
              sql.Clear;
              sql.Add('update kontragenti set priz=:0,obl=:1,nasp=:2,rayon=:3,nazva=:4,adres1=:5,telephone1=:6,firstname=:7,middlename=:8,lastname=:9 where id=:10');
              params[0].AsString:=trim(cb2.Text);
              params[1].AsString:=trim(edit4.Text);
              params[2].AsString:=trim(CB_naspunkt.Text);
              params[3].AsString:=trim(cb_rayon.Text);
              params[4].asstring:=cb2.Text;
              params[5].AsString:=trim(edit4.Text)+' обл. '+trim(cb2.Text);
              params[6].asstring:= cb1.Text;
              fml_name(cb2.Text,fn,ln,mn);
             params[7].AsString:=fn;
             params[8].AsString:=mn;
              params[9].AsString:=ln;
              params[10].AsInteger:= id_kontr_v ;
              execsql;
           end;

finally
 freeandnil(q);
end;
end;
procedure Tfmv_vidpravki.btnSaveClick(Sender: TObject);
var flag:boolean;
    q:Tmyquery;
begin
  inherited;
  flag:=false;
  perevirka_danih(flag);

  if not flag then exit;
  if v_kontr_vidpr=0 then begin
         if (fmosform.user.user_property.pravilo=1)  then begin
             rozdilennya_region(trim(cb_naspunkt.Text),index,region);
             if prov_region(index,region ,id_region)=false then
             v_region(index,region);
          end;
        if chb_yur.Checked then begin
          if (yur_os.ln='') or (yur_os.fn='') or (yur_os.erd='') or (yur_os.tel='') then begin
             showmessage('Не введені дані по юр.особі!!');
             activecontrol:=cb2;
             exit;
          end;
        end;
        insert_kontragent(id_kontr_v);
         if chb_yur.Checked then begin
             ed_yur(id_kontr_v);
        end;
  end else begin
     if rec='ed' then begin
         if (RVidpravki.priz<>trim(cb2.text))  or (RVidpravki.obl<>trim(edit4.text))   or (RVidpravki.nasp<>trim(CB_naspunkt.Text)) or (RVidpravki.rayon<>trim(cb_rayon.Text) )  then begin
             if (fmosform.user.user_property.pravilo=1) then begin
                rozdilennya_region(trim(cb_naspunkt.Text),index,region);
                if prov_region(index,region ,id_region)=false then
                v_region(index,region);
            end;
         if chb_yur.Checked then begin
            if (yur_os.ln='') or (yur_os.fn='') or (yur_os.erd='') or (yur_os.tel='') then begin
                showmessage('Не введені дані по юр.особі!!');
                activecontrol:=cb2;
                exit;
            end;
         end;
         update_kontragent(id_kontr_v);
         if chb_yur.Checked then
           ed_yur(id_kontr_v);

         end;
     end else begin
         q:=Tmyquery.Create(nil);
         q.Connection:=_alias;
         openq(q,'kontragenti',id_kontr_v);
         if (q.fieldbyname('priz').asstring<>trim(cb2.text))  or (q.fieldbyname('obl').asstring<>trim(edit4.text))   or (q.fieldbyname('nasp').asstring<>trim(CB_naspunkt.Text))
         or (q.fieldbyname('mobtel').asstring<>trim(cb1.Text)) or (q.fieldbyname('rayon').asstring<>trim(cb_rayon.Text)) or (q.fieldbyname('lastname').asstring<>label19.Caption)
         or (q.fieldbyname('firstname').asstring<>label20.Caption) or (q.fieldbyname('middlename').asstring<>label21.Caption) then
         begin
           if (fmosform.user.user_property.pravilo=1) then begin
               rozdilennya_region(trim(cb_naspunkt.Text),index,region);
               if prov_region(index,region ,id_region)=false then
               v_region(index,region);
           end;
           if chb_yur.Checked then begin
             if (yur_os.ln='') or (yur_os.fn='') or (yur_os.erd='') or (yur_os.tel='') then begin
               showmessage('Не введені дані по юр.особі!!');
               activecontrol:=cb2;
               exit;
             end;
           end;
           update_kontragent(id_kontr_v);
           if chb_yur.Checked then
           ed_yur(id_kontr_v);
         end;
     end;
    if (q.FieldByName('postiyniy').AsInteger=0) and (postiyniy=1) then ed_zap(_alias,'kontragenti','postiyniy','id',1,q.fieldbyname('id').asinteger,1);
  end;
 if rec='new' then insert_vidpravki;
 if rec='ed'  then begin
    if (pr_zayavki=1) and (chb1.Checked=false ) then begin
        update_zayavki;
        zapis_poziciy;
        ed_zap(_alias,'vidpravki','pr_ed' ,'id',1,id_vidpravki_old,1);
    end else
    update_vidpravki;
 end;
     if (rec='new') and (id_dod_dan<>0) then
    ed_zap(_alias,'dodatkovi_dani','id_vidpravki','id',id_vidpravki_v,id_dod_dan,1);
    if Assigned(OnV_vidpravkSaved) then
      OnV_vidpravkSaved(rzap,true);
    close;
end;

procedure Tfmv_vidpravki.CB1Click(Sender: TObject);
begin
  inherited;
  if cb1.Items.Count>0 then kil:=1;
end;

procedure Tfmv_vidpravki.CB1DblClick(Sender: TObject);
begin
  inherited;
 activecontrol:=cb2;
end;

procedure Tfmv_vidpravki.CB1Exit(Sender: TObject);
var s,s1:string;
  i,k:integer;
  q:tMyquery;

begin
  inherited;
 if chb.Focused then exit;
 if chb3.Focused then exit;
 if btnEsc.Focused then exit;
 if chb_yur.Focused then exit;
 if cb_fop.Focused then exit;
 if cb1.Items.Count>0 then begin
    if prov_ch(cb1.Text,2)=false then begin
      if cb1.Items.count=1 then cb1.Itemindex:=0;
      s:=get_cb(cb1);
    end else
      s:=cb1.Text;
    if kontragent.findephone(s,1) then begin
        if kontragent.q.FieldByName('black').asinteger=1 then showmessage(kontragent.q.fieldbyname('prim').asstring);
        set_postiyniy;
        cb2.Text:= kontragent.q.fieldbyname('priz').asstring;
        if kontragent.q.FieldByName('privat').asinteger=1 then chb_yur.Checked:=true;
        set_kontragent;
        kil:=1;
    end;
 end else begin
   if length(trim(cb1.text))=12 then begin
      if kontragent.findephone(trim(cb1.text),1) then
      begin
          v_kontr_vidpr:=1;
          kontragent.LoadKontragentFromQuery;
          kil:=1;
      end else begin
          v_kontr_vidpr:=0;
          kil:=0;
      end;
      if query7.FieldByName('privat').asinteger=1 then chb_yur.Checked:=true;
       set_postiyniy;
   end else
   begin
        if cb1.text='-' then begin
           with query7 do begin
             if active then close;
             sql.Clear;
             sql.Add('select * from kontragenti where p_del=0 and mobtel=:0');
             params[0].AsString:='-';
             open;
           end;
           v_kontr_vidpr:=1;
           id_kontr_v:=query7.fieldbyname('id').asinteger;
           cb2.Text:= query7.fieldbyname('priz').asstring;
           CB_naspunkt.Text:=query7.fieldbyname('nasp').asstring;
           edit4.Text:=query7.fieldbyname('obl').asstring;
           cb_rayon.Text:=query7.fieldbyname('rayon').asstring;
           kil:=1;
        end else begin
           v_kontr_vidpr:=0;
           kil:=0;
        end;
    end;
   end;
  activecontrol:=cb2;
  cb1.Font.Size:=10;
  cb1.Height:=33;

end;

procedure Tfmv_vidpravki.CB1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key=vk_return then
     selectnext(activecontrol,true,true);
end;

procedure Tfmv_vidpravki.CB1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var pos_k:integer;
begin
  inherited;
  if (key<>vk_down) and (key<>vk_up) and (key<>vk_return) and (key<>vk_left) and (key<>vk_right) then begin
     pos_k:=cb1.SelStart;
     if length(trim(cb1.text))>=8 then begin
        cb1.Font.Size:=8;
        kil:=0;
       if  kontragent.findephone(trim(cb1.text))=false then begin
         cb1.Height:=80;
         cb1.Items.Clear;
         while not kontragent.q.Eof do begin
           cb1.items.add( kontragent.q.fieldbyname('mobtel').asstring+' '+kontragent.q.fieldbyname('priz').asstring);
           kontragent.q.Next;
         end;
        kontragent.q.Close;
     end else begin
        cb1.Items.Clear;
        cb1.Font.Size:=10;
        cb1.Height:=31;
     end;
end;
  set_kursor(cb1,pos_k);
end;


end;

procedure Tfmv_vidpravki.CB2Enter(Sender: TObject);
begin
  inherited;
  if (fmosform.user.user_property.pravilo=1) and ((trim(cb1.text)<>'') and (length(trim(cb1.text))<>12) and (trim(cb1.text)<>'-')) then begin
   showmessage('Не вірна кількість цифр у номері телефона!!!');
   self.ActiveControl:=cb1;
   exit;
  end;
pr_dbl:=0;
end;

procedure Tfmv_vidpravki.CB2Exit(Sender: TObject);
var s,fn,mn,ln:string;
    i,k:integer;
begin
  inherited;
 if  (fmosform.user.user_property.pravilo=1) and (chb_yur.Checked=false) then begin
    if (pos('C',cb2.Text)<>0) or (pos('c',cb2.Text)<>0) or (pos('i',cb2.Text)<>0)
    or (pos('I',cb2.Text)<>0) then begin
       showmessage('Є латинські букви!');
       activecontrol:=cb2;
       exit;
    end;
 end;
 if (length(cb1.Text)=12) and (fmosform.user.user_property.pravilo=1) and (chb_yur.Checked=false) then begin
          fml_name(cb2.Text,fn,ln,mn);
          label19.Caption:=ln;
          label20.Caption:=fn;
          label21.Caption:=mn;
          exit;
 end;
 if btnESc.Focused=true then begin
    cb2.Height:=31;
    cb2.Font.Size:=10;
   exit;
 end;
 if ((sch=0) and (length(cb2.text)>0)) then begin
    cb2.Font.Size:=8;
    kil:=0;
    cb2.Height:=80;
    with query7 do begin
        if active then close;
        sql.Clear;
        sql.Add('select * from kontragenti where p_del=0 and priz like :0');
        params[0].AsString:=trim(cb2.text)+'%';
        open;
    end;
    cb2.Items.Clear;
    while not query7.Eof do begin
      cb2.items.add(inttostr(query7.fieldbyname('id').asinteger)+' '+query7.fieldbyname('priz').asstring+' '+query7.fieldbyname('nasp').asstring);
      query7.Next;
    end;
    query7.Close;
 end;
 if ((cb2.Items.Count>0) and (kil=0) )   then
 begin
   if cb2.Items.count=1 then
   begin
      cb2.Itemindex:=0   ;
      s:=cb2.items[cb2.itemindex];
      k:=length(s);
      i:=pos(' ',s);
      cb2.Items.Clear;
      with query7 do begin
         if active then close;
         sql.Clear;
         sql.Add('select * from kontragenti where p_del=0 and id=:0');
         params[0].AsString:=copy(s,1,i-1);
         open;
      end;
      if query7.FieldByName('black').asinteger=1 then showmessage(query7.fieldbyname('prim').asstring);
      if query7.FieldByName('privat').asinteger=1 then chb_yur.Checked:=true;
      if rec='new' then
        cb1.Text:=query7.fieldbyname('mobtel').asstring;
        cb2.Text:= query7.fieldbyname('priz').asstring;
        CB_naspunkt.Text:=query7.fieldbyname('nasp').asstring;
        edit4.Text:=query7.fieldbyname('obl').asstring;
        v_kontr_vidpr:=1;
        id_kontr_v:=query7.fieldbyname('id').asinteger;
        kil:=1;
        if chb_yur.Checked=false then
            fml_name(cb2.Text,fn,ln,mn);
            label20.Caption:=fn;
            label21.Caption:=mn;
            label19.Caption:=ln;
   end else
        begin
          if cb2.Items.Count>1 then
          begin
             if pr_dbl=1 then
             begin
                s:=cb2.items[cb2.itemindex];
                k:=length(s);
                i:=pos(' ',s);
                cb2.Items.Clear;
                with query7 do begin
                   if active then close;
                   sql.Clear;
                   sql.Add('select * from kontragenti where p_del=0 and id=:0');
                   params[0].AsString:=copy(s,1,i-1);
                   open;
                end;
                if query7.FieldByName('privat').asinteger=1 then chb_yur.Checked:=true;
                if rec='new' then cb1.Text:=query7.fieldbyname('mobtel').asstring;
                cb2.Text:= query7.fieldbyname('priz').asstring;
                CB_naspunkt.Text:=query7.fieldbyname('nasp').asstring;
                edit4.Text:=query7.fieldbyname('obl').asstring;
                v_kontr_vidpr:=1;
                id_kontr_v:=query7.fieldbyname('id').asinteger;
                kil:=1;
                if chb_yur.Checked=false then  fml_name(cb2.Text,fn,ln,mn);
                label20.Caption:=fn;
                label21.Caption:=mn;
                label19.Caption:=ln;
             end else begin
                v_kontr_vidpr:=0;
                kil:=0;
             end;
          end;
        end;
 end else
  begin
    if kil=0 then v_kontr_vidpr:=0;
    kil:=0;
  end;
  if chb_yur.Checked then begin
    if not assigned(fmv_yur_os) then
    begin
      try
        fmv_yur_os := Tfmv_yur_os.Create(self,_alias,id_kontr_v);
      //  alias(fmv_yur_os,_alias) ;
        fmv_yur_os.ShowModal;
    finally
        yur_os.erd:=fmv_yur_os.Edit1.Text;
        yur_os.ln:=fmv_yur_os.Edit2.Text;
        yur_os.fn:=fmv_yur_os.Edit3.Text;
        yur_os.mn:=fmv_yur_os.Edit4.Text;
        yur_os.tel:=fmv_yur_os.Edit5.Text;
        fmv_yur_os.Free;
        fmv_yur_os:=nil;

    end;
   end;
end;

  cb2.Height:=31;
  cb2.Font.Size:=10;


end;

procedure Tfmv_vidpravki.CB2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;

if (kil=0) and (length(trim(cb1.text))<>12) then begin
  if length(trim(cb2.text))>=3 then begin
   sch:=sch+1;
   cb2.Font.Size:=8;
   kil:=0;
    cb2.Height:=80;
    with query7 do begin
        if active then close;
        sql.Clear;
//        sql.Add('select * from kontr where p_del=0 and priz like :0');
        sql.Add('select * from kontragenti where p_del=0 and priz like :0');
        params[0].AsString:=trim(cb2.text)+'%';
        open;
    end;
    cb2.Items.Clear;
    while not query7.Eof do begin
      cb2.items.add(inttostr(query7.fieldbyname('id').asinteger)+' '+query7.fieldbyname('priz').asstring+' '+query7.fieldbyname('nasp').AsString);
      query7.Next;
    end;
    query7.Close;
end;
    cb2.SetFocus;
cb2.SelLength:=0;
cb2.SelStart:=Length(cb2.Text);
end;

end;

procedure Tfmv_vidpravki.Cb_adresClick(Sender: TObject);
begin
  inherited;
if cb_adres.Items.Count>0 then kil_cb:=1;
end;

procedure Tfmv_vidpravki.Cb_adresDblClick(Sender: TObject);
begin
  inherited;
 if cb_adres.Items.Count>0 then begin
  cb_adres.Text:=cb_adres.items[cb_adres.itemindex];
  edit6.text:=rozdilennya_number(cb_adres.Text);
 end;
  activecontrol:=edit9;

end;

procedure Tfmv_vidpravki.Cb_adresEnter(Sender: TObject);
begin
  inherited;
  p_nom:=0;
  with q_adres do begin
        if active then close;
        sql.Clear;
        sql.Add('select number,description from poshta_viddilennya where SettlementAreaDescription=:0 and  SettlementRegionsDescription=:1 and SettlementDescription=:2  limit 5');
        params[0].AsString:=edit4.Text;
        params[1].AsString:=cb_rayon.Text;
        params[2].AsString:=cb_naspunkt.Text;
        open;
      end;
      dbl3.Visible:=false;
      if q_adres.RecordCount>0 then begin
        cb_adres.Height:=80;
        cb_adres.Items.Clear;
        while not q_adres.Eof do begin
          cb_adres.items.add(q_adres.fieldbyname('description').asstring+';'+q_adres.fieldbyname('number').asstring);
          q_adres.Next;
        end;
       // cb_adres.Height:=80;
      end else begin
         cb_adres.Items.Clear;
         cb_adres.Height:=21;
      end;

end;

procedure Tfmv_vidpravki.Cb_adresExit(Sender: TObject);
begin
  inherited;
  cb_adres.Height:=21;
  cb_adres.Font.Size:=10;
 if (cb_adres.Items.Count=1) then begin
   cb_adres.Text:=cb_adres.Items[0];
   edit6.Text:=rozdilennya_number(cb_adres.Text);
 end;
  dbl3.Visible:=true;
  activecontrol:=edit9;

end;

procedure Tfmv_vidpravki.Cb_adresKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
if key=#13 then  begin
 if cb_adres.Items.Count>1 then
  if cb_adres.Text=cb_adres.items[cb_adres.itemindex] then
  cb_adres.Text:=cb_adres.items[cb_adres.itemindex];
  edit6.Text:=rozdilennya_number(cb_adres.Text);
  activecontrol:=edit9;
  edit9.SetFocus;
 end;

end;

procedure Tfmv_vidpravki.Cb_adresKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var pos_k:integer;
begin
 inherited;
   //cb2.Font.Size:=8;
  // kil_cb:=0;
 if (key<>vk_down) and (key<>vk_up) and (key<>vk_return) and (key<>vk_left) and (key<>vk_right)
  then begin
 pos_k:=cb_adres.SelStart;
 if length(trim(cb_adres.text))<3 then p_nom:=0;
 if length(trim(cb_adres.text))>=3 then begin
    if p_nom=0 then begin
      with q_adres do begin
        if active then close;
        sql.Clear;
        sql.Add('select number,description from poshta_viddilennya where SettlementAreaDescription=:0 and  SettlementRegionsDescription=:1 and SettlementDescription=:2 and description like :3 ');
        params[0].AsString:=edit4.Text;
        params[1].AsString:=cb_rayon.Text;
        params[2].AsString:=cb_naspunkt.Text;
        params[3].AsString:='%'+cb_adres.Text+'%';
        open;
       end;
       if q_adres.RecordCount>0 then begin
         cb_adres.Height:=80;
         cb_adres.Items.Clear;
        while not q_adres.Eof do begin
          cb_adres.items.add(q_adres.fieldbyname('description').asstring+' ;'+q_adres.fieldbyname('number').asstring);
          q_adres.Next;
        end;
        q_adres.Close;
        cb_adres.Height:=80;
      end else begin
         p_nom:=1;
         cb_adres.Items.Clear;
         cb_adres.Height:=21;
     end;
     set_kursor(cb_adres,pos_k);
   end;

 end;
end;
end;

procedure Tfmv_vidpravki.Cb_naspunktClick(Sender: TObject);
begin
  inherited;
 if fmosform.user.user_property.pravilo<>1  then
  if cb_naspunkt.Items.Count>0 then kil_cb_nasp:=1;
end;

procedure Tfmv_vidpravki.Cb_naspunktDblClick(Sender: TObject);
var s,s2:string;
begin
  inherited;
if fmosform.user.user_property.pravilo<>1  then begin
 if cb_naspunkt.Items.Count>0 then
  cb_naspunkt.Text:=cb_naspunkt.items[cb_naspunkt.itemindex];
  activecontrol:=edit6;
end;
if  fmosform.user.user_property.pravilo=1  then begin
 if cb_naspunkt.Items.Count>0 then begin
  cb_naspunkt.Text:=cb_naspunkt.items[cb_naspunkt.itemindex];
  s:=cb_naspunkt.Text;
  rozdilennya_rayon(s,cb_rayon,s2);
  label23.Caption:=s2;
  rozdilennya_nasp(s,cb_naspunkt);
  cb_adres.Visible:=true;

 end;
  activecontrol:=edit6;
end;


end;

procedure Tfmv_vidpravki.Cb_naspunktEnter(Sender: TObject);
begin
  inherited;
  p_nom:=0;
  cb_adres.Visible:=false;
end;

procedure Tfmv_vidpravki.Cb_naspunktExit(Sender: TObject);
 var s,s2:string;
     q:tMyquery;
begin
  inherited;

   cb_naspunkt.Height:=31;
   cb_naspunkt.Font.Size:=10;
   if (cb_naspunkt.Items.Count=1) and (pos(':',cb_naspunkt.items[0])<>0) then begin
      s:=cb_naspunkt.items[0];
      rozdilennya_rayon(s,cb_rayon,s2);
      label23.Caption:=s2;
      rozdilennya_nasp(s,cb_naspunkt);
   end else begin
     if fmosform.user.user_property.pravilo=1 then begin
         q:=tMyquery.Create(nil);
         q.Connection:=_alias;
         with q do begin
            sql.Add('select distinct SettlementTypeDescription from poshta_viddilennya where SettlementAreaDescription=:0 and SettlementRegionsDescription=:1 and SettlementDescription=:2');
            params[0].AsString:=edit4.Text;
            params[1].AsString:=cb_rayon.Text;
            params[2].AsString:=cb_naspunkt.Text;
            open;
         end;
         label23.Caption:=q.fieldbyname('SettlementTypeDescription').AsString;
         q.Close;
         freeandnil(q);
     end;
   end;
  cb_adres.Visible:=true;
  if length(trim(cb_naspunkt.text))>120 then begin
     showmessage('Забагато символів! ');
     activecontrol:=cb_naspunkt;
  end;
   cb_adres.Visible:=true;
  activecontrol:=edit6;
end;

procedure Tfmv_vidpravki.Cb_naspunktKeyPress(Sender: TObject; var Key: Char);
  var s,s2:string;
begin
 inherited;
 if key=#13 then  begin
   if fmosform.user.user_property.pravilo<>1  then begin
      if cb_naspunkt.Items.Count>1 then
        if cb_naspunkt.Text=cb_naspunkt.items[cb_naspunkt.itemindex] then
          cb_naspunkt.Text:=cb_naspunkt.items[cb_naspunkt.itemindex];
       activecontrol:=edit6;
       dbl1.SetFocus;
   end else begin
    if cb_naspunkt.Items.Count>1 then begin
      if cb_naspunkt.Text=cb_naspunkt.items[cb_naspunkt.itemindex] then
      cb_naspunkt.Text:=cb_naspunkt.items[cb_naspunkt.itemindex];
      s:=cb_naspunkt.Text;
      rozdilennya_rayon(s,cb_rayon,s2);
      label23.Caption:=s2;
      rozdilennya_nasp(s,cb_naspunkt);
      cb_adres.Visible:=true;
    end;
   end;
 end;
end;

procedure Tfmv_vidpravki.Cb_naspunktKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
 if fmosform.user.user_property.pravilo=1  then
 begin
    if (key<>vk_down) and (key<>vk_up) and (key<>vk_return) and (key<>vk_left) and (key<>vk_right) then
    begin
      pos_k:=cb_naspunkt.SelStart;
      if length(trim(cb_naspunkt.text))<3 then p_nom:=0;
      if length(trim(cb_naspunkt.text))>=3 then begin
         if p_nom=0 then begin
           if trim(cb_rayon.Text)<>'' then begin
              with q_nasp do begin
                if active then close;
                sql.Clear;
                sql.Add('select distinct SettlementDescription,SettlementRegionsDescription,SettlementTypeDescription from poshta_viddilennya where  SettlementDescription like :0 and SettlementAreaDescription=:1 and SettlementRegionsDescription=:2');
                params[0].AsString:='%'+trim(cb_naspunkt.text)+'%';
                params[1].AsString:=trim(edit4.text);
                params[2].AsString:=trim(cb_rayon.text);
                open;
              end;
           end else begin
             with q_nasp do begin
               if active then close;
               sql.Clear;
               sql.Add('select distinct SettlementDescription,SettlementRegionsDescription,SettlementTypeDescription from poshta_viddilennya where  SettlementDescription like :0 and SettlementAreaDescription=:1 ');
               params[0].AsString:='%'+trim(cb_naspunkt.text)+'%';
               params[1].AsString:=trim(edit4.text);
               open;
             end;
           end;
          if q_nasp.RecordCount>0 then begin
             cb_naspunkt.Height:=80;
             cb_naspunkt.Items.Clear;
             while not q_nasp.Eof do begin
                cb_naspunkt.items.add(q_nasp.fieldbyname('SettlementTypeDescription').AsString+':'+q_nasp.fieldbyname('SettlementDescription').asstring+':'+q_nasp.fieldbyname('SettlementRegionsDescription').asstring);
                q_nasp.Next;
             end;
             q_nasp.Close;
             cb_naspunkt.Height:=80;
          end else begin
             p_nom:=1;
             cb_naspunkt.Items.Clear;
             cb_naspunkt.Height:=31;
          end;
          set_kursor(cb_naspunkt,pos_k);
         end;
      end;
   end;
 end else begin
 if (key<>vk_down) and (key<>vk_up) and (key<>vk_return) and (key<>vk_left) and (key<>vk_right) then
 begin
   pos_k:=cb_naspunkt.SelStart;
   if length(trim(cb_naspunkt.text))<3 then p_nom:=0;
   if length(trim(cb_naspunkt.text))>=3 then begin
      if p_nom=0 then begin
         with q_nasp do begin
            if active then close;
            sql.Clear;
            sql.Add('select * from region where p_del=0 and index_r like :0');
            params[0].AsString:=trim(cb_naspunkt.text)+'%';
            open;
         end;
         if q_nasp.RecordCount>0 then begin
            cb_naspunkt.Height:=80;
            cb_naspunkt.Items.Clear;
            while not q_nasp.Eof do begin
              cb_naspunkt.items.add(q_nasp.fieldbyname('index_r').asstring+' '+q_nasp.fieldbyname('nazva').asstring);
              q_nasp.Next;
            end;
            q_nasp.Close;
            cb_naspunkt.Height:=80;
         end else begin
           p_nom:=1;
           cb_naspunkt.Items.Clear;
           cb_naspunkt.Height:=31;
         end;
        set_kursor(cb_naspunkt,pos_k);

      end;

   end;
  end;
end;

end;

procedure Tfmv_vidpravki.Cb_rayonEnter(Sender: TObject);
begin
  inherited;
 inherited;
  if fmosform.user.user_property.pravilo=1 then begin
  p_nom:=0;
  with query7 do begin
        if active then close;
        sql.Clear;
        sql.Add('select distinct SettlementRegionsDescription from poshta_viddilennya where  SettlementAreaDescription=:0 order by SettlementRegionsDescription limit 4');
        params[0].AsString:=edit4.Text;
        open;
      end;
      edit6.Visible:=false;
      dbl1.Visible:=false;
      if query7.RecordCount>0 then begin
        cb_rayon.Height:=80;
        cb_rayon.Items.Clear;
        while not query7.Eof do begin
          cb_rayon.items.add(query7.fieldbyname('SettlementRegionsDescription').asstring);
          query7.Next;
        end;

      end else begin
         cb_rayon.Items.Clear;
         cb_rayon.Font.Size:=10;
         cb_rayon.Height:=31;
      end;
   end;
end;

procedure Tfmv_vidpravki.Cb_rayonExit(Sender: TObject);
begin
 inherited;
  cb_rayon.Height:=31;
  cb_rayon.Font.Size:=10;
  if cb_rayon.Items.Count=1 then cb_rayon.Text:=cb_rayon.Items[0];
  if length(trim(cb_rayon.text))>36 then begin
    showmessage('Забагато символів! ');
     activecontrol:=cb_rayon;
     exit;
  end;
  if pos('"',cb_rayon.Text)>0 then begin
    showmessage('Не допустимий символ " !  ');
     activecontrol:=cb_rayon;
     exit;
  end;
  edit6.Visible:=true;
  dbl1.Visible:=true;

end;

procedure Tfmv_vidpravki.Cb_rayonKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
 if key=#13 then  begin
  if cb_rayon.Items.Count>1 then
    if cb_rayon.Text=cb_rayon.items[cb_rayon.itemindex] then
    cb_rayon.Text:=cb_rayon.items[cb_rayon.itemindex];
    activecontrol:=cb_naspunkt;
    cb_naspunkt.SetFocus;
end;
end;

procedure Tfmv_vidpravki.Cb_rayonKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var pos_k:integer;
begin
 inherited;
 if fmosform.user.user_property.pravilo=1   then begin
 if (key<>vk_down) and (key<>vk_up) and (key<>vk_return) and (key<>vk_left) and (key<>vk_right)
  then begin
 pos_k:=cb_rayon.SelStart;
 if length(trim(cb_rayon.text))<3 then p_nom:=0;
 if length(trim(cb_rayon.text))>=3 then begin
    if p_nom=0 then begin
      with query7 do begin
        if active then close;
        sql.Clear;
        sql.Add('select distinct SettlementRegionsDescription from poshta_viddilennya where  SettlementAreaDescription=:0 and  SettlementRegionsDescription like :1 limit 4');
         params[0].AsString:=edit4.Text;
        params[1].AsString:=trim(cb_rayon.text)+'%';
        open;
       end;
       if query7.RecordCount>0 then begin
         cb_rayon.Height:=80;
         cb_rayon.Items.Clear;
        while not query7.Eof do begin
          cb_rayon.items.add(query7.fieldbyname('SettlementRegionsDescription').asstring);
          query7.Next;
        end;
        query7.Close;
        cb_rayon.Height:=80;
      end else begin
         p_nom:=1;
         cb_rayon.Items.Clear;
         cb_rayon.Height:=31;
     end;

     set_kursor(cb_rayon,pos_k);

   end;
  end;
 end;
end;

end;

procedure Tfmv_vidpravki.ChbKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
vniz(key);
end;

constructor Tfmv_vidpravki.Create(AOwner: TComponent;rejim,id_vidpr,kart:integer;MyCon:TMyConnection);
begin
  inherited Create(AOwner);
  kartki:=kart;
  vidpravka:=TClVidpravka.create(rejim,id_vidpr,MyCon);
  kontragent:=TClKontragenti.create(rejim,vidpravka.vidpr_r.id_kontr,MyCon);
end;

procedure Tfmv_vidpravki.DBLCloseUp(Sender: TObject);
begin
  inherited;
   vibir_pidpr(dbl.KeyValue);
   self.ActiveControl:=btnSave;
end;

destructor Tfmv_vidpravki.Destroy;
begin
   freeandnil(list_kartki);
   freeandnil(kontragent);
   freeandnil(vidpravka);
   inherited;
end;

procedure Tfmv_vidpravki.Edit14Exit(Sender: TObject);
var kod1:integer;
    text1,txaut1,txdop1:string;
    sprav_d:TR_sprav;
    zap:string;
begin
  inherited;
if (btnEsc.Focused=true)
  then exit;
 if (edit13.Focused=true)
  then exit;
  if not assigned(fmsprav) then begin
     zap:='select * from platforma where p_del=0';
     sprav_d.spr:='oblasti';
     sprav_d.pole:='nazva';
     sprav_d.tab_chek:='vidpravki';
     sprav_d.pole_chek:='';
     sprav_d.caption:='Області';
     sprav_d.id_spr:=92;
     fmsprav := Tfmsprav.Create(self,sprav_d,zap,1);
     alias(fmsprav,_alias) ;
   try
      fmsprav.ActiveControl:=fmsprav.DBGrid1;
      text1:=trim(edit14.text);
      iz_dov(fmsprav,fmsprav.DBGrid1,fmsprav.Query1,text1,'platforma','nazva','id','',kod1,txaut1,txdop1);
      if kod1<>0 then begin
        id_platforma:=kod1;
        edit14.Text:=txaut1;
      end else begin
       if fmosform.user.user_property.pravilo=1 then begin
           showmessage('Платформа не вибрана!!!');
           activecontrol:=edit14;
       end else
        id_platforma:=0;
        edit14.Text:='-';
       end;
     finally
       fmsprav.Free;
       fmsprav:=nil;
    end;
  end;

end;

procedure Tfmv_vidpravki.Edit4Exit(Sender: TObject);
var kod1:integer;
    text1,txaut1,txdop1,zap:string;
    sprav_d:TR_sprav;
begin
  inherited;
if (btnEsc.Focused=true)
  then exit;
 if (CB_naspunkt.Focused=true)
  then exit;

  if not assigned(fmsprav) then begin
     zap:='select * from oblasti where p_del=0';
     sprav_d.spr:='oblasti';
     sprav_d.pole:='nazva';
     sprav_d.tab_chek:='vidpravki';
     sprav_d.pole_chek:='';
     sprav_d.caption:='Області';
     sprav_d.id_spr:=92;
     fmsprav := Tfmsprav.Create(self,sprav_d,zap,1);
     alias(fmsprav,_alias) ;
   try
     fmsprav.ActiveControl:=fmsprav.DBGrid1;
      text1:=trim(edit4.text);
     iz_dov(fmsprav,fmsprav.DBGrid1,fmsprav.Query1,text1,'oblasti','nazva','id','',kod1,txaut1,txdop1);
     if kod1<>0 then begin
        edit4.Text:=txaut1;
      end;
     finally
//     _sprav:=0;
  //   _oblasti:=0;
     fmsprav.Free;
     fmsprav:=nil;
    end;
  end;


end;

procedure Tfmv_vidpravki.Edit6DblClick(Sender: TObject);
begin
  inherited;
selectnext(ActiveControl,true,true);
end;

procedure Tfmv_vidpravki.Edit6Exit(Sender: TObject);
var q:tMyquery;
begin
  inherited;
  if (fmosform.user.user_property.pravilo=1) and (chb.Checked=false) and (query5nazva.AsString='Нова пошта')  then begin
    q:=tMyquery.Create(nil);
    q.Connection:=_alias;
    try
      with q do begin
        sql.Add('select number,shortaddress from poshta_viddilennya where SettlementDescription=:0 and SettlementAreaDescription=:1 and SettlementRegionsDescription=:2 and number=:3 and SettlementTypeDescription=:4');
        params[0].AsString:=cb_naspunkt.Text;
        params[1].AsString:=edit4.Text;
        params[2].AsString:=cb_rayon.Text;
        params[3].AsString:=edit6.Text;
        params[4].AsString:=label23.caption;
        open;
      end;
     if cb_naspunkt.Focused=false then begin
      if q.RecordCount<>1 then begin
         if MessageDlg('Не має відділення! Шукати по адресі?', mtConfirmation, mbOkCancel,0)= mrOk then begin
             cb_adres.Enabled:=true;
             activecontrol:=cb_adres;
         end else
         activecontrol:=edit6;
      end else  begin
       cb_adres.Enabled:=true;
       cb_adres.Text:=q.fieldbyname('shortaddress').AsString+';'+q.fieldbyname('number').AsString;
       cb_adres.Enabled:=false;
     end;
    end;
    finally
      q.close;
      freeandnil(q);
    end;
  end;


end;

procedure Tfmv_vidpravki.FormCreate(Sender: TObject);
begin
  inherited;
  label23.Caption:='';
  alias(self,_alias);
  list_kartki:=Tlist<integer>.Create;
  Query9.open;
  Query5.open;
  query3.open;
  open_q(query12,'select * from user where p_del=0 and rol="man" ',fmosform.user.user_property.id_user);


end;

procedure Tfmv_vidpravki.FormDestroy(Sender: TObject);
begin
  inherited;
  vidpravka.Destroy;
end;

procedure Tfmv_vidpravki.FormShow(Sender: TObject);
var i:integer;
begin
  inherited;
if rec='new' then begin
  l_post.Caption:='';
  query9.Locate('id',m_z,[]);
  dbl2.KeyValue:=m_z;
  if fmosform.user.proverka_prav('r',28,2)=false then
  dbl2.Enabled:=false;
  dbl1.KeyValue:=1;
  dbl3.KeyValue:=fmosform.user.user_property.id_user;
  if fmosform.user.proverka_prav('w',43,2) then dbl3.Enabled:=true else dbl3.Enabled:=false;
  edit9.Text:='0';edit10.Text:='0';
  label19.Caption:='';  label20.Caption:='';  label21.Caption:='';
  dtp1.Date:=date();
  if length(cb1.text)=0 then begin
      cb1.Text:='380';
      cb1.SelLength:=0;
      cb1.SelStart:=4;
  end;
end;


end;

end.
