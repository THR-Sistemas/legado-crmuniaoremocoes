inherited frmVisaoProdutoLocInfo: TfrmVisaoProdutoLocInfo
  BorderIcons = [biSystemMenu]
  Caption = 'CRMi - Informa'#231#245'es de Estoque'
  ClientHeight = 562
  ClientWidth = 1008
  FormStyle = fsNormal
  Position = poScreenCenter
  WindowState = wsNormal
  ExplicitWidth = 1024
  ExplicitHeight = 600
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 539
    Width = 1008
    ExplicitTop = 539
    ExplicitWidth = 1008
  end
  inherited pnlBotoes: TPanel
    Height = 539
    ExplicitHeight = 539
    inherited pnlMovimento: TPanel
      Top = 510
      ExplicitTop = 510
    end
    inherited Panel1: TPanel
      Top = 481
      ExplicitTop = 481
    end
    inherited PageControl1: TPageControl
      Height = 481
      ExplicitHeight = 481
      inherited tbs1: TTabSheet
        ExplicitHeight = 453
        inherited Panel2: TPanel
          Height = 453
          ExplicitHeight = 453
          inherited btnAdicionar: TJvXPButton
            Top = 106
            Visible = False
            ExplicitTop = 106
          end
          inherited btnEditar: TJvXPButton
            Top = 147
            Visible = False
            ExplicitTop = 147
          end
          inherited btnExcluir: TJvXPButton
            Top = 188
            Visible = False
            ExplicitTop = 188
          end
          inherited btnAtualizar: TJvXPButton
            Top = 24
            ExplicitTop = 24
          end
          inherited btnFiltrar: TJvXPButton
            Visible = False
          end
          inherited JvXPButton1: TJvXPButton
            Top = 65
            ExplicitTop = 65
          end
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 892
    Height = 539
    ExplicitWidth = 892
    ExplicitHeight = 539
    inherited cxGrid1: TcxGrid
      Width = 892
      Height = 508
      ExplicitWidth = 892
      ExplicitHeight = 508
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmProdutoLocInfo.dtsPrdLocInfo
        object cxGrid1DBTableView1IDPRD: TcxGridDBColumn
          DataBinding.FieldName = 'IDPRD'
        end
        object cxGrid1DBTableView1IDPRDLOCINFO: TcxGridDBColumn
          DataBinding.FieldName = 'IDPRDLOCINFO'
        end
        object cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn
          DataBinding.FieldName = 'NOMEFANTASIA'
        end
        object cxGrid1DBTableView1SALDOFISICO2: TcxGridDBColumn
          DataBinding.FieldName = 'SALDOFISICO2'
        end
        object cxGrid1DBTableView1SALDFISMIN: TcxGridDBColumn
          DataBinding.FieldName = 'SALDFISMIN'
        end
        object cxGrid1DBTableView1PONTOREPOSICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PONTOREPOSICAO'
        end
        object cxGrid1DBTableView1SALDOFISMAX: TcxGridDBColumn
          DataBinding.FieldName = 'SALDOFISMAX'
        end
        object cxGrid1DBTableView1CODLOC: TcxGridDBColumn
          DataBinding.FieldName = 'CODLOC'
        end
        object cxGrid1DBTableView1Nome: TcxGridDBColumn
          DataBinding.FieldName = 'Nome'
        end
        object cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn
          DataBinding.FieldName = 'CODFILIAL'
        end
        object cxGrid1DBTableView1NomeFilial: TcxGridDBColumn
          DataBinding.FieldName = 'NomeFilial'
        end
      end
    end
    inherited Panel3: TPanel
      Width = 892
      ExplicitWidth = 892
    end
  end
end
