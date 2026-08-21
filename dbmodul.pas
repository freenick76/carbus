unit dbmodul;

interface

uses
  System.SysUtils, System.Classes, Winapi.Windows, Winapi.Messages, Vcl.Dialogs, System.Variants,  MemDS, DBAccess, MyAccess, Data.DB,System.Generics.Collections,my_lib,zmini;

type
  Tfmdbmodul = class(TDataModule)
    MyCon: TMyConnection;
    QUser: TMyQuery;
    dsuser: TMyDataSource;
    Myfoto: TMyConnection;
  private
    { Private declarations }
  public
    { Public declarations }
  function CreateWorkerConnection(const ASource: TMyConnection): TMyConnection;
  procedure set_const(id_alias:integer);
  procedure set_zmini;
  procedure rozblokuvannya(var user_property:TR_User);
  procedure read_kurs(data:TdateTime;var kurs:TRKurs);
  procedure perevirka_na_block(var block_:integer;user:TR_user;var l2:tlist<Integer>);

  end;

var
  fmdbmodul: Tfmdbmodul;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

function Tfmdbmodul.CreateWorkerConnection(const ASource: TMyConnection): TMyConnection;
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

procedure Tfmdbmodul.set_const(id_alias:integer);
var query2:Tmyquery;
   conn:Tmyconnection;
begin
   try
   query2:=Tmyquery.Create(nil);
   conn:=CreateWorkerConnection(Mycon);
   query2.Connection:=MyCon;
    with query2 do begin
      if active then close;
      sql.Clear;
      sql.Add('select * from alias where id=:0');
      params[0].AsInteger:=id_alias;
      open;
    end;
    constalias.stattya_poshta:=query2.fieldbyname('poshta').AsInteger;
    constalias.stattya_pomis:=query2.fieldbyname('pomis').AsInteger;
    constalias.stattya_povern_poshta:=query2.fieldbyname('povern_poshta').AsInteger;
    constalias.stattya_povern_pomis:=query2.fieldbyname('povern_pomis').AsInteger;
    constalias.stattya_povern_kartka:=query2.fieldbyname('povern_na_kartku').AsInteger ;
    constalias.stattya_viruchka:=query2.fieldbyname('viruchka').AsInteger;
    constalias.vno_prihid:=query2.fieldbyname('vno_prihid').AsInteger;
    constalias.vno_rozhid:=query2.fieldbyname('vno_rozhid').AsInteger;
    constalias.st_vno_r:=query2.fieldbyname('st_vno_r').AsInteger;
    constalias.st_vno_pr:=query2.fieldbyname('st_vno_pr').AsInteger;
    constalias.data_poch_zal:=query2.fieldbyname('data_poch_zal').Asdatetime;
    constalias.last_data_zal:=query2.fieldbyname('last_data_zal').Asdatetime  ;
    constalias.st_kom:=query2.fieldbyname('stattya_kom').AsInteger;
    constalias.pr_kom:=Query2.fieldbyname('prizn_kom').AsInteger;
    constalias.vidpravki:=Query2.fieldbyname('vidpravki').AsInteger;
    constalias.kartki:=Query2.fieldbyname('kartki').AsInteger;
    constalias.reklama:=Query2.fieldbyname('reklama').AsInteger;
    constalias.id_obekta_minus:=Query2.fieldbyname('id_obekta_minus').AsInteger;
    constalias.pr_z_mash:=Query2.fieldbyname('pr_z_mash').AsDateTime;
    constalias.time_block_nd:=query2.fieldbyname('time_block_nd').Asdatetime  ;
    constalias.time_block_proved:=query2.fieldbyname('time_block_proved').Asdatetime  ;
    query2.close;
   finally
     freeandnil(query2);
     freeandnil(conn);
   end;

   end;

 procedure Tfmdbmodul.set_zmini;
var query2:Tmyquery;
   conn:Tmyconnection;
