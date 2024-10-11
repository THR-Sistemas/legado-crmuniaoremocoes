inherited frmCadCaixinhaItens: TfrmCadCaixinhaItens
  Caption = 'Itens do Caixinha'
  ClientHeight = 317
  ExplicitHeight = 346
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 298
    ExplicitTop = 298
  end
  inherited pnlBotoes: TPanel
    Height = 298
    ExplicitHeight = 298
    inherited PageControl1: TPageControl
      Height = 269
      ExplicitHeight = 269
      inherited tbs1: TTabSheet
        inherited Panel1: TPanel
          Height = 241
          ExplicitHeight = 241
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 241
        inherited Panel2: TPanel
          Height = 241
          ExplicitHeight = 241
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 269
      ExplicitTop = 269
    end
  end
  inherited pnlTrabalho: TPanel
    Height = 298
    ExplicitHeight = 298
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 732
      Height = 298
      ActivePage = tsDados
      Align = alClient
      TabOrder = 0
      object tsDados: TTabSheet
        Caption = 'Dados'
        OnShow = tsDadosShow
        object GroupBox1: TGroupBox
          Left = 0
          Top = 0
          Width = 724
          Height = 270
          Align = alClient
          TabOrder = 0
          object Label4: TLabel
            Left = 135
            Top = 14
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
          end
          object Label3: TLabel
            Left = 8
            Top = 14
            Width = 38
            Height = 13
            Caption = 'Produto'
          end
          object Label9: TLabel
            Left = 8
            Top = 110
            Width = 48
            Height = 13
            Caption = 'Valor (R$)'
          end
          object Label10: TLabel
            Left = 101
            Top = 111
            Width = 23
            Height = 13
            Caption = 'Data'
          end
          object Label5: TLabel
            Left = 207
            Top = 108
            Width = 79
            Height = 13
            Caption = 'Centro de Custo'
          end
          object lblHistorico: TLabel
            Left = 8
            Top = 57
            Width = 58
            Height = 13
            BiDiMode = bdLeftToRight
            Caption = 'Observa'#231#227'o'
            ParentBiDiMode = False
          end
          object dbedt_CodigoPrd: TDBEdit
            Left = 8
            Top = 30
            Width = 121
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CODIGOPRD'
            DataSource = dmCaixinha.dtsCaixinhaItens
            TabOrder = 0
            OnExit = dbedt_CodigoPrdExit
          end
          object dbEdt_NomeFantasia: TDBEdit
            Left = 135
            Top = 30
            Width = 393
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NOMEFANTASIA'
            DataSource = dmCaixinha.dtsCaixinhaItens
            TabOrder = 1
            OnExit = dbedt_CodigoPrdExit
          end
          object dbedtPrcUnitario: TDBEdit
            Left = 8
            Top = 127
            Width = 85
            Height = 21
            Color = clInfoBk
            DataField = 'PRECOUNITARIO'
            DataSource = dmCaixinha.dtsCaixinhaItens
            TabOrder = 3
          end
          object dbData: TJvDBDateEdit
            Left = 100
            Top = 127
            Width = 99
            Height = 21
            DataField = 'DATAITEM'
            DataSource = dmCaixinha.dtsCaixinhaItens
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 4
          end
          object DBEdt_CodCCusto: TDBEdit
            Left = 207
            Top = 127
            Width = 89
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CODCCUSTO'
            DataSource = dmCaixinha.dtsCaixinhaItens
            TabOrder = 5
            OnExit = DBEdt_CodCCustoExit
          end
          object DbedtCusto_Nome: TDBEdit
            Left = 302
            Top = 127
            Width = 226
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CENTROCUSTO'
            DataSource = dmCaixinha.dtsCaixinhaItens
            TabOrder = 6
            OnExit = DBEdt_CodCCustoExit
          end
          object dbedt_Obs: TDBEdit
            Left = 8
            Top = 76
            Width = 520
            Height = 21
            Color = clWhite
            DataField = 'HISTORICOITEM'
            DataSource = dmCaixinha.dtsCaixinhaItens
            TabOrder = 2
          end
        end
      end
    end
  end
end
