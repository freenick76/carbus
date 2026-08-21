unit uAccessManager;

interface

uses
  System.SysUtils,
  System.Generics.Collections,MemDS, DBAccess, MyAccess, Data.DB,Winapi.Messages,dbmodul,Vcl.ActnList;

  type
  TActionAccessMode = (
    aamDisable,
    aamHide
  );

  type
  TAccessManager = class
  private
    FUserID: Integer;
    FSourceConnection :TMyConnection ;
    // Роли пользователя
    FRoles: TList<Integer>;

    // Доступные пользователю модули:
    // key = modules.code, value = modules.id
    FModules: TDictionary<string, Integer>;

    // Разрешенные Action.
    // Пока key = modules.code + '.' + actions.name
  // Только разрешённые пользователю
    FActions: TDictionary<string, Integer>;
// все
    FModuleActions: TDictionary<string, Integer>;




    function MakeActionKey(
      const AModuleCode: string;
      const AActionName: string
    ): string;

  public
    constructor Create(AUserID: Integer;ASourceConnection: TMyConnection);
    destructor Destroy; override;
   procedure Load;
   procedure LoadRoles(AConnection: TMyConnection);
   procedure LoadModules(AConnection: TMyConnection);
   procedure LoadActions(AConnection: TMyConnection);
   procedure LoadModuleActions(AConnection: TMyConnection);
   function CanOpenModule(const AModuleCode: string): Boolean;
   function CanAction(const AModuleCode, AActionName: string): Boolean;
   procedure Clear;
   procedure SetupActions(const AModuleCode: string;AActionList: TActionList;AMode: TActionAccessMode = aamDisable);
   function IsManagedAction(const AModuleCode,AActionName: string): Boolean;
  end;

implementation

constructor TAccessManager.Create(AUserID: Integer;ASourceConnection: TMyConnection);
begin
  inherited Create;

  FUserID := AUserID;
  FSourceConnection:=ASourceConnection;
  FRoles := TList<Integer>.Create;
  FModules := TDictionary<string, Integer>.Create;
  FModuleActions := TDictionary<string, Integer>.Create;
  FActions := TDictionary<string, Integer>.Create;
  load;
 end;

destructor TAccessManager.Destroy;
begin
  FActions.Free;
  FModules.Free;
  FRoles.Free;
  FModuleActions.Free;
  inherited;
end;

procedure TAccessManager.Clear;
begin
  FRoles.Clear;
  FModules.Clear;
  FActions.Clear;
end;

function TAccessManager.MakeActionKey(
  const AModuleCode: string;
  const AActionName: string
): string;
begin
  Result :=
    LowerCase(Trim(AModuleCode)) + '.' +
    LowerCase(Trim(AActionName));
end;

procedure TAccessManager.Load;
var
  Con: TMyConnection;
begin
  Clear;

  Con :=fmdbmodul.CreateWorkerConnection(FSourceConnection);
  try
    Con.Connect;

    LoadRoles(Con);
    LoadModules(Con);
    LoadActions(Con);
    LoadModuleActions(Con);
  finally
    Con.Free;
  end;
end;

procedure TAccessManager.LoadRoles(AConnection: TMyConnection);
var
  Q: TMyQuery;
begin
  Q := TMyQuery.Create(nil);
  try
    Q.Connection := AConnection;

    Q.SQL.Text :=
      'select distinct roles_id ' +
      'from user_roles ' +
      'where user_id=:user_id and p_del=0';

    Q.ParamByName('user_id').AsInteger := FUserID;
    Q.Open;

    while not Q.Eof do
    begin
      FRoles.Add(Q.FieldByName('roles_id').AsInteger);
      Q.Next;
    end;
  finally
    Q.Free;
  end;
end;

 procedure TAccessManager.LoadModules(AConnection: TMyConnection);
var
  Q: TMyQuery;
  Code: string;
begin
  Q := TMyQuery.Create(nil);
  try
    Q.Connection := AConnection;

    Q.SQL.Text :=
      'select distinct m.id, m.code ' +
      'from user_roles ur ' +
      'join modules_roles mr on mr.id_roles=ur.roles_id ' +
      '  and mr.p_del=0 ' +
      'join modules m on m.id=mr.id_moduls ' +
      'where ur.user_id=:user_id ' +
      '  and ur.p_del=0 ' +
      '  and m.p_del=0 ' +
      '  and m.is_active=1';

    Q.ParamByName('user_id').AsInteger := FUserID;
    Q.Open;

    while not Q.Eof do
    begin
      Code := LowerCase(Trim(Q.FieldByName('code').AsString));

      FModules.AddOrSetValue(
        Code,
        Q.FieldByName('id').AsInteger
      );

      Q.Next;
    end;
  finally
    Q.Free;
  end;