begin
   try
   query2:=Tmyquery.Create(nil);
   conn:=CreateWorkerConnection(Mycon);
   query2.Connection:=Conn;

    with query2 do begin
      if active then close;
      sql.Clear;
      sql.Add('select * from zmini');
      open;
      RSystem_znach.data_start_bl:=fieldbyname('data_start_bl').asdatetime;
      RSystem_znach.interval1:=fieldbyname('interval1').asinteger;
      RSystem_znach.interval2:=fieldbyname('interval2').asinteger;
      RSystem_znach.interval3:=fieldbyname('interval3').asinteger;
      RSystem_znach.data_zakrittya_perioda:=fieldbyname('data_zakrittya_perioda').asdatetime;
      close;
    end;
   finally

     query2.close ;
     freeandnil(query2);
     freeandnil(conn);

   end;
end ;

procedure Tfmdbmodul.rozblokuvannya(var user_property:TR_User);
 var query2:Tmyquery;
    conn:TmyConnection;
 begin
   try
   query2:=Tmyquery.Create(nil);
   query2.Connection:=fmdbmodul.MyCon;
   conn:=CreateWorkerConnection(Mycon);
   query2.Connection:=Conn;
    if  (user_property.t_block=1) and (user_property.data_t_block<date()) then begin
       with query2 do begin
         if active then close;
         sql.clear;
         sql.Add('update user set t_bl=0,data_t_bl=null where id=:0');
         params[0].AsInteger:=RUser.id_user;
         execsql;
       end;
       user_property.t_block:=0;
    end;
    finally
      query2.close ;
      freeandnil(query2);
      freeandnil(conn);
    end;
 end;


procedure Tfmdbmodul.read_kurs(data:TdateTime;var kurs:TRKurs);
var q:tMyquery;
    conn:Tmyconnection;
begin
  try
   q:=TMyquery.Create(nil);
   conn:=CreateWorkerConnection(Mycon);
   q.Connection:=Conn;
    with q do begin
      if active then close;
      sql.Clear;
      sql.Add('select * from kurs where data=:0');
      params[0].AsDate:=data;
      open;
      kurs.kurs_d:=q.fieldbyname('kurs').asfloat;
      kurs.kurs_e:=q.fieldbyname('kurs_evro').asfloat;
      close;
     end;
  finally
    q.close;
    freeandnil(q);freeandnil(conn);
  end;
end;

procedure TFmdbmodul.perevirka_na_block(var block_:integer;user:TR_user;var l2:tlist<Integer>);
var f1,f2:integer;
    d:string;
    l1:tlist<Integer>;
    query6,query5:tMyquery;
    zap, zapros:string;
