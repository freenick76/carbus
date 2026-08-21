inherited fmmashini: Tfmmashini
  Caption = #1052#1072#1096#1080#1085#1080
  StyleElements = [seFont, seClient, seBorder]
  TextHeight = 15
  inherited PC: TPageControl
    Height = 463
    ExplicitHeight = 455
    inherited TabSheet1: TTabSheet
      ExplicitHeight = 433
    end
  end
  inherited Panel1: TPanel
    StyleElements = [seFont, seClient, seBorder]
  end
  inherited Panel2: TPanel
    Top = 504
    Height = 77
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 496
    ExplicitHeight = 77
    inherited StatusBar1: TStatusBar
      Top = 57
      ExplicitTop = 57
    end
  end
  inherited Panel3: TPanel
    Height = 463
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1085
    ExplicitHeight = 455
    inherited Panel4: TPanel
      Height = 461
      StyleElements = [seFont, seClient, seBorder]
      ExplicitHeight = 453
      inherited Tree: TTreeView
        Height = 459
        ExplicitHeight = 451
      end
    end
    inherited Panel5: TPanel
      Height = 461
      StyleElements = [seFont, seClient, seBorder]
      ExplicitHeight = 453
      inherited PgC: TPageControl
        Height = 459
        ExplicitHeight = 451
        inherited TabSheet2: TTabSheet
          ExplicitHeight = 429
          inherited DBGrid1: TMyDBGrid
            Top = 256
            Height = 173
            Align = alBottom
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
                Width = 30
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Id'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'nazva'
                Title.Caption = #1053#1072#1079#1074#1072
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'data_p'
                Title.Caption = #1044#1072#1090#1072' '#1079#1072#1111#1079#1076#1091' '
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'gonshik'
                Title.Caption = #1055#1088#1080#1075#1085#1072#1074
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'vinkod'
                Title.Caption = #1042#1110#1085#1082#1086#1076
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'dni'
                Title.Caption = #1044#1085#1110
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'data_rozrahunku'
                Title.Caption = #1044#1072#1090#1072' '#1088#1086#1079#1088#1072#1093#1091#1085#1082#1091
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'data_p_rozboru'
                Title.Caption = #1055#1086#1095#1072#1090#1086#1082' '#1088#1086#1079#1073#1086#1088#1091
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'data_k_rozboru'
                Title.Caption = #1047#1072#1082#1110#1085#1095#1077#1085#1085#1103' '#1088#1086#1079#1073#1086#1088#1091
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'dvigun'
                Title.Caption = #1044#1074#1080#1075#1091#1085
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'korobka'
                Title.Caption = #1050#1086#1088#1086#1073#1082#1072
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'mark_dv'
                Title.Caption = #1052#1072#1088#1082#1072' '#1076#1074#1080#1075#1091#1085#1072
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'farba'
                Title.Caption = #1060#1072#1088#1073#1072
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'kolir'
                Title.Caption = #1050#1086#1083#1110#1088
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'probig'
                Title.Caption = #1055#1088#1086#1073#1110#1075
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'primitka'
                Title.Caption = #1055#1088#1080#1084#1110#1090#1082#1072
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'rul'
                Title.Caption = #1056#1091#1083#1100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'rik'
                Title.Caption = #1056#1110#1082
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'rest'
                Title.Caption = #1056#1077#1089#1090'/'#1044#1086#1088#1077#1089#1090
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'vartist_dol'
                Title.Caption = #1042#1072#1088#1090#1110#1089#1090#1100' $'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'vartist_gr'
                Title.Caption = #1042#1072#1088#1090#1110#1089#1090#1100' '#1075#1088#1085'.'
                Visible = True
              end>
          end
        end
      end
    end
  end
  inherited Query1: TMyQuery
    SQL.Strings = (
      'Select * from dov_mash where id=1')
    object Query1Id: TIntegerField
      FieldName = 'Id'
    end
    object Query1id_riven: TSmallintField
      FieldName = 'id_riven'
    end
    object Query1p_del: TShortintField
      FieldName = 'p_del'
    end
    object Query1data_p: TDateField
      FieldName = 'data_p'
    end
    object Query1id_user_v: TShortintField
      FieldName = 'id_user_v'
    end
    object Query1id_user_e: TShortintField
      FieldName = 'id_user_e'
    end
    object Query1data_v: TDateField
      FieldName = 'data_v'
    end
    object Query1data_e: TDateField
      FieldName = 'data_e'
    end
    object Query1time_v: TTimeField
      FieldName = 'time_v'
    end
    object Query1time_e: TTimeField
      FieldName = 'time_e'
    end
    object Query1gonshik: TStringField
      FieldName = 'gonshik'
      Size = 100
    end
    object Query1id_gonshik: TSmallintField
      FieldName = 'id_gonshik'
    end
    object Query1nazva: TStringField
      FieldName = 'nazva'
      Size = 150
    end
    object Query1vartist_gr: TFloatField
      FieldName = 'vartist_gr'
    end
    object Query1vartist_dol: TFloatField
      FieldName = 'vartist_dol'
    end
    object Query1id_pidrozdil: TShortintField
      FieldName = 'id_pidrozdil'
    end
    object Query1pr_zal: TShortintField
      FieldName = 'pr_zal'
    end
    object Query1zal_vartist: TFloatField
      FieldName = 'zal_vartist'
    end
    object Query1data_poch_zal: TDateField
      FieldName = 'data_poch_zal'
    end
    object Query1primitka: TStringField
      FieldName = 'primitka'
      Size = 255
    end
    object Query1dni: TShortintField
      FieldName = 'dni'
    end
    object Query1data_r: TDateField
      FieldName = 'data_r'
    end
    object Query1dvigun: TStringField
      FieldName = 'dvigun'
    end
    object Query1rest: TStringField
      FieldName = 'rest'
      Size = 10
    end
    object Query1rul: TStringField
      FieldName = 'rul'
      Size = 10
    end
    object Query1vinkod: TStringField
      FieldName = 'vinkod'
      Size = 30
    end
    object Query1farba: TStringField
      FieldName = 'farba'
      Size = 100
    end
    object Query1mark_dv: TStringField
      FieldName = 'mark_dv'
      Size = 100
    end
    object Query1kompl: TStringField
      FieldName = 'kompl'
      Size = 15
    end
    object Query1posilannya: TStringField
      FieldName = 'posilannya'
      Size = 100
    end
    object Query1rik: TStringField
      FieldName = 'rik'
      Size = 4
    end
    object Query1kolir: TStringField
      FieldName = 'kolir'
      Size = 100
    end
    object Query1data_p_rozboru: TDateField
      FieldName = 'data_p_rozboru'
    end
    object Query1data_k_rozboru: TDateField
      FieldName = 'data_k_rozboru'
    end
    object Query1remont_gr: TFloatField
      FieldName = 'remont_gr'
    end
    object Query1remont_d: TFloatField
      FieldName = 'remont_d'
    end
    object Query1probig: TStringField
      FieldName = 'probig'
    end
    object Query1diz_benz: TStringField
      FieldName = 'diz_benz'
      Size = 10
    end
    object Query1infosait: TStringField
      FieldName = 'infosait'
    end
    object Query1start_cina: TFloatField
      FieldName = 'start_cina'
    end
    object Query1zvit: TShortintField
      FieldName = 'zvit'
    end
    object Query1korobka: TStringField
      FieldName = 'korobka'
      Size = 50
    end
    object Query1tip_kuzova: TStringField
      FieldName = 'tip_kuzova'
      Size = 50
    end
    object Query1tip_privoda: TStringField
      FieldName = 'tip_privoda'
      Size = 50
    end
    object Query1data_rozrahunku: TDateField
      FieldName = 'data_rozrahunku'
    end
    object Query1magazin: TShortintField
      FieldName = 'magazin'
    end
  end
end
