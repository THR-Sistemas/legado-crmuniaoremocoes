inherited frmCadLocalEstoque: TfrmCadLocalEstoque
  Caption = 'CRMi - Cadastro de Local de Estoque'
  ClientHeight = 344
  ClientWidth = 647
  ExplicitWidth = 653
  ExplicitHeight = 373
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 325
    Width = 647
    ExplicitTop = 325
    ExplicitWidth = 647
  end
  inherited pnlBotoes: TPanel
    Height = 325
    ExplicitHeight = 325
    inherited PageControl1: TPageControl
      Height = 296
      ActivePage = tbs1
      ExplicitHeight = 296
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 268
        inherited Panel1: TPanel
          Height = 268
          ExplicitHeight = 268
          inherited btnAdicionar: TJvXPButton
            Top = 20
            ExplicitTop = 20
          end
          inherited btnEditar: TJvXPButton
            Top = 61
            ExplicitTop = 61
          end
          inherited btnExcluir: TJvXPButton
            Top = 102
            ExplicitTop = 102
          end
          inherited btnAtualizar: TJvXPButton
            Top = 143
            ExplicitTop = 143
          end
          inherited btSair: TJvXPButton
            Top = 184
            ExplicitTop = 184
          end
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 268
        inherited Panel2: TPanel
          Height = 268
          ExplicitHeight = 268
          inherited btnConfirmar: TJvXPButton
            Top = 20
            ExplicitTop = 20
          end
          inherited btnCancelar: TJvXPButton
            Top = 56
            ExplicitTop = 56
          end
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 296
      ExplicitTop = 296
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 531
    Height = 325
    ExplicitWidth = 531
    ExplicitHeight = 325
    object Label6: TLabel
      Left = 14
      Top = 19
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object Label7: TLabel
      Left = 14
      Top = 73
      Width = 46
      Height = 13
      Caption = 'Descri'#231#227'o'
    end
    object Label3: TLabel
      Left = 14
      Top = 121
      Width = 23
      Height = 13
      Caption = 'N'#237'vel'
    end
    object Label9: TLabel
      Left = 101
      Top = 121
      Width = 20
      Height = 13
      Caption = 'Filial'
    end
    object dbID: TDBEdit
      Left = 14
      Top = 33
      Width = 81
      Height = 21
      TabStop = False
      Color = clInfoBk
      DataField = 'CODLOC'
      DataSource = dmLocalEstoque.dtsLocalEstoque
      TabOrder = 0
    end
    object dbNome: TDBEdit
      Left = 14
      Top = 88
      Width = 445
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'NOME'
      DataSource = dmLocalEstoque.dtsLocalEstoque
      TabOrder = 1
    end
    object chkUltimoNivel: TDBCheckBox
      Left = 467
      Top = 90
      Width = 46
      Height = 17
      Caption = 'Ativo'
      DataField = 'INATIVO'
      DataSource = dmLocalEstoque.dtsLocalEstoque
      TabOrder = 2
      ValueChecked = '0'
      ValueUnchecked = '1'
    end
    object dbNivel: TDBEdit
      Left = 14
      Top = 136
      Width = 81
      Height = 21
      CharCase = ecUpperCase
      DataField = 'NIVELESTOQUE'
      DataSource = dmLocalEstoque.dtsLocalEstoque
      TabOrder = 3
    end
    object lcbFilial: TDBLookupComboBox
      Left = 101
      Top = 136
      Width = 358
      Height = 21
      Color = clInfoBk
      DataField = 'CODFILIAL'
      DataSource = dmLocalEstoque.dtsLocalEstoque
      KeyField = 'CODFILIAL'
      ListField = 'NOMEFANTASIA'
      ListSource = dmLocalEstoque.dtsFilial
      TabOrder = 4
    end
  end
end
