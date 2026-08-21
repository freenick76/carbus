inherited fmbase_tree_grid: Tfmbase_tree_grid
  Caption = 'fmbase_tree_grid'
  StyleElements = [seFont, seClient, seBorder]
  TextHeight = 15
  inherited PC: TPageControl
    ExplicitTop = 41
    ExplicitHeight = 475
  end
  inherited Panel1: TPanel
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 0
  end
  inherited Panel2: TPanel
    StyleElements = [seFont, seClient, seBorder]
  end
  inherited Panel3: TPanel
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 41
    ExplicitHeight = 475
    inherited Panel4: TPanel
      Width = 300
      Caption = ''
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 300
      ExplicitHeight = 473
      object Tree: TTreeView
        Left = 1
        Top = 1
        Width = 298
        Height = 471
        Align = alClient
        Indent = 19
        TabOrder = 0
        OnChange = TreeChange
        OnExpanding = TreeExpanding
      end
    end
    inherited Panel5: TPanel
      Left = 301
      Width = 785
      StyleElements = [seFont, seClient, seBorder]
      ExplicitLeft = 301
      ExplicitWidth = 785
      ExplicitHeight = 473
      inherited PgC: TPageControl
        Width = 783
        ExplicitWidth = 783
        ExplicitHeight = 471
        inherited TabSheet2: TTabSheet
          ExplicitWidth = 775
          inherited DBGrid1: TMyDBGrid
            Width = 775
          end
        end
      end
    end
  end
  inherited Query1: TMyQuery
    Left = 472
    Top = 198
  end
  object QTree: TMyQuery
    Left = 113
    Top = 311
  end
  object QVetki: TMyQuery
    Left = 105
    Top = 199
  end
end
