unit my_lib;
interface
uses
   Winapi.Windows, Winapi.Messages,  System.SysUtils, System.Classes,
   Vcl.Graphics,Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.ToolWin, Vcl.ComCtrls,Data.DB,
   Vcl.DBGrids,MemDS, DBAccess, MyAccess,MyDBGrid,System.Generics.Collections,Winapi.ActiveX,
  System.SyncObjs,system.Variants,System.Win.ComObj,Vcl.StdCtrls,System.Rtti,System.TypInfo,module_field_manager;

  type TRTypeVidpravki=record
     povernennya,stan_povern,zamina,spis,man,kuryer,sklad,os,util:integer;
     povern_dlya_zabir,ochik_pidtv_nal:boolean;
  end;

  TR_User=record
   id_user,id_pidrozdil_u,block,t_block,pr_avto,kerivnik,razborka,buhgalter:integer;
   poshuk_rozsh,id_misce_zberigannya,owner,id_pidpriemstvo,pravilo:integer;
   bl2,bl3:integer;
   data_t_block:TDateTime;
   user,rol,pidrodrozdil_v,name_misce_zberigannya:string;
   pidpriemstva,pidrozdili,misceznahodjennya:TList<integer>;
  end;

  TRSystem_znach=record
   system_data,data_kuryer, time_proved,data_vihid,data_start_bl,data_zakrittya_perioda:TDateTime;
   ver,_user,_alais_nazva:string;
   interval1, interval2, interval3:integer;
  end;

 TRConstStatti=record
   stattya_poshta,stattya_pomis,stattya_povern_poshta,stattya_povern_pomis,stattya_povern_kartka:integer;
   stattya_viruchka,vno_prihid,vno_rozhid:integer;
   st_vno_r,st_vno_pr,st_kom,pr_kom,vidpravki,kartki,reklama,id_obekta_minus:integer;
   data_poch_zal,last_data_zal,pr_z_mash:Tdate;
   time_block_nd,time_block_proved:TTime;
 end;

 TRuh_koshtiv=record
   id,id_plan_fakt,id_vid_ruhu,id_p_vo,id_pl_od,id_pr_pl,id_vidpov,id_kontr,id_pidr,id_banki,flag,id_rahunok,id_rahunok_r,id_obyedn,forma:integer;
   id_statti,id_operacii,id_vidpravki,id_banki_vn,id_plat_vn,id_statti_vn,id_splati:integer;
   summa,zalishok,summa_dolar,sum_dolar,sum_evro,borg,summa_doc,znijka:double;
   tijden,misyac,rahunok,rahunok_r,plan_fakt,vid_ruhu,p_vo,pr_pl,pl_od,vidpov,kontr,pidr,banki,stattya,pidpr:string;
   data:TDateTime;
 end;

 TR_sprav=record
    spr,pole,caption,tab_chek,pole_chek:string;
    id_spr:integer;
 end;

 TRZap=record
    id:integer;
    id_name_,tab,caption:string;
    rec:string;
    izm:integer;
    pole,znach_s:string;
    znach_i:integer;
 end;

 TRPidrozdili=record
    id:integer;
    id_name_,tab,caption:string;
    rec:string;
    izm:integer;
    pole,znach_s:string;
    znach_i:integer;
 end;

 TRTree=record
   baza_tree:string;
   id_vetki,id_v_riven,id_rod:integer;
   caption_v_gilki,base_name:string;
 end;

 TRKontragenti=record
     osoba,adres1,_adres2,tel1,tel2,kontragenti,svidotstvo:string;
     ipn,edrpou,knazva,plat_pdv,direktor:string;
     buhgalter_s,rahunok,pasport,vidano,diyalnis:string;
     bank_k,mfo_k:integer;
 end;

 TRVidpravki=record
     obl,priz,phone,poshta,nasp,rayon,prodav,nd,platf,fop,pidrozdil:string;
     id_pidrozdil,id:integer;
 end;

 TRKurs=record
   kurs_d,kurs_e:currency;
 end;

 type TRModuli=record
     id,is_active:integer;
     code,name,form_class,sql_text:string;
  end;

  type
  TRecordUtils = class
  public
    class procedure QueryToRecord<T>(var R: T; ADataSet: TDataSet); static;
  end;


  procedure alias(form:tform;al:TMYConnection;pr_zakr:integer=0);
  function proverka_prav(alias:TMYConnection;pole:string;id_user,id:integer;priznak:integer=0):boolean;
  function d_s(d:tdatetime):string;
  procedure open_q(q:TMYQuery;zn:string;id1:integer=0);
  procedure column_grid(grid: TMyDBGrid; name_form, tab: string;  alias: TMyConnection; id_user: Integer);
  procedure insert_form(alias:TMYconnection;n_f,n_g,n_c,n_t:string;id_user,rozmir,misce,font_size:integer);
  function FindGridColumn(AGrid: TMyDBGrid; const AFieldName: string): TColumn;
  procedure vid_grid(  grid: TMyDBGrid; name_form, tab: string;alias: TMyConnection;  id_user: Integer);
  procedure ed_zap(alias:TMYconnection;tab,pole: string;znach:string;id:integer;flag_uniq:integer =0;show_mes:integer=0);overload;//0 uniq; 0 show_mes -yes
  procedure ed_zap(alias:TMYconnection;tab,pole: string;znach:integer;id:integer;flag_uniq:integer =0;show_mes:integer=0);overload;
  procedure ed_zap(alias:TMYconnection;tab,pole: string;znach:double;id:integer;flag_uniq:integer =0;show_mes:integer=0);overload;
  procedure ed_zap_date(alias:TMYconnection;tab,pole:string;znach:TDateTime;id:integer);
  procedure ed_zap_dt_string(alias:TMyConnection;tab,pole:string;znach:TDateTime;id:integer;dt:integer =0);
  function v_zap_s(alias:TMYconnection;tab,pole,znach:string;flag_uniq:integer=0;show_mes:integer=0):integer;
  function v_zap_i(alias:TMyconnection;tab,pole:string;znach:integer;show_mes:integer=0;flag_check:integer=0):integer;
  function prov_b(alias:TMYConnection;tab,pole,znach:string;show_mes:integer=0):boolean;
  function prov_b_i(alias:TMYConnection;tab,pole:string;znach:integer;show_mes:integer=0):boolean;
  function list_p(l:tlist<integer>):string;  overload;
  function list_p(l:TArray<Integer>):string; overload;
  procedure to_excel_g(qu:Tmyquery;g:Tmydbgrid;ds:tmydatasource;beg,en:integer;c:string='';w_i:integer=1;pershiy:integer=1);
  function FieldToVariant(Field: TField): OLEVariant;
  function zam(v:string):string;
  function prov_ch(znach:string;show_mes:integer=0):boolean;
  function get_id(alias:TMyConnection;tabl:string):integer;
  procedure ed_zap_time(alias:TMYConnection;tab,pole:string;znach:TDateTime;id:integer);
  procedure obnova(query1:TMyquery;tab:string;id_dov:integer =0 );
  procedure set_dov_new(var dov:TRZap;tab,caption:string);
  function zam_ap(v:string):string;
  function InsertUniversal(TableName: string; Fields: TDictionary<string, Variant>;
  Connection: TMyConnection):integer;
   procedure read_dov(var dov:TRZap;tab,caption:string;Query:TMyQuery)  ;
  function del_zap(alias:TmyConnection;tab:string;id:integer):boolean;
  function prov_del(alias:TMyConnection;tab,pole,mess:string;znach:integer):boolean;
  procedure openq(q:TMyQuery;tab:string;id:integer);
  procedure q_open(query:tMYquery;pole:string;znach:integer=0);
  procedure refresh(query1:TMyquery;zapit:string);
  function get_day(date_z:Tdatetime):string;
  procedure q_op(query:tMyquery;pole:string;znach:integer=0);
 procedure set_kursor(cb:Tcombobox;pos_k:integer);
 procedure fml_name(const s:string; out fn,ln,mn:string);
 Procedure iz_dov(Formd:TForm;grid:tdbgrid;Querys:TMyQuery;txtin,tab,polet,polek,pole_dop:string;
var kod:integer;var txtaut,txtdop:string;pr:integer=0;limit:integer=0);
function prov_znach(alias:Tmyconnection;tab,pole,znach:string):boolean;
function posh_znach_i(alias:TMyConnection;tab,pole,pole_vivodu:string;znach:integer):integer;
function posh_znach_d(alias:TMyConnection;tab,pole,pole_vivodu:string;znach:integer):double;
function posh_znach_s(alias:TMyConnection;tab,pole,pole_vivodu:string;znach:integer):string;
function posh_znach(alias:Tmyconnection;tab,pole,znach,pole_vivodu:string;i:integer):integer;overload;
function posh_znach(alias:TMyConnection;tab,pole,znach,pole_vivodu:string;i:string):string;overload;
function posh_znach(alias:TMyConnection;tab,pole,znach,pole_vivodu:string;i:double):double;overload;
function perevirka_dod_dan(alias:TMyconnection;id_v:integer):boolean;
function CreateWorkerConnection(const ASource: TMyConnection): TMyConnection;
procedure build_grid(AQuery:TMyQuery;Adbgrid:TMyDbgrid;alias_con:TMyConnection; modules_id:integer);
implementation

