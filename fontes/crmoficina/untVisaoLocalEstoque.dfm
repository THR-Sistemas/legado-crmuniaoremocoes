inherited frmVisaoLocalEstoque: TfrmVisaoLocalEstoque
  Caption = 'CRMi - Vis'#227'o de Local de Estoque'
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
        DataController.DataSource = dmLocalEstoque.dtsLocalEstoque
        object cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn
          DataBinding.FieldName = 'CODFILIAL'
          Width = 85
        end
        object cxGrid1DBTableView1CODLOC: TcxGridDBColumn
          DataBinding.FieldName = 'CODLOC'
          Width = 95
        end
        object cxGrid1DBTableView1NOME: TcxGridDBColumn
          DataBinding.FieldName = 'NOME'
        end
        object cxGrid1DBTableView1NIVELESTOQUE: TcxGridDBColumn
          DataBinding.FieldName = 'NIVELESTOQUE'
          Width = 130
        end
        object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
          DataBinding.FieldName = 'CODCOLIGADA'
          Width = 53
        end
        object cxGrid1DBTableView1INATIVO: TcxGridDBColumn
          DataBinding.FieldName = 'INATIVO'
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
