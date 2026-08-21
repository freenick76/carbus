unit v_yur_os;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, v_zap, Vcl.StdCtrls, Data.DB, MemDS,
  DBAccess, MyAccess,my_lib;

type
  Tfmv_yur_os = class(Tfmv_zap)
    Label1: TLabel;
    Label2: TLabel;
    Edit2: TEdit;
    Label3: TLabel;
    Edit3: TEdit;
    Label4: TLabel;
    Edit4: TEdit;
    Label5: TLabel;
    Edit5: TEdit;
    procedure Edit1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
  private
    Fcon:TMyconnection;
    MyQuery1:TMyQuery;
    id_kontr:integer;
    { Private declarations }
  public
   zapis:integer;
   constructor create(Owner:TComponent;alias_con:TmyConnection;id_kontragenta:Integer);overload;
   destructor Destroy;override;

    { Public declarations }
  end;

var
  fmv_yur_os: Tfmv_yur_os;

implementation

{$R *.dfm}

constructor Tfmv_yur_os.create(Owner:TComponent;alias_con:TmyConnection;id_kontragenta:Integer);
begin
  inherited Create(owner);
  Fcon:=CreateWorkerConnection(alias_con);
  MyQuery1.Connection:=Fcon;
  id_kontr:=id_kontragenta;
end;

destructor Tfmv_yur_os.Destroy;
begin
  freeandnil(fcon);
  freeandnil(MyQuery1);
  inherited;
end;


procedure Tfmv_yur_os.btnSaveClick(Sender: TObject);
begin
  inherited;
 zapis:=1;
 close;
end;

procedure Tfmv_yur_os.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
vniz(key);
end;

procedure Tfmv_yur_os.FormShow(Sender: TObject);
begin
  inherited;
with Myquery1 do begin
  if active then close;
  sql.Clear;
  sql.Add('select * from kontragenti where id='+inttostr(id_kontr));
  open;
end;
 edit1.Text:=Myquery1.fieldbyname('edrpou').AsString;
 edit2.Text:=Myquery1.fieldbyname('lastname').AsString;
 edit3.Text:=Myquery1.fieldbyname('firstname').AsString;
 edit4.Text:=Myquery1.fieldbyname('middlename').AsString;
 edit5.Text:=Myquery1.fieldbyname('telephone2').AsString;
end;

end.
