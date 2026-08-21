unit MyDBGrid;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections,
  Vcl.DBGrids, Vcl.Grids, Vcl.Controls, Vcl.Graphics, Winapi.Windows;

type
  TCheckChangeEvent = procedure(Sender: TObject; const RowID: Integer; Checked: Boolean) of object;

  TMyDBGrid = class(TDBGrid)
  private
    FId_name:string;
    FListSelect: TList<Integer>;
    FOnCheckChange: TCheckChangeEvent;
    pr:integer;
    FTitleMouseDownX: Integer;
    FTitleMouseDownY: Integer;
    FTitleDragging: Boolean;
    function GetRowID: Integer;
    function readselectedIds:string;
    function list_to_zap(l:TArray<Integer>):string;
    function read_id:integer;
  protected
    procedure CellClick(Column: TColumn); override;
    procedure DrawColumnCell(const Rect: TRect; DataCol: Integer;
      Column: TColumn; State: TGridDrawState); override;
   procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
    X, Y: Integer); override;

   procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;

   procedure MouseUp(Button: TMouseButton; Shift: TShiftState;
    X, Y: Integer); override;

   procedure TitleClick(Column: TColumn); override;

  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    function IsRowChecked: Boolean;
    procedure SetRowChecked(Value: Boolean);
    procedure set_pr(pr_color:integer);
    procedure SelectAll;
    procedure ClearSelection;
    procedure InvertSelection;
    procedure SelectByIDs(const IDs: array of Integer);

    function GetSelectedIDs: TArray<Integer>;
    function SelectedCount: Integer;
    property Color_priznak: integer write set_pr ;
    property OnCheckChange: TCheckChangeEvent read FOnCheckChange write FOnCheckChange;
    property SelectedIDs: TArray<Integer> read GetSelectedIDs;
    property select_id: string read readselectedIds;
    property get_id: integer read read_id;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('mycomp', [TMyDBGrid]);
end;

{ TMyDBGrid }

constructor TMyDBGrid.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FListSelect := TList<Integer>.Create;
  Fid_name:='id';
  pr:=0;
end;

destructor TMyDBGrid.Destroy;
begin
  FListSelect.Free;
  inherited;
end;

 function TMyDBGrid.list_to_zap(l:TArray<Integer>):string;
 var s:string;
     i: integer;
 begin
  s:='(';
 for  I:=0 to length(l)-1 do
   s:=s+inttostr(l[i])+',' ;
   delete(s,length(s),1);
   s:=s+')';
   result:=s;
 end;

   function TMyDBGrid.read_id:integer;
   begin
     result:=self.DataSource.DataSet.FieldByName(FId_name).AsInteger;
   end;

  function TMyDBGrid.readselectedIds:string;
  begin
    result:=list_to_zap(SelectedIDs);
  end;
procedure TMyDBGrid.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  FTitleDragging := False;

  if Button = mbLeft then
  begin
    FTitleMouseDownX := X;
    FTitleMouseDownY := Y;
  end;

  inherited;
end;


procedure TMyDBGrid.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  if ssLeft in Shift then
  begin
    if (Abs(X - FTitleMouseDownX) > 4) or
       (Abs(Y - FTitleMouseDownY) > 4) then
      FTitleDragging := True;
  end;

  inherited;
end;

function TMyDBGrid.GetSelectedIDs: TArray<Integer>;
begin
  Result := FListSelect.ToArray;
end;