class procedure TRecordUtils.QueryToRecord<T>(
  var R: T;
  ADataSet: TDataSet);
var
  Ctx: TRttiContext;
  RType: TRttiType;
  RF: TRttiField;
  F: TField;
begin
  R := Default(T);

  if (ADataSet = nil) or
     (not ADataSet.Active) or
     ADataSet.IsEmpty then
    Exit;

  Ctx := TRttiContext.Create;
  try
    RType := Ctx.GetType(TypeInfo(T));

    for RF in RType.GetFields do
    begin
      F := ADataSet.FindField(RF.Name);

      if (F = nil) or F.IsNull then
        Continue;

      case RF.FieldType.TypeKind of

        tkInteger:
          RF.SetValue(@R, F.AsInteger);

        tkInt64:
          RF.SetValue(@R, F.AsLargeInt);

        tkUString:
          RF.SetValue(@R, F.AsString);

        tkFloat:
          begin
            if RF.FieldType.Handle = TypeInfo(TDateTime) then
              RF.SetValue(@R, F.AsDateTime)
            else
              RF.SetValue(@R, F.AsFloat);
          end;

        tkEnumeration:
          if RF.FieldType.Handle = TypeInfo(Boolean) then
            RF.SetValue(@R, F.AsBoolean);

      end;
    end;
  finally
    Ctx.Free;
  end;
end;

 procedure build_grid(AQuery:TMyQuery;Adbgrid:TMyDbgrid;alias_con:TMyConnection; modules_id:integer);
 var
   FM:TModuleFieldManager;
 begin
   try
      FM := TModuleFieldManager.Create(alias_con,modules_id,'UK');
      FM.Load;
      FM.BuildQueryFields(Aquery);
      fm.BuildGridColumns(Adbgrid);
    finally
      FM.Free;
    end;

 end;

function CreateWorkerConnection(const ASource: TMyConnection): TMyConnection;
begin
  Result := TMyConnection.Create(nil);
  try
  Result.Assign(ASource);
    Result.Connected := False;
    Result.LoginPrompt := False;
    Result.Options.LocalFailover := False;
    Result.OnConnectionLost := nil;
    Result.ConnectionTimeout := 15;
    Result.Open;
  except
    Result.Free;
    raise;
  end;
end;


function perevirka_dod_dan(alias:TMyconnection;id_v:integer):boolean;
var q:tMyquery;
begin
try
 q:=tMyquery.Create(nil);
 q.Connection:=alias;
 result:=false;
 open_q(q,'select * from dodatkovi_dani where p_del=0 and id_vidpravki='+inttostr(id_v));
 if q.RecordCount>0 then result:=true;
finally
  q.close;
  freeandnil(q);
end;
end;



function prov_znach(alias:Tmyconnection;tab,pole,znach:string):boolean;
var q:TMyquery;
    zap:string;
begin
 q:=tMYquery.Create(nil);
 q.Connection:=alias;