begin
d:=d_s(date());
l1:=tlist<Integer>.Create;
query5:=tMyquery.Create(nil);
query5.Connection:=_alias;
query6:=tMyquery.Create(nil);
query6.Connection:=_alias;
  if (_t_block=0) or ((_t_block=1) and (user.data_t_block<date())) then begin
      if (_block=0) then begin
         zapros:='select * from vidpravki where p_del=0 and zayavka=0  and dano_borg=0 and zabrano_p=0 '+
         'and arhiv=0  and (borg>0) and util=0 and prodav="'+user.user+'" and data>="'+d_s(rsystem_znach.data_start_bl)+
         '" and povern=0 and stan_povern=0 and spis=0 and man=0 and kuryer=0 and '+
         ' (((data+interval vidterm day+interval '+inttostr(rsystem_znach.interval1)+' day<="'+d+'") and '+
         ' (data_zab is null)) or  (data_zab<="'+d+'")) ';
        with query6 do begin
            if active then close;
            sql.Clear;
            sql.Add(zapros);
            open;
            last;
            first;
         end;
         if query6.RecordCount>0 then begin
            showmessage('Відбувається блокування аккаунту через не закриті документи продажу!!! Є можливість працювати лише по проблемним документам!!!');
            while not query6.Eof do begin
             l2.Add(query6.fieldbyname('id').asinteger);
             query6.Next;
            end;
            with query6 do begin
              if active then close;
              sql.Clear;
              sql.Add('update user set bl=1 where login='+inttostr(user.id_user));
              execsql;
            end;
           _block:=1;
         end;
          //блокування за  надані борг
         zapros:='select * from vidpravki where p_del=0 and zayavka=0 and dano_borg=1 and zabrano_p=0 and '+
         ' arhiv=0 and (borg>0) and util=0 and prodav="'+user.user+'" and data>="'+d_s(rsystem_znach.data_start_bl)+
         '" and povern=0 and stan_povern=0 and spis=0 and man=0 and kuryer=0 and  (((data+interval 20 day<="'+d+'") '+
         ' and (data_zab is null)) or  (data_zab<="'+d+'")) ';
         with query6 do begin
            if active then close;
            sql.Clear;
            sql.Add(zapros);
            open;
            last;
            first;
         end;
         if query6.RecordCount>0 then
          showmessage('Є документи,які надані у борг,і пройшов 20-ти дений термін!!! Звяжіться з клієнтом для нагадування!!!');

         zapros:='select * from vidpravki where p_del=0 and zayavka=0 and dano_borg=1 and arhiv=0 and zabrano_p=0 '+
         'and (borg>0) and util=0 and prodav="'+user.user+'" and data>="'+d_s(rsystem_znach.data_start_bl)+
         '" and povern=0 and stan_povern=0 and spis=0 and man=0 and kuryer=0 and  (((data+interval vidterm day<="'+d+'")'+
         ' and (data_zab is null)) or  (data_zab<="'+d+'")) ';
         with query6 do begin
            if active then close;
            sql.Clear;
            sql.Add(zapros);
            open;
            last;
            first;
         end;
         if query6.RecordCount>0 then begin
            showmessage('Відбувається блокування аккаунту через не закриті документи продажу,які надані у борг!!! Є можливість працювати лише по проблемним документам!!!');
            while not query6.Eof do begin
             l2.Add(query6.fieldbyname('id').asinteger);
             query6.Next;
            end;
            with query6 do begin
              if active then close;
              sql.Clear;
              sql.Add('update user set bl=1 where login='+inttostr(user.id_user));
              execsql;
            end;
           _block:=1;
         end;
        zapros:='select * from vidpravki where p_del=0 and zayavka=0 and zabrano_p=0 and arhiv=0 and util=0 '+
        'and prodav="'+user.user+'" and data>="'+d_s(rsystem_znach.data_start_bl)+'" and povern=1 '+
        'and stan_povern=0 and spis=0 and man=1 and kuryer=0  and   (((data+interval '+inttostr(rsystem_znach.interval2)+
        ' day<="'+d+'") and (data_zab is null)) or  (data_zab<="'+d+'"))  ';
         with query5 do begin
           if active then close;
           sql.Clear;
           sql.Add(zapros);
           open;
           last;
           first;
         end;
         if query5.RecordCount>0 then begin
            showmessage('Відбувається блокування аккаунту через не закриті документи повернення!!! Є можливість працювати лише по проблемним документам!!!');
            while not query5.Eof do begin
             l2.Add(query5.fieldbyname('id').asinteger);
             query5.Next;
            end;
            with query6 do begin
              if active then close;
              sql.Clear;
              sql.Add('update user set bl=1 where login='+inttostr(user.id_user));
              execsql;
            end;
           _block:=1;
         end;
     end else begin
         f1:=0;f2:=0;
         with query6 do begin
           zap:='select * from vidpravki where p_del=0 and zayavka=0 and zabrano_p=0 and arhiv=0 and (borg>0)'+
           ' and util=0  and prodav="'+user.user+'" and data>="'+d_s(rsystem_znach.data_start_bl)+'" '+
           'and povern=0 and stan_povern=0 and spis=0 and man=0 and kuryer=0 and  '+
           '(((data+interval vidterm day+interval '+inttostr(rsystem_znach.interval1)+' day<="'+d+'") and (data_zab is null)) or  (data_zab<="'+d+'"))';
            if active then close;
            sql.Clear;
            sql.Add(zap);
            open;
            last;
            first;
         end
         ;
         if query6.RecordCount<>0 then begin
             while not query6.Eof do begin
                 l2.Add(query6.fieldbyname('id').asinteger);
                 query6.Next;
             end;
         end else begin
            f1:=1;
         end;
         zap:='select * from vidpravki where p_del=0 and zayavka=0 and arhiv=0 and zabrano_p=0 and util=0 '+
         ' and prodav="'+user.user+'" and data>="'+d_s(rsystem_znach.data_start_bl)+'" and povern=1 and stan_povern=0 '+
         'and spis=0 and man=1 and kuryer=0  and  (((data+interval '+inttostr(rsystem_znach.interval2)+' day<="'+d+'")'+
         ' and (data_zab is null)) or  (data_zab<="'+d+'")) ';
         with query5 do begin
              if active then close;
              sql.Clear;
              sql.Add(zap);
              open;
              last;
              first;
         end;
         if query5.RecordCount<>0 then begin
             while not query5.Eof do begin
                 l2.Add(query5.fieldbyname('id').asinteger);
                 query5.Next;
             end;
          end else f2:=1;
          if (f1=1) and (f2=1) then begin
               with query6 do begin
                 if active then close;
                 sql.Clear;
                 sql.Add('update user set bl=0 where login='+inttostr(user.id_user));
                 execsql;
               end;
              _block:=0;
           end ;
         end;
      end;
