inherited fmroles: Tfmroles
  Caption = #1056#1086#1083#1110
  StyleElements = [seFont, seClient, seBorder]
  TextHeight = 15
  inherited Panel1: TPanel
    StyleElements = [seFont, seClient, seBorder]
  end
  inherited Panel2: TPanel
    StyleElements = [seFont, seClient, seBorder]
  end
  inherited Panel3: TPanel
    StyleElements = [seFont, seClient, seBorder]
    inherited Panel4: TPanel
      StyleElements = [seFont, seClient, seBorder]
    end
    inherited Panel5: TPanel
      StyleElements = [seFont, seClient, seBorder]
      inherited PgC: TPageControl
        inherited TabSheet2: TTabSheet
          inherited DBGrid1: TMyDBGrid
            Columns = <
              item
                Expanded = False
                FieldName = 'check'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Id'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'name'
                Title.Caption = #1056#1086#1083#1100
                Width = 200
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'description'
                Title.Caption = #1054#1087#1080#1089
                Width = 200
                Visible = True
              end>
          end
        end
      end
    end
  end
  inherited Query1: TMyQuery
    SQL.Strings = (
      'select * from roles')
    object Query1Id: TIntegerField
      FieldName = 'Id'
    end
    object Query1name: TStringField
      FieldName = 'name'
      Size = 255
    end
    object Query1description: TStringField
      FieldName = 'description'
      Size = 255
    end
    object Query1p_del: TBooleanField
      FieldName = 'p_del'
    end
  end
end
