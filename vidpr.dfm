inherited fmvidpr: Tfmvidpr
  Caption = #1055#1077#1088#1077#1083#1110#1082
  ClientHeight = 642
  ClientWidth = 1105
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1121
  ExplicitHeight = 706
  TextHeight = 15
  inherited PC: TPageControl
    Top = 81
    Width = 1105
    Height = 361
    ExplicitTop = 81
    ExplicitWidth = 1103
    ExplicitHeight = 353
    inherited TabSheet1: TTabSheet
      ExplicitWidth = 1097
      ExplicitHeight = 331
    end
  end
  inherited Panel1: TPanel
    Width = 1105
    Height = 81
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 0
    ExplicitWidth = 1103
    ExplicitHeight = 81
    object Label1: TLabel [0]
      Left = 7
      Top = 35
      Width = 92
      Height = 15
      Caption = #1057#1091#1084#1072' '#1076#1086#1082#1091#1084#1077#1085#1090#1072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel [1]
      Left = 112
      Top = 35
      Width = 36
      Height = 15
      Caption = 'Label1'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel [2]
      Left = 368
      Top = 29
      Width = 34
      Height = 15
      Caption = 'Label1'
    end
    object DBText1: TDBText [3]
      Left = 328
      Top = 56
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'suputka2'
      DataSource = DataSource1
    end
    object DBText2: TDBText [4]
      Left = 664
      Top = 3
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'id_vidpravki'
      DataSource = DataSource1
    end
    object Edit1: TEdit
      Left = 368
      Top = 0
      Width = 257
      Height = 23
      TabOrder = 1
    end
  end
  inherited Panel2: TPanel
    Top = 442
    Width = 1105
    Height = 200
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 434
    ExplicitWidth = 1103
    ExplicitHeight = 200
    inherited StatusBar1: TStatusBar
      Top = 180
      Width = 1103
      ExplicitTop = 180
      ExplicitWidth = 1101
    end
    object Panel6: TPanel
      Left = 802
      Top = 1
      Width = 302
      Height = 179
      Align = alRight
      TabOrder = 1
      ExplicitLeft = 800
      object Panel8: TPanel
        Left = 1
        Top = 1
        Width = 32
        Height = 177
        Align = alLeft
        TabOrder = 0
        object SpeedButton1: TSpeedButton
          Left = 3
          Top = 90
          Width = 23
          Height = 22
          Caption = '<'
        end
      end
      object Panel9: TPanel
        Left = 264
        Top = 1
        Width = 37
        Height = 177
        Align = alRight
        TabOrder = 1
        object SpeedButton3: TSpeedButton
          Left = 8
          Top = 90
          Width = 23
          Height = 22
          Caption = '>'
        end
      end
      object Panel10: TPanel
        Left = 33
        Top = 1
        Width = 231
        Height = 177
        Align = alClient
        TabOrder = 2
        object Image1: TImage
          Left = 1
          Top = 1
          Width = 229
          Height = 175
          Align = alClient
          ExplicitLeft = 6
          ExplicitTop = 4
          ExplicitWidth = 105
          ExplicitHeight = 105
        end
      end
    end
    object Panel7: TPanel
      Left = 1
      Top = 1
      Width = 801
      Height = 179
      Align = alClient
      TabOrder = 2
      ExplicitWidth = 799
      object DBText3: TDBText
        Left = 11
        Top = 5
        Width = 41
        Height = 15
        AutoSize = True
        DataField = 'Id'
        DataSource = DataSource1
      end
      object DBText4: TDBText
        Left = 91
        Top = 5
        Width = 41
        Height = 15
        AutoSize = True
        DataField = 'id_ruh_vid'
        DataSource = DataSource1
      end
      object DBText5: TDBText
        Left = 85
        Top = 30
        Width = 60
        Height = 23
        AutoSize = True
        DataField = 'komirka'
        DataSource = DataSource1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 6
        Top = 28
        Width = 63
        Height = 23
        Caption = #1050#1086#1084#1110#1088#1082#1072
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 11
        Top = 70
        Width = 53
        Height = 23
        Caption = #1053#1086#1084#1077#1088
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label6: TLabel
        Left = 232
        Top = 5
        Width = 109
        Height = 23
        Caption = #1053#1086#1084#1077#1088' '#1089#1082#1083#1072#1076
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBText6: TDBText
        Left = 80
        Top = 70
        Width = 60
        Height = 23
        AutoSize = True
        DataField = 'nomer'
        DataSource = DataSource1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object DBText7: TDBText
        Left = 358
        Top = 5
        Width = 67
        Height = 23
        AutoSize = True
        DataField = 'komirka'
        DataSource = DataSource1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label7: TLabel
        Left = 232
        Top = 34
        Width = 145
        Height = 23
        Caption = #1044#1086#1076#1072#1090#1082#1086#1074#1110' '#1082#1086#1084#1110#1088#1082#1080
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Memo1: TMemo
        Left = 232
        Top = 63
        Width = 201
        Height = 110
        Lines.Strings = (
          'Memo1')
        TabOrder = 0
      end
    end
  end
  inherited Panel3: TPanel
    Top = 81
    Width = 1105
    Height = 361
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 81
    ExplicitWidth = 1103
    ExplicitHeight = 353
    inherited Panel4: TPanel
      Height = 359
      StyleElements = [seFont, seClient, seBorder]
      ExplicitHeight = 351
    end
    inherited Panel5: TPanel
      Width = 1102
      Height = 359
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 1100
      ExplicitHeight = 351
      inherited PgC: TPageControl
        Width = 1100
        Height = 357
        ExplicitWidth = 1098
        ExplicitHeight = 349
        inherited TabSheet2: TTabSheet
          ExplicitWidth = 1092
          ExplicitHeight = 327
          inherited DBGrid1: TMyDBGrid
            Width = 1092
            Height = 327
            Columns = <
              item
                Expanded = False
                FieldName = 'check'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Id'
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'nazva'
                Title.Caption = #1047#1072#1087#1095#1072#1089#1090#1080#1085#1072
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Width = 250
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'artikul'
                Title.Caption = #1040#1088#1090#1080#1082#1091#1083
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'komirka'
                Title.Caption = #1050#1086#1084#1110#1088#1082#1072
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'nazva_chek'
                Title.Caption = #1053#1072#1079#1074#1072' '#1095#1077#1082
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Width = 150
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'model'
                Title.Caption = #1052#1086#1076#1077#1083#1100
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Width = 200
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'avto'
                Title.Caption = #1052#1072#1096#1080#1085#1072
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'kil'
                Title.Caption = #1050'-'#1090#1100
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'cina'
                Title.Caption = #1062#1110#1085#1072
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'cina_dolar'
                Title.Caption = #1062#1110#1085#1072' $'
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'cina_aparat'
                Title.Caption = #1062#1110#1085#1072' '#1072#1087#1072#1088#1072#1090
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'summa'
                Title.Caption = #1057#1091#1084#1072
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'summa_dolar'
                Title.Caption = #1057#1091#1084#1072' $'
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'summa_aparat'
                Title.Caption = #1057#1091#1084#1072' '#1072#1087#1072#1088#1072#1090
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'znijka_gr'
                Title.Caption = #1047#1085#1080#1078#1082#1072' '#1075#1088#1085'.'
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'znijka_d'
                Title.Caption = #1047#1085#1080#1078#1082#1072' $'
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'primitka'
                Title.Caption = #1055#1088#1080#1084#1110#1090#1082#1072
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Width = 300
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'data'
                Title.Caption = #1044#1072#1090#1072
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'data_v'
                Title.Caption = #1044#1072#1090#1072' '#1089#1090#1074'.'
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'data_ed'
                Title.Caption = #1044#1072#1090#1072' '#1088#1077#1076#1072#1075'.'
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'time_v'
                Title.Caption = #1063#1072#1089' '#1089#1090#1074'.'
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'time_ed'
                Title.Caption = #1063#1072#1089' '#1088#1077#1076'.'
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'druk_chek'
                Title.Caption = #1044#1088#1091#1082' '#1095#1077#1082#1072
                Title.Font.Charset = DEFAULT_CHARSET
                Title.Font.Color = clYellow
                Title.Font.Height = -17
                Title.Font.Name = 'Segoe UI'
                Title.Font.Style = []
                Visible = True
              end>
          end
        end
      end
    end
  end
  inherited Query1: TMyQuery
    SQL.Strings = (
      
        'select a.*,b.nazva as zapch ,c.nazva as avto,d.nazva as pr_posl,' +
        'e.nazva as tip_poslugi ,f.nomer,f.nomer_sklad'
      ' from  avto c ,zapch_v a '
      ' left join zapch b on b.id =a.id_zapch '
      ' left join pr_poslugi d on a.id_pr_poslugi=d.id and d.p_del=0 '
      ' left join tip_poslugi e on a.id_tip_poslugi=e.id and e.p_del=0 '
      ' left join kartki f on a.src=f.nomer '
      
        ' where a.p_del=0 and b.p_del=0 and c.p_del=0 and c.p_del=0 and a' +
        '.id_mashini=c.id  and a.id=1')
    OnCalcFields = Query1CalcFields
    object Query1Id: TIntegerField
      FieldName = 'Id'
    end
    object Query1nazva: TStringField
      FieldName = 'nazva'
      Size = 255
    end
    object Query1p_del: TShortintField
      FieldName = 'p_del'
    end
    object Query1id_mashini: TIntegerField
      FieldName = 'id_mashini'
    end
    object Query1id_vidpravki: TIntegerField
      FieldName = 'id_vidpravki'
    end
    object Query1cina: TFloatField
      FieldName = 'cina'
    end
    object Query1id_zapch: TIntegerField
      FieldName = 'id_zapch'
    end
    object Query1id_user_v: TShortintField
      FieldName = 'id_user_v'
    end
    object Query1id_user_ed: TShortintField
      FieldName = 'id_user_ed'
    end
    object Query1data: TDateField
      FieldName = 'data'
    end
    object Query1data_v: TDateField
      FieldName = 'data_v'
    end
    object Query1data_ed: TDateField
      FieldName = 'data_ed'
    end
    object Query1time: TTimeField
      FieldName = 'time'
    end
    object Query1time_v: TTimeField
      FieldName = 'time_v'
    end
    object Query1time_ed: TTimeField
      FieldName = 'time_ed'
    end
    object Query1kil: TFloatField
      FieldName = 'kil'
    end
    object Query1summa: TFloatField
      FieldName = 'summa'
    end
    object Query1povern: TShortintField
      FieldName = 'povern'
    end
    object Query1cina_dolar: TFloatField
      FieldName = 'cina_dolar'
    end
    object Query1summa_dolar: TFloatField
      FieldName = 'summa_dolar'
    end
    object Query1pomitka: TShortintField
      FieldName = 'pomitka'
    end
    object Query1id_povern: TIntegerField
      FieldName = 'id_povern'
    end
    object Query1id_user_mash: TShortintField
      FieldName = 'id_user_mash'
    end
    object Query1date_mash: TDateField
      FieldName = 'date_mash'
    end
    object Query1time_mash: TTimeField
      FieldName = 'time_mash'
    end
    object Query1nazva_chek: TStringField
      FieldName = 'nazva_chek'
      Size = 255
    end
    object Query1primitka: TStringField
      FieldName = 'primitka'
      Size = 255
    end
    object Query1src: TIntegerField
      FieldName = 'src'
    end
    object Query1artikul: TStringField
      FieldName = 'artikul'
      Size = 22
    end
    object Query1komirka: TStringField
      FieldName = 'komirka'
      Size = 30
    end
    object Query1dst: TIntegerField
      FieldName = 'dst'
    end
    object Query1id_ruh_vid: TIntegerField
      FieldName = 'id_ruh_vid'
    end
    object Query1id_mashini_vidatok: TSmallintField
      FieldName = 'id_mashini_vidatok'
    end
    object Query1cina_aparat: TFloatField
      FieldName = 'cina_aparat'
    end
    object Query1summa_aparat: TFloatField
      FieldName = 'summa_aparat'
    end
    object Query1druk_chek: TShortintField
      FieldName = 'druk_chek'
    end
    object Query1znijka_gr: TFloatField
      FieldName = 'znijka_gr'
    end
    object Query1znijka_d: TFloatField
      FieldName = 'znijka_d'
    end
    object Query1model: TStringField
      FieldName = 'model'
      Size = 100
    end
    object Query1pr_new_mash: TShortintField
      FieldName = 'pr_new_mash'
    end
    object Query1id_pr_poslugi: TShortintField
      FieldName = 'id_pr_poslugi'
    end
    object Query1id_tip_poslugi: TShortintField
      FieldName = 'id_tip_poslugi'
    end
    object Query1rozbivka: TShortintField
      FieldName = 'rozbivka'
    end
    object Query1zavdatok: TFloatField
      FieldName = 'zavdatok'
    end
    object Query1id_riven: TIntegerField
      FieldName = 'id_riven'
    end
    object Query1id_maket_zapch: TSmallintField
      FieldName = 'id_maket_zapch'
    end
    object Query1id_rod_maket_zapch: TSmallintField
      FieldName = 'id_rod_maket_zapch'
    end
    object Query1rozkomplekt: TShortintField
      FieldName = 'rozkomplekt'
    end
    object Query1id_rod_kartki: TIntegerField
      FieldName = 'id_rod_kartki'
    end
    object Query1suputka: TShortintField
      FieldName = 'suputka'
    end
    object Query1scan: TShortintField
      FieldName = 'scan'
    end
    object Query1barkod_k: TStringField
      FieldName = 'barkod_k'
      Size = 13
    end
    object Query1barkod_pr: TStringField
      FieldName = 'barkod_pr'
      Size = 13
    end
    object Query1dvigun: TShortintField
      FieldName = 'dvigun'
    end
    object Query1weight: TStringField
      FieldName = 'weight'
      Size = 10
    end
    object Query1height: TStringField
      FieldName = 'height'
      Size = 10
    end
    object Query1width: TStringField
      FieldName = 'width'
      Size = 10
    end
    object Query1length: TStringField
      FieldName = 'length'
      Size = 10
    end
    object Query1znyati_rozkomplekt: TShortintField
      FieldName = 'znyati_rozkomplekt'
    end
    object Query1perevirka_pak: TShortintField
      FieldName = 'perevirka_pak'
    end
    object Query1zapch: TStringField
      FieldName = 'zapch'
      Size = 255
    end
    object Query1avto: TStringField
      FieldName = 'avto'
      Size = 50
    end
    object Query1pr_posl: TStringField
      FieldName = 'pr_posl'
      Size = 10
    end
    object Query1tip_poslugi: TStringField
      FieldName = 'tip_poslugi'
      Size = 100
    end
    object Query1nomer: TStringField
      FieldName = 'nomer'
      Size = 25
    end
    object Query1nomer_sklad: TStringField
      FieldName = 'nomer_sklad'
      Size = 30
    end
    object Query1suputka2: TStringField
      FieldKind = fkCalculated
      FieldName = 'suputka2'
      Calculated = True
    end
  end
  object Query11: TMyQuery
    Connection = fmdbmodul.Myfoto
    SQL.Strings = (
      'select * from foto where id=1')
    Left = 1011
    Top = 484
    object Query11Id: TIntegerField
      FieldName = 'Id'
    end
    object Query11id_kartki: TIntegerField
      FieldName = 'id_kartki'
    end
    object Query11foto: TBlobField
      FieldName = 'foto'
    end
    object Query11p_del: TShortintField
      FieldName = 'p_del'
    end
    object Query11pn: TSmallintField
      FieldName = 'pn'
    end
    object Query11data_zm: TDateField
      FieldName = 'data_zm'
    end
    object Query11time_zm: TTimeField
      FieldName = 'time_zm'
    end
    object Query11dt_zm: TDateTimeField
      FieldName = 'dt_zm'
    end
    object Query11sait: TShortintField
      FieldName = 'sait'
    end
    object Query11pn1: TSmallintField
      FieldName = 'pn1'
    end
    object Query11fn: TStringField
      FieldName = 'fn'
      Size = 30
    end
    object Query11dt_stv: TDateTimeField
      FieldName = 'dt_stv'
    end
    object Query11id_mashini: TIntegerField
      FieldName = 'id_mashini'
    end
  end
end
