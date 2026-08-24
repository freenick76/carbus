unit module_field_manager;

interface

uses
  System.SysUtils,
  System.Classes,
  System.Generics.Collections,
  Data.DB,
  MyAccess,
  Vcl.DBGrids,
  MyDBGrid;

type
  TRModuleField = record
    id: Integer;
    field_name: string;
    field_type: TFieldType;
    field_kind:TFieldKind;
    show_in_grid: Boolean;
    caption: string;
  end;

  TModuleFieldManager = class
  private
    FConnection: TMyConnection;
    FModuleID: Integer;
     FLang: string;
     FFallbackLang: string;
     FFields: TList<TRModuleField>;
      procedure CreateQueryField(
      AQuery: TMyQuery;
      const AInfo: TRModuleField);

  public
  constructor Create(
      AConnection: TMyConnection;
      AModuleID: Integer;
      const ALang: string;
      const AFallbackLang: string = 'uk');


    destructor Destroy; override;

    procedure Load;
    procedure BuildQueryFields(AQuery: TMyQuery);
    procedure BuildGridColumns(AGrid: TMyDBGrid);
    procedure SyncFromQuery(AQuery: TMyQuery);
    procedure AddCheckField(AQuery: TMyQuery);
    procedure SaveCaptionByField(const AFieldName, ALang, ACaption: string);
    procedure AddField(
             const AFieldName: string;
              AFieldType: TFieldType;
             AFieldKind: TFieldKind;
             AShowInGrid: Boolean);

   procedure AddCalculatedField(
          const AFieldName: string;
          AFieldType: TFieldType;
         AShowInGrid: Boolean);
   function get_fieldkind(fieldkind:string):TFieldType;
  end;

implementation


constructor TModuleFieldManager.Create(
      AConnection: TMyConnection;
      AModuleID: Integer;
      const ALang: string;
      const AFallbackLang: string = 'uk');

begin
  inherited Create;
  FConnection := AConnection;
  FModuleID := AModuleID;
  FLang := ALang;
  FFallbackLang := AFallbackLang;
  FFields := TList<TRModuleField>.Create;
end;


destructor TModuleFieldManager.Destroy;
begin
  FFields.Free;
  inherited;
end;

procedure TModuleFieldManager.AddCalculatedField(
  const AFieldName: string;
  AFieldType: TFieldType;
  AShowInGrid: Boolean);
begin
  AddField(
    AFieldName,
    AFieldType,
    fkCalculated,
    AShowInGrid
  );
end;

procedure TModuleFieldManager.AddField(
  const AFieldName: string;
  AFieldType: TFieldType;
  AFieldKind: TFieldKind;
  AShowInGrid: Boolean);
var
  Q: TMyQuery;
begin
  Q := TMyQuery.Create(nil);
  try
    Q.Connection := FConnection;

    Q.SQL.Text :=
      'insert into module_fields ' +
      '(module_id, field_name, field_type, field_kind, show_in_grid, active) ' +
      'values (:module_id, :field_name, :field_type, :field_kind, :show_in_grid, 1) ' +
      'on duplicate key update ' +
      'field_type=values(field_type), ' +
      'field_kind=values(field_kind), ' +
      'show_in_grid=values(show_in_grid), ' +
      'active=1';

    Q.ParamByName('module_id').AsInteger := FModuleID;
    Q.ParamByName('field_name').AsString := AFieldName;
    Q.ParamByName('field_type').AsInteger := Ord(AFieldType);
    Q.ParamByName('field_kind').AsInteger := Ord(AFieldKind);
    Q.ParamByName('show_in_grid').AsInteger := Ord(AShowInGrid);

    Q.ExecSQL;
  finally
    Q.Free;
  end;

  Load;
end;


procedure TModuleFieldManager.Load;
var
  Q: TMyQuery;
  R: TRModuleField;
