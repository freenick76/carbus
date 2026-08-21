inherited fmsprav: Tfmsprav
  Caption = 'fmsprav'
  ClientHeight = 538
  ClientWidth = 1102
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1118
  ExplicitHeight = 602
  TextHeight = 15
  inherited PC: TPageControl
    Width = 1102
    Height = 432
    ExplicitWidth = 1100
    ExplicitHeight = 424
    inherited TabSheet1: TTabSheet
      ExplicitWidth = 1094
      ExplicitHeight = 402
    end
  end
  inherited Panel1: TPanel
    Width = 1102
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1100
    inherited ToolBar1: TToolBar
      Width = 1102
      ExplicitWidth = 1102
    end
  end
  inherited Panel2: TPanel
    Top = 473
    Width = 1102
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 465
    ExplicitWidth = 1100
    inherited StatusBar1: TStatusBar
      Width = 1100
      ExplicitWidth = 1098
    end
  end
  inherited Panel3: TPanel
    Width = 1102
    Height = 432
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1100
    ExplicitHeight = 424
    inherited Panel4: TPanel
      Height = 430
      StyleElements = [seFont, seClient, seBorder]
      ExplicitHeight = 422
    end
    inherited Panel5: TPanel
      Width = 1099
      Height = 430
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 1097
      ExplicitHeight = 422
      inherited PgC: TPageControl
        Width = 1097
        Height = 428
        ExplicitWidth = 1095
        ExplicitHeight = 420
        inherited TabSheet2: TTabSheet
          ExplicitWidth = 1089
          ExplicitHeight = 398
          inherited DBGrid1: TMyDBGrid
            Width = 1089
            Height = 398
            PopupMenu = PopupMenu1
            OnDblClick = DBGrid1DblClick
            Columns = <
              item
                Expanded = False
                FieldName = 'check'
                Title.Color = clBlack
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clBlack
                Title.Font.Height = -12
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'id'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'nazva'
                Title.Caption = #1053#1072#1079#1074#1072
                Visible = True
              end>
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
  end
  inherited Query1: TMyQuery
    object Query1id: TIntegerField
      FieldName = 'id'
    end
    object Query1nazva: TStringField
      FieldName = 'nazva'
      Size = 255
    end
    object Query1p_del: TIntegerField
      FieldName = 'p_del'
    end
  end
end
