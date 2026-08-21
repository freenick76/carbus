inherited fmv_yur_os: Tfmv_yur_os
  AutoSize = True
  Caption = 'fmv_yur_os'
  ClientHeight = 162
  ClientWidth = 711
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 727
  ExplicitHeight = 201
  TextHeight = 15
  object Label1: TLabel [0]
    Left = 0
    Top = 0
    Width = 59
    Height = 23
    Caption = #1028#1056#1044#1055#1054
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel [1]
    Left = 0
    Top = 39
    Width = 82
    Height = 23
    Caption = #1055#1088#1110#1079#1074#1080#1097#1077
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel [2]
    Left = 391
    Top = 39
    Width = 33
    Height = 23
    Caption = #1030#1084#39#1103
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel [3]
    Left = 0
    Top = 83
    Width = 100
    Height = 23
    Caption = #1055#1086' '#1073#1072#1090#1100#1082#1086#1074#1110
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label5: TLabel [4]
    Left = 402
    Top = 83
    Width = 70
    Height = 23
    Caption = #1058#1077#1083#1077#1092#1086#1085
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  inherited Edit1: TEdit
    Left = 66
    Top = 1
    Width = 278
    StyleElements = [seFont, seClient, seBorder]
    OnKeyDown = Edit1KeyDown
    ExplicitLeft = 66
    ExplicitTop = 1
    ExplicitWidth = 278
  end
  inherited btnSave: TButton
    Left = 213
    Top = 137
    TabOrder = 5
    OnClick = btnSaveClick
    ExplicitLeft = 213
    ExplicitTop = 137
  end
  inherited btnEsc: TButton
    Left = 397
    Top = 137
    TabOrder = 6
    ExplicitLeft = 397
    ExplicitTop = 137
  end
  object Edit2: TEdit
    Left = 88
    Top = 42
    Width = 289
    Height = 23
    TabOrder = 1
    OnKeyDown = Edit1KeyDown
  end
  object Edit3: TEdit
    Left = 430
    Top = 42
    Width = 278
    Height = 23
    TabOrder = 2
    OnKeyDown = Edit1KeyDown
  end
  object Edit4: TEdit
    Left = 110
    Top = 83
    Width = 278
    Height = 23
    TabOrder = 3
    OnKeyDown = Edit1KeyDown
  end
  object Edit5: TEdit
    Left = 481
    Top = 83
    Width = 230
    Height = 23
    TabOrder = 4
    OnKeyDown = Edit1KeyDown
  end
end
