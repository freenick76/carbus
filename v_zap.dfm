object fmv_zap: Tfmv_zap
  Left = 0
  Top = 0
  Caption = 'fmv_zap'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object Edit1: TEdit
    Left = 8
    Top = 8
    Width = 121
    Height = 23
    TabOrder = 0
  end
  object btnSave: TButton
    Left = 104
    Top = 176
    Width = 75
    Height = 25
    Caption = #1047#1072#1087#1080#1089#1072#1090#1080
    TabOrder = 1
  end
  object btnEsc: TButton
    Left = 288
    Top = 176
    Width = 75
    Height = 25
    Caption = #1042#1080#1093#1110#1076
    TabOrder = 2
    OnClick = btnEscClick
  end
end