zap:='select '+pole+' from '+tab+' where p_del=0 and '+pole+'="'+znach+'"';
 with q do begin
   sql.Add(zap);
   open;
 end;
 if q.RecordCount=0 then result:=false else
 result:=true;
 q.close;
 freeandnil(q);
end;

function posh_znach_i(alias:TMyConnection;tab,pole,pole_vivodu:string;znach:integer):integer;
var q:tMyquery;
begin
 q:=tMyquery.Create(nil);
 q.Connection:=alias;
 with q do begin
   sql.Add('select '+pole_vivodu+' from '+tab+' where p_del=0 and '+pole+'= '+inttostr(znach) );
   open;
 end;
 if q.RecordCount=0 then result:=0 else
 result:=q.fieldbyname(pole_vivodu).asinteger;
 q.close;
 freeandnil(q);
end;

function posh_znach_d(alias:TMyConnection;tab,pole,pole_vivodu:string;znach:integer):double;
var q:tMyquery;
begin
 q:=tMyquery.Create(nil);
 q.Connection:=alias;
 with q do begin
   sql.Add('select '+pole_vivodu+' from '+tab+' where p_del=0 and '+pole+'= '+inttostr(znach) );
   open;
 end;
 if q.RecordCount=0 then result:=0 else
 result:=q.fieldbyname(pole_vivodu).asfloat;
 q.close;
 freeandnil(q);
end;

function posh_znach_s(alias:TMyConnection;tab,pole,pole_vivodu:string;znach:integer):string;
var q:tMyquery;
begin
 q:=tMYquery.Create(nil);
 q.Connection:=alias;
 with q do begin
   sql.Add('select '+pole_vivodu+' from '+tab+' where p_del=0 and '+pole+'= '+inttostr(znach) );
   open;
 end;
 if q.RecordCount=0 then result:='' else
 result:=q.fieldbyname(pole_vivodu).asstring;
 q.close;
 freeandnil(q);
end;


function posh_znach(alias:Tmyconnection;tab,pole,znach,pole_vivodu:string;i:integer):integer;overload;
var q:tMyquery;
begin
 q:=tMyquery.Create(nil);
 q.Connection:=alias;
 with q do begin
   sql.Add('select '+pole_vivodu+' from '+tab+' where p_del=0 and '+pole+'="'+znach+'"' );
   open;
 end;
 if q.RecordCount=0 then result:=0 else
 result:=q.fieldbyname(pole_vivodu).asinteger;
 q.close;
 freeandnil(q);
end;

function posh_znach(alias:TMyConnection;tab,pole,znach,pole_vivodu:string;i:string):string;overload;
var q:tMyquery;
begin
 q:=tMyquery.Create(nil);
 q.Connection:=alias;
 with q do begin
   sql.Add('select '+pole_vivodu+' from '+tab+' where p_del=0 and '+pole+'="'+znach+'"' );
   open;
 end;
 if q.RecordCount=0 then result:='0 ' else
 result:=q.fieldbyname(pole_vivodu).asstring;
 q.close;
 freeandnil(q);
end;

function posh_znach(alias:TMyConnection;tab,pole,znach,pole_vivodu:string;i:double):double;overload;
var q:tMyquery;
begin
 q:=tMyquery.Create(nil);
 q.Connection:=alias;
 with q do begin
   sql.Add('select '+pole_vivodu+' from '+tab+' where p_del=0 and '+pole+'="'+znach+'"' );
   open;
 end;
 if q.RecordCount=0 then result:=0 else
 result:=q.fieldbyname(pole_vivodu).asfloat;
 q.close;
 freeandnil(q);
end;



procedure fml_name(const s:string; out fn,ln,mn:string);
var s1:string;
    i:integer;
begin
s1:=s;
fn:='';
mn:='';
ln:='';
i:=0;
if pos(' ',trim(s1))<>0 then begin
  ln:=copy(s1,1,pos(' ',s1)-1);
  delete(s1,1,pos(' ',s1));
  inc(i);
end else begin
 ln:=s1;
 inc(i);
 exit;
end;
if pos(' ',trim(s1))<>0 then begin
  fn:=copy(s1,1,pos(' ',s1)-1);
  delete(s1,1,pos(' ',s1));
end else  begin
  fn:=s1;
  delete(s1,1,length(s1));
end;
 if s1<>'' then
 mn:=copy(s1,1,35) else
 mn:='';
 end;


procedure set_kursor(cb:Tcombobox;pos_k:integer);
begin
   cb.SetFocus;
   cb.SelLength:=0;
   if pos_k<>Length(cb.Text) then
   cb.SelStart:=pos_k
   else cb.SelStart:=Length(cb.Text);
end;

procedure q_op(query:tMyquery;pole:string;znach:integer=0);
begin

   with Query do begin
      if active then close;
      open;
     if znach<>0 then
      locate(pole,znach,[]);
  end;
end;

function get_day(date_z:Tdatetime):string;
var
  days: array[1..7] of string;
begin
   days[1] := 'Нд';
   days[2] := 'Пн';
   days[3] := 'Вт';
   days[4] := 'Ср';
   days[5] := 'Чт';
   days[6] := 'Пт';
   days[7] := 'Сб';
   result:=days[dayofweek(date_z)];
end;
procedure q_open(query:tMYquery;pole:string;znach:integer=0);
begin

   with Query do begin
      if active then close;
      open;
     if znach<>0 then
      locate(pole,znach,[]);
  end;
end;

procedure openq(q:TMyQuery;tab:string;id:integer);
var
zap:string;
begin
if id=0 then zap:='select * from '+tab+' where p_del=0 limit 50';
if id<>0 then zap:='select * from '+tab+' where id='+inttostr(id)+' and p_del=0';
with q do begin
if  active then close;
 sql.Clear;
 sql.Add(zap);
 open;
end;
end;

function prov_del(alias:TMyConnection;tab,pole,mess:string;znach:integer):boolean;
var
 zap:string;
 QueryS:TMyQuery;
