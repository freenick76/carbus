inherited fmv_zap_d: Tfmv_zap_d
  AutoSize = True
  Caption = 'fmv_zap_d'
  ClientHeight = 87
  ClientWidth = 475
  Position = poDesktopCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 491
  ExplicitHeight = 126
  TextHeight = 15
  object Label1: TLabel [0]
    Left = 0
    Top = 0
    Width = 47
    Height = 23
    Caption = #1053#1072#1079#1074#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  inherited Edit1: TEdit
    Left = 58
    Top = 0
    Width = 415
    StyleElements = [seFont, seClient, seBorder]
    ExplicitLeft = 58
    ExplicitTop = 0
    ExplicitWidth = 415
  end
  inherited btnSave: TButton
    Left = 120
    Top = 54
    OnClick = btnSaveClick
    ExplicitLeft = 120
    ExplicitTop = 54
  end
  inherited btnEsc: TButton
    Left = 248
    Top = 54
    ExplicitLeft = 248
    ExplicitTop = 54
  end
end