end;

procedure TAccessManager.LoadActions(AConnection: TMyConnection);
var
  Q: TMyQuery;
  Key: string;
begin
  Q := TMyQuery.Create(nil);
  try
    Q.Connection := AConnection;

    Q.SQL.Text :=
      'select distinct ' +
      '  am.id as action_module_id, ' +
      '  a.id as action_id, ' +
      '  a.name as action_name, ' +
      '  m.code as module_code ' +

      'from user_roles ur ' +

      'join modules_roles_actions mra ' +
      '  on mra.id_roles=ur.roles_id ' +
      '  and mra.p_del=0 ' +

      'join actions_modules am ' +
      '  on am.id=mra.id_actions_moduls ' +
      '  and am.p_del=0 ' +

      'join modules m ' +
      '  on m.id=am.module_id ' +
      '  and m.p_del=0 ' +
      '  and m.is_active=1 ' +

      'join actions a ' +
      '  on a.id=am.action_id ' +
      '  and a.p_del=0 ' +

      'join modules_roles mr ' +
      '  on mr.id_roles=ur.roles_id ' +
      '  and mr.id_moduls=am.module_id ' +
      '  and mr.p_del=0 ' +

      'where ur.user_id=:user_id ' +
      '  and ur.p_del=0 ' +

      'and not exists (' +
      '  select 1 ' +
      '  from exception_roles_actions era ' +
      '  where era.id_user=ur.user_id ' +
      '    and era.id_actions_moduls=am.id ' +
      '    and era.p_del=0' +
      ')';

    Q.ParamByName('user_id').AsInteger := FUserID;
    Q.Open;

    while not Q.Eof do
    begin
      Key := MakeActionKey(
        Q.FieldByName('module_code').AsString,
        Q.FieldByName('action_name').AsString
      );

      FActions.AddOrSetValue(
        Key,
        Q.FieldByName('action_module_id').AsInteger
      );

      Q.Next;
    end;

  finally
    Q.Free;
  end;
end;

function TAccessManager.CanOpenModule(
  const AModuleCode: string
): Boolean;
begin
  Result := FModules.ContainsKey(
    LowerCase(Trim(AModuleCode))
  );
end;

function TAccessManager.CanAction(
  const AModuleCode,
        AActionName: string
): Boolean;
begin
  Result := FActions.ContainsKey(
    MakeActionKey(
      AModuleCode,
      AActionName
    )
  );
end;

procedure TAccessManager.SetupActions(
  const AModuleCode: string;
  AActionList: TActionList;
  AMode: TActionAccessMode
);
var
  I: Integer;
  A: TCustomAction;
  Allowed: Boolean;
begin
  if AActionList = nil then
    Exit;

  for I := 0 to AActionList.ActionCount - 1 do
  begin
    if not (AActionList.Actions[I] is TCustomAction) then
      Continue;

    A := TCustomAction(AActionList.Actions[I]);

    // Action не зарегистрирован в actions_modules:
    // система прав его не трогает
    if not IsManagedAction(
      AModuleCode,
      A.Name
    ) then
      Continue;

    Allowed := CanAction(
      AModuleCode,
      A.Name
    );

    case AMode of
      aamDisable:
        begin
          A.Visible := True;
          A.Enabled := Allowed;
        end;

      aamHide:
        begin
          A.Visible := Allowed;
          A.Enabled := Allowed;
        end;
    end;
  end;
end;

procedure TAccessManager.LoadModuleActions(AConnection: TMyConnection);
var
  Q: TMyQuery;
  Key: string;
begin
  Q := TMyQuery.Create(nil);
  try
    Q.Connection := AConnection;

    Q.SQL.Text :=
      'select ' +
      '  am.id as action_module_id, ' +
      '  m.code as module_code, ' +
      '  a.name as action_name ' +
      'from actions_modules am ' +
      'join modules m on m.id=am.module_id ' +
      'join actions a on a.id=am.action_id ' +
      'where am.p_del=0 ' +
      '  and m.p_del=0 ' +
      '  and m.is_active=1 ' +
      '  and a.p_del=0';

    Q.Open;

    while not Q.Eof do
    begin
      Key := MakeActionKey(
        Q.FieldByName('module_code').AsString,
        Q.FieldByName('action_name').AsString
      );

      FModuleActions.AddOrSetValue(
        Key,
        Q.FieldByName('action_module_id').AsInteger
      );

      Q.Next;
    end;

  finally
    Q.Free;
  end;
end;

function TAccessManager.IsManagedAction(
  const AModuleCode,
        AActionName: string
): Boolean;
begin
  Result := FModuleActions.ContainsKey(
    MakeActionKey(
      AModuleCode,
      AActionName
    )
  );
end;

end.
