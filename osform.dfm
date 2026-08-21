object fmosform: Tfmosform
  Left = 0
  Top = 0
  Align = alClient
  Caption = #1054#1089#1085#1086#1074#1085#1077' '#1084#1077#1085#1102' '#1089#1080#1089#1090#1077#1084#1080
  ClientHeight = 500
  ClientWidth = 1266
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  WindowState = wsMaximized
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 470
    Width = 1266
    Height = 30
    Align = alBottom
    TabOrder = 0
    ExplicitTop = 462
    ExplicitWidth = 1264
    object StatusBar1: TStatusBar
      Left = 1
      Top = 9
      Width = 1264
      Height = 20
      Panels = <
        item
          Text = '05.11.2025 -beta 1.2'
          Width = 150
        end
        item
          Width = 50
        end>
      ExplicitWidth = 1262
    end
  end
  object MainMenu1: TMainMenu
    Top = 8
    object N1: TMenuItem
      Caption = #1052#1086#1076#1091#1083#1110
      object N2: TMenuItem
        Caption = #1056#1091#1093' '#1082#1086#1096#1090#1110#1074
        OnClick = N2Click
      end
      object N16: TMenuItem
        Caption = #1042#1110#1076#1087#1088#1072#1074#1082#1080
        OnClick = N16Click
      end
      object N17: TMenuItem
        Caption = #1055#1086#1074#1077#1088#1085#1077#1085#1085#1103' '#1084#1077#1085#1077#1076#1078#1077#1088
      end
      object N18: TMenuItem
        Caption = #1055#1086#1074#1077#1088#1085#1077#1085#1085#1103' '#1082#1091#1088#39#1108#1088
      end
      object N19: TMenuItem
        Caption = #1055#1086#1074#1077#1088#1077#1085#1085#1103' '#1089#1082#1083#1072#1076
      end
      object N20: TMenuItem
        Caption = #1046#1091#1088#1085#1072#1083' '#1091#1090#1080#1083#1110#1079#1072#1094#1110#1111
      end
      object N21: TMenuItem
        Caption = #1055#1086#1074#1077#1088#1085#1077#1085#1103' '#1079#1072#1074#1077#1088#1096#1077#1085#1110
      end
      object N22: TMenuItem
        Caption = #1047#1072#1084#1110#1085#1080
      end
      object N23: TMenuItem
        Caption = #1057#1087#1080#1089#1072#1085#1085#1103
      end
    end
    object N3: TMenuItem
      Caption = #1044#1086#1074#1110#1076#1085#1080#1082#1080
      object N4: TMenuItem
        Caption = #1042#1110#1076#1076#1110#1083#1080
        OnClick = N4Click
      end
      object N5: TMenuItem
        Caption = #1055#1110#1076#1088#1086#1079#1076#1110#1083#1080
        OnClick = N5Click
      end
      object N6: TMenuItem
        Caption = #1055#1088#1080#1079#1085#1072#1095#1077#1085#1085#1103' '#1087#1083#1072#1090#1077#1078#1091
        OnClick = N6Click
      end
      object N7: TMenuItem
        Caption = #1055#1110#1076#1087#1088#1080#1108#1084#1089#1090#1074#1072
        OnClick = N7Click
      end
      object N8: TMenuItem
        Caption = #1055#1083#1072#1090#1085#1080#1082#1080
        OnClick = N8Click
      end
      object N9: TMenuItem
        Caption = #1041#1072#1085#1082#1080
        OnClick = N9Click
      end
      object N10: TMenuItem
        Caption = #1043#1086#1085#1097#1080#1082#1080
        OnClick = N10Click
      end
      object N11: TMenuItem
        Caption = #1054#1073#1083#1072#1089#1090#1110
        OnClick = N11Click
      end
      object N12: TMenuItem
        Caption = #1055#1083#1072#1090#1092#1086#1088#1084#1080
        OnClick = N12Click
      end
      object N13: TMenuItem
        Caption = #1050#1086#1085#1090#1088#1072#1075#1077#1085#1090#1080
        OnClick = N13Click
      end
      object N14: TMenuItem
        Caption = #1055#1110#1076#1087#1088#1080#1108#1084#1094#1110
      end
      object N15: TMenuItem
        Caption = #1044#1086#1076#1072#1090#1082#1086#1074#1110' '#1076#1072#1085#1110' '#1072#1074#1090#1086
      end
      object OLX1: TMenuItem
        Caption = #1052#1072#1096#1080#1085#1080'  OLX'
      end
      object N24: TMenuItem
        Caption = #1052#1072#1096#1080#1085#1080
        OnClick = N24Click
      end
    end
    object N25: TMenuItem
      Caption = #1057#1077#1088#1074#1110#1089
      object N26: TMenuItem
        Caption = #1055#1072#1088#1086#1083#1110
      end
      object N27: TMenuItem
        Caption = #1047#1084#1110#1085#1072' '#1087#1072#1088#1086#1083#1103
      end
      object N28: TMenuItem
        Caption = #1053#1072#1083#1072#1096#1090#1091#1074#1072#1085#1085#1103
        object N29: TMenuItem
          Caption = #1052#1086#1076#1091#1083#1110
          OnClick = N29Click
        end
        object N30: TMenuItem
          Caption = #1044#1110#1111
        end
        object N31: TMenuItem
          Caption = #1052#1086#1076#1091#1083#1110'+'#1044#1110#1111
        end
        object N32: TMenuItem
          Caption = #1056#1086#1083#1110
          OnClick = N32Click
        end
        object N33: TMenuItem
          Caption = #1052#1086#1076#1091#1083#1110'+'#1044#1110#1111'+'#1056#1086#1083#1110
        end
        object N34: TMenuItem
          Caption = #1052#1086#1076#1091#1083#1110'+'#1043#1088#1110#1076
        end
        object N35: TMenuItem
          Caption = #1052#1086#1076#1091#1083#1110'+'#1047#1072#1087#1080#1090#1080
        end
      end
    end
  end
  object Query1: TMyQuery
    Connection = fmdbmodul.MyCon
    Left = 168
    Top = 48
  end
end
