unit pasw;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls,zmini,
  my_lib, MemDS, DBAccess, MyAccess, Data.DB,userclass;

type
  Tfmpasw = class(TForm)
    DBL: TDBLookupComboBox;
    Edit1: TEdit;
    Button1: TButton;
    Button2: TButton;
    Query2: TMyQuery;
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBLCloseUp(Sender: TObject);
  private
  function perevirka_user:boolean;
 function perevirka_system_data(out system_data,data_kuryer, time_proved,data_vihid :TDateTime;out ver:string):boolean;


    { Private declarations }
  public
    term:integer;
    status:string;

    { Public declarations }
  end;

var
  fmpasw: Tfmpasw;
  s,s1:string;

implementation
 uses dbmodul,osform;
{$R *.dfm}


function Tfmpasw.perevirka_system_data(out system_data,data_kuryer, time_proved,data_vihid :TDateTime;out ver:string):boolean;

begin
 result:=true;
 try

   with query2 do begin
     if active then close;
     sql.Clear;
    sql.Add('select * from systemdata');
    open;
  if datetostr(query2.fieldbyname('data').asdatetime)<>datetostr(date())
   then begin
      showmessage('Дата не співпадає з системною!');
      exit;
   end else begin
     result:=false;
     data_kuryer:=query2.fieldbyname('data_kuryer').asdatetime;
     time_proved:=query2.fieldbyname('time_proved').asdatetime;
     data_vihid:=query2.fieldbyname('data_vihid').asdatetime;
     ver:=query2.fieldbyname('ver').asstring;
     system_data:=date();
   end;
   end;
 finally
    query2.close;

 end;
 end;


function Tfmpasw.perevirka_user:boolean;
var query1:TMYQuery;
begin
  result:=false;
 try
    query1:=TMYQuery.Create(nil);
    query1.Connection:=fmdbmodul.Mycon;
  with query1 do begin
    if active then close;
    sql.Clear;
    sql.Add('select * from user where id=:0 and pass=:1 and p_del=0');
    params[0].AsString:=dbl.KeyValue;
    params[1].AsString:=trim(s);
    open;
 end;
 if query1.RecordCount=1 then result:=true;

 finally
   query1.close ;
   freeandnil(query1);
 end;

 end;

 procedure Tfmpasw.Button1Click(Sender: TObject);
var i,k:integer;
begin
try
if perevirka_system_data(RSystem_znach.system_data,RSystem_znach.data_kuryer,RSystem_znach.time_proved,RSystem_znach.data_vihid,RSystem_znach.ver) then exit ;
 if pos(Rsystem_znach.ver,status)=0
   then begin
      showmessage('Не вірна версія програми!!!');
//    exit;
   end;

 if   perevirka_user then
     term:=1
  else begin
     showmessage('Невірний пароль! Спробуйте ще раз!');
     activecontrol:=edit1;
     exit;
  end;
    close;
    query2.close;
 except
 term:=2;
 end;
end;

procedure Tfmpasw.Button2Click(Sender: TObject);
begin
close;
end;

procedure Tfmpasw.DBLCloseUp(Sender: TObject);
begin
activecontrol:=edit1;
end;

procedure Tfmpasw.Edit1KeyPress(Sender: TObject; var Key: Char);
var
    i:integer;
begin
if length(trim(edit1.text))=0 then  s:='';
if (key<>#13) AND (key<>#8) THEN begin
  s:=s+key;
  key:='*';
end;
if key=#8 then begin
  i:=length(s);
  s:=copy(s,1,i-1);
end;

end;

procedure Tfmpasw.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
{if term<>1 then
  application.Terminate;  }
end;

procedure Tfmpasw.FormShow(Sender: TObject);
begin
 s:='';s1:='';
term:=2;
fmdbmodul.MyCon.Connected:=true;
with fmdbmodul.QUser do begin
sql.Add('select id,pib from user where p_del=0');
open;
end;
query2.Connection:=fmdbmodul.MyCon;
end;


end.
