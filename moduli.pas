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
    procedure insert_actExecute(Sender: TObject);
    procedure edit_actExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Query1AfterScroll(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure title_nameExecute(Sender: TObject);
    procedure in_gridExecute(Sender: TObject);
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
begin
  inherited;
  if DBGr_module_fields.SelectedCount=0 then
  DBGr_module_fields.SetRowChecked(true) ;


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
     TRecordUtils.QueryToRecord<TRModuli>(moduli, Query1);
     fmv_module_fields_caption := Tfmv_module_fields_caption.Create(self);
     fmv_module_fields_caption.Label1.Caption:=Query1.fieldbyname('name').AsString;
     fmv_module_fields_caption.Label1.Caption:=q_modules_field.FieldByName('field_name').AsString;
     fmv_module_fields_caption.id_module_fields:=q_modules_field.FieldByName('id').AsInteger;
     fmv_module_fields_caption.id_modules:=Query1.fieldbyname('id').Asinteger;
     fmv_module_fields_caption.Showmodal;
    finally
      if assigned(fmv_module_fields_caption)  then
      freeandnil(fmv_module_fields_caption);
    end;

end;

end.
