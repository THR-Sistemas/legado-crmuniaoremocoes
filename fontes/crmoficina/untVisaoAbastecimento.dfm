inherited frmVisaoAbastecimento: TfrmVisaoAbastecimento
  Caption = 'CRMi - Vis'#227'o de Abastecimento'
  ClientHeight = 398
  ClientWidth = 781
  ExplicitWidth = 797
  ExplicitHeight = 437
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 375
    Width = 781
    ExplicitTop = 375
    ExplicitWidth = 781
  end
  inherited pnlBotoes: TPanel
    Height = 375
    ExplicitHeight = 375
    inherited pnlMovimento: TPanel
      Top = 346
      ExplicitTop = 346
    end
    inherited Panel1: TPanel
      Top = 317
      ExplicitTop = 317
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      Height = 317
      ExplicitHeight = 317
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 289
        inherited Panel2: TPanel
          Height = 289
          ExplicitHeight = 289
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 665
    Height = 375
    ExplicitWidth = 665
    ExplicitHeight = 375
    inherited cxGrid1: TcxGrid
      Width = 665
      Height = 344
      ExplicitWidth = 665
      ExplicitHeight = 344
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmAbastecimento.dtsAbastecimento
        object cxGrid1DBTableView1Column1: TcxGridDBColumn
          DataBinding.FieldName = 'IDCRMABASTECIMENTO'
          Width = 71
        end
        object cxGrid1DBTableView1Column2: TcxGridDBColumn
          DataBinding.FieldName = 'DATA'
          Width = 98
        end
        object cxGrid1DBTableView1Column11: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOOBJETO'
          Width = 267
        end
        object cxGrid1DBTableView1Column6: TcxGridDBColumn
          DataBinding.FieldName = 'NUMERODOCUMENTO'
        end
        object cxGrid1DBTableView1Column7: TcxGridDBColumn
          DataBinding.FieldName = 'PRECOUNITARIO'
          Width = 74
        end
        object cxGrid1DBTableView1Column8: TcxGridDBColumn
          DataBinding.FieldName = 'QUANTIDADE'
        end
        object cxGrid1DBTableView1Column9: TcxGridDBColumn
          DataBinding.FieldName = 'VALORTOTAL'
        end
        object cxGrid1DBTableView1Column10: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOCOMBUSTIVEL'
          Width = 126
        end
        object cxGrid1DBTableView1Column12: TcxGridDBColumn
          DataBinding.FieldName = 'NOMEFORNECEDOR'
          Width = 332
        end
        object cxGrid1DBTableView1Column3: TcxGridDBColumn
          DataBinding.FieldName = 'PREFIXO'
        end
        object cxGrid1DBTableView1Column4: TcxGridDBColumn
          DataBinding.FieldName = 'CODCCUSTO'
        end
        object cxGrid1DBTableView1Column5: TcxGridDBColumn
          DataBinding.FieldName = 'NOMECUSTO'
        end
      end
    end
    inherited Panel3: TPanel
      Width = 665
      ExplicitWidth = 665
      inherited edtPesquisa: TEdit
        CharCase = ecUpperCase
      end
    end
  end
end
