inherited frmVisaoPneu: TfrmVisaoPneu
  Caption = 'CRMi - Vis'#227'o de Pneu'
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
        DataController.DataSource = dmPneu.dtsPneu
        object cxGrid1DBTableView1IDCRMPNEU: TcxGridDBColumn
          DataBinding.FieldName = 'IDCRMPNEU'
          Width = 71
        end
        object cxGrid1DBTableView1NUMEROFOGO: TcxGridDBColumn
          DataBinding.FieldName = 'NUMEROFOGO'
          Width = 121
        end
        object cxGrid1DBTableView1SERIE: TcxGridDBColumn
          DataBinding.FieldName = 'SERIE'
        end
        object cxGrid1DBTableView1DESCRICAOMARCA: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOMARCA'
          Width = 186
        end
        object cxGrid1DBTableView1DESCRICAODIMENSAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAODIMENSAO'
          Width = 196
        end
        object cxGrid1DBTableView1DESCRICAODESENHO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAODESENHO'
        end
        object cxGrid1DBTableView1DESCRICAOSTATUS: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOSTATUS'
        end
        object cxGrid1DBTableView1DESCRICAOTIPO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOTIPO'
          Width = 129
        end
        object cxGrid1DBTableView1KMACUMULADA: TcxGridDBColumn
          DataBinding.FieldName = 'KMACUMULADA'
          Width = 76
        end
        object cxGrid1DBTableView1NUMEROVIDAS: TcxGridDBColumn
          DataBinding.FieldName = 'NUMEROVIDAS'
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
