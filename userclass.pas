unit userclass;

interface
uses  System.SysUtils,Vcl.Dialogs, System.Classes,my_lib,zmini,System.Generics.Collections,MemDS, DBAccess, MyAccess, Data.DB,Winapi.Messages;

type Tuser=class
  private

  // procedure writeuser(value:TR_user) ;
  public
  user_property:TR_User;

  function proverka_prav(pole:string;numberdov:integer;priznak:integer=0):boolean;

  constructor create(id_user:integer);
  destructor destroy;  override;
end;


implementation
 uses dbmodul;

constructor Tuser.create(id_user:integer);
var query1:Tmyquery;
begin
 try
  try
  query1:=Tmyquery.Create(nil);
  user_property.pidpriemstva:=Tlist<integer>.Create;
  user_property.misceznahodjennya:=Tlist<integer>.Create;
  user_property.pidrozdili:=Tlist<integer>.Create;

  query1.Connection:=fmdbmodul.Mycon;
  with query1 do begin
    if active then close;
    sql.Clear;
    sql.Add('select * from user where id=:0  and p_del=0');
    params[0].Asinteger:=id_user;
    open;
  end;
   user_property.id_user:=query1.fieldbyname('id').asinteger;
   user_property.user:=query1.fieldbyname('pib').asstring;
   user_property.id_pidrozdil_u:=query1.fieldbyname('id_pidrozdil').asinteger;
   user_property.rol:=query1.fieldbyname('rol').asstring;
   user_property.block:=query1.fieldbyname('bl').asinteger;
   user_property.t_block:=query1.fieldbyname('t_bl').asinteger;
   user_property.data_t_block:=query1.fieldbyname('data_t_bl').asdatetime;
   user_property.bl2:=query1.fieldbyname('bl2').asinteger;
   user_property.bl3:=query1.fieldbyname('bl3').asinteger;
   with query1 do begin
    if active then close;
    sql.Clear;
    sql.Add('select id_pidpriemstva,default_p,pravilo from user_pidpriemstva where id_user=:0 and p_del=0');
    params[0].Asinteger:=id_user;
    open;
  end;
   while not query1.Eof do begin
    user_property.pidpriemstva.Add(query1.fieldbyname('id_pidpriemstva').AsInteger);
     if query1.fieldbyname('default_p').AsInteger=1 then begin
      user_property.id_pidpriemstvo:=query1.fieldbyname('id_pidpriemstva').AsInteger;
      user_property.pravilo:=query1.fieldbyname('id_pidpriemstva').AsInteger;
     end;
     query1.Next;
  end;
  with query1 do begin
    if active then close;
    sql.Clear;
    sql.Add('select id_misceznahodjennya,default_p from user_misceznahodjennya where id_user=:0 and p_del=0');
    params[0].Asinteger:=id_user;
    open;
  end;
   while not query1.Eof do begin
    user_property.misceznahodjennya.Add(query1.fieldbyname('id_misceznahodjennya').AsInteger);
    if query1.fieldbyname('default_p').AsInteger=1 then user_property.id_misce_zberigannya:=query1.fieldbyname('id_misceznahodjennya').AsInteger;
    query1.Next;
  end;
  with query1 do begin
    if active then close;
    sql.Clear;
    sql.Add('select id_pidrozdili from user_pidrozdili where id_user=:0 and p_del=0');
    params[0].Asinteger:=id_user;
    open;
  end;
   while not query1.Eof do begin
    user_property.pidrozdili.Add(query1.fieldbyname('id_pidrozdili').AsInteger);
    query1.Next;
  end;
 except
    showmessage('Помилка логіна');
 end;
 finally
   query1.close;
   freeandnil(query1);
 end;
end;

destructor Tuser.destroy;
begin
  user_property.pidpriemstva.Free;
  user_property.misceznahodjennya.free;
  user_property.pidrozdili.Free;
  inherited;
end;

function Tuser.proverka_prav(pole:string;numberdov:integer;priznak:integer=0):boolean;
 var
 zap,pom:string;
 q1:TMYQuery;
 begin
  try
   q1:=TMYQuery.Create(nil);
   q1.Connection:=fmdbmodul.Mycon;
   zap:='select * from prava where p_del=0 and nomerspravochnika='+inttostr(numberdov)+' and id_user='+inttostr(user_property.id_user);
   with q1 do begin
     if active then close;
     sql.Clear;
     sql.Add(zap);
     open;
   end;
   if  (q1.RecordCount=0) or (q1.fieldbyname(pole).asinteger=0) then begin
     result:=false;
     if priznak=0 then begin
       if pole='r' then   pom:=' читання! ' ;
       if pole='w' then   pom:=' запис,редагування та видалення! ' ;
       showmessage('У вас не має прав на '+pom);
     end;
   end else
      result:=true;
 finally
  freeandnil(q1);
 end;
end;




 end.