begin
  FFields.Clear;

  Q := TMyQuery.Create(nil);
  try
    Q.Connection := FConnection;

    Q.SQL.Text :=
      'select ' +
      '  a.id, ' +
      '  a.field_name, ' +
      '  a.field_type, ' +
      '  a.field_kind, ' +
      '  a.show_in_grid, ' +
      '  coalesce(l1.caption, l2.caption, a.field_name) as caption ' +
      'from module_fields a ' +

      'left join module_fields_lang l1 ' +
      '  on l1.module_field_id=a.id ' +
      ' and l1.lang_code=:lang ' +

      'left join module_fields_lang l2 ' +
      '  on l2.module_field_id=a.id ' +
      ' and l2.lang_code=:fallback_lang ' +

      'where a.module_id=:module_id ' +
      'and a.active=1 ' +
      'order by a.id';

    Q.ParamByName('module_id').AsInteger := FModuleID;
    Q.ParamByName('lang').AsString := FLang;
    Q.ParamByName('fallback_lang').AsString := FFallbackLang;

    Q.Open;

    while not Q.Eof do
    begin
      R.id :=
        Q.FieldByName('id').AsInteger;

      R.field_name :=
        Q.FieldByName('field_name').AsString;

      R.field_type :=
        TFieldType(Q.FieldByName('field_type').AsInteger);

      R.show_in_grid :=
        Q.FieldByName('show_in_grid').AsInteger = 1;

      R.caption :=
        Q.FieldByName('caption').AsString;

      R.field_kind:=TFieldKind(Q.FieldByName('field_kind').AsInteger);
      FFields.Add(R);

      Q.Next;
    end;

  finally
    Q.Free;
  end;
end;
procedure TModuleFieldManager.AddCheckField(AQuery: TMyQuery);
var
  F: TIntegerField;
begin
  if AQuery.FindField('check') <> nil then
    Exit;

  F := TIntegerField.Create(AQuery);
  F.FieldName := 'check';
  F.FieldKind := fkCalculated;
  F.DataSet := AQuery;
end;

function TModuleFieldManager.get_fieldkind(fieldkind:string):TFieldType;
var i:integer;
begin
 if fieldkind='ftString' then result:=ftString;
 if fieldkind='ftInteger' then result:=FtInteger;
 if fieldkind='ftFloat' then result:=FtFloat;
 if fieldkind='ftDate' then result:=ftDate;
end;

procedure TModuleFieldManager.CreateQueryField(
  AQuery: TMyQuery;
  const AInfo: TRModuleField);
var
  F: TField;
begin
  F := nil;
  case AInfo.field_type of

  ftString:
    begin
      F := TStringField.Create(AQuery);
      TStringField(F).Size := 255;
    end;

  ftWideString:
    begin
      F := TWideStringField.Create(AQuery);
      TWideStringField(F).Size := 255;
    end;

  ftByte:
    F := TByteField.Create(AQuery);

  ftShortint:
    F := TShortintField.Create(AQuery);

  ftSmallint:
    F := TSmallintField.Create(AQuery);

  ftWord:
    F := TWordField.Create(AQuery);

  ftInteger:
    F := TIntegerField.Create(AQuery);

  ftLongWord:
    F := TLongWordField.Create(AQuery);

  ftLargeint:
    F := TLargeintField.Create(AQuery);

  ftAutoInc:
    F := TAutoIncField.Create(AQuery);

  ftSingle:
    F := TSingleField.Create(AQuery);

  ftFloat:
    F := TFloatField.Create(AQuery);

  ftExtended:
    F := TExtendedField.Create(AQuery);

  ftCurrency:
    F := TCurrencyField.Create(AQuery);

  ftBCD:
    F := TBCDField.Create(AQuery);

  ftFMTBcd:
    F := TFMTBCDField.Create(AQuery);

  ftBoolean:
    F := TBooleanField.Create(AQuery);

  ftDate:
    F := TDateField.Create(AQuery);

  ftTime:
    F := TTimeField.Create(AQuery);

  ftDateTime:
    F := TDateTimeField.Create(AQuery);

  ftMemo:
    F := TMemoField.Create(AQuery);

  ftWideMemo:
    F := TWideMemoField.Create(AQuery);

  ftBlob:
    F := TBlobField.Create(AQuery);