procedure TMyDBGrid.MouseUp(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited;

  if Button = mbLeft then
    FTitleDragging := False;
end;

procedure TMyDBGrid.TitleClick(Column: TColumn);
begin
  if FTitleDragging then
    Exit;
   inherited;
end;

function TMyDBGrid.GetRowID: Integer;
begin
  Result := -1;
  if Assigned(DataSource) and Assigned(DataSource.DataSet) and
     not DataSource.DataSet.IsEmpty then
  begin
    try
      Result := DataSource.DataSet.FieldByName(FId_name).AsInteger;
    except
      Result := -1;
    end;
  end;
end;

procedure TMyDBGrid.set_pr(pr_color: Integer);
begin
  pr:=pr_color;
end;

procedure TMyDBGrid.CellClick(Column: TColumn);
var
  RowID: Integer;
  Checked: Boolean;
begin
  inherited;

  if Assigned(Column) and (Column.FieldName = 'check') then
  begin
    RowID := GetRowID;
    if RowID = -1 then Exit;

    if FListSelect.Contains(RowID) then
    begin
      FListSelect.Remove(RowID);
      Checked := False;
    end
    else
    begin
      FListSelect.Add(RowID);
      Checked := True;
    end;

    if Assigned(FOnCheckChange) then
      FOnCheckChange(Self, RowID, Checked);

    Invalidate;
  end;
end;

function TMyDBGrid.IsRowChecked: Boolean;
begin
  Result := (GetRowID <> -1) and FListSelect.Contains(GetRowID);
end;

procedure TMyDBGrid.SetRowChecked(Value: Boolean);
var
  RowID: Integer;
begin
  RowID := GetRowID;
  if RowID = -1 then Exit;

  if Value then
  begin
    if not FListSelect.Contains(RowID) then
      FListSelect.Add(RowID);
  end
  else
    FListSelect.Remove(RowID);

  if Assigned(FOnCheckChange) then
    FOnCheckChange(Self, RowID, Value);

  Invalidate;
end;

procedure TMyDBGrid.SelectAll;
begin
  FListSelect.Clear;
  if Assigned(DataSource) and Assigned(DataSource.DataSet) then
  begin
    DataSource.DataSet.DisableControls;
    try
      DataSource.DataSet.First;
      while not DataSource.DataSet.Eof do
      begin
        FListSelect.Add(DataSource.DataSet.FieldByName(fid_name).AsInteger);
        DataSource.DataSet.Next;
      end;
    finally
      DataSource.DataSet.EnableControls;
    end;
  end;
  Invalidate;
end;

procedure TMyDBGrid.ClearSelection;
begin
  FListSelect.Clear;
  Invalidate;
end;

procedure TMyDBGrid.InvertSelection;
var
  Temp: TList<Integer>;
begin
  if not (Assigned(DataSource) and Assigned(DataSource.DataSet)) then Exit;

  Temp := TList<Integer>.Create;
  try
    DataSource.DataSet.DisableControls;
    try
      DataSource.DataSet.First;
      while not DataSource.DataSet.Eof do
      begin
        var ID := DataSource.DataSet.FieldByName(fid_name).AsInteger;
        if not FListSelect.Contains(ID) then
          Temp.Add(ID);
        DataSource.DataSet.Next;
      end;
    finally
      DataSource.DataSet.EnableControls;
    end;

    FListSelect.Clear;
    FListSelect.AddRange(Temp);
  finally
    Temp.Free;
  end;

  Invalidate;
end;

procedure TMyDBGrid.SelectByIDs(const IDs: array of Integer);
var
  ID: Integer;
begin
  FListSelect.Clear;
  for ID in IDs do
    FListSelect.Add(ID);
  Invalidate;
end;



function TMyDBGrid.SelectedCount: Integer;
begin
  Result := FListSelect.Count;
end;

procedure TMyDBGrid.DrawColumnCell(const Rect: TRect; DataCol: Integer;
  Column: TColumn; State: TGridDrawState);
var
  ID: Integer;
  Checked: Boolean;
  BgColor, FgColor: TColor;
begin
  inherited;

  if not Assigned(DataSource) or not Assigned(DataSource.DataSet) then Exit;

  try
    ID := DataSource.DataSet.FieldByName(fid_name).AsInteger;
    Checked := FListSelect.Contains(ID);

    // Цвета по умолчанию
    BgColor := clWindow;
    FgColor := clWindowText;

    // Выделение стандартное
    if gdSelected in State then
    begin
      BgColor := clHighlight;
      FgColor := clHighlightText;
    end
    else
    begin
      // Цвет по полю pr

        case pr of
          1: begin BgColor := clGreen; FgColor := clWhite; end;
          2: begin BgColor := clRed;   FgColor := clWhite; end;
          3: begin BgColor := clYellow; FgColor := clBlack; end;
          4: BgColor := RGB(255,220,230);
          5: BgColor := RGB(0,255,255);
          6: BgColor := RGB(127,255,212);
          7: BgColor := RGB(159,253,164);
          8: BgColor := RGB(137,252,243);
          9: BgColor := RGB(141,252,177);
          10: BgColor := RGB(238,224,229);
        end;


      // Если выбран через чекбокс — подсветка
      if Checked then  begin
        BgColor := RGB($CC,$CC,$99);
        pr:=0;
      end;
    end;

    Canvas.Brush.Color := BgColor;
    Canvas.Font.Color := FgColor;

    // Чекбокс в колонке check
    if Assigned(Column) and (Column.FieldName = 'check') then
    begin
      var R := Rect;
      InflateRect(R, -2, -2);
      if Checked then
        DrawFrameControl(Canvas.Handle, R, DFC_BUTTON, DFCS_BUTTONCHECK or DFCS_CHECKED)
      else
        DrawFrameControl(Canvas.Handle, R, DFC_BUTTON, DFCS_BUTTONCHECK);
    end
    else
      DefaultDrawColumnCell(Rect, DataCol, Column, State);

  except
    on E: Exception do
      OutputDebugString(PChar('DrawColumnCell error: ' + E.Message));
  end;
end;
end.
