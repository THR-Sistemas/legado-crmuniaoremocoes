inherited frmCadColaborador: TfrmCadColaborador
  Caption = 'CRMi - Cadastro de Colaborador'
  ClientHeight = 336
  ClientWidth = 647
  ExplicitWidth = 653
  ExplicitHeight = 365
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 317
    Width = 647
    ExplicitTop = 317
    ExplicitWidth = 647
  end
  inherited pnlBotoes: TPanel
    Height = 317
    ExplicitHeight = 317
    inherited PageControl1: TPageControl
      Height = 288
      ActivePage = tbs1
      ExplicitHeight = 288
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 260
        inherited Panel1: TPanel
          Height = 260
          ExplicitHeight = 260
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
        ExplicitHeight = 260
        inherited Panel2: TPanel
          Height = 260
          ExplicitHeight = 260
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
      Top = 288
      ExplicitTop = 288
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 531
    Height = 317
    ExplicitWidth = 531
    ExplicitHeight = 317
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
      Width = 27
      Height = 13
      Caption = 'Nome'
    end
    object Label3: TLabel
      Left = 288
      Top = 73
      Width = 71
      Height = 13
      Caption = 'Nome Fantasia'
    end
    object dbID: TDBEdit
      Left = 14
      Top = 34
      Width = 81
      Height = 21
      TabStop = False
      Color = clInfoBk
      DataField = 'IDCRMCOLABORADOR'
      DataSource = dmColaborador.dtsColaborador
      TabOrder = 0
      OnChange = dbIDChange
    end
    object dbNome: TDBEdit
      Left = 14
      Top = 88
      Width = 267
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'NOME'
      DataSource = dmColaborador.dtsColaborador
      TabOrder = 1
    end
    object chkAtivo: TDBCheckBox
      Left = 477
      Top = 90
      Width = 65
      Height = 17
      Caption = 'Ativo'
      DataField = 'ATIVO'
      DataSource = dmColaborador.dtsColaborador
      TabOrder = 3
      ValueChecked = 'S'
      ValueUnchecked = 'N'
    end
    object dbNomeFantasia: TDBEdit
      Left = 288
      Top = 88
      Width = 181
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'NOMEFANTASIA'
      DataSource = dmColaborador.dtsColaborador
      TabOrder = 2
    end
  end
end