else
  Exit;
end;

  if F = nil then
    Exit;

  F.FieldName := AInfo.field_name;
  F.FieldKind := AInfo.field_kind;
  F.Name := AQuery.Name + '_' + AInfo.field_name;
  F.DataSet := AQuery;
end;


procedure TModuleFieldManager.BuildQueryFields(AQuery: TMyQuery);
var
  R: TRModuleField;
begin
  if AQuery.Active then
    AQuery.Close;

  // На случай повторного построения
  while AQuery.FieldCount > 0 do
    AQuery.Fields[0].Free;
    AddCheckField(AQuery);
  for R in FFields do
    CreateQueryField(AQuery, R);
end;

procedure TModuleFieldManager.BuildGridColumns(
  AGrid: TMyDBGrid);
var
  R: TRModuleField;
  C: TColumn;
begin
  AGrid.Columns.BeginUpdate;
  try
    AGrid.Columns.Clear;

    // служебный checkbox
    C := AGrid.Columns.Add;
    C.FieldName := 'check';
    C.Width := 25;
    C.Title.Caption := '';

    for R in FFields do
    begin
      if not R.show_in_grid then
        Continue;

      C := AGrid.Columns.Add;
      C.FieldName := R.field_name;
      C.Title.Caption := R.caption;
    end;

  finally
    AGrid.Columns.EndUpdate;
  end;
end;
procedure TModuleFieldManager.SyncFromQuery(AQuery: TMyQuery);
var
  Q: TMyQuery;
  I: Integer;
  F: TField;
begin
  if (AQuery = nil) or (not AQuery.Active) then
    Exit;

  Q := TMyQuery.Create(nil);
  try
    Q.Connection := FConnection;

    // Сначала считаем все старые поля неактивными
    Q.SQL.Text :=
      'update module_fields ' +
      'set active=0 ' +
      'where module_id=:module_id';

    Q.ParamByName('module_id').AsInteger := FModuleID;
    Q.ExecSQL;

    // Теперь синхронизируем реальные поля Query
    for I := 0 to AQuery.FieldCount - 1 do
    begin
      F := AQuery.Fields[I];

      Q.Close;
      Q.SQL.Text :=
        'insert into module_fields ' +
        '(module_id, field_name, field_type, show_in_grid, active) ' +
        'values ' +
        '(:module_id, :field_name, :field_type, 1, 1) ' +

        'on duplicate key update ' +
        'field_type=:field_type2, ' +
        'active=1';

      Q.ParamByName('module_id').AsInteger := FModuleID;
      Q.ParamByName('field_name').AsString := F.FieldName;

      Q.ParamByName('field_type').AsInteger := Ord(F.DataType);
      Q.ParamByName('field_type2').AsInteger := Ord(F.DataType);

      Q.ExecSQL;
    end;

  finally
    Q.Free;
  end;

  // сразу перечитываем внутренний список
  Load;
end;

procedure TModuleFieldManager.SaveCaptionByField(
  const AFieldName, ALang, ACaption: string);
var
  Q: TMyQuery;
begin
  Q := TMyQuery.Create(nil);
  try
    Q.Connection := FConnection;

    Q.SQL.Text :=
      'insert into module_fields_lang ' +
      '(module_field_id, lang_code, caption) ' +
      'select id, :lang, :caption ' +
      'from module_fields ' +
      'where module_id=:module_id ' +
      'and field_name=:field_name ' +

      'on duplicate key update ' +
      'caption = values(caption)';

    Q.ParamByName('module_id').AsInteger := FModuleID;
    Q.ParamByName('field_name').AsString := AFieldName;
    Q.ParamByName('lang').AsString := ALang;
    Q.ParamByName('caption').AsString := ACaption;

    Q.ExecSQL;

  finally
    Q.Free;
  end;
end;

end.
