inherited fmvidpravki: Tfmvidpravki
  Caption = 'fmvidpravki'
  ClientHeight = 724
  ClientWidth = 1096
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1112
  ExplicitHeight = 788
  TextHeight = 15
  inherited PC: TPageControl
    Top = 108
    Width = 1096
    Height = 452
    ExplicitTop = 108
    ExplicitWidth = 1094
    ExplicitHeight = 444
    inherited TabSheet1: TTabSheet
      ExplicitWidth = 1088
      ExplicitHeight = 422
    end
  end
  inherited Panel1: TPanel
    Width = 1096
    Height = 108
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1094
    ExplicitHeight = 108
    object Label9: TLabel [0]
      Left = 0
      Top = 55
      Width = 53
      Height = 15
      Caption = #1055#1110#1076#1088#1086#1079#1076#1110#1083
    end
    object Label10: TLabel [1]
      Left = 295
      Top = 85
      Width = 70
      Height = 15
      Caption = #1042#1110#1076#1087#1088#1072#1074#1082#1072' '#1085#1072
    end
    object Label11: TLabel [2]
      Left = 234
      Top = 6
      Width = 47
      Height = 17
      Caption = 'Label11'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel [3]
      Left = 591
      Top = 85
      Width = 40
      Height = 15
      Caption = 'Label12'
    end
    object Label13: TLabel [4]
      Left = 409
      Top = 6
      Width = 43
      Height = 15
      Caption = 'Label13'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel [5]
      Left = 688
      Top = 6
      Width = 40
      Height = 15
      Caption = 'Label14'
    end
    object DBText11: TDBText [6]
      Left = 2
      Top = 6
      Width = 65
      Height = 17
      DataField = 'name_misce_zberigannya'
      DataSource = DataSource1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText12: TDBText [7]
      Left = 59
      Top = 55
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'pidrozdil'
      DataSource = DataSource1
    end
    object DBText13: TDBText [8]
      Left = 2
      Top = 85
      Width = 56
      Height = 15
      AutoSize = True
      DataField = 'avto_sklad_calc'
      DataSource = DataSource1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText14: TDBText [9]
      Left = 112
      Top = 85
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'time_v'
      DataSource = DataSource1
    end
    object DBText15: TDBText [10]
      Left = 183
      Top = 85
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'time_ed'
      DataSource = DataSource1
    end
    object DBText27: TDBText [11]
      Left = 232
      Top = 55
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'zibr1'
      DataSource = DataSource1
    end
    object DBText28: TDBText [12]
      Left = 318
      Top = 55
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'user_zibr'
      DataSource = DataSource1
    end
    object DBText29: TDBText [13]
      Left = 523
      Top = 55
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'pidtv_borgu'
      DataSource = DataSource1
    end
    object DBText30: TDBText [14]
      Left = 744
      Top = 55
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'pidtv_povern'
      DataSource = DataSource1
    end
    object DBText31: TDBText [15]
      Left = 896
      Top = 55
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'p_naloj'
      DataSource = DataSource1
    end
    object DBText32: TDBText [16]
      Left = 384
      Top = 85
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'vidpr'
      DataSource = DataSource1
    end
    object Label22: TLabel [17]
      Left = 1
      Top = 30
      Width = 38
      Height = 17
      Caption = #1057#1082#1083#1072#1076
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText33: TDBText [18]
      Left = 60
      Top = 30
      Width = 58
      Height = 17
      AutoSize = True
      DataField = 'name_misce_zberigannya'
      DataSource = DataSource1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel [19]
      Left = 181
      Top = 30
      Width = 47
      Height = 17
      Caption = 'Label16'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label17: TLabel [20]
      Left = 363
      Top = 30
      Width = 47
      Height = 17
      Caption = 'Label17'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label18: TLabel [21]
      Left = 523
      Top = 30
      Width = 47
      Height = 17
      Caption = 'Label18'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label19: TLabel [22]
      Left = 643
      Top = 30
      Width = 47
      Height = 17
      Caption = 'Label19'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label23: TLabel [23]
      Left = 936
      Top = 85
      Width = 43
      Height = 15
      Caption = 'Label23'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    inherited ToolBar1: TToolBar
      Width = 1096
      ExplicitWidth = 1096
    end
  end
  inherited Panel2: TPanel
    Top = 560
    Width = 1096
    Height = 164
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 552
    ExplicitWidth = 1094
    ExplicitHeight = 164
    object Label1: TLabel [0]
      Left = 7
      Top = 1
      Width = 54
      Height = 15
      Caption = #1055#1088#1110#1079#1074#1080#1097#1077
    end
    object Label2: TLabel [1]
      Left = 271
      Top = 1
      Width = 49
      Height = 15
      Caption = #1058#1077#1083#1077#1092#1086#1085
    end
    object Label3: TLabel [2]
      Left = 503
      Top = 1
      Width = 38
      Height = 15
      Caption = #1055#1086#1096#1090#1072
    end
    object Label4: TLabel [3]
      Left = 4
      Top = 30
      Width = 46
      Height = 15
      Caption = #1054#1073#1083#1072#1089#1090#1100
    end
    object Label5: TLabel [4]
      Left = 240
      Top = 30
      Width = 34
      Height = 15
      Caption = #1056#1072#1081#1086#1085
    end
    object Label6: TLabel [5]
      Left = 384
      Top = 30
      Width = 55
      Height = 15
      Caption = #1053#1072#1089'.'#1087#1091#1085#1082#1090
    end
    object Label7: TLabel [6]
      Left = 750
      Top = 30
      Width = 60
      Height = 15
      Caption = #1055#1088#1086#1076#1072#1074#1077#1094#1100
    end
    object Label8: TLabel [7]
      Left = 4
      Top = 95
      Width = 25
      Height = 15
      Caption = #1044#1072#1090#1072
    end
    object Label15: TLabel [8]
      Left = 3
      Top = 60
      Width = 16
      Height = 15
      Caption = #8470' '
    end
    object DBText1: TDBText [9]
      Left = 67
      Top = 1
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'prizv'
      DataSource = DataSource1
    end
    object DBText2: TDBText [10]
      Left = 336
      Top = 1
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'mobtel'
      DataSource = DataSource1
    end
    object DBText3: TDBText [11]
      Left = 547
      Top = 1
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'posta'
      DataSource = DataSource1
    end
    object DBText4: TDBText [12]
      Left = 768
      Top = 1
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'pomis1'
      DataSource = DataSource1
    end
    object DBText5: TDBText [13]
      Left = 839
      Top = 1
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'k_n2'
      DataSource = DataSource1
    end
    object DBText6: TDBText [14]
      Left = 910
      Top = 1
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'kartka'
      DataSource = DataSource1
    end
    object DBText7: TDBText [15]
      Left = 56
      Top = 30
      Width = 41
      Height = 15
      AutoSize = True
      DataSource = DataSource1
    end
    object DBText8: TDBText [16]
      Left = 280
      Top = 30
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'pomis'
      DataSource = DataSource1
    end
    object DBText9: TDBText [17]
      Left = 445
      Top = 30
      Width = 41
      Height = 15
      AutoSize = True
      DataField = 'naspunkt'
      DataSource = DataSource1
    end
    object DBText10: TDBText [18]
      Left = 816
      Top = 30
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'prodav'
      DataSource = DataSource1
    end
    object Label30: TLabel [19]
      Left = 200
      Top = 60
      Width = 29
      Height = 15
      Caption = #1057#1091#1084#1072
    end
    object Label31: TLabel [20]
      Left = 368
      Top = 60
      Width = 49
      Height = 15
      Caption = #1047#1072#1074#1076#1072#1090#1086#1082
    end
    object Label32: TLabel [21]
      Left = 548
      Top = 60
      Width = 26
      Height = 15
      Caption = #1041#1086#1088#1075
    end
    object Label33: TLabel [22]
      Left = 688
      Top = 60
      Width = 78
      Height = 15
      Caption = #1050'-'#1090#1100' '#1084#1110#1089#1094#1100' '#1053#1055
    end
    object DBText16: TDBText [23]
      Left = 25
      Top = 60
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'nd'
      DataSource = DataSource1
    end
    object DBText17: TDBText [24]
      Left = 235
      Top = 60
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'summa'
      DataSource = DataSource1
    end
    object DBText18: TDBText [25]
      Left = 423
      Top = 60
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'zavd'
      DataSource = DataSource1
    end
    object DBText19: TDBText [26]
      Left = 584
      Top = 60
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'borg'
      DataSource = DataSource1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object DBText20: TDBText [27]
      Left = 784
      Top = 60
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'k_t_misc'
      DataSource = DataSource1
    end
    object DBText21: TDBText [28]
      Left = 35
      Top = 95
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'data'
      DataSource = DataSource1
    end
    object Label20: TLabel [29]
      Left = 184
      Top = 95
      Width = 86
      Height = 15
      Caption = #1044#1085#1110#1074' '#1079#1073#1077#1088#1110#1075#1072#1085#1085#1103
    end
    object Label21: TLabel [30]
      Left = 442
      Top = 95
      Width = 93
      Height = 15
      Caption = #1044#1072#1090#1072' '#1087#1088#1086#1074#1077#1076#1077#1085#1085#1103
    end
    object DBText22: TDBText [31]
      Left = 279
      Top = 95
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'dni'
      DataSource = DataSource1
    end
    object DBText23: TDBText [32]
      Left = 336
      Top = 95
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'status'
      DataSource = DataSource1
    end
    object DBText24: TDBText [33]
      Left = 627
      Top = 95
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'sv_vidpravka'
      DataSource = DataSource1
    end
    object DBText25: TDBText [34]
      Left = 548
      Top = 95
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'data_pr'
      DataSource = DataSource1
    end
    object DBText26: TDBText [35]
      Left = 744
      Top = 95
      Width = 47
      Height = 15
      AutoSize = True
      DataField = 'Id'
      DataSource = DataSource1
    end
    inherited StatusBar1: TStatusBar
      Top = 144
      Width = 1094
      ExplicitTop = 144
      ExplicitWidth = 1092
    end
  end
  inherited Panel3: TPanel
    Top = 108
    Width = 1096
    Height = 452
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 108
    ExplicitWidth = 1094
    ExplicitHeight = 444
    inherited Panel4: TPanel
      Height = 450
      StyleElements = [seFont, seClient, seBorder]
      ExplicitHeight = 442
    end
    inherited Panel5: TPanel
      Width = 1093
      Height = 450
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 1091
      ExplicitHeight = 442
      inherited PgC: TPageControl
        Width = 1091
        Height = 448
        ExplicitWidth = 1089
        ExplicitHeight = 440
        inherited TabSheet2: TTabSheet
          Caption = #1042#1110#1076#1087#1088#1072#1074#1082#1080
          ExplicitWidth = 1083
          ExplicitHeight = 418
          inherited DBGrid1: TMyDBGrid
            Width = 1083
            Height = 418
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
                FieldName = 'posta'
                Title.Caption = #1055#1086#1096#1090#1072
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'naspunkt'
                Title.Caption = #1053#1072#1089'.'#1087#1091#1085#1082#1090
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'oblast'
                Title.Caption = #1054#1073#1083#1072#1089#1090#1100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'prizv'
                Title.Caption = #1050#1083#1110#1108#1085#1090
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'zapch'
                Title.Caption = #1047#1072#1087#1095#1072#1089#1090#1080#1085#1080
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'prodav'
                Title.Caption = #1055#1088#1086#1076#1072#1074
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'k_t'
                Title.Caption = #1050'-'#1090#1100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'mobtel'
                Title.Caption = #1058#1077#1083#1077#1092#1086#1085
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'summa'
                Title.Caption = #1057#1091#1084#1072
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'zavd'
                Title.Caption = #1047#1072#1074#1076#1072#1090#1086#1082
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'summa_doc'
                Title.Caption = #1057#1091#1084#1072' '#1076#1086#1082'.'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'dolar'
                Title.Caption = #1044#1086#1083#1072#1088
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'borg'
                Title.Caption = #1041#1086#1088#1075
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'data'
                Title.Caption = #1044#1072#1090#1072
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'primitka'
                Title.Caption = #1055#1088#1080#1084#1110#1090#1082#1072
                Width = 500
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'pidrozdil'
                Title.Caption = #1055#1110#1076#1088#1086#1079#1076#1110#1083
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'avto2'
                Title.Caption = #1047' '#1084#1072#1096#1080#1085#1080
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'nd'
                Title.Caption = #1044#1077#1082#1083#1072#1088#1072#1094#1110#1103
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'prim2'
                Title.Caption = #1055#1083#1072#1090#1092#1086#1088#1084#1072
                Width = 500
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'vidterm'
                Title.Caption = #1042#1110#1076#1090#1077#1088#1084#1110#1085#1091#1074#1072#1085#1085#1103
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'znijka'
                Title.Caption = #1047#1085#1080#1078#1082#1072
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'adres'
                Title.Caption = #1040#1076#1088#1077#1089#1072
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'primitka_poshta'
                Title.Caption = #1055#1088#1080#1084#1110#1090#1082#1072' '#1087#1086#1096#1090#1072
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'nalojka'
                Title.Caption = #1053#1072#1083#1086#1078#1082#1072
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'pr_znijki'
                Title.Caption = #1055#1088'.'#1079#1085#1080#1078#1082#1080
                Width = 300
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'nomer_chek'
                Title.Caption = #1063#1077#1082
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'sum_doc_dolar'
                Title.Caption = #1057#1091#1084#1072' '#1076#1086#1082'.$'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'pr_zayavki'
                Title.Caption = #1055#1088'.'#1079#1072#1103#1074#1082#1080
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'data_vipl'
                Title.Caption = #1044#1072#1090#1072' '#1074#1080#1087#1083#1072#1090#1080
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'primitka_pakuvalnika'
                Title.Caption = #1055#1088#1080#1084#1110#1090#1082#1072' '#1087#1072#1082#1091#1074#1072#1083#1100#1085#1080#1082#1072
                Width = 500
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'k_t_misc'
                Title.Caption = #1050'-'#1090#1100' '#1084#1110#1089#1094#1100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'rayon'
                Title.Caption = #1056#1072#1081#1086#1085
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'user_zibr'
                Title.Caption = #1047#1110#1073#1088#1072#1074
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'resume_povern'
                Title.Caption = #1056#1077#1079#1102#1084#1077' '#1087#1086#1074#1077#1088#1085#1077#1085#1085#1103
                Width = 300
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'mis'
                Title.Caption = #1052#1110#1089#1103#1094#1100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'tijden'
                Title.Caption = #1058#1080#1078#1076#1077#1085#1100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'vidpr'
                Title.Caption = #1060#1054#1055
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'status_poshta'
                Title.Caption = #1057#1090#1072#1090#1091#1089' '#1055#1086#1096#1090#1080
                Width = 300
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'data_v'
                Title.Caption = #1044#1072#1090#1072' '#1079#1072#1087'.'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'data_ed'
                Title.Caption = #1044#1072#1090#1072' '#1088#1077#1076#1072#1075'.'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'time_v'
                Title.Caption = #1063#1072#1089' '#1079#1072#1087'.'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'time_ed'
                Title.Caption = #1063#1072#1089' '#1088#1077#1076'.'
                Visible = True
              end>
          end
        end
        object TabSheet3: TTabSheet
          Caption = #1047#1072#1103#1074#1082#1080
          ImageIndex = 1
          object Panel6: TPanel
            Left = 0
            Top = 0
            Width = 1083
            Height = 418
            Align = alClient
            Caption = 'Panel6'
            TabOrder = 0
            object MyDBGrid1: TMyDBGrid
              Left = 1
              Top = 1
              Width = 1081
              Height = 416
              Align = alClient
              DataSource = DataSource1
              DrawingStyle = gdsGradient
              GradientEndColor = clBlack
              GradientStartColor = clBlack
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = 'Segoe UI'
              TitleFont.Style = []
              OnTitleClick = DBGrid1TitleClick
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
                  FieldName = 'posta'
                  Title.Caption = #1055#1086#1096#1090#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'naspunkt'
                  Title.Caption = #1053#1072#1089'.'#1087#1091#1085#1082#1090
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'oblast'
                  Title.Caption = #1054#1073#1083#1072#1089#1090#1100
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'avto'
                  Title.Caption = #1040#1074#1090#1086
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'zapch'
                  Title.Caption = #1047#1072#1087#1095#1072#1089#1090#1080#1085#1080
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'prodav'
                  Title.Caption = #1055#1088#1086#1076#1072#1074
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'k_t'
                  Title.Caption = #1050'-'#1090#1100
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'mobtel'
                  Title.Caption = #1058#1077#1083#1077#1092#1086#1085
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'summa'
                  Title.Caption = #1057#1091#1084#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'zavd'
                  Title.Caption = #1047#1072#1074#1076#1072#1090#1086#1082
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'summa_doc'
                  Title.Caption = #1057#1091#1084#1072' '#1076#1086#1082'.'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'dolar'
                  Title.Caption = #1044#1086#1083#1072#1088
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'borg'
                  Title.Caption = #1041#1086#1088#1075
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'data'
                  Title.Caption = #1044#1072#1090#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'primitka'
                  Title.Caption = #1055#1088#1080#1084#1110#1090#1082#1072
                  Width = 500
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'prodav'
                  Title.Caption = #1055#1088#1086#1076#1072#1074
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'pidrozdil'
                  Title.Caption = #1055#1110#1076#1088#1086#1079#1076#1110#1083
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'avto2'
                  Title.Caption = #1047' '#1084#1072#1096#1080#1085#1080
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'nd'
                  Title.Caption = #1044#1077#1082#1083#1072#1088#1072#1094#1110#1103
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'prim2'
                  Title.Caption = #1055#1083#1072#1090#1092#1086#1088#1084#1072
                  Width = 500
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'vidterm'
                  Title.Caption = #1042#1110#1076#1090#1077#1088#1084#1110#1085#1091#1074#1072#1085#1085#1103
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'znijka'
                  Title.Caption = #1047#1085#1080#1078#1082#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'adres'
                  Title.Caption = #1040#1076#1088#1077#1089#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'primitka_poshta'
                  Title.Caption = #1055#1088#1080#1084#1110#1090#1082#1072' '#1087#1086#1096#1090#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'nalojka'
                  Title.Caption = #1053#1072#1083#1086#1078#1082#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'pr_znijki'
                  Title.Caption = #1055#1088'.'#1079#1085#1080#1078#1082#1080
                  Width = 300
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'nomer_chek'
                  Title.Caption = #1063#1077#1082
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'sum_doc_dolar'
                  Title.Caption = #1057#1091#1084#1072' '#1076#1086#1082'.$'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'pr_zayavki'
                  Title.Caption = #1055#1088'.'#1079#1072#1103#1074#1082#1080
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'data_vipl'
                  Title.Caption = #1044#1072#1090#1072' '#1074#1080#1087#1083#1072#1090#1080
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'primitka_pakuvalnika'
                  Title.Caption = #1055#1088#1080#1084#1110#1090#1082#1072' '#1087#1072#1082#1091#1074#1072#1083#1100#1085#1080#1082#1072
                  Width = 500
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'k_t_misc'
                  Title.Caption = #1050'-'#1090#1100' '#1084#1110#1089#1094#1100
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'rayon'
                  Title.Caption = #1056#1072#1081#1086#1085
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'user_zibr'
                  Title.Caption = #1047#1110#1073#1088#1072#1074
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'resume_povern'
                  Title.Caption = #1056#1077#1079#1102#1084#1077' '#1087#1086#1074#1077#1088#1085#1077#1085#1085#1103
                  Width = 300
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'mis'
                  Title.Caption = #1052#1110#1089#1103#1094#1100
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'tijden'
                  Title.Caption = #1058#1080#1078#1076#1077#1085#1100
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'vidpr'
                  Title.Caption = #1060#1054#1055
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'status_poshta'
                  Title.Caption = #1057#1090#1072#1090#1091#1089' '#1055#1086#1096#1090#1080
                  Width = 300
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'data_v'
                  Title.Caption = #1044#1072#1090#1072' '#1079#1072#1087'.'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'data_ed'
                  Title.Caption = #1044#1072#1090#1072' '#1088#1077#1076#1072#1075'.'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'time_v'
                  Title.Caption = #1063#1072#1089' '#1079#1072#1087'.'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'time_ed'
                  Title.Caption = #1063#1072#1089' '#1088#1077#1076'.'
                  Visible = True
                end>
            end
          end
        end
        object TabSheet4: TTabSheet
          Caption = #1042#1110#1076#1087#1088#1072#1074#1082#1080' '#1085#1072' '#1079#1072#1074#1090#1088#1072
          ImageIndex = 2
          object Panel7: TPanel
            Left = 0
            Top = 0
            Width = 1083
            Height = 418
            Align = alClient
            Caption = 'Panel7'
            TabOrder = 0
            object MyDBGrid2: TMyDBGrid
              Left = 1
              Top = 1
              Width = 1081
              Height = 416
              Align = alClient
              DataSource = DataSource1
              DrawingStyle = gdsGradient
              GradientEndColor = clBlack
              GradientStartColor = clBlack
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -12
              TitleFont.Name = 'Segoe UI'
              TitleFont.Style = []
              OnTitleClick = DBGrid1TitleClick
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
                  FieldName = 'posta'
                  Title.Caption = #1055#1086#1096#1090#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'naspunkt'
                  Title.Caption = #1053#1072#1089'.'#1087#1091#1085#1082#1090
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'oblast'
                  Title.Caption = #1054#1073#1083#1072#1089#1090#1100
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'avto'
                  Title.Caption = #1040#1074#1090#1086
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'zapch'
                  Title.Caption = #1047#1072#1087#1095#1072#1089#1090#1080#1085#1080
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'prodav'
                  Title.Caption = #1055#1088#1086#1076#1072#1074
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'k_t'
                  Title.Caption = #1050'-'#1090#1100
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'mobtel'
                  Title.Caption = #1058#1077#1083#1077#1092#1086#1085
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'summa'
                  Title.Caption = #1057#1091#1084#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'zavd'
                  Title.Caption = #1047#1072#1074#1076#1072#1090#1086#1082
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'summa_doc'
                  Title.Caption = #1057#1091#1084#1072' '#1076#1086#1082'.'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'dolar'
                  Title.Caption = #1044#1086#1083#1072#1088
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'borg'
                  Title.Caption = #1041#1086#1088#1075
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'data'
                  Title.Caption = #1044#1072#1090#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'primitka'
                  Title.Caption = #1055#1088#1080#1084#1110#1090#1082#1072
                  Width = 500
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'prodav'
                  Title.Caption = #1055#1088#1086#1076#1072#1074
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'pidrozdil'
                  Title.Caption = #1055#1110#1076#1088#1086#1079#1076#1110#1083
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'avto2'
                  Title.Caption = #1047' '#1084#1072#1096#1080#1085#1080
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'nd'
                  Title.Caption = #1044#1077#1082#1083#1072#1088#1072#1094#1110#1103
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'prim2'
                  Title.Caption = #1055#1083#1072#1090#1092#1086#1088#1084#1072
                  Width = 500
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'vidterm'
                  Title.Caption = #1042#1110#1076#1090#1077#1088#1084#1110#1085#1091#1074#1072#1085#1085#1103
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'znijka'
                  Title.Caption = #1047#1085#1080#1078#1082#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'adres'
                  Title.Caption = #1040#1076#1088#1077#1089#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'primitka_poshta'
                  Title.Caption = #1055#1088#1080#1084#1110#1090#1082#1072' '#1087#1086#1096#1090#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'nalojka'
                  Title.Caption = #1053#1072#1083#1086#1078#1082#1072
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'pr_znijki'
                  Title.Caption = #1055#1088'.'#1079#1085#1080#1078#1082#1080
                  Width = 300
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'nomer_chek'
                  Title.Caption = #1063#1077#1082
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'sum_doc_dolar'
                  Title.Caption = #1057#1091#1084#1072' '#1076#1086#1082'.$'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'pr_zayavki'
                  Title.Caption = #1055#1088'.'#1079#1072#1103#1074#1082#1080
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'data_vipl'
                  Title.Caption = #1044#1072#1090#1072' '#1074#1080#1087#1083#1072#1090#1080
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'primitka_pakuvalnika'
                  Title.Caption = #1055#1088#1080#1084#1110#1090#1082#1072' '#1087#1072#1082#1091#1074#1072#1083#1100#1085#1080#1082#1072
                  Width = 500
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'k_t_misc'
                  Title.Caption = #1050'-'#1090#1100' '#1084#1110#1089#1094#1100
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'rayon'
                  Title.Caption = #1056#1072#1081#1086#1085
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'user_zibr'
                  Title.Caption = #1047#1110#1073#1088#1072#1074
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'resume_povern'
                  Title.Caption = #1056#1077#1079#1102#1084#1077' '#1087#1086#1074#1077#1088#1085#1077#1085#1085#1103
                  Width = 300
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'mis'
                  Title.Caption = #1052#1110#1089#1103#1094#1100
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'tijden'
                  Title.Caption = #1058#1080#1078#1076#1077#1085#1100
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'vidpr'
                  Title.Caption = #1060#1054#1055
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'status_poshta'
                  Title.Caption = #1057#1090#1072#1090#1091#1089' '#1055#1086#1096#1090#1080
                  Width = 300
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'data_v'
                  Title.Caption = #1044#1072#1090#1072' '#1079#1072#1087'.'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'data_ed'
                  Title.Caption = #1044#1072#1090#1072' '#1088#1077#1076#1072#1075'.'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'time_v'
                  Title.Caption = #1063#1072#1089' '#1079#1072#1087'.'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'time_ed'
                  Title.Caption = #1063#1072#1089' '#1088#1077#1076'.'
                  Visible = True
                end>
            end
          end
        end
      end
    end
  end
  inherited ActionList1: TActionList
    inherited insert_act: TAction
      OnExecute = insert_actExecute
    end
    object proved_act: TAction
      Caption = 'proved_act'
    end
    object mash_act: TAction
      Caption = 'mash_act'
    end
    object filtr_act: TAction
      Caption = 'filtr_act'
    end
  end
  inherited MainMenu1: TMainMenu
    Left = 48
    Top = 125
  end
  inherited Query1: TMyQuery
    SQL.Strings = (
      'select * from vidpravki where id=1')
    AfterScroll = Query1AfterScroll
    OnCalcFields = Query1CalcFields
    Left = 128
    object Query1Id: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'Id'
      Origin = 'vidpravki.Id'
    end
    object Query1posta: TStringField
      FieldName = 'posta'
      Origin = 'vidpravki.posta'
      Size = 100
    end
    object Query1naspunkt: TStringField
      FieldName = 'naspunkt'
      Origin = 'vidpravki.naspunkt'
      Size = 100
    end
    object Query1oblast: TStringField
      FieldName = 'oblast'
      Origin = 'vidpravki.oblast'
      Size = 100
    end
    object Query1avto: TStringField
      FieldName = 'avto'
      Origin = 'vidpravki.avto'
      Size = 100
    end
    object Query1prizv: TStringField
      FieldName = 'prizv'
      Origin = 'vidpravki.prizv'
      Size = 100
    end
    object Query1mobtel: TStringField
      FieldName = 'mobtel'
      Origin = 'vidpravki.mobtel'
      Size = 30
    end
    object Query1summa: TFloatField
      FieldName = 'summa'
      Origin = 'vidpravki.summa'
    end
    object Query1zavd: TFloatField
      FieldName = 'zavd'
      Origin = 'vidpravki.zavd'
    end
    object Query1primitka: TStringField
      FieldName = 'primitka'
      Origin = 'vidpravki.primitka'
      Size = 255
    end
    object Query1prodav: TStringField
      FieldName = 'prodav'
      Origin = 'vidpravki.prodav'
      Size = 100
    end
    object Query1avto2: TMemoField
      FieldName = 'avto2'
      Origin = 'vidpravki.avto2'
      BlobType = ftMemo
    end
    object Query1nd: TStringField
      FieldName = 'nd'
      Origin = 'vidpravki.nd'
      Size = 50
    end
    object Query1prim2: TStringField
      FieldName = 'prim2'
      Origin = 'vidpravki.prim2'
      Size = 255
    end
    object Query1p_del: TShortintField
      FieldName = 'p_del'
      Origin = 'vidpravki.p_del'
    end
    object Query1vidterm: TShortintField
      FieldName = 'vidterm'
      Origin = 'vidpravki.vidterm'
    end
    object Query1borg: TFloatField
      FieldName = 'borg'
      Origin = 'vidpravki.borg'
    end
    object Query1data: TDateField
      FieldName = 'data'
      Origin = 'vidpravki.data'
    end
    object Query1id_user_v: TShortintField
      FieldName = 'id_user_v'
      Origin = 'vidpravki.id_user_v'
    end
    object Query1id_user_ed: TShortintField
      FieldName = 'id_user_ed'
      Origin = 'vidpravki.id_user_ed'
    end
    object Query1data_v: TDateField
      FieldName = 'data_v'
      Origin = 'vidpravki.data_v'
    end
    object Query1data_ed: TDateField
      FieldName = 'data_ed'
      Origin = 'vidpravki.data_ed'
    end
    object Query1id_pidrozdil: TShortintField
      FieldName = 'id_pidrozdil'
      Origin = 'vidpravki.id_pidrozdil'
    end
    object Query1pidrozdil: TStringField
      FieldName = 'pidrozdil'
      Origin = 'vidpravki.pidrozdil'
      Size = 30
    end
    object Query1zapch: TMemoField
      FieldName = 'zapch'
      Origin = 'vidpravki.zapch'
      BlobType = ftMemo
    end
    object Query1zabr: TShortintField
      FieldName = 'zabr'
      Origin = 'vidpravki.zabr'
    end
    object Query1pomis: TShortintField
      FieldName = 'pomis'
      Origin = 'vidpravki.pomis'
    end
    object Query1time_v: TTimeField
      FieldName = 'time_v'
      Origin = 'vidpravki.time_v'
    end
    object Query1time_ed: TTimeField
      FieldName = 'time_ed'
      LookupDataSet = fmosform.Query1
      Origin = 'vidpravki.time_ed'
    end
    object Query1proved: TShortintField
      FieldName = 'proved'
      Origin = 'vidpravki.proved'
    end
    object Query1data_pr: TDateField
      FieldName = 'data_pr'
      Origin = 'vidpravki.data_pr'
    end
    object Query1time_pr: TTimeField
      FieldName = 'time_pr'
      Origin = 'vidpravki.time_pr'
    end
    object Query1data_v_p: TDateField
      FieldName = 'data_v_p'
      Origin = 'vidpravki.data_v_p'
    end
    object Query1post: TStringField
      FieldName = 'post'
      Origin = 'vidpravki.post'
      Size = 30
    end
    object Query1viddil: TStringField
      FieldName = 'viddil'
      Origin = 'vidpravki.viddil'
      Size = 10
    end
    object Query1znijka: TFloatField
      FieldName = 'znijka'
      Origin = 'vidpravki.znijka'
    end
    object Query1povern: TShortintField
      FieldName = 'povern'
      Origin = 'vidpravki.povern'
    end
    object Query1sum_povern: TFloatField
      FieldName = 'sum_povern'
      Origin = 'vidpravki.sum_povern'
    end
    object Query1data_povern: TDateField
      FieldName = 'data_povern'
      Origin = 'vidpravki.data_povern'
    end
    object Query1zibr: TShortintField
      FieldName = 'zibr'
      Origin = 'vidpravki.zibr'
    end
    object Query1id_povern: TIntegerField
      FieldName = 'id_povern'
      Origin = 'vidpravki.id_povern'
    end
    object Query1dolar: TFloatField
      FieldName = 'dolar'
      Origin = 'vidpravki.dolar'
    end
    object Query1id_user_zibr: TShortintField
      FieldName = 'id_user_zibr'
      Origin = 'vidpravki.id_user_zibr'
    end
    object Query1date_zibr: TDateField
      FieldName = 'date_zibr'
      Origin = 'vidpravki.date_zibr'
    end
    object Query1time_zibr: TTimeField
      FieldName = 'time_zibr'
      Origin = 'vidpravki.time_zibr'
    end
    object Query1adres: TStringField
      FieldName = 'adres'
      Origin = 'vidpravki.adres'
      Size = 100
    end
    object Query1zamina: TShortintField
      FieldName = 'zamina'
      Origin = 'vidpravki.zamina'
    end
    object Query1pidtv_zamin: TShortintField
      FieldName = 'pidtv_zamin'
      Origin = 'vidpravki.pidtv_zamin'
    end
    object Query1dano_borg: TShortintField
      FieldName = 'dano_borg'
      Origin = 'vidpravki.dano_borg'
    end
    object Query1pidtv_borg: TShortintField
      FieldName = 'pidtv_borg'
      Origin = 'vidpravki.pidtv_borg'
    end
    object Query1summa_doc: TFloatField
      FieldName = 'summa_doc'
      Origin = 'vidpravki.summa_doc'
    end
    object Query1id_user_pidtv_povern: TShortintField
      FieldName = 'id_user_pidtv_povern'
      Origin = 'vidpravki.id_user_pidtv_povern'
    end
    object Query1data_pidtv_povern: TDateField
      FieldName = 'data_pidtv_povern'
      Origin = 'vidpravki.data_pidtv_povern'
    end
    object Query1time_pidtv_povern: TTimeField
      FieldName = 'time_pidtv_povern'
      Origin = 'vidpravki.time_pidtv_povern'
    end
    object Query1dosilka: TShortintField
      FieldName = 'dosilka'
      Origin = 'vidpravki.dosilka'
    end
    object Query1vidpravka: TShortintField
      FieldName = 'vidpravka'
      Origin = 'vidpravki.vidpravka'
    end
    object Query1data_vidpravki: TDateField
      FieldName = 'data_vidpravki'
      Origin = 'vidpravki.data_vidpravki'
    end
    object Query1sum_doc_dolar: TFloatField
      FieldName = 'sum_doc_dolar'
      Origin = 'vidpravki.sum_doc_dolar'
    end
    object Query1stan_povern: TShortintField
      FieldName = 'stan_povern'
      Origin = 'vidpravki.stan_povern'
    end
    object Query1vmist_poshta: TShortintField
      FieldName = 'vmist_poshta'
      Origin = 'vidpravki.vmist_poshta'
    end
    object Query1nalojka: TFloatField
      FieldName = 'nalojka'
      Origin = 'vidpravki.nalojka'
    end
    object Query1pidtv_nalojki: TShortintField
      FieldName = 'pidtv_nalojki'
      Origin = 'vidpravki.pidtv_nalojki'
    end
    object Query1primitka_poshta: TStringField
      FieldName = 'primitka_poshta'
      Origin = 'vidpravki.primitka_poshta'
      Size = 100
    end
    object Query1spis: TShortintField
      FieldName = 'spis'
      Origin = 'vidpravki.spis'
    end
    object Query1id_user_spis: TShortintField
      FieldName = 'id_user_spis'
      Origin = 'vidpravki.id_user_spis'
    end
    object Query1data_spis: TDateField
      FieldName = 'data_spis'
      Origin = 'vidpravki.data_spis'
    end
    object Query1time_spis: TTimeField
      FieldName = 'time_spis'
      Origin = 'vidpravki.time_spis'
    end
    object Query1data_naloj: TDateField
      FieldName = 'data_naloj'
      Origin = 'vidpravki.data_naloj'
    end
    object Query1kartka: TStringField
      FieldName = 'kartka'
      Origin = 'vidpravki.kartka'
      Size = 100
    end
    object Query1k_n: TShortintField
      FieldName = 'k_n'
      Origin = 'vidpravki.k_n'
    end
    object Query1k_n2: TStringField
      FieldName = 'k_n2'
      Origin = 'vidpravki.k_n2'
    end
    object Query1pidtv_dlya_oplati: TShortintField
      FieldName = 'pidtv_dlya_oplati'
      Origin = 'vidpravki.pidtv_dlya_oplati'
    end
    object Query1kuryer: TShortintField
      FieldName = 'kuryer'
      Origin = 'vidpravki.kuryer'
    end
    object Query1data_kuryer: TDateField
      FieldName = 'data_kuryer'
      LookupDataSet = fmosform.Query1
      Origin = 'vidpravki.data_kuryer'
    end
    object Query1data_man: TDateField
      FieldName = 'data_man'
      Origin = 'vidpravki.data_man'
    end
    object Query1vid_povern: TShortintField
      FieldName = 'vid_povern'
      Origin = 'vidpravki.vid_povern'
    end
    object Query1id_misce_zberigannya: TShortintField
      FieldName = 'id_misce_zberigannya'
      Origin = 'vidpravki.id_misce_zberigannya'
    end
    object Query1name_misce_zberigannya: TStringField
      FieldName = 'name_misce_zberigannya'
      Origin = 'vidpravki.name_misce_zberigannya'
      Size = 30
    end
    object Query1pr_znijki: TStringField
      FieldName = 'pr_znijki'
      Origin = 'vidpravki.pr_znijki'
      Size = 255
    end
    object Query1kil_pr: TShortintField
      FieldName = 'kil_pr'
      Origin = 'vidpravki.kil_pr'
    end
    object Query1data_zab: TDateField
      FieldName = 'data_zab'
      Origin = 'vidpravki.data_zab'
    end
    object Query1zabrano_p: TShortintField
      FieldName = 'zabrano_p'
      Origin = 'vidpravki.zabrano_p'
    end
    object Query1druk_chek: TShortintField
      FieldName = 'druk_chek'
      Origin = 'vidpravki.druk_chek'
    end
    object Query1nomer_chek: TStringField
      FieldName = 'nomer_chek'
      Origin = 'vidpravki.nomer_chek'
      Size = 12
    end
    object Query1zayavka: TByteField
      FieldName = 'zayavka'
      Origin = 'vidpravki.zayavka'
    end
    object Query1data_zayavki: TDateField
      FieldName = 'data_zayavki'
      Origin = 'vidpravki.data_zayavki'
    end
    object Query1pr_zayavki: TByteField
      FieldName = 'pr_zayavki'
      Origin = 'vidpravki.pr_zayavki'
    end
    object Query1aktual_z: TByteField
      FieldName = 'aktual_z'
      Origin = 'vidpravki.aktual_z'
    end
    object Query1vipl: TShortintField
      FieldName = 'vipl'
      Origin = 'vidpravki.vipl'
    end
    object Query1data_vipl: TDateField
      FieldName = 'data_vipl'
      Origin = 'vidpravki.data_vipl'
    end
    object Query1user_zibr: TStringField
      FieldName = 'user_zibr'
      Origin = 'vidpravki.user_zibr'
      Size = 60
    end
    object Query1perekup: TByteField
      FieldName = 'perekup'
      Origin = 'vidpravki.perekup'
    end
    object Query1sklad: TByteField
      FieldName = 'sklad'
      Origin = 'vidpravki.sklad'
    end
    object Query1data_sklad: TDateField
      FieldName = 'data_sklad'
      Origin = 'vidpravki.data_sklad'
    end
    object Query1zn_kom: TShortintField
      FieldName = 'zn_kom'
      Origin = 'vidpravki.zn_kom'
    end
    object Query1data_kom: TDateField
      FieldName = 'data_kom'
      Origin = 'vidpravki.data_kom'
    end
    object Query1util: TShortintField
      FieldName = 'util'
      Origin = 'vidpravki.util'
    end
    object Query1data_util: TDateField
      FieldName = 'data_util'
      Origin = 'vidpravki.data_util'
    end
    object Query1k_t: TFloatField
      FieldName = 'k_t'
      Origin = 'vidpravki.k_t'
    end
    object Query1primitka_zb: TStringField
      FieldName = 'primitka_zb'
      Origin = 'vidpravki.primitka_zb'
      Size = 255
    end
    object Query1f_er: TShortintField
      FieldName = 'f_er'
      Origin = 'vidpravki.f_er'
    end
    object Query1data_znijki: TDateField
      FieldName = 'data_znijki'
      Origin = 'vidpravki.data_znijki'
    end
    object Query1resume_povern: TStringField
      FieldName = 'resume_povern'
      Origin = 'vidpravki.resume_povern'
      Size = 255
    end
    object Query1pidtv_povern_ker: TShortintField
      FieldName = 'pidtv_povern_ker'
      Origin = 'vidpravki.pidtv_povern_ker'
    end
    object Query1data_pog_povern: TDateField
      FieldName = 'data_pog_povern'
      Origin = 'vidpravki.data_pog_povern'
    end
    object Query1arhiv: TShortintField
      FieldName = 'arhiv'
      Origin = 'vidpravki.arhiv'
    end
    object Query1k_t_misc: TShortintField
      FieldName = 'k_t_misc'
      Origin = 'vidpravki.k_t_misc'
    end
    object Query1primitka_pakuvalnika: TStringField
      FieldName = 'primitka_pakuvalnika'
      Origin = 'vidpravki.primitka_pakuvalnika'
      Size = 255
    end
    object Query1d_t_vidpravki: TDateTimeField
      FieldName = 'd_t_vidpravki'
      Origin = 'vidpravki.d_t_vidpravki'
    end
    object Query1rayon: TStringField
      FieldName = 'rayon'
      Origin = 'vidpravki.rayon'
      Size = 100
    end
    object Query1avto_skald: TShortintField
      FieldName = 'avto_skald'
      Origin = 'vidpravki.avto_skald'
    end
    object Query1id_user_vidpravki: TShortintField
      FieldName = 'id_user_vidpravki'
      Origin = 'vidpravki.id_user_vidpravki'
    end
    object Query1id_kontr: TIntegerField
      FieldName = 'id_kontr'
      Origin = 'vidpravki.id_kontr'
    end
    object Query1data_form_order: TDateField
      FieldName = 'data_form_order'
      Origin = 'vidpravki.data_form_order'
    end
    object Query1kil_form_order: TShortintField
      FieldName = 'kil_form_order'
      Origin = 'vidpravki.kil_form_order'
    end
    object Query1pr_new_mash: TShortintField
      FieldName = 'pr_new_mash'
      Origin = 'vidpravki.pr_new_mash'
    end
    object Query1mis: TShortintField
      FieldName = 'mis'
      Origin = 'vidpravki.mis'
    end
    object Query1tijden: TShortintField
      FieldName = 'tijden'
      Origin = 'vidpravki.tijden'
    end
    object Query1pr_ed: TByteField
      FieldName = 'pr_ed'
      Origin = 'vidpravki.pr_ed'
    end
    object Query1vidpr: TStringField
      FieldName = 'vidpr'
      Origin = 'vidpravki.vidpr'
      Size = 50
    end
    object Query1postiyniy: TShortintField
      FieldName = 'postiyniy'
      Origin = 'vidpravki.postiyniy'
    end
    object Query1druk_povern: TShortintField
      FieldName = 'druk_povern'
      Origin = 'vidpravki.druk_povern'
    end
    object Query1id_pidpriemec: TShortintField
      FieldName = 'id_pidpriemec'
      Origin = 'vidpravki.id_pidpriemec'
    end
    object Query1refnd: TStringField
      FieldName = 'refnd'
      Origin = 'vidpravki.refnd'
      Size = 36
    end
    object Query1yur_osoba: TShortintField
      FieldName = 'yur_osoba'
      Origin = 'vidpravki.yur_osoba'
    end
    object Query1bud: TStringField
      FieldName = 'bud'
      Origin = 'vidpravki.bud'
      Size = 10
    end
    object Query1kv: TStringField
      FieldName = 'kv'
      Origin = 'vidpravki.kv'
      Size = 10
    end
    object Query1resume_vozrat: TStringField
      FieldName = 'resume_vozrat'
      Origin = 'vidpravki.resume_vozrat'
      Size = 255
    end
    object Query1status_poshta: TStringField
      FieldName = 'status_poshta'
      Origin = 'vidpravki.status_poshta'
      Size = 255
    end
    object Query1form_poshta: TShortintField
      FieldName = 'form_poshta'
      Origin = 'vidpravki.form_poshta'
    end
    object Query1dni: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'dni'
      Calculated = True
    end
    object Query1status: TStringField
      FieldKind = fkCalculated
      FieldName = 'status'
      Calculated = True
    end
    object Query1zibr1: TStringField
      FieldKind = fkCalculated
      FieldName = 'zibr1'
      Calculated = True
    end
    object Query1pomis1: TStringField
      FieldKind = fkCalculated
      FieldName = 'pomis1'
      Calculated = True
    end
    object Query1pidtv_borgu: TStringField
      FieldKind = fkCalculated
      FieldName = 'pidtv_borgu'
      Calculated = True
    end
    object Query1pidtv_povern: TStringField
      FieldKind = fkCalculated
      FieldName = 'pidtv_povern'
      Calculated = True
    end
    object Query1sv_vidpravka: TStringField
      FieldKind = fkCalculated
      FieldName = 'sv_vidpravka'
      Calculated = True
    end
    object Query1p_naloj: TStringField
      FieldKind = fkCalculated
      FieldName = 'p_naloj'
      Calculated = True
    end
    object Query1pog_p_k: TStringField
      FieldKind = fkCalculated
      FieldName = 'pog_p_k'
      Calculated = True
    end
    object Query1avto_sklad_calc: TStringField
      FieldKind = fkCalculated
      FieldName = 'avto_sklad_calc'
      Calculated = True
    end
    object Query1pr_zayavka: TStringField
      FieldKind = fkCalculated
      FieldName = 'pr_zayavka'
      Size = 5
      Calculated = True
    end
    object Query1man: TShortintField
      FieldName = 'man'
      Origin = 'vidpravki.man'
    end
    object Query1id_pidpriemstva: TIntegerField
      FieldName = 'id_pidpriemstva'
      Origin = 'vidpravki.id_pidpriemstva'
    end
    object Query1pidpriemstvo: TStringField
      FieldName = 'pidpriemstvo'
      Origin = 'vidpravki.pidpriemstvo'
      Size = 60
    end
    object Query1SettlementTypeDescription: TStringField
      FieldName = 'SettlementTypeDescription'
      Size = 255
    end
  end
end
