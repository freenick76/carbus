unit moduli_query;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Vcl.StdCtrls,
  Vcl.Grids, Vcl.DBGrids, MyDBGrid,MemDS, DBAccess, MyAccess,my_lib,module_field_manager;

type
  Tfmmoduli_query = class(TForm)
    pan: TPanel;
    Panel1: TPanel;
    Panel2: TPanel;
    Memo1: TMemo;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    CheckBox1: TCheckBox;
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
     FCon:TMyConnection;
     q:TMyQuery;
     new_ed:integer;
     Rmoduli:TRModuli;
    procedure saverecord;
    { Private declarations }
  public
   id:integer;
   constructor create(owner:TComponent;alias_con:TMyConnection;n_ed:integer;moduli:Trmoduli);overload;
   destructor Destroy; override;
    { Public declarations }
  end;

var
  fmmoduli_query: Tfmmoduli_query;

implementation

{$R *.dfm}
procedure Tfmmoduli_query.saverecord;
begin

 rmoduli.code:=edit1.Text;
 rmoduli.name:=edit2.Text;
 rmoduli.form_class:=edit3.Text;
 rmoduli.sql_text:=memo1.Text;
 if checkbox1.Checked then rmoduli.is_active:=0 else
 rmoduli.is_active:=1;
end;
procedure Tfmmoduli_query.Button1Click(Sender: TObject);
var
  FM: TModuleFieldManager;
  q_m:TMyquery;
begin
saverecord;
if new_ed=1 then begin
  with q do begin
     sql.Add('insert into modules (code,name,form_class,sql_text,is_active) values (:0,:1,:2,:3,:4) ');
     params[0].AsString:=Rmoduli.code;
     params[1].AsString:=rmoduli.name;
     params[2].AsString:=rmoduli.form_class;
     params[3].AsString:=memo1.Text;
     if checkbox1.Checked then
     params[4].AsInteger:=0
     else
     params[4].AsInteger:=1;
     execsql;
     rmoduli.id:=insertid;
     id:=rmoduli.id;
  end;
end else begin
  with q do begin
     sql.Add('update modules set code=:0,name=:1,form_class=:2,sql_text=:3,is_active=:4 where id=:5 ');
     params[0].AsString:=Rmoduli.code;
     params[1].AsString:=Rmoduli.name;
     params[2].AsString:=Rmoduli.form_class;
     params[3].AsString:=Rmoduli.sql_text;
     params[4].AsInteger:=rmoduli.is_active;
     params[5].AsInteger:=rmoduli.id;
     execsql;
  end;
end;
try
q_m:=TMyquery.Create(nil);
q_m.Connection:=Fcon;
q_m.SQL.Text:=Rmoduli.sql_text;
q_m.Open;
 FM := TModuleFieldManager.Create(fcon,rmoduli.id,'UK');
 FM.SyncFromQuery(Q_m);
finally
  FM.Free;
  q_m.free;
end;
close;
end;

procedure Tfmmoduli_query.Button2Click(Sender: TObject);
begin
close;
end;

constructor Tfmmoduli_query.create(owner: TComponent; alias_con: TMyConnection;n_ed:integer;moduli:Trmoduli);
begin
inherited create(owner);
fcon:=CreateWorkerConnection(alias_con);
q:=TMyQuery.Create(nil);
q.Connection:=fcon;
new_ed:=n_ed;
rmoduli:=moduli;
end;

destructor Tfmmoduli_query.Destroy;
begin
freeandnil(fcon);
freeandnil(q);
inherited;
end;

procedure Tfmmoduli_query.FormShow(Sender: TObject);
begin
edit1.Text:=rmoduli.code;
edit2.Text:=rmoduli.name;
edit3.Text:=rmoduli.form_class;
if rmoduli.is_active=1 then
checkbox1.Checked ;
memo1.Text:=rmoduli.sql_text;
end;

end.
