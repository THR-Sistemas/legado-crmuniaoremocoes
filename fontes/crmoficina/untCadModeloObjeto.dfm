inherited frmCadModeloObjeto: TfrmCadModeloObjeto
  Caption = 'CRMi - Cadastro de Modelo de Objeto'
  ClientHeight = 344
  ClientWidth = 584
  ExplicitWidth = 590
  ExplicitHeight = 373
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 325
    Width = 584
    ExplicitTop = 325
    ExplicitWidth = 584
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
    Width = 468
    Height = 325
    ExplicitWidth = 468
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
    object Label40: TLabel
      Left = 14
      Top = 123
      Width = 20
      Height = 13
      Caption = 'Eixo'
    end
    object dbID: TDBEdit
      Left = 14
      Top = 33
      Width = 81
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'IDCRMMODELOOBJETO'
      DataSource = dmModeloObjeto.dtsModeloObjeto
      Enabled = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbNome: TDBEdit
      Left = 14
      Top = 88
      Width = 441
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'DESCRICAO'
      DataSource = dmModeloObjeto.dtsModeloObjeto
      TabOrder = 1
    end
    object dbcAtivo: TDBCheckBox
      Left = 403
      Top = 139
      Width = 46
      Height = 17
      Caption = 'Ativo'
      DataField = 'ATIVO'
      DataSource = dmModeloObjeto.dtsModeloObjeto
      TabOrder = 4
      ValueChecked = 'S'
      ValueUnchecked = 'N'
    end
    object dbedt_IDCRMEIXO: TDBEdit
      Left = 14
      Top = 137
      Width = 50
      Height = 21
      DataField = 'IDCRMEIXO'
      DataSource = dmModeloObjeto.dtsModeloObjeto
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnExit = dbedt_IDCRMEIXOExit
    end
    object dbedtEixo_DESCRICAO: TDBEdit
      Left = 65
      Top = 137
      Width = 325
      Height = 21
      DataField = 'DESCRICAOEIXO'
      DataSource = dmModeloObjeto.dtsModeloObjeto
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnExit = dbedt_IDCRMEIXOExit
    end
  end
end
