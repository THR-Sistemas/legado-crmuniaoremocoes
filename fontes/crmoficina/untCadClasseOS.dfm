inherited frmCadClasseOS: TfrmCadClasseOS
  Caption = 'Cadastro de Classe de O.S.'
  ClientHeight = 347
  ClientWidth = 599
  ExplicitWidth = 605
  ExplicitHeight = 376
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 328
    Width = 599
    ExplicitTop = 328
    ExplicitWidth = 599
  end
  inherited pnlBotoes: TPanel
    Height = 328
    ExplicitHeight = 328
    inherited PageControl1: TPageControl
      Height = 299
      ExplicitHeight = 299
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 271
        inherited Panel1: TPanel
          Height = 271
          ExplicitHeight = 271
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 271
        inherited Panel2: TPanel
          Height = 271
          ExplicitHeight = 271
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 299
      ExplicitTop = 299
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 483
    Height = 328
    ExplicitLeft = 118
    ExplicitTop = 8
    ExplicitWidth = 483
    ExplicitHeight = 328
    object Label3: TLabel
      Left = 14
      Top = 60
      Width = 46
      Height = 13
      Caption = 'Descri'#231#227'o'
    end
    object Label4: TLabel
      Left = 14
      Top = 19
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object dbDESCRICAO: TDBEdit
      Left = 14
      Top = 75
      Width = 449
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'DESCRICAO'
      DataSource = dmClasseOS.dtsClasseOS
      TabOrder = 1
    end
    object dbID: TDBEdit
      Left = 14
      Top = 33
      Width = 81
      Height = 21
      Color = clSilver
      DataField = 'IDCRMCLASSEOS'
      DataSource = dmClasseOS.dtsClasseOS
      ReadOnly = True
      TabOrder = 0
    end
    object dbrClasse: TDBRadioGroup
      Left = 14
      Top = 130
      Width = 168
      Height = 36
      Caption = 'Tipo'
      Columns = 2
      DataField = 'TIPOCLASSE'
      DataSource = dmClasseOS.dtsClasseOS
      Items.Strings = (
        'Corretiva'
        'Preventiva')
      TabOrder = 2
      Values.Strings = (
        'C'
        'P')
      Visible = False
    end
    object GroupBox1: TGroupBox
      Left = 14
      Top = 184
      Width = 443
      Height = 129
      Caption = 'Informativos por E-mail '
      TabOrder = 3
      object Label5: TLabel
        Left = 18
        Top = 25
        Width = 173
        Height = 13
        Caption = 'E- mail do Depto.Recursos Humanos'
      end
      object Label6: TLabel
        Left = 18
        Top = 73
        Width = 131
        Height = 13
        Caption = 'E- mail do Depto.Financeiro'
      end
      object dbWorkflowRH: TDBEdit
        Left = 18
        Top = 44
        Width = 401
        Height = 21
        Color = clWhite
        DataField = 'WORKFLOWRH'
        DataSource = dmClasseOS.dtsClasseOS
        TabOrder = 0
      end
      object dbWorkFlowFinan: TDBEdit
        Left = 18
        Top = 92
        Width = 401
        Height = 21
        Color = clWhite
        DataField = 'WORKFLOWFINAN'
        DataSource = dmClasseOS.dtsClasseOS
        TabOrder = 1
      end
    end
    object dbchkDESCONTORH: TDBCheckBox
      Left = 14
      Top = 105
      Width = 161
      Height = 17
      Caption = 'Apontar desconto para RH'
      DataField = 'DESCONTORH'
      DataSource = dmClasseOS.dtsClasseOS
      TabOrder = 4
      ValueChecked = '1'
      ValueUnchecked = '0'
    end
  end
end
