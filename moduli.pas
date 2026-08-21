unit moduli;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, base_class, Data.DB, DBAccess, MyAccess,
  MemDS, Vcl.Menus, System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList,
  Vcl.Grids, Vcl.DBGrids, MyDBGrid, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,my_lib,zmini;

type
  Tfmmoduli = class(Tfmbase_class)
    Q_modules_field: TMyQuery;
    DS_modules_field: TMyDataSource;
    DBGr_module_fields: TMyDBGrid;
    Q_modules_fieldcheck: TIntegerField;
    PopupMenu2: TPopupMenu;
    title_name: TAction;
    in_grid: TAction;
    N10: TMenuItem;
    N11: TMenuItem;
    Calc_field: TAction;
    Calcfield1: TMenuItem;
    procedure insert_actExecute(Sender: TObject);
    procedure edit_actExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Query1AfterScroll(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure title_nameExecute(Sender: TObject);
    procedure in_gridExecute(Sender: TObject);
    procedure Calc_fieldExecute(Sender: TObject);
  private

    { Private declarations }
  public

    { Public declarations }
  end;

var
  fmmoduli: Tfmmoduli;

implementation

{$R *.dfm}

uses moduli_query,v_module_fields_caption;

procedure Tfmmoduli.Calc_fieldExecute(Sender: TObject);
begin
  inherited;
      try
     fmv_module_fields_caption := Tfmv_module_fields_caption.Create(self);
     fmv_module_fields_caption.Label1.Caption:=Query1.fieldbyname('name').AsString;
     fmv_module_fields_caption.Label2.Caption:=q_modules_field.FieldByName('field_name').AsString;
     fmv_module_fields_caption.id_module_fields:=q_modules_field.FieldByName('id').AsInteger;
     fmv_module_fields_caption.id_modules:=Query1.fieldbyname('id').Asinteger;
     fmv_module_fields_caption.ComboBox1.ItemIndex:=0;
     fmv_module_fields_caption.RG.ItemIndex:=0;
     fmv_module_fields_caption.ComboBox1.Enabled:=false;
     fmv_module_fields_caption.ComboBox2.ItemIndex:=0;
     fmv_module_fields_caption.calc:=1;
     fmv_module_fields_caption.Showmodal;
    finally
     if fmv_module_fields_caption.zapis=1 then begin
      q_modules_field.close;
      q_modules_field.open;
      q_modules_field.last;
     end;
      if assigned(fmv_module_fields_caption)  then
      freeandnil(fmv_module_fields_caption);
    end;

end;

procedure Tfmmoduli.edit_actExecute(Sender: TObject);
var  fmmoduli_query:Tfmmoduli_query;
     moduli:TRModuli;
 begin
  inherited;
    try
     TRecordUtils.QueryToRecord<TRModuli>(moduli, Query1);
     fmmoduli_query := Tfmmoduli_query.Create(owner,fcon,2,moduli);
//     query1.
     fmmoduli_query.Showmodal;
    finally
      refresh_q(moduli.id);
      if assigned(fmmoduli_Query)  then
      freeandnil(fmmoduli_query);
    end;

end;

procedure Tfmmoduli.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
 vid_grid(dbgr_module_fields,'module_fields','formi',fcon,RUser.id_user);
end;

procedure Tfmmoduli.FormCreate(Sender: TObject);
begin
  inherited;
  q_modules_field.Connection:=fcon;
end;

procedure Tfmmoduli.FormShow(Sender: TObject);
begin
  inherited;
    column_grid(dbgr_module_fields,'module_fields','formi',fcon,ruser.id_user);
end;

procedure Tfmmoduli.insert_actExecute(Sender: TObject);
var  fmmoduli_query:Tfmmoduli_query;
     moduli:TRModuli;
 begin
  inherited;
    try
     TRecordUtils.QueryToRecord<TRModuli>(moduli, Query1);
     fmmoduli_query := Tfmmoduli_query.Create(owner,fcon,1,moduli);
     fmmoduli_query.Showmodal;
    finally
       refresh_q(fmmoduli_Query.id);
      if assigned(fmmoduli_Query)  then
      freeandnil(fmmoduli_query);
    end;
end;

procedure Tfmmoduli.in_gridExecute(Sender: TObject);
var q:TMyQuery;
    i:integer;
begin
  inherited;
if MessageDlg('Ви дійсно бажаєте заховати/показати колонку у таблиці ?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
   DBGr_module_fields.SetRowChecked(true) ;
  try
   i:=dbgr_module_fields.get_id;
   q:=TmyQuery.Create(nil);
   q.Connection:=Fcon;
   q.sql.Text:='UPDATE module_fields SET show_in_grid = CASE   WHEN show_in_grid = 0 THEN 1 WHEN show_in_grid = 1 THEN 0 END WHERE id IN '+dbgr_module_fields.select_id;
   q.ExecSQL;
  finally
   q.Free;
   DBGr_module_fields.ClearSelection;
  end;
  q_modules_field.Close;
  q_modules_field.open;
  q_modules_field.Locate('id',i,[]);
end;
end;


procedure Tfmmoduli.Query1AfterScroll(DataSet: TDataSet);
var zap:string;
begin
  inherited;
  zap:='select * from module_fields where module_id='+inttostr(query1.fieldbyname('id').AsInteger);
  open_q(q_modules_field,zap);
end;

procedure Tfmmoduli.title_nameExecute(Sender: TObject);
var  fmv_module_fields_caption:Tfmv_module_fields_caption;
     moduli:TRModuli;
 begin
  inherited;
    try
     fmv_module_fields_caption := Tfmv_module_fields_caption.Create(self);
     fmv_module_fields_caption.Label1.Caption:=Query1.fieldbyname('name').AsString;
     fmv_module_fields_caption.Label2.Caption:=q_modules_field.FieldByName('field_name').AsString;
     fmv_module_fields_caption.id_module_fields:=q_modules_field.FieldByName('id').AsInteger;
     fmv_module_fields_caption.id_modules:=Query1.fieldbyname('id').Asinteger;
     fmv_module_fields_caption.ComboBox1.ItemIndex:=0;
     fmv_module_fields_caption.RG.ItemIndex:=-1;
     fmv_module_fields_caption.RG.Enabled:=false;
     fmv_module_fields_caption.ComboBox2.Enabled:=false;
     fmv_module_fields_caption.calc:=0;
     fmv_module_fields_caption.Showmodal;
    finally
      if assigned(fmv_module_fields_caption)  then
      freeandnil(fmv_module_fields_caption);
    end;

end;

end.
