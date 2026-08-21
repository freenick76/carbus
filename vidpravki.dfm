inherited fmvidpravki: Tfmvidpravki
  Caption = 'fmvidpravki'
  ClientHeight = 724
  ClientWidth = 1096
  StyleElements = [seFont, seClient, seBorder]
  ExplicitLeft = 3
  ExplicitTop = 3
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
  end
end
