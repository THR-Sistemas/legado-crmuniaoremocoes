inherited frmVisaoFuncao: TfrmVisaoFuncao
  Caption = 'CRMi - Vis'#227'o de Fun'#231#227'o'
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
    end
    inherited PageControl1: TPageControl
      Height = 317
      ExplicitHeight = 317
      inherited tbs1: TTabSheet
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
        DataController.DataSource = dmFuncao.dtsFuncao
        object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
          DataBinding.FieldName = 'CODCOLIGADA'
          Width = 50
        end
        object cxGrid1DBTableView1IDCRMFUNCAO: TcxGridDBColumn
          DataBinding.FieldName = 'IDCRMFUNCAO'
          Width = 77
        end
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
          Width = 184
        end
        object cxGrid1DBTableView1DATACRIACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DATACRIACAO'
          Width = 89
        end
        object cxGrid1DBTableView1USUARIOCRIACAO: TcxGridDBColumn
          DataBinding.FieldName = 'USUARIOCRIACAO'
          Width = 93
        end
        object cxGrid1DBTableView1DATAALTERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DATAALTERACAO'
          Width = 90
        end
        object cxGrid1DBTableView1USUARIOALTERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'USUARIOALTERACAO'
          Width = 103
        end
        object cxGrid1DBTableView1CODIGO: TcxGridDBColumn
          DataBinding.FieldName = 'CODIGO'
          Width = 60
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