begin
  zap:='select * from '+tab+' where '+pole+'='+inttostr(znach)+ ' and  p_del=0  limit 1';
  QueryS:=TMyQuery.Create(nil);
  Querys.Connection:=alias;
  with Querys do begin
     close;
     sql.Add(zap);
     open;
     if RecordCount>0 then begin
       showmessage(mess);
       close;
       QueryS.free;
       result:=false;
     end
     else begin
       close;
       QueryS.free;
       result:=true;
     end;
  end;
end;

function del_zap(alias:TmyConnection;tab:string;id:integer):boolean;
var
zap : string;
QueryS:TMyQuery;
begin
result:=false;
if MessageDlg('Ви дійсно бажаєте видалити запис?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
begin
  zap:='update '+tab+' set p_del=1 where id=:0';
  try
  QueryS:=TMyQuery.Create(nil);
  Querys.Connection:=alias;
  with Querys do begin
     close;
     sql.Clear;
     sql.Add(zap);
     params[0].AsInteger:=id;
     execsql;
  end;
  result:=true;
  finally
    QueryS.free;
  end;

end;
end;

function InsertUniversal(TableName: string; Fields: TDictionary<string, Variant>;
  Connection: TMyConnection):integer;
var
  SQL: string;
  Keys, Params: string;
  Key: string;
  Q: TMyQuery;
begin
  Keys := '';
  Params := '';

  // формируем список полей и параметров
  for Key in Fields.Keys do
  begin
    Keys := Keys + Key + ',';
    Params := Params + ':' + Key + ',';
  end;

  // убрать лишнюю запятую
  Delete(Keys, Length(Keys), 1);
  Delete(Params, Length(Params), 1);

  SQL := Format('INSERT INTO %s (%s) VALUES (%s)', [TableName, Keys, Params]);

  Q := TMyQuery.Create(nil);
  try
    Q.Connection := Connection;
    Q.SQL.Text := SQL;
    // подставляем значения
    for Key in Fields.Keys do
      Q.ParamByName(Key).Value := Fields.Items[Key];
     Q.Execute;
     Result :=q.InsertId;
  finally
    Q.Free;
  end;
end;

function zam_ap(v:string):string;
var
Flags: TReplaceFlags;
begin
Flags:= [ rfReplaceAll, rfIgnoreCase ];

v:= StringReplace( v, #39,'`', Flags);
result:=v;
end;

procedure set_dov_new(var dov:TRZap;tab,caption:string)  ;
begin
    dov.id:=0;
    dov.tab:=tab;
    dov.rec:='new';
    dov.izm:=0;
    dov.znach_s:='';
    dov.pole:='nazva';
    dov.caption:=caption;
end;

procedure read_dov(var dov:TRZap;tab,caption:string;Query:TMyQuery)  ;
begin
    dov.id:=query.fieldbyname('id').AsInteger;
    dov.tab:=tab;
    dov.rec:='edit';
    dov.izm:=0;
    dov.znach_s:=query.fieldbyname('nazva').AsString;
    dov.pole:='nazva';
    dov.caption:=caption;
end;
procedure obnova(query1:TMyquery;tab:string;id_dov:integer =0 );
var
 zap:string;
 begin
 if id_dov=0 then
    zap:='select * from '+tab+' where p_del=0'
 else zap:='select * from '+tab+' where  p_del=0 and id='+inttostr(id_dov);
  with query1 do begin
     close;
     sql.clear;
     sql.Add(zap);
     open;
  end;
end;

procedure refresh(query1:TMyquery;zapit:string);
var
 zap:string;
 begin
  with query1 do begin
     close;
     sql.clear;
     sql.Add(zapit);
     open;
  end;
end;

  
procedure ed_zap_time(alias:TMYConnection;tab,pole:string;znach:TDateTime;id:integer);
var
zap : string;
QueryS:TMyQuery;
begin
  zap:='update '+tab+' set '+ pole+'=:0 where id='+ inttostr(id);
  QueryS:=TMyQuery.Create(nil);
  Querys.Connection:=alias;
  with Querys do begin
     close;
     sql.Clear;
     sql.Add(zap);
     params[0].Astime:=znach;
     execsql;
  end;
QueryS.free;
end;

  
procedure ed_zap_dt_string(alias:TMyConnection;tab,pole:string;znach:TDateTime;id:integer;dt:integer =0);
var
zap,zap1 : string;
QueryS:TMYQuery;
begin
  zap:='update '+tab+' set '+ pole+'='+timetostr(znach)+' where id='+ inttostr(id);
  zap1:='update '+tab+' set '+ pole+'='+'"'+ datetostr(znach)+'"'+' where id='+ inttostr(id);
  QueryS:=TMyQuery.Create(nil);
  Querys.Connection:=alias;
  with Querys do begin
     close;
     sql.Clear;
     if dt=0 then
       sql.Add(zap1)
      else
       sql.Add(zap);
     execsql;
  end;
QueryS.free;
end;

  
procedure ed_zap_date(alias:TMYconnection;tab,pole:string;znach:TDateTime;id:integer);
var
zap : string;
QueryS:TMYQuery;
begin
  zap:='update '+tab+' set '+ pole+'=:0 where id='+ inttostr(id);
  QueryS:=TMyQuery.Create(nil);
  Querys.Connection:=alias;
  with Querys do begin
     close;
     sql.Clear;
     sql.Add(zap);
     params[0].AsDate:=znach;
     execsql;
  end;
QueryS.free;
end;


 function get_id(alias:Tmyconnection;tabl:string):integer;
var
Querys:TmyQuery;
zap :string;
id:integer;
begin
zap:='select max(id) as max_id from '+tabl;
QueryS:=TmyQuery.Create(nil);
Querys.Connection:=alias;
with Querys do begin
  sql.Clear;
  sql.Add(zap);
  open;
  id:=fieldbyname('max_id').asinteger;
end;
querys.free;
result:=id;
end;

function v_zap_s(alias:TMyconnection;tab,pole,znach:string;flag_uniq:integer=0;show_mes:integer=0):integer;
var
zap,zap3 : string;
QueryS:TmyQuery;
t:boolean;
begin
try
  zap:='insert into '+tab+' ('+ pole+') values(:0)';
  QueryS:=TmyQuery.Create(nil);
  Querys.Connection:=alias;
if flag_uniq=0 then begin
  t:=prov_b(alias,tab,pole,znach);
  if t=true then exit;
end;
 with Querys do begin
     sql.Clear;
     sql.Add(zap);
     params[0].AsString:=trim(znach);
     execsql;
 end;
  result:=querys.InsertId;

except
QueryS.free;
end;
QueryS.free;
end;

function v_zap_i(alias:TMyconnection;tab,pole:string;znach:integer;show_mes:integer=0;flag_check:integer=0):integer;
var
zap,zap3 : string;
QueryS:TmyQuery;
t:boolean;
begin
try
  zap:='insert into '+tab+' ('+ pole+') values(:0)';
  QueryS:=TmyQuery.Create(nil);
  Querys.Connection:=alias;
if flag_check=0 then begin
  t:=prov_b(alias,tab,pole,inttostr(znach));
  if t=true then exit;
end;
 with Querys do begin
     sql.Add('lock tables '+tab+'write');
     execsql;
     sql.Clear;
     sql.Add(zap);
     params[0].Asinteger:=znach;
     execsql;
     result:=get_id(alias,tab);
     sql.Clear;
     sql.Add('unlock tables ');
     execsql;
 end;
except
QueryS.free;
end;
QueryS.free;
end;

function prov_ch(znach:string;show_mes:integer=0):boolean;
const
 az: array[1..17] of string=
 ('+','-','0','1','2','3','4','5','6','7',
 '8','9','.',',','',')','(');
 var i,k,a,z,t:integer;
begin
 i:=length(trim(znach));

 t:=0;
 for k:=1 to i do begin
    a:=1;
    while a<18 do begin
         if az[a]=znach[k] then begin
           t:=t+1;
           break;
          end;
      a:=a+1;
    end;
   result:=true;
  end;
  if (t=i) and (i<>0) then result:=true else
   begin
    if show_mes=0 then
     Showmessage('Щось є крім чисел!!!');
    result:=false;
   end;
end;
 function zam(v:string):string;
var
Flags: TReplaceFlags;
begin
Flags:= [ rfReplaceAll, rfIgnoreCase ];

v:= StringReplace( v, '.',',', Flags);
result:=v;
end;
 function FieldToVariant(Field: TField): OLEVariant;
begin
  Result := '';
  case Field.DataType of
    ftString, ftFixedChar, ftWideString, ftMemo, ftFmtMemo:
    Result := Field.AsString;
    ftSmallint, ftInteger, ftWord, ftLargeint, ftAutoInc:
    Result := Field.AsInteger;
    ftFloat, ftCurrency, ftBCD:
    Result := Field.AsFloat;
    ftBoolean:
    Result := Field.AsBoolean;
    ftDate,ftDateTime:
     Result :=datetostr( Field.AsDateTime);
    ftTime:
      result:=timetostr(Field.AsDateTime);
  end;
end;

procedure to_excel_g(qu:Tmyquery;g:Tmydbgrid;ds:tmydatasource;beg,en:integer;c:string='';w_i:integer=1;pershiy:integer=1);
 var
  ExcelApp: variant;
  Workbook :variant;
  Arr: Variant;
  BeginCol, BeginRow, i, j,k : integer;
  row,RowCount, ColCount : integer;
  Range, Cell1, Cell2  : Variant;
  s:string;
  arr1:array of string;
begin
colcount:=g.Columns.Count;
     qu.last;
   rowcount:=qu.RecordCount;
if c='' then
  rowcount:=qu.RecordCount+1   ;

   if pershiy=1 then
   Arr := VarArrayCreate([1, RowCount+1, 1, ColCount-1], varVariant);
   if pershiy=0 then
   Arr := VarArrayCreate([1, RowCount+1, 1, ColCount], varVariant);
   if pershiy=1 then
   setlength( Arr1,colcount-1);
   if pershiy=0 then
   setlength( Arr1,colcount);

      qu.First;
      row:=1;
      qu.Disablecontrols;
      qu.First;
if c='' then begin
  k:=0;
  if pershiy=1 then begin
   for j:=1  to colcount-1 do begin
     Arr[Row, j]:=g.Columns[j].Title.caption;
     arr1[k]:=g.Columns[j].FieldName;
     k:=k+1;
   end;
  end;
  if pershiy=0 then begin
   for j:=1  to colcount do begin
     Arr[Row, j]:=g.Columns[j-1].Title.caption;
     arr1[k]:=g.Columns[j-1].FieldName;
     k:=k+1;
   end;
  end;

     row:=2;
end ;
    ds.DataSet:=nil;
   if pershiy=1 then begin
     while not qu.Eof do begin
        j:=1;
        for i:=1 to colcount-1 do begin
         s:=arr1[j-1];
         Arr[Row, j] :=FieldToVariant(qu.FieldByName(s));
         inc(j);
        end;
        inc(row);
        qu.Next;
     end;
   end;
   if pershiy=0 then begin
     while not qu.Eof do begin
        j:=1;
        for i:=1 to colcount do begin
         s:=arr1[j-1];
         Arr[Row, j] :=FieldToVariant(qu.FieldByName(s));
         inc(j);
        end;
        inc(row);
        qu.Next;
     end;
   end;

    ds.DataSet:=qu;
  qu.EnableControls;
 ExcelApp := CreateOleObject('Excel.Application');
 ExcelApp.Application.EnableEvents := false;
 if c='' then
   Workbook := ExcelApp.WorkBooks.add
 else
   Workbook := ExcelApp.WorkBooks.Add(c);
   BeginCol := beg;
   BeginRow := en;

  Cell1 := WorkBook.WorkSheets[w_i].Cells[BeginRow, BeginCol];
 if pershiy=1 then
  Cell2 := WorkBook.WorkSheets[w_i].Cells[BeginRow  + RowCount - 1, BeginCol +
  ColCount - 2];
 if pershiy=0 then
  Cell2 := WorkBook.WorkSheets[w_i].Cells[BeginRow  + RowCount - 1, BeginCol +
  ColCount - 1];

  Range := WorkBook.WorkSheets[w_i].Range[Cell1, Cell2];
  Range.Value := Arr;
  arr:=null;
  range.select;
  Excelapp.Selection.WrapText:=false;
  workbook.worksheets[1].Range[Cell1, Cell2].columns.autofit;
  workbook.worksheets[1].Range[Cell1, Cell2].rows.autofit;
  Excelapp.Selection.HorizontalAlignment:=3;
  Excelapp.Selection.VerticalAlignment:=1;
  Excelapp.Selection.Borders.LineStyle:=1;
  ExcelApp.Visible := true;
  ExcelApp:=null;
    setlength( Arr1,0);
    finalize(arr1);
end;

 function list_p(l:tlist<integer>):string;
 var s:string;
     i: integer;
 begin
    s:='(';
   for i:=0 to l.Count-1 do
    if i<>l.Count-1  then
     s:=s+inttostr(l[i])+','
     else
     s:=s+inttostr(l[i]);
     s:=s+')';
     result:=s;
 end;

 function list_p(l:TArray<Integer>):string;
 var s:string;
     i: integer;
 begin
  s:='(';
 for  I in l do
   s:=s+inttostr(l[i])+',' ;
   delete(s,length(s),1);
   s:=s+')';
   result:=s;
 end;

 function proverka_prav(alias:TMYConnection;pole:string;id_user,id:integer;priznak:integer=0):boolean;
 var
 zap,pom:string;
 q1:TMYQuery;
 begin
   q1:=TMYQuery.Create(nil);
   q1.Connection:=alias;
   zap:='select * from prava where p_del=0 and nomerspravochnika='+inttostr(id)+' and id_user='+inttostr(id_user);
   with q1 do begin
     if active then close;
     sql.Clear;
     sql.Add(zap);
     open;
   end;
 if priznak=2 then begin
     if q1.fieldbyname(pole).asinteger=0 then
      result:=false
     else
      result:=true;
 end else   begin
 if priznak=0 then begin
  if pole='r' then   pom:=' читання! ' ;
  if pole='w' then   pom:=' запис,редагування та видалення! ' ;

  if q1.fieldbyname(pole).asinteger=0 then
     showmessage('У вас не має прав на '+pom);
end;
   if q1.fieldbyname(pole).asinteger=0 then
      result:=false
   else

      result:=true;
 end;
   freeandnil(q1);

 end;

 procedure alias(form:tform;al:TMYConnection;pr_zakr:integer=0);
 var i:integer;
 begin
for i := 0 to form.ComponentCount-1 do
    if form.Components[i] is TMYquery then begin
      if pr_zakr=0 then
      ( form.Components[i] as TMYquery).close;
      ( form.Components[i] as TMYquery).connection := al;
    end;
 end;

function d_s(d:tdatetime):string;
var d1,d2:string;
begin
  d2:=datetostr(d);
  d1:=copy(d2,7,4)+'-'+copy(d2,4,2)+'-'+copy(d2,1,2);
  result:=d1;
end;

procedure open_q(q:TMYQuery;zn:string;id1:integer=0);
begin
with q do begin
if  active then close;
 sql.Clear;
 sql.Add(zn);
open;
end;
 if id1<>0 then begin
   q.Locate('id',id1,[])
 end;
end;

procedure insert_form(alias:TMYconnection;n_f,n_g,n_c,n_t:string;id_user,rozmir,misce,font_size:integer);
var q:TMYquery;
begin
 q:=TMYquery.Create(nil);
 q.Connection:=alias;
 with q do begin
   sql.Add('insert into formi (nazva_formi,nazva_grid,nazva_column,title, id_user,rozmir,misce,font_size) values(:0,:1,:2,:3,:4,:5,:6,:7)');
   params[0].Asstring:=n_f;
   params[1].Asstring:=n_g;
   params[2].Asstring:=n_c;
   params[3].Asstring:=n_t;
   params[4].Asinteger:=id_user;
   params[5].Asinteger:=rozmir;
   params[6].Asinteger:=misce;
   params[7].Asinteger:=font_size;
   execsql;
 end;
 freeandnil(q);
end;

function FindGridColumn(AGrid: TMyDBGrid;
  const AFieldName: string): TColumn;
var
  I: Integer;
begin
  Result := nil;

  for I := 0 to AGrid.Columns.Count - 1 do
    if SameText(AGrid.Columns[I].FieldName, AFieldName) then
    begin
      Result := AGrid.Columns[I];
      Exit;
    end;
end;


{procedure column_grid(grid:tmydbgrid;name_form,tab:string;alias:TMYConnection;id_user:integer);
var o_i,id,i,rozmir,misce:integer;
     q:TMYquery;
     n_c:string;
  //   mas:array of string;
begin
   q:=TMYquery.Create(nil);
   q.Connection:=alias;
   with q do begin
      sql.Add('select * from '+tab+' where id_user=:0 and nazva_formi=:1 and p_del=0 and nazva_grid=:2 order by misce');
      params[0].AsInteger:=id_user;
      params[1].Asstring:=name_form;
      params[2].AsString:=grid.Name;
      open;
   end;
    i:=0;
   while not q.Eof do begin
      if trim(q.fieldbyname('title').asstring)<>'' then begin
        grid.Columns.Items [i].FieldName:=q.fieldbyname('nazva_column').asstring;
        grid.Columns.Items [i].Title.Caption:=q.fieldbyname('title').asstring;
        grid.Columns.Items [i].Width:=q.fieldbyname('rozmir').asinteger;
      end;
      if q.FieldByName('font_size').AsInteger<>0 then grid.Font.Size:=q.FieldByName('font_size').AsInteger;
        q.Next;
        inc(i);
    end;
  q.close;
  freeandnil(q);
end;}

procedure column_grid(grid: TMyDBGrid; name_form, tab: string;
  alias: TMyConnection; id_user: Integer);
var
  q: TMyQuery;
  C: TColumn;
begin
  q := TMyQuery.Create(nil);
  try
    q.Connection := alias;

    q.SQL.Text :=
      'select * from ' + tab +
      ' where id_user=:0 ' +
      'and nazva_formi=:1 ' +
      'and p_del=0 ' +
      'and nazva_grid=:2 ' +
      'order by misce';

    q.Params[0].AsInteger := id_user;
    q.Params[1].AsString := name_form;
    q.Params[2].AsString := grid.Name;
    q.Open;

    while not q.Eof do
    begin
      C := FindGridColumn(
        grid,
        q.FieldByName('nazva_column').AsString
      );

      // Такая колонка сейчас реально существует в grid
      if C <> nil then
      begin
{        if Trim(q.FieldByName('title').AsString) <> '' then
          C.Title.Caption := q.FieldByName('title').AsString;   }

        C.Width := q.FieldByName('rozmir').AsInteger;

        // сохранённая позиция
        if q.FieldByName('misce').AsInteger < grid.Columns.Count then
          C.Index := q.FieldByName('misce').AsInteger;
      end;

      if q.FieldByName('font_size').AsInteger <> 0 then
        grid.Font.Size := q.FieldByName('font_size').AsInteger;

      q.Next;
    end;
    if q.IsEmpty then
   begin
if q.IsEmpty then
begin
  for var i := 0 to grid.Columns.Count - 1 do
  begin
    if not Assigned(grid.Columns[i].Field) then
      Continue;

    case grid.Columns[i].Field.DataType of

      ftString, ftWideString:
        grid.Columns[i].Width :=150;

      ftInteger, ftSmallint, ftWord,
      ftByte, ftShortint, ftLongWord, ftLargeint:
        grid.Columns[i].Width := 40;

      ftDate:
        grid.Columns[i].Width := 80;

      ftDateTime:
        grid.Columns[i].Width := 120;
    end;
  end;

  Exit;
end;

  Exit;
end;

  finally
    q.Free;
  end;
end;

{procedure vid_grid(grid:tmydbgrid;name_form,tab:string;alias:TMYConnection;id_user:integer);
var id,i,i1,rozmir,misce:integer;
    q:TMYquery;
     title,n_c:string;
    font_size:integer;
begin
   q:=TMYquery.Create(nil);
   q.connection:=alias;


   with q do begin
      sql.Add('select * from '+tab+' where id_user=:0 and nazva_formi=:1 and nazva_grid=:2 and p_del=0');
      params[0].AsInteger:=id_user;
      params[1].Asstring:=name_form;
      params[2].AsString:=grid.Name;
      open;
   end;
 i1:=grid.Columns.Count;
 for i:=0 to i1-1 do begin
    n_c:=grid.Columns.Items[i].FieldName;
    rozmir:=grid.Columns.Items[i].Width;
    misce:=grid.Columns[i].Index;
    title:=grid.Columns[i].Title.Caption;
    font_size:=grid.Font.Size;
    if q.Locate('nazva_column',n_c,[]) then begin
        if (q.FieldByName('misce').asinteger<>misce) then
          ed_zap(alias,tab,'misce',misce,q.fieldbyname('id').asinteger,1,1);
         if q.FieldByName('rozmir').asinteger<>rozmir then
          ed_zap(alias,tab,'rozmir',rozmir,q.fieldbyname('id').asinteger,1,1);
         if q.FieldByName('title').asstring<>title then
          ed_zap(alias,tab,'title',title,q.fieldbyname('id').asinteger,1,1);
          if q.FieldByName('font_size').asinteger<>font_size then
          ed_zap(alias,tab,'font_size',font_size,q.fieldbyname('id').asinteger,1);
    end else begin
           insert_form(alias,name_form,grid.Name,n_c,title,id_user,rozmir,i,font_size);
    end;
 end;
 q.close;
 freeandnil(q);
end;}

procedure vid_grid(
  grid: TMyDBGrid;
  name_form, tab: string;
  alias: TMyConnection;
  id_user: Integer);
var
  i: Integer;
  q: TMyQuery;
  n_c, title: string;
  rozmir, misce, font_size: Integer;
begin
  q := TMyQuery.Create(nil);
  try
    q.Connection := alias;

    q.SQL.Text :=
      'select * from ' + tab +
      ' where id_user=:0 ' +
      'and nazva_formi=:1 ' +
      'and nazva_grid=:2 ' +
      'and p_del=0';

    q.Params[0].AsInteger := id_user;
    q.Params[1].AsString := name_form;
    q.Params[2].AsString := grid.Name;
    q.Open;

    font_size := grid.Font.Size;

    for i := 0 to grid.Columns.Count - 1 do
    begin
      n_c := grid.Columns[i].FieldName;

      if n_c = '' then
        Continue;

      rozmir := grid.Columns[i].Width;
      misce := grid.Columns[i].Index;
      title :='';
      //grid.Columns[i].Title.Caption;

      if q.Locate('nazva_column', n_c, []) then
      begin
        if q.FieldByName('misce').AsInteger <> misce then
          ed_zap(
            alias,
            tab,
            'misce',
            misce,
            q.FieldByName('id').AsInteger,
            1,
            1
          );

        if q.FieldByName('rozmir').AsInteger <> rozmir then
          ed_zap(
            alias,
            tab,
            'rozmir',
            rozmir,
            q.FieldByName('id').AsInteger,
            1,
            1
          );

{        if q.FieldByName('title').AsString <> title then
          ed_zap(
            alias,
            tab,
            'title',
            title,
            q.FieldByName('id').AsInteger,
            1,
            1
          );       }

        if q.FieldByName('font_size').AsInteger <> font_size then
          ed_zap(
            alias,
            tab,
            'font_size',
            font_size,
            q.FieldByName('id').AsInteger,
            1
          );
      end
      else
      begin
        insert_form(
          alias,
          name_form,
          grid.Name,
          n_c,
          title,
          id_user,
          rozmir,
          misce,
          font_size
        );
      end;
    end;

  finally
    q.Free;
  end;
end;


procedure ed_zap(alias:TMYconnection;tab,pole: string;znach:string;id:integer;flag_uniq:integer =0;show_mes:integer=0);overload;
var
zap : string;
QueryS:TMYQuery;
t:boolean;
begin
  zap:='update '+tab+' set '+ pole+ ' =:0   where id='+ inttostr(id);
  QueryS:=TMYQuery.Create(nil);
  Querys.Connection:=alias;
if flag_uniq=0 then begin
 t:=prov_b(alias,tab,pole,znach,show_mes);
 if t=true then exit;
end;
  with Querys do begin
     close;
     sql.Clear;
     sql.Add(zap);
     params[0].AsString:=trim(znach);
     execsql;
  end;
freeandnil(QueryS);

end;

procedure ed_zap(alias:TMYconnection;tab,pole: string;znach:integer;id:integer;flag_uniq:integer =0;show_mes:integer=0);overload;
var
zap : string;
QueryS:TMYQuery;
begin
try
  zap:='update '+tab+' set '+ pole+'='+inttostr(znach)+' where id='+ inttostr(id);
  QueryS:=TMYQuery.Create(nil);
  Querys.Connection:=alias;
if flag_uniq=0 then begin
 if prov_b_i(alias,tab,pole,znach,show_mes)=true then exit;
end;
  with Querys do begin
     close;
     sql.Clear;
     sql.Add(zap);
     execsql;
  end;
finally
freeandnil(QueryS);
end;

end;

procedure ed_zap(alias:TMYconnection;tab,pole: string;znach:double;id:integer;flag_uniq:integer =0;show_mes:integer=0);overload;
var
zap : string;
QueryS:TMYQuery;
begin
try
  zap:='update '+tab+' set '+ pole+'=:0'+' where id='+ inttostr(id);
  QueryS:=TMYQuery.Create(nil);
  Querys.Connection:=alias;
  with Querys do begin
     close;
     sql.Clear;
     sql.Add(zap);
     params[0].Asfloat:=znach;
     execsql;
  end;
 finally
  freeandnil(QueryS);
end;
end;

function prov_b(alias:TMYConnection;tab,pole,znach:string;show_mes:integer=0):boolean;
var
 zap3:string;
 QueryS:TMYQuery;
begin
if znach='' then begin
   result:=false;
   exit;
end;
  zap3:='select * from '+tab+' where '+pole+'=:0 and  p_del=0';
  QueryS:=TMYQuery.Create(nil);
  Querys.Connection:=alias;
  with Querys do begin
     close;
     sql.Add(zap3);
     params[0].AsString:=trim(znach);
     open;
  if show_mes=0 then begin
     if RecordCount>0 then begin
     if MessageDlg('Такий запис вже є в базі!!!',mtConfirmation, mbOkCancel,0)= mrCancel then
      begin
        close;
        QueryS.free;
         result:=false;
         exit;
      end;
        close;
        QueryS.free;
        result:=true;
     end
     else begin
       close;
       QueryS.free;
       result:=false;
     end;
   end;
  end;
end;

function prov_b_i(alias:TMYConnection;tab,pole:string;znach:integer;show_mes:integer=0):boolean;

var
 zap3:string;
 QueryS:TMYQuery;
begin
try
 result:=false;
if prov_ch(inttostr(znach)) then begin
   result:=false;
   exit;
end;
  zap3:='select * from '+tab+' where '+pole+'=:0 and  p_del=0';
  QueryS:=TMYQuery.Create(nil);
  Querys.Connection:=alias;
  with Querys do begin
     close;
     sql.Add(zap3);
     params[0].Asinteger:=znach;
     open;
     if RecordCount>0 then
     begin
       if show_mes=0 then begin
         if MessageDlg('Такий запис вже є в базі!!!',mtConfirmation, mbOkCancel,0)= mrCancel then
          begin
            close;
            QueryS.free;
            result:=false;
            exit;
          end else begin
            close;
            result:=false;
          end;
     end  else begin
       close;
       result:=false;
     end;

   end else begin
     close;
     result:=true;
   end;
  end ;
finally
  if querys<>nil then freeandnil(querys);
end;
end;

Procedure iz_dov(Formd:TForm;grid:tdbgrid;Querys:TMyQuery;txtin,tab,polet,polek,pole_dop:string;
var kod:integer;var txtaut,txtdop:string;pr:integer=0;limit:integer=0);
var
zap:string;
kol:Integer;
Queryp:TMyQuery;
begin
Queryp:=TMyQuery.Create(nil);
zap:='select count(*) as cou from '+tab+' where trim('+polet+') like :a0 and p_del=0';
with Queryp do
     begin
          Connection:=Querys.Connection;
          Close;
          SQL.Clear;
          SQL.Add(zap);
          Prepare;
          if pr=0 then
          params[0].AsString:=trim(txtin)+'%'
          else
          params[0].AsString:=trim(txtin);
          Open;
          kol:=fieldbyname('cou').AsInteger;
          Free;
     end;
with Querys do
     begin
          Close;
          SQL.Clear;
          SQL.Add('select * ');
          SQL.Add('from '+tab+' where trim('+polet+') like :0 and  p_del=0 order by '+polet);
          prepare;
          if pr=0 then
          params[0].AsString:=trim(txtin)+'%'
          else
          params[0].AsString:=trim(txtin);
          Open;
          If kol=0 then
               if (tab<>'priznach_plat') and (tab<>'platnik_oderjuvach') and (tab<>'osoba')  then begin
                  if MessageDlg('В довіднику такий елемент не зареєстровано! Показати весь довідник',mtConfirmation, mbOkCancel,0)= mrCancel then Exit;
                  Close;
                  SQL.Clear;
                  if limit=0 then
                  SQL.Add('select * from '+tab+' where p_del=0 limit 100')
                  else
                  SQL.Add('select * from '+tab+' where p_del=0 ');
                  prepare;
                  Open;
                  formd.ActiveControl:=grid;
                  formd.Refresh;
                  grid.Refresh;
                  Formd.Showmodal;
                end else begin
                  kod:=0;
                  exit;
                end;
          If kol > 1 then
             begin
                  formd.ActiveControl:=grid;
                  formd.Refresh;
                  grid.refresh;
                  Formd.Showmodal;
             end;
          txtaut:=FieldByName(polet).AsString;
          kod:=FieldByName(polek).AsInteger;
          if length(pole_dop)<>0 then
          txtdop:=FieldByName(pole_dop).AsString;
          querys.close;
          formd.Refresh;
          grid.Refresh;
     end;
     //Formd.Release;
end;


 end.

