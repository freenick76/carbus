inherited fmmoduli: Tfmmoduli
  Caption = 'fmmoduli'
  StyleElements = [seFont, seClient, seBorder]
  OnCreate = FormCreate
  TextHeight = 15
  inherited PC: TPageControl
    Height = 303
    ExplicitHeight = 295
    inherited TabSheet1: TTabSheet
      ExplicitHeight = 273
    end
  end
  inherited Panel1: TPanel
    StyleElements = [seFont, seClient, seBorder]
  end
  inherited Panel2: TPanel
    Top = 344
    Height = 237
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 336
    ExplicitWidth = 1085
    ExplicitHeight = 237
    inherited StatusBar1: TStatusBar
      Top = 217
      ExplicitTop = 217
    end
    object DBGr_module_fields: TMyDBGrid
      Left = 1
      Top = 1
      Width = 1085
      Height = 216
      Align = alClient
      DataSource = DS_modules_field
      PopupMenu = PopupMenu2
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
    end
  end
  inherited Panel3: TPanel
    Height = 303
    StyleElements = [seFont, seClient, seBorder]
    ExplicitHeight = 295
    inherited Panel4: TPanel
      Height = 301
      StyleElements = [seFont, seClient, seBorder]
      ExplicitHeight = 293
    end
    inherited Panel5: TPanel
      Height = 301
      StyleElements = [seFont, seClient, seBorder]
      ExplicitHeight = 293
      inherited PgC: TPageControl
        Height = 299
        ExplicitHeight = 291
        inherited TabSheet2: TTabSheet
          ExplicitHeight = 269
          inherited DBGrid1: TMyDBGrid
            Height = 269
          end
        end
      end
    end
  end
  inherited ActionList1: TActionList
    inherited insert_act: TAction
      OnExecute = insert_actExecute
    end
    inherited edit_act: TAction
      OnExecute = edit_actExecute
    end
    object title_name: TAction
      Caption = #1047#1072#1075#1086#1083#1086#1074#1086#1082
      Hint = #1047#1072#1075#1086#1083#1086#1074#1086#1082
      OnExecute = title_nameExecute
    end
    object in_grid: TAction
      Caption = #1042#1110#1076#1086#1073#1088#1072#1078#1072#1090#1080'/'#1053#1077' '#1074#1110#1076#1086#1073#1088#1072#1078#1072#1090#1080
      OnExecute = in_gridExecute
    end
    object Calc_field: TAction
      Caption = 'Calc field'
      OnExecute = Calc_fieldExecute
    end
  end
  inherited Query1: TMyQuery
    SQL.Strings = (
      'select * from modules')
    AfterScroll = Query1AfterScroll
    Left = 120
  end
  object Q_modules_field: TMyQuery
    SQL.Strings = (
      '')
    Left = 248
    Top = 448
    object Q_modules_fieldcheck: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'check'
      Calculated = True
    end
  end
  object DS_modules_field: TMyDataSource
    DataSet = Q_modules_field
    Left = 512
    Top = 416
  end
  object PopupMenu2: TPopupMenu
    Left = 704
    Top = 424
    object N10: TMenuItem
      Action = title_name
    end
    object N11: TMenuItem
      Action = in_grid
    end
    object Calcfield1: TMenuItem
      Action = Calc_field
    end
  end
end
