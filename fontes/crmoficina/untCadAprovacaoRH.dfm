inherited frmCadAprovacaoRH: TfrmCadAprovacaoRH
  Caption = 'Aprova'#231#227'o de Descontos'
  ClientHeight = 618
  ClientWidth = 887
  ExplicitWidth = 893
  ExplicitHeight = 647
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 599
    Width = 887
    ExplicitTop = 599
    ExplicitWidth = 887
  end
  inherited pnlBotoes: TPanel
    Height = 599
    ExplicitHeight = 599
    inherited PageControl1: TPageControl
      Height = 570
      ActivePage = tbs1
      ExplicitHeight = 570
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 542
        inherited Panel1: TPanel
          Height = 542
          ExplicitHeight = 542
          inherited btnAdicionar: TJvXPButton
            Top = 109
            Visible = False
            ExplicitTop = 109
          end
          inherited btnEditar: TJvXPButton
            Top = 150
            Visible = False
            ExplicitTop = 150
          end
          inherited btnExcluir: TJvXPButton
            Top = 192
            Visible = False
            ExplicitTop = 192
          end
          inherited btnAtualizar: TJvXPButton
            Top = 26
            ExplicitTop = 26
          end
          inherited btSair: TJvXPButton
            Top = 67
            ExplicitTop = 67
          end
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 542
        inherited Panel2: TPanel
          Height = 542
          ExplicitHeight = 542
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 570
      ExplicitTop = 570
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 771
    Height = 599
    ExplicitWidth = 771
    ExplicitHeight = 599
    object pcDados: TPageControl
      Left = 0
      Top = 0
      Width = 771
      Height = 599
      ActivePage = tsIdentificacao
      Align = alClient
      TabOrder = 0
      object tsIdentificacao: TTabSheet
        Caption = 'Dados'
        object GroupBox1: TGroupBox
          Left = 0
          Top = 237
          Width = 763
          Height = 121
          Align = alTop
          Caption = 'Dados do Funcion'#225'rio '
          TabOrder = 0
          object Label9: TLabel
            Left = 16
            Top = 21
            Width = 31
            Height = 13
            Caption = 'Chapa'
          end
          object Label10: TLabel
            Left = 108
            Top = 21
            Width = 100
            Height = 13
            Caption = 'Nome do Funcion'#225'rio'
          end
          object Label11: TLabel
            Left = 431
            Top = 21
            Width = 32
            Height = 13
            Caption = 'Sal'#225'rio'
          end
          object Label12: TLabel
            Left = 535
            Top = 21
            Width = 68
            Height = 13
            Caption = 'Valor da Multa'
          end
          object Label15: TLabel
            Left = 16
            Top = 75
            Width = 79
            Height = 13
            Caption = 'N'#186'. Funcion'#225'rios'
          end
          object Label16: TLabel
            Left = 108
            Top = 75
            Width = 49
            Height = 13
            Caption = 'Valor Final'
          end
          object DBEdit7: TDBEdit
            Left = 16
            Top = 40
            Width = 86
            Height = 21
            Color = 15724527
            DataField = 'CHAPA'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 0
          end
          object DBEdit8: TDBEdit
            Left = 108
            Top = 40
            Width = 317
            Height = 21
            Color = 15724527
            DataField = 'FUNCIONARIO'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 1
          end
          object DBEdit9: TDBEdit
            Left = 431
            Top = 40
            Width = 98
            Height = 21
            Color = 15724527
            DataField = 'SALARIO'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 2
          end
          object DBEdit10: TDBEdit
            Left = 535
            Top = 40
            Width = 98
            Height = 21
            Color = 15724527
            DataField = 'VALORMULTA'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 3
          end
          object DBEdit13: TDBEdit
            Left = 16
            Top = 92
            Width = 86
            Height = 21
            Color = 15724527
            DataField = 'NUMFUNC'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 4
          end
          object DBEdit14: TDBEdit
            Left = 108
            Top = 92
            Width = 86
            Height = 21
            Color = 15724527
            DataField = 'VALORFINAL'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            ReadOnly = True
            TabOrder = 5
          end
          object btnAbrirAnexo: TJvXPButton
            Left = 200
            Top = 88
            Width = 103
            Height = 27
            Hint = 'Processar Ordem de Servi'#231'o'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Abrir Anexos'
            TabOrder = 6
            Glyph.Data = {
              07544269746D617036030000424D360300000000000036000000280000001000
              000010000000010018000000000000030000C40E0000C40E0000000000000000
              0000FFFFFFFFFFFF414141020202020202020202020202020202020202020202
              020202020202020202020202414141FFFFFFFFFFFF4444440505050505050505
              0505050505050505050505050505050505050505050505050505050505050544
              4444FFFFFF090909090909656565D1D1D1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFD1D1D1656565090909090909FFFFFF0C0C0C0C0C0CD2D2D2FFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D20C0C0C0C
              0C0CFFFFFF0F0F0F0F0F0FFFFFFFFFFFFFFFFFFFFFFFFFA6A6A61E1E1ED3D3D3
              FFFFFFFFFFFFFFFFFFFFFFFF0F0F0F0F0F0FFFFFFF131313131313FFFFFFFFFF
              FFFFFFFFA7A7A7131313131313313131FFFFFFFFFFFFFFFFFFFFFFFF13131313
              1313FFFFFF161616161616FFFFFFFFFFFFA9A9A9161616161616161616161616
              5F5F5FFFFFFFFFFFFFFFFFFF161616161616FFFFFF1A1A1A1A1A1AFFFFFFAAAA
              AA1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A9B9B9BFFFFFFFFFFFFA9A9A91A
              1A1AFFFFFF1D1D1D1D1D1DFFFFFF1D1D1D1D1D1D1D1D1D1D1D1D1D1D1D1D1D1D
              1D1D1D1D1D1DD6D6D6FFFFFFFFFFFFB9B9B9FFFFFF202020202020FFFFFFACAC
              AC2020202020204A4A4AFFFFFF4A4A4A2020202020203C3C3CF2F2F2FFFFFFFF
              FFFFFFFFFF242424242424FFFFFFFFFFFFADADAD4D4D4DFFFFFFFFFFFFFFFFFF
              4D4D4D242424242424696969FFFFFFFFFFFFFFFFFF272727272727D7D7D7FFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF505050272727272727A1A1A1FF
              FFFFFFFFFF2B2B2B2B2B2B7B7B7BCBCBCBCBCBCBCBCBCBFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFF5252522B2B2B606060FFFFFFFFFFFF6262622E2E2E2E2E2E2E2E
              2E2E2E2E2E2E2E2E2E2EB2B2B2FFFFFFFFFFFFFFFFFFFFFFFF5555558A8A8AFF
              FFFFFFFFFFFFFFFF656565313131313131313131313131313131313131BFBFBF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnAbrirAnexoClick
          end
        end
        object GroupBox2: TGroupBox
          Left = 0
          Top = 0
          Width = 763
          Height = 237
          Align = alTop
          Caption = ' Dados da Ordem de Servi'#231'o '
          TabOrder = 1
          object Label3: TLabel
            Left = 16
            Top = 21
            Width = 61
            Height = 13
            Caption = 'Classifica'#231#227'o'
          end
          object Label4: TLabel
            Left = 263
            Top = 21
            Width = 22
            Height = 13
            Caption = 'Item'
          end
          object Label5: TLabel
            Left = 375
            Top = 69
            Width = 105
            Height = 13
            Caption = 'Respons'#225'vel pela O.S'
          end
          object Label6: TLabel
            Left = 567
            Top = 21
            Width = 33
            Height = 13
            Caption = 'Objeto'
          end
          object Label7: TLabel
            Left = 16
            Top = 69
            Width = 25
            Height = 13
            Caption = 'Placa'
          end
          object Label8: TLabel
            Left = 82
            Top = 69
            Width = 20
            Height = 13
            Caption = 'Filial'
          end
          object Label18: TLabel
            Left = 16
            Top = 112
            Width = 58
            Height = 13
            Caption = 'Observa'#231#227'o'
          end
          object Label20: TLabel
            Left = 16
            Top = 196
            Width = 100
            Height = 13
            Caption = 'Data de Emiss'#227'o O.S'
          end
          object Label21: TLabel
            Left = 137
            Top = 196
            Width = 73
            Height = 13
            Caption = 'N'#250'mero da O.S'
          end
          object DBEdit1: TDBEdit
            Left = 16
            Top = 40
            Width = 241
            Height = 21
            Color = 15724527
            DataField = 'CLASSE'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 0
          end
          object DBEdit2: TDBEdit
            Left = 263
            Top = 40
            Width = 298
            Height = 21
            Color = 15724527
            DataField = 'ITEM'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 1
          end
          object DBEdit3: TDBEdit
            Left = 375
            Top = 86
            Width = 378
            Height = 21
            Color = 15724527
            DataField = 'RESPONSAVELOS'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 2
          end
          object DBEdit4: TDBEdit
            Left = 567
            Top = 40
            Width = 186
            Height = 21
            Color = 15724527
            DataField = 'OBJETO'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 3
          end
          object DBEdit5: TDBEdit
            Left = 16
            Top = 86
            Width = 61
            Height = 21
            Color = 15724527
            DataField = 'PLACA'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 4
          end
          object DBEdit6: TDBEdit
            Left = 83
            Top = 86
            Width = 286
            Height = 21
            Color = 15724527
            DataField = 'FILIAL'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 5
          end
          object DBMemo1: TDBMemo
            Left = 16
            Top = 127
            Width = 737
            Height = 66
            Color = 15724527
            DataField = 'ASSUNTO'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 6
          end
          object DBEdit11: TDBEdit
            Left = 16
            Top = 213
            Width = 115
            Height = 21
            Color = 15724527
            DataField = 'DATAEMISSAO'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 7
          end
          object DBEdit12: TDBEdit
            Left = 137
            Top = 213
            Width = 79
            Height = 21
            Color = 15724527
            DataField = 'NUMEROS'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            ReadOnly = True
            TabOrder = 8
          end
        end
        object gbDadosRH: TGroupBox
          Left = 0
          Top = 358
          Width = 763
          Height = 232
          Align = alTop
          Caption = ' Dados do RH '
          TabOrder = 2
          object Label33: TLabel
            Left = 16
            Top = 30
            Width = 96
            Height = 13
            Caption = 'Tipo de Lan'#231'amento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label34: TLabel
            Left = 315
            Top = 30
            Width = 34
            Height = 13
            Caption = 'Evento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label36: TLabel
            Left = 16
            Top = 81
            Width = 70
            Height = 13
            Caption = 'N'#186' de Parcelas'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label13: TLabel
            Left = 98
            Top = 82
            Width = 74
            Height = 13
            Caption = '% de Desconto'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label14: TLabel
            Left = 180
            Top = 82
            Width = 72
            Height = 13
            Caption = 'Valor Desconto'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label17: TLabel
            Left = 279
            Top = 82
            Width = 98
            Height = 13
            Caption = 'Inicio dos Descontos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label19: TLabel
            Left = 16
            Top = 125
            Width = 58
            Height = 13
            Caption = 'Observa'#231#227'o'
          end
          object dbedt_codinterno: TDBEdit
            Left = 16
            Top = 47
            Width = 76
            Height = 21
            Color = clWhite
            DataField = 'CODINTERNO'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnExit = dbedt_codinternoExit
          end
          object dbedcodinterno_descricao: TDBEdit
            Left = 98
            Top = 47
            Width = 211
            Height = 21
            Color = clWhite
            DataField = 'CODINTERNODESC'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnExit = dbedt_codinternoExit
          end
          object dbedt_codigo: TDBEdit
            Left = 315
            Top = 47
            Width = 76
            Height = 21
            Color = clWhite
            DataField = 'CODIGO'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            OnExit = dbedt_codigoExit
          end
          object dbedtcodigo_descricao: TDBEdit
            Left = 397
            Top = 47
            Width = 211
            Height = 21
            Color = clWhite
            DataField = 'CODIGODESC'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
          end
          object dbedt_nParcelas: TDBEdit
            Left = 16
            Top = 98
            Width = 76
            Height = 21
            Color = clWhite
            DataField = 'NUMEROPARCELAS'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            OnExit = dbedt_nParcelasExit
          end
          object dbedt_desconto: TDBEdit
            Left = 98
            Top = 98
            Width = 76
            Height = 21
            Color = clWhite
            DataField = 'PERCENTUALDESCONTO'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
            OnExit = dbedt_descontoExit
          end
          object dbedt_valorDesconto: TDBEdit
            Left = 180
            Top = 98
            Width = 93
            Height = 21
            Color = clWhite
            DataField = 'VALORDESCONTO'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 6
            OnExit = dbedt_valorDescontoExit
          end
          object dtDataDesconto: TJvDBDateTimePicker
            Left = 279
            Top = 98
            Width = 102
            Height = 21
            Date = 0.462887060188222700
            Time = 0.462887060188222700
            TabOrder = 7
            DropDownDate = 41666.000000000000000000
            NullText = ' '
            DataField = 'DATADESCONTO'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
          end
          object DBMemo2: TDBMemo
            Left = 16
            Top = 144
            Width = 737
            Height = 66
            Color = clWhite
            DataField = 'OBSERVACAO'
            DataSource = dmAprovacaoRH.dtsAprovacaoRH
            TabOrder = 8
          end
        end
      end
    end
  end
end
