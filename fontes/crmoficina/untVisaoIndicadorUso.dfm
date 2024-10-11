inherited frmVisaoIndicadorUso: TfrmVisaoIndicadorUso
  Caption = 'CRMi - Vis'#227'o de Indicador de Uso'
  ClientHeight = 388
  ClientWidth = 731
  ExplicitWidth = 747
  ExplicitHeight = 427
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 365
    Width = 731
    ExplicitTop = 365
    ExplicitWidth = 731
  end
  inherited pnlBotoes: TPanel
    Height = 365
    ExplicitHeight = 365
    inherited pnlMovimento: TPanel
      Top = 336
      ExplicitTop = 336
    end
    inherited Panel1: TPanel
      Top = 307
      ExplicitTop = 307
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      Height = 307
      ExplicitHeight = 307
      inherited tbs1: TTabSheet
        inherited Panel2: TPanel
          Height = 279
          ExplicitHeight = 279
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 615
    Height = 365
    ExplicitWidth = 615
    ExplicitHeight = 365
    inherited cxGrid1: TcxGrid
      Width = 615
      Height = 334
      ExplicitWidth = 615
      ExplicitHeight = 334
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmIndicadorUso.dtsIndicadorUso
        object cxGrid1DBTableView1IDCRMINDICADORUSO: TcxGridDBColumn
          DataBinding.FieldName = 'IDCRMINDICADORUSO'
          Width = 88
        end
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
          Width = 386
        end
        object cxGrid1DBTableView1CODUND: TcxGridDBColumn
          DataBinding.FieldName = 'CODUND'
          Width = 45
        end
      end
    end
    inherited Panel3: TPanel
      Width = 615
      ExplicitWidth = 615
    end
  end
end