//  end;
 if (_block=0) then begin
 zap:='select * from vidpravki where p_del=0 and (borg>0) and arhiv=0 and zayavka=0 and '+
  ' prodav="'+user.user+'" and data>="'+d_s(rsystem_znach.data_start_bl)+'" and povern=0 and stan_povern=0 and '+
  'spis=0 and man=0 and kuryer=0 and util=0 and  (((data+interval '+inttostr(rsystem_znach.interval1-1)+
  ' day="'+d+'") and (data_zab is null)) or  (data_zab<="'+d+'"))';
 with query5  do begin
  if active then close;
  sql.Clear;
  sql.Add(zap);
  open;
  last;
 end;
  if query5.RecordCount>0 then begin
   showmessage('Увага!!! Завтра ваш аккаунт буде заблоковано!!!Виберіть в меню пункт проблемні документи!!! ');
end;
end;
zap:='select * from vidpravki where p_del=0 and zayavka=0 and arhiv=0 and prodav="'+user.user+'" and data>="'+
d_s(rsystem_znach.data_start_bl)+'" and povern=1 and stan_povern=0 and spis=0 and man=1 and kuryer=0  and util=0 and '+
' (data+interval '+inttostr(rsystem_znach.interval2-1)+' day="'+d+'") ';
with query5 do begin
  if active then close;
  sql.Clear;
  sql.Add(zap);
  open;
  last;
  first;
end;
while not query5.Eof do begin
  with query6 do begin
     if active then close;
     sql.Clear;
     sql.Add('select * from vidpravki where id=:0');
     params[0].AsInteger:=query5.fieldbyname('id_povern').asinteger;
     open;
  end;
  if (query6.FieldByName('nd').asstring=query5.FieldByName('nd').asstring) or (trim(query5.FieldByName('nd').asstring)='')  then
    l1.Add(query5.fieldbyname('id').asinteger);
    query5.next;
end;
  if l1.Count>0 then begin
    showmessage('Є повернення де потрібно проставити номера декларацій та відправити в журнал курєра!!!Виберіть в журналі менеджера проблемні документи!!!');
  end;
 zap:='select * from vidpravki where p_del=0 and arhiv=0 and zayavka=0 and prodav="'+user.user+
   '" and data>="'+d_s(rsystem_znach.data_start_bl)+'" and povern=1 and stan_povern=0 and util=0 and spis=0 '+
   'and man=1 and kuryer=1  and  (data+interval '+inttostr(rsystem_znach.interval3)+' day<="'+d+'") ';
 with query5 do begin
  if active then close;
  sql.Clear;
  sql.Add(zap);
  open;
  last;
  first;
end;
  if  query5.RecordCount>0 then showmessage('Поверніть товар на склад!!!');
  if (_block=1) and ((_t_block=0) or ((_t_block=1) and (user.data_t_block<date()))) then  begin
     showmessage('Ваш аккаунт заблоковано!!!');
     block_:=1;
  end;
  with query6 do begin
     if active then close;
     sql.Clear;
     sql.Add('update user_perevirka set kil_p=kil_p+1,block=:0 where id_user=:1 and data_p=:2');
     params[0].AsInteger:=_block;
     params[1].AsInteger:=user.id_user;
     params[2].AsDate:=date();
     execsql;
  end;
end;




end.
