object fmpasw: Tfmpasw
  Left = 0
  Top = 0
  AutoSize = True
  BorderStyle = bsDialog
  Caption = #1042#1093#1110#1076' '#1074' '#1089#1080#1089#1090#1077#1084#1091
  ClientHeight = 129
  ClientWidth = 321
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  TextHeight = 15
  object DBL: TDBLookupComboBox
    Left = 0
    Top = 0
    Width = 321
    Height = 23
    KeyField = 'id'
    ListField = 'pib'
    ListSource = fmdbmodul.dsuser
    TabOrder = 0
    OnCloseUp = DBLCloseUp
  end
  object Edit1: TEdit
    Left = 0
    Top = 48
    Width = 321
    Height = 23
    TabOrder = 1
    OnKeyPress = Edit1KeyPress
  end
  object Button1: TButton
    Left = 48
    Top = 104
    Width = 75
    Height = 25
    Caption = #1054#1082
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 192
    Top = 104
    Width = 75
    Height = 25
    Caption = #1042#1080#1093#1110#1076
    TabOrder = 3
    OnClick = Button2Click
  end
  object Query2: TMyQuery
    Connection = fmdbmodul.MyCon
    Left = 96
    Top = 56
  end
end
