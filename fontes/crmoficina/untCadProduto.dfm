inherited frmCadProduto: TfrmCadProduto
  Caption = 'Cadastro de Produto'
  ClientHeight = 623
  ClientWidth = 1140
  ExplicitWidth = 1146
  ExplicitHeight = 652
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 604
    Width = 1140
    ExplicitTop = 604
    ExplicitWidth = 1140
  end
  inherited pnlBotoes: TPanel
    Height = 604
    ExplicitHeight = 604
    inherited PageControl1: TPageControl
      Height = 575
      ActivePage = tbs1
      ExplicitHeight = 575
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 547
        inherited Panel1: TPanel
          Height = 547
          ExplicitHeight = 547
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 547
        inherited Panel2: TPanel
          Height = 547
          ExplicitHeight = 547
          inherited btnCancelar: TJvXPButton
            Top = 54
            ExplicitTop = 54
          end
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 575
      ExplicitTop = 575
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 1024
    Height = 604
    ExplicitWidth = 1024
    ExplicitHeight = 604
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 1024
      Height = 604
      ActivePage = tsDadosAdicionais
      Align = alClient
      TabOrder = 0
      object TabSheet1: TTabSheet
        Caption = 'Identifica'#231#227'o'
        object Label3: TLabel
          Left = 9
          Top = 16
          Width = 61
          Height = 13
          Caption = 'Identificador'
        end
        object Label5: TLabel
          Left = 287
          Top = 59
          Width = 71
          Height = 13
          Caption = 'Nome Fantasia'
        end
        object Label7: TLabel
          Left = 136
          Top = 59
          Width = 71
          Height = 13
          Caption = 'C'#243'digo Auxiliar'
        end
        object Label4: TLabel
          Left = 9
          Top = 59
          Width = 89
          Height = 13
          Caption = 'C'#243'digo do Produto'
        end
        object Label12: TLabel
          Left = 731
          Top = 3
          Width = 65
          Height = 11
          Caption = 'Usu'#225'rio Cria'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label13: TLabel
          Left = 736
          Top = 43
          Width = 54
          Height = 11
          Caption = 'Data Cria'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label14: TLabel
          Left = 890
          Top = 3
          Width = 73
          Height = 11
          Caption = 'Usu'#225'rio Altera'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label15: TLabel
          Left = 895
          Top = 43
          Width = 62
          Height = 11
          Caption = 'Data Altera'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object DBText1: TDBText
          Left = 683
          Top = 20
          Width = 160
          Height = 17
          Alignment = taCenter
          DataField = 'USUARIOCRIACAO'
          DataSource = dmProduto.dtsPrd
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText2: TDBText
          Left = 683
          Top = 60
          Width = 160
          Height = 17
          Alignment = taCenter
          DataField = 'DTCADASTRAMENTO'
          DataSource = dmProduto.dtsPrd
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText3: TDBText
          Left = 849
          Top = 20
          Width = 160
          Height = 17
          Alignment = taCenter
          DataField = 'CODUSUARIO'
          DataSource = dmProduto.dtsPrd
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText4: TDBText
          Left = 849
          Top = 60
          Width = 157
          Height = 17
          Alignment = taCenter
          DataField = 'DATAULTALTERACAO'
          DataSource = dmProduto.dtsPrd
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object edtId: TDBEdit
          Left = 9
          Top = 32
          Width = 121
          Height = 21
          TabStop = False
          Color = clSilver
          DataField = 'IDPRD'
          DataSource = dmProduto.dtsPrd
          ReadOnly = True
          TabOrder = 0
        end
        object rdgTipo: TDBRadioGroup
          Left = 145
          Top = 11
          Width = 145
          Height = 41
          Caption = '[ Tipo ]'
          Columns = 2
          DataField = 'TIPO'
          DataSource = dmProduto.dtsPrd
          Items.Strings = (
            'Produto'
            'Servi'#231'o')
          TabOrder = 1
          Values.Strings = (
            'P'
            'S')
        end
        object chkUltimoNivel: TDBCheckBox
          Left = 307
          Top = 19
          Width = 97
          Height = 17
          Caption = #218'ltimo N'#237'vel'
          DataField = 'ULTIMONIVEL'
          DataSource = dmProduto.dtsPrd
          TabOrder = 2
          ValueChecked = '1'
          ValueUnchecked = '0'
        end
        object chkInativo: TDBCheckBox
          Left = 398
          Top = 19
          Width = 97
          Height = 17
          Caption = 'Inativo'
          DataField = 'INATIVO'
          DataSource = dmProduto.dtsPrd
          TabOrder = 3
          ValueChecked = '1'
          ValueUnchecked = '0'
        end
        object chkPesavel: TDBCheckBox
          Left = 469
          Top = 19
          Width = 97
          Height = 17
          Caption = 'Pes'#225'vel'
          DataField = 'PESAVEL'
          DataSource = dmProduto.dtsPrd
          TabOrder = 4
          ValueChecked = '1'
          ValueUnchecked = '0'
        end
        object edtCodigo: TDBEdit
          Left = 9
          Top = 75
          Width = 121
          Height = 21
          Color = clInfoBk
          DataField = 'CODIGOPRD'
          DataSource = dmProduto.dtsPrd
          TabOrder = 5
          OnExit = edtCodigoExit
        end
        object edtCodigoAux: TDBEdit
          Left = 136
          Top = 75
          Width = 145
          Height = 21
          DataField = 'CODIGOAUXILIAR'
          DataSource = dmProduto.dtsPrd
          TabOrder = 6
        end
        object edtFantasia: TDBEdit
          Left = 287
          Top = 75
          Width = 388
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'NOMEFANTASIA'
          DataSource = dmProduto.dtsPrd
          TabOrder = 7
        end
        object GroupBox1: TGroupBox
          Left = 9
          Top = 100
          Width = 557
          Height = 145
          Caption = ' Dados do Fabricante '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 8
          object Label6: TLabel
            Left = 14
            Top = 31
            Width = 51
            Height = 13
            Caption = 'Fabricante'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label10: TLabel
            Left = 14
            Top = 82
            Width = 158
            Height = 13
            Caption = 'C'#243'digo do Produto no Fabricante'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object edtCodFab: TDBEdit
            Left = 14
            Top = 98
            Width = 519
            Height = 21
            Color = clInfoBk
            DataField = 'NUMNOFABRIC'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
          end
          object dbedt_codfab: TDBEdit
            Left = 14
            Top = 48
            Width = 76
            Height = 21
            Color = clWhite
            DataField = 'CODFAB'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnExit = dbedt_codfabExit
          end
          object dbedcodfab_nome: TDBEdit
            Left = 96
            Top = 48
            Width = 439
            Height = 21
            Color = clWhite
            DataField = 'NOMEFAB'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnExit = dbedt_codfabExit
          end
        end
        object GroupBox2: TGroupBox
          Left = 9
          Top = 251
          Width = 557
          Height = 141
          Caption = ' Classifica'#231#227'o '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 9
          object Label31: TLabel
            Left = 14
            Top = 98
            Width = 91
            Height = 13
            Caption = 'Grupo De Produtos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label30: TLabel
            Left = 14
            Top = 58
            Width = 76
            Height = 13
            Caption = 'Tipo de Produto'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label29: TLabel
            Left = 13
            Top = 18
            Width = 51
            Height = 13
            Caption = 'Tributa'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedt_codtb1fat: TDBEdit
            Left = 14
            Top = 34
            Width = 91
            Height = 21
            Color = clWhite
            DataField = 'CODTB1FAT'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnExit = dbedt_codtb1fatExit
          end
          object dbedtcodtb1fat_descricao: TDBEdit
            Left = 111
            Top = 34
            Width = 422
            Height = 21
            Color = clWhite
            DataField = 'NOMETRIBUTACAO'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnExit = dbedt_codtb1fatExit
          end
          object dbedt_codtb2fat: TDBEdit
            Left = 14
            Top = 73
            Width = 91
            Height = 21
            Color = clInfoBk
            DataField = 'CODTB2FAT'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            OnExit = dbedt_codtb2fatExit
          end
          object dbedtcodtb2fat_descricao: TDBEdit
            Left = 111
            Top = 73
            Width = 422
            Height = 21
            Color = clInfoBk
            DataField = 'TIPOPRODUTO'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            OnExit = dbedt_codtb2fatExit
          end
          object dbedt_codtb3fat: TDBEdit
            Left = 13
            Top = 113
            Width = 91
            Height = 21
            Color = clInfoBk
            DataField = 'CODTB3FAT'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            OnExit = dbedt_codtb3fatExit
          end
          object dbedtcodtb3fat_descricao: TDBEdit
            Left = 110
            Top = 113
            Width = 422
            Height = 21
            Color = clInfoBk
            DataField = 'GRUPOPRODUTOS'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
            OnExit = dbedt_codtb3fatExit
          end
        end
        object GroupBox3: TGroupBox
          Left = 572
          Top = 100
          Width = 437
          Height = 86
          Caption = ' Outros Dados'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 11
          object Bevel1: TBevel
            Left = 11
            Top = 25
            Width = 286
            Height = 9
            Shape = bsTopLine
          end
          object Label11: TLabel
            Left = 22
            Top = 17
            Width = 257
            Height = 14
            Alignment = taCenter
            AutoSize = False
            Caption = 'NCM - Nomenclatura Comum Mercosul'
            Color = 12615680
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWhite
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = False
          end
          object Label20: TLabel
            Left = 244
            Top = 35
            Width = 48
            Height = 13
            Caption = 'C'#243'digo EX'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label21: TLabel
            Left = 114
            Top = 35
            Width = 37
            Height = 13
            Caption = 'N'#250'mero'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label22: TLabel
            Left = 22
            Top = 35
            Width = 80
            Height = 13
            Caption = 'Refer'#234'ncia (A-Z)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Bevel3: TBevel
            Left = 308
            Top = 25
            Width = 126
            Height = 9
            Shape = bsTopLine
          end
          object Label24: TLabel
            Left = 318
            Top = 35
            Width = 54
            Height = 13
            Caption = 'Ref. (0-99)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label23: TLabel
            Left = 317
            Top = 17
            Width = 105
            Height = 14
            Alignment = taCenter
            AutoSize = False
            Caption = 'Proced'#234'ncia'
            Color = 12615680
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWhite
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = False
          end
          object edtReferencia: TDBEdit
            Left = 22
            Top = 51
            Width = 82
            Height = 21
            DataField = 'REFERENCIACCF'
            DataSource = dmProduto.dtsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
          end
          object edtNumero: TDBEdit
            Left = 114
            Top = 51
            Width = 121
            Height = 21
            DataField = 'NUMEROCCF'
            DataSource = dmProduto.dtsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
          end
          object edtCodigoEx: TDBEdit
            Left = 244
            Top = 51
            Width = 50
            Height = 21
            DataField = 'CODIGOEX'
            DataSource = dmProduto.dtsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
          end
          object DBEdit6: TDBEdit
            Left = 318
            Top = 53
            Width = 104
            Height = 21
            DataField = 'REFERENCIACP'
            DataSource = dmProduto.dtsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
          end
        end
        object GroupBox4: TGroupBox
          Left = 9
          Top = 398
          Width = 1000
          Height = 170
          Caption = ' Controle de Estoque'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 10
          object Label17: TLabel
            Left = 14
            Top = 42
            Width = 98
            Height = 13
            Caption = 'Unidade de Controle'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label18: TLabel
            Left = 14
            Top = 82
            Width = 94
            Height = 13
            Caption = 'Unidade de Compra'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label19: TLabel
            Left = 14
            Top = 121
            Width = 87
            Height = 13
            Caption = 'Unidade de Venda'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Bevel2: TBevel
            Left = 14
            Top = 27
            Width = 523
            Height = 9
            Shape = bsTopLine
          end
          object Label16: TLabel
            Left = 24
            Top = 20
            Width = 100
            Height = 14
            Alignment = taCenter
            AutoSize = False
            Caption = 'Unidades'
            Color = 12615680
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWhite
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = False
          end
          object Bevel4: TBevel
            Left = 561
            Top = 27
            Width = 427
            Height = 9
            Shape = bsTopLine
          end
          object Label8: TLabel
            Left = 574
            Top = 20
            Width = 100
            Height = 14
            Alignment = taCenter
            AutoSize = False
            Caption = 'Estoques'
            Color = 12615680
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWhite
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = False
          end
          object dbedt1_codund: TDBEdit
            Left = 14
            Top = 58
            Width = 91
            Height = 21
            Color = clInfoBk
            DataField = 'CODUNDCONTROLE'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnExit = dbedt1_codundExit
          end
          object dbedtcodund_descricao: TDBEdit
            Left = 111
            Top = 58
            Width = 422
            Height = 21
            Color = clInfoBk
            DataField = 'UNDCONTROLE_NOME'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnExit = dbedt1_codundExit
          end
          object dbedt2_codund: TDBEdit
            Left = 14
            Top = 98
            Width = 91
            Height = 21
            Color = clInfoBk
            DataField = 'CODUNDCOMPRA'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            OnExit = dbedt2_codundExit
          end
          object dbedtcodundcompra_descricao: TDBEdit
            Left = 111
            Top = 98
            Width = 422
            Height = 21
            Color = clInfoBk
            DataField = 'UNDCOMPRA_NOME'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            OnExit = dbedt2_codundExit
          end
          object dbedt3_codund: TDBEdit
            Left = 14
            Top = 139
            Width = 91
            Height = 21
            Color = clInfoBk
            DataField = 'CODUNDVENDA'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            OnExit = dbedt3_codundExit
          end
          object dbedtcodundvenda_descricao: TDBEdit
            Left = 111
            Top = 137
            Width = 422
            Height = 21
            Color = clInfoBk
            DataField = 'UNDVENDA_NOME'
            DataSource = dmProduto.dtsPrdDef
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
            OnExit = dbedt3_codundExit
          end
          object sbCopiar: TJvXPButton
            Tag = 1
            Left = 514
            Top = 31
            Width = 20
            Hint = 'Igualar Unidades'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 6
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000002
              6049444154384F9593FD4F52511CC6CFFAA5BFA9FFC02C7B999519AB50D19A59
              D1CA96C80CD42CDF0BC9868AE2A459649B1116956FD4CA5E24104D244B5009E2
              4EC0AB966E8DFB74EE2118506BF36ECF2F77DFE7399FEFD97348896106C5DD2E
              C8BA9C28D2D95170E73DA4DA099CB8F90AC79BC721A91F467E9D1547AB2D3852
              3508FA915411D1BCBE25606DF3FF12670E553EFC3B40A69F02FF538079611DA6
              591EDB2522B24E070B784C0306E67866DE0E11114F110356FF2895E83E25EA9C
              8CA0798C837A2808C56020297136B7C204524811D30252884C6E1E7A7B04ADE3
              1C6A9E04A17C14482AFA43C0C1CBFD2052EDDBB4804CA24C89C6F0868015AA03
              178D2005EDA3F4E7AFE4402651AA12666E5D40684DC07E792FC829A31133614F
              7228413417F1E203F7F19FE6201F57CED96ED01EDC43EBAC1A43CB662CF22B38
              A979CD022639271ADD5770F7AB1E7E3E9A66F647E3DA7BA60B44D23082B1C028
              3ABC0DA87296E292AD02FD0B3DD07FD6A0D3D784168F1275D3E5B005DE24CD8B
              6101BE700C7B4EEB408E5D7FBE2AE25996CC50384AD0B7AC4597AF99997B9734
              D02DD4A3694E0195AB0C1D9E3638437E665E8EC4905DD20E925FFB94ED28DEAA
              83F3406EAD468D4B8E4A1AA6FD52835BF32A544F9FC3355739AC4B36BACE0636
              68895EDA7DD82DD382E4A92D384C2B99AB18409EE201ADE933BAEB265EF88751
              3B730157A74AD1376F809B5B857725C61AE8F186A8F9369F55A8D995F63028C9
              CE04D1BB90038D9F949808BAF08DED1D63E8DFA35B68E91901354BD9634A0DA0
              77B12341947FC30049838E9565DF790372CAF4ECD2B28BDB9155D4A68A7B407E
              03ABE03C41A2B167E20000000049454E44AE426082}
            Layout = blGlyphTop
            ParentShowHint = False
            ShowHint = True
            OnClick = sbCopiarClick
          end
          object cxGrid1: TcxGrid
            Left = 563
            Top = 38
            Width = 425
            Height = 122
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 7
            object cxGrid1DBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              Navigator.Buttons.PriorPage.Enabled = False
              Navigator.Buttons.PriorPage.Visible = False
              Navigator.Buttons.Prior.Visible = True
              Navigator.Buttons.NextPage.Enabled = False
              Navigator.Buttons.NextPage.Visible = False
              Navigator.Buttons.Insert.Enabled = False
              Navigator.Buttons.Insert.Visible = False
              Navigator.Buttons.Append.Enabled = False
              Navigator.Buttons.Delete.Enabled = False
              Navigator.Buttons.Delete.Visible = False
              Navigator.Buttons.Edit.Enabled = False
              Navigator.Buttons.Edit.Visible = False
              Navigator.Buttons.Post.Enabled = False
              Navigator.Buttons.Post.Visible = False
              Navigator.Buttons.Cancel.Enabled = False
              Navigator.Buttons.Cancel.Visible = False
              Navigator.Buttons.Refresh.Enabled = False
              Navigator.Buttons.Refresh.Visible = False
              Navigator.Buttons.SaveBookmark.Enabled = False
              Navigator.Buttons.SaveBookmark.Visible = False
              Navigator.Buttons.GotoBookmark.Enabled = False
              Navigator.Buttons.GotoBookmark.Visible = False
              Navigator.Buttons.Filter.Enabled = False
              Navigator.Buttons.Filter.Visible = False
              FilterBox.CustomizeDialog = False
              DataController.DataSource = dmProduto.dtsPrdLocInfo
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              DateTimeHandling.IgnoreTimeForFiltering = True
              DateTimeHandling.DateFormat = 'DD/MM/YYYY'
              DateTimeHandling.Grouping = dtgByDate
              DateTimeHandling.HourFormat = 'HH:NN:SS'
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.InvertSelect = False
              OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
              OptionsView.Indicator = True
              object cxGrid1DBTableView1CODLOC: TcxGridDBColumn
                Caption = 'Local'
                DataBinding.FieldName = 'CODLOC'
              end
              object cxGrid1DBTableView1SALDFISMIN: TcxGridDBColumn
                Caption = 'Saldo M'#237'nimo'
                DataBinding.FieldName = 'SALDFISMIN'
              end
              object cxGrid1DBTableView1SALDOFISMAX: TcxGridDBColumn
                Caption = 'Saldo M'#225'ximo'
                DataBinding.FieldName = 'SALDOFISMAX'
              end
              object cxGrid1DBTableView1PONTOREPOSICAO: TcxGridDBColumn
                Caption = 'Ponto de Pedido'
                DataBinding.FieldName = 'PONTOREPOSICAO'
              end
            end
            object cxGrid1Level1: TcxGridLevel
              GridView = cxGrid1DBTableView1
            end
          end
        end
        object GroupBox5: TGroupBox
          Left = 572
          Top = 192
          Width = 438
          Height = 200
          Caption = ' Descri'#231#227'o '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 12
          object Label25: TLabel
            Left = 12
            Top = 105
            Width = 84
            Height = 13
            Caption = 'Descri'#231#227'o Auxiliar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label26: TLabel
            Left = 12
            Top = 21
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object DBMemo1: TDBMemo
            Left = 12
            Top = 124
            Width = 413
            Height = 56
            DataField = 'DESCRICAOAUX'
            DataSource = dmProduto.dtsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
          end
          object DBMemo2: TDBMemo
            Left = 12
            Top = 40
            Width = 413
            Height = 56
            Color = clWhite
            DataField = 'DESCRICAO'
            DataSource = dmProduto.dtsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
          end
        end
      end
      object tsIntegracao: TTabSheet
        Caption = 'Integra'#231#245'es'
        ImageIndex = 1
        OnShow = tsIntegracaoShow
        object pIntegracaoFinanceira: TPanel
          Left = 0
          Top = 0
          Width = 1016
          Height = 257
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object ckIntegracaoFinanceira: TDBCheckBox
            Left = 16
            Top = 13
            Width = 161
            Height = 17
            Caption = 'Utilizar Integra'#231#227'o Financeira'
            DataField = 'GERAFINANCEIRO'
            DataSource = dmProduto.dtsPrdCRM
            TabOrder = 0
            ValueChecked = '1'
            ValueUnchecked = '0'
            OnClick = ckIntegracaoFinanceiraClick
          end
          object pGeradorParcela: TPanel
            Left = 48
            Top = 36
            Width = 881
            Height = 216
            BevelOuter = bvNone
            Enabled = False
            TabOrder = 1
            object Bevel5: TBevel
              Left = 0
              Top = 31
              Width = 752
              Height = 17
              Shape = bsTopLine
            end
            object Shape1: TShape
              Left = 1
              Top = 15
              Width = 370
              Height = 16
              Brush.Color = 14145495
              ParentShowHint = False
              Pen.Style = psClear
              Pen.Width = 0
              ShowHint = True
            end
            object Label9: TLabel
              Left = 22
              Top = 15
              Width = 257
              Height = 16
              Align = alCustom
              Caption = 'FINANCEIRO - CONDI'#199#195'O DE PAGAMENTO'
              Color = 14347226
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = True
            end
            object GroupBox6: TGroupBox
              Left = 0
              Top = 37
              Width = 137
              Height = 52
              Caption = ' Total '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object Label27: TLabel
                Left = 48
                Top = 22
                Width = 54
                Height = 19
                Caption = '100 %'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
            end
            object GroupBox7: TGroupBox
              Left = 143
              Top = 37
              Width = 137
              Height = 52
              Caption = ' N'#250'mero de Parcelas '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              object edtNumParcelas: TDBEdit
                Left = 38
                Top = 20
                Width = 54
                Height = 27
                DataField = 'PARCFINANCEIRO'
                DataSource = dmProduto.dtsPrdCRM
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
              end
            end
            object btnSimularParcelas: TJvXPButton
              Left = 143
              Top = 116
              Width = 137
              Height = 31
              Hint = 'CRMi|Simular Parcelas|0'
              CustomHint = dmPrincipal.BalloonHint1
              Caption = 'Simular Parcelas'
              TabOrder = 2
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
                0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
                D949444154384FB594410AC23010458B1E4E5C24D32E7A0F11445D1910D47A08
                5D7A33779EC1FEA49352C3D0A669FDF01669332F991092C544EB62A7757EE4E1
                B44074025FA6E2CF6981C07464D3A444B412649EB4F695A2AB20731015379E36
                2E7F91A2F812CA3A189ED6C4AE32048A2AA5F24F206A41177BD6B9D5C5490934
                3B157E4CC1CC2AB4C7337FCBF64087C0CA0714BC03418BDB596C8C310BA58A87
                24627EAF4D5FAC8C287F0A124FBCAC2CCBA5D6F412249E78990D2EF25A9078D2
                5E1C4837826CDCCEC2E0B5DECE26F381E88CF3BCF3B0275956036D556C985C35
                2E210000000049454E44AE426082}
              Layout = blGlyphRight
              ParentShowHint = False
              ShowHint = True
              OnClick = btnSimularParcelasClick
            end
            object cxGrid2: TcxGrid
              Left = 336
              Top = 37
              Width = 417
              Height = 132
              TabOrder = 3
              object cxGrid2DBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = dmProduto.dtsParcelasFinan
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsView.GroupByBox = False
                object cxGrid2DBTableView1IDPARC: TcxGridDBColumn
                  DataBinding.FieldName = 'IDPARC'
                  Options.Editing = False
                  Width = 59
                end
                object cxGrid2DBTableView1PERCENTUAL: TcxGridDBColumn
                  DataBinding.FieldName = 'PERCENTUAL'
                  Options.Editing = False
                end
                object cxGrid2DBTableView1VENCIMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'VENCIMENTO'
                  Width = 85
                end
              end
              object cxGrid2Level1: TcxGridLevel
                GridView = cxGrid2DBTableView1
              end
            end
            object btnConfirmarParcelas: TJvXPButton
              Left = 615
              Top = 175
              Width = 137
              Height = 31
              Hint = 'CRMi|Simular Parcelas|0'
              CustomHint = dmPrincipal.BalloonHint1
              Caption = 'Confirmar Parcelas'
              TabOrder = 4
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
                0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000001
                5349444154384F8DD54D2B45411CC7F123C23BB88937E005781116521EA27829
                2C8814457767C94259B0E14558D87A4A62614FCAB3C2F7779AB9CD99FB9F73E6
                579F3A33F7CC9C39F3706E91C800167084477CE1DB5D1F6311BA272BD3B8C75F
                8307CC22995E6CC36A5CA78D3E7465135683941F2CE3191A482513F885D5D0A2
                CE66A08CE109936589687273E6CCFBC438C28CE20C832A6862AD86168DCC5A88
                16AE31AFC201C246A9D1D6757609DD73A88A1B57900D68B5E38758AFA90CE316
                FEBE3B142FAEB08B1E55907E9C42F53923F3DE502EFB397C673E5AAC13E47626
                AF28AE5C41FB3027F16B86545F99AF2555D4243532AF5C9478DBA43A6DEA4CCA
                6DA355BD7015DE16C28C20F59A9E1ED639D3D6D15B8132046DDAF0B798DA768E
                9ECF2AE21B7710EED394757445DB660D56833A3A0CF196AB640AB91F58FFC569
                8C36F51CF6A0C97EC787BBDE8756D3F80B288A7F39FDE698A4E50C1900000000
                49454E44AE426082}
              Layout = blGlyphRight
              ParentShowHint = False
              ShowHint = True
              OnClick = btnConfirmarParcelasClick
            end
            object btnLimparParcelas: TJvXPButton
              Left = 472
              Top = 175
              Width = 137
              Height = 31
              Hint = 'CRMi|Simular Parcelas|0'
              CustomHint = dmPrincipal.BalloonHint1
              Caption = 'Limpar Parcelas'
              TabOrder = 5
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
                0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
                E249444154384F9D94890E82301044F19BD5A889F1BECF78FCAFCE80DB9475A8
                D897BC84C074A1A5DB42D08393EA32C9080EAACB6676F0F5F1C41B0DECA1E538
                46728016322FD073843EC717043AF00C7DC8BC426608BF5A656828AABECCCBF0
                CADD538E61F903D4C31CC31275A10AFCE312D6E07651C13672392439D36F2C66
                CCA01AA85CC39FB003D460E50226893BA0ADDCC3929C62E657D1B887730D4587
                5005722CD7B44DEBDD20C3EA59EC0396A4C21B68F4A1CAD0AF638CADE3435BE8
                99429FE30CEC44AA119F28B533CE318796E334653183BBFF0E9321C0193D6194
                2B8A3773A1FA777FE001490000000049454E44AE426082}
              Layout = blGlyphRight
              ParentShowHint = False
              ShowHint = True
              OnClick = btnLimparParcelasClick
            end
            object GroupBox8: TGroupBox
              Left = 0
              Top = 95
              Width = 137
              Height = 52
              Caption = ' Primeiro Vencimento '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 6
              object dtDataVencimento: TJvDBDateTimePicker
                Left = 14
                Top = 21
                Width = 106
                Height = 26
                Date = 42020.494489155090000000
                Time = 42020.494489155090000000
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -15
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                DropDownDate = 41666.000000000000000000
                NullText = ' '
                DataField = 'VENCFINANCEIRO'
                DataSource = dmProduto.dtsPrdCRM
              end
            end
          end
        end
        object Panel3: TPanel
          Left = 0
          Top = 257
          Width = 1016
          Height = 281
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object pGeradorParcelaFolha: TPanel
            Left = 49
            Top = 44
            Width = 881
            Height = 216
            BevelOuter = bvNone
            Enabled = False
            TabOrder = 0
            Visible = False
            object Bevel6: TBevel
              Left = 0
              Top = 31
              Width = 752
              Height = 17
              Shape = bsTopLine
            end
            object Shape2: TShape
              Left = 1
              Top = 15
              Width = 360
              Height = 16
              Brush.Color = 14145495
              ParentShowHint = False
              Pen.Style = psClear
              Pen.Width = 0
              ShowHint = True
            end
            object Label28: TLabel
              Left = 22
              Top = 15
              Width = 325
              Height = 16
              Align = alCustom
              Caption = 'FOLHA DE PAGAMENTO - CONDI'#199#195'O DE PAGAMENTO'
              Color = 14347226
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = True
            end
            object GroupBox9: TGroupBox
              Left = 0
              Top = 37
              Width = 137
              Height = 52
              Caption = ' Total '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object Label32: TLabel
                Left = 48
                Top = 22
                Width = 54
                Height = 19
                Caption = '100 %'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
            end
            object GroupBox10: TGroupBox
              Left = 143
              Top = 37
              Width = 137
              Height = 52
              Caption = ' N'#250'mero de Parcelas '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              object edtNumParcelasFolha: TDBEdit
                Left = 38
                Top = 20
                Width = 54
                Height = 27
                DataField = 'PARCFOLHA'
                DataSource = dmProduto.dtsPrdCRM
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
              end
            end
            object btnSimularParcelasFolha: TJvXPButton
              Left = 143
              Top = 116
              Width = 137
              Height = 31
              Hint = 'CRMi|Simular Parcelas|0'
              CustomHint = dmPrincipal.BalloonHint1
              Caption = 'Simular Parcelas'
              TabOrder = 2
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
                0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
                D949444154384FB594410AC23010458B1E4E5C24D32E7A0F11445D1910D47A08
                5D7A33779EC1FEA49352C3D0A669FDF01669332F991092C544EB62A7757EE4E1
                B44074025FA6E2CF6981C07464D3A444B412649EB4F695A2AB20731015379E36
                2E7F91A2F812CA3A189ED6C4AE32048A2AA5F24F206A41177BD6B9D5C5490934
                3B157E4CC1CC2AB4C7337FCBF64087C0CA0714BC03418BDB596C8C310BA58A87
                24627EAF4D5FAC8C287F0A124FBCAC2CCBA5D6F412249E78990D2EF25A9078D2
                5E1C4837826CDCCEC2E0B5DECE26F381E88CF3BCF3B0275956036D556C985C35
                2E210000000049454E44AE426082}
              Layout = blGlyphRight
              ParentShowHint = False
              ShowHint = True
              OnClick = btnSimularParcelasFolhaClick
            end
            object cxGrid3: TcxGrid
              Left = 336
              Top = 37
              Width = 417
              Height = 132
              TabOrder = 3
              object cxGridDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = dmProduto.dtsParcelasFolha
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsView.GroupByBox = False
                object cxGridDBTableView1IDPARC: TcxGridDBColumn
                  DataBinding.FieldName = 'IDPARC'
                  Options.Editing = False
                  Width = 59
                end
                object cxGridDBTableView1PERCENTUAL: TcxGridDBColumn
                  DataBinding.FieldName = 'PERCENTUAL'
                  Options.Editing = False
                end
                object cxGridDBTableView1VENCIMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'VENCIMENTO'
                  Width = 81
                end
              end
              object cxGridLevel1: TcxGridLevel
                GridView = cxGridDBTableView1
              end
            end
            object btnConfirmarParcelasFolha: TJvXPButton
              Left = 615
              Top = 175
              Width = 137
              Height = 31
              Hint = 'CRMi|Simular Parcelas|0'
              CustomHint = dmPrincipal.BalloonHint1
              Caption = 'Confirmar Parcelas'
              TabOrder = 4
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
                0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000001
                5349444154384F8DD54D2B45411CC7F123C23BB88937E005781116521EA27829
                2C8814457767C94259B0E14558D87A4A62614FCAB3C2F7779AB9CD99FB9F73E6
                579F3A33F7CC9C39F3706E91C800167084477CE1DB5D1F6311BA272BD3B8C75F
                8307CC22995E6CC36A5CA78D3E7465135683941F2CE3191A482513F885D5D0A2
                CE66A08CE109936589687273E6CCFBC438C28CE20C832A6862AD86168DCC5A88
                16AE31AFC201C246A9D1D6757609DD73A88A1B57900D68B5E38758AFA90CE316
                FEBE3B142FAEB08B1E55907E9C42F53923F3DE502EFB397C673E5AAC13E47626
                AF28AE5C41FB3027F16B86545F99AF2555D4243532AF5C9478DBA43A6DEA4CCA
                6DA355BD7015DE16C28C20F59A9E1ED639D3D6D15B8132046DDAF0B798DA768E
                9ECF2AE21B7710EED394757445DB660D56833A3A0CF196AB640AB91F58FFC569
                8C36F51CF6A0C97EC787BBDE8756D3F80B288A7F39FDE698A4E50C1900000000
                49454E44AE426082}
              Layout = blGlyphRight
              ParentShowHint = False
              ShowHint = True
              OnClick = btnConfirmarParcelasFolhaClick
            end
            object btnLimparParcelasFolha: TJvXPButton
              Left = 472
              Top = 175
              Width = 137
              Height = 31
              Hint = 'CRMi|Simular Parcelas|0'
              CustomHint = dmPrincipal.BalloonHint1
              Caption = 'Limpar Parcelas'
              TabOrder = 5
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
                0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
                E249444154384F9D94890E82301044F19BD5A889F1BECF78FCAFCE80DB9475A8
                D897BC84C074A1A5DB42D08393EA32C9080EAACB6676F0F5F1C41B0DECA1E538
                46728016322FD073843EC717043AF00C7DC8BC426608BF5A656828AABECCCBF0
                CADD538E61F903D4C31CC31275A10AFCE312D6E07651C13672392439D36F2C66
                CCA01AA85CC39FB003D460E50226893BA0ADDCC3929C62E657D1B887730D4587
                5005722CD7B44DEBDD20C3EA59EC0396A4C21B68F4A1CAD0AF638CADE3435BE8
                99429FE30CEC44AA119F28B533CE318796E334653183BBFF0E9321C0193D6194
                2B8A3773A1FA777FE001490000000049454E44AE426082}
              Layout = blGlyphRight
              ParentShowHint = False
              ShowHint = True
              OnClick = btnLimparParcelasFolhaClick
            end
            object GroupBox11: TGroupBox
              Left = 0
              Top = 95
              Width = 137
              Height = 52
              Caption = ' Primeiro Vencimento '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 6
              object dtDataVencimentoFolha: TJvDBDateTimePicker
                Left = 14
                Top = 21
                Width = 106
                Height = 26
                Date = 42020.494489155090000000
                Time = 42020.494489155090000000
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -15
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                DropDownDate = 41666.000000000000000000
                NullText = ' '
                DataField = 'VENCFOLHA'
                DataSource = dmProduto.dtsPrdCRM
              end
            end
          end
        end
      end
      object tsDadosAdicionais: TTabSheet
        Caption = 'Dados Adicionais'
        ImageIndex = 2
        ExplicitLeft = 6
        ExplicitTop = 25
        object GroupBox12: TGroupBox
          Left = 2
          Top = 100
          Width = 399
          Height = 288
          Caption = 'Dados Integra'#231#227'o Folha de Pagamento'
          TabOrder = 0
          object Label33: TLabel
            Left = 14
            Top = 62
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
            Left = 14
            Top = 108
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
            Left = 313
            Top = 108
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
          object Label37: TLabel
            Left = 15
            Top = 159
            Width = 163
            Height = 13
            Caption = 'Percentual de Desconto - Por Filial'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedt_codinterno: TDBEdit
            Left = 14
            Top = 79
            Width = 76
            Height = 21
            Color = clWhite
            DataField = 'CODINTERNO'
            DataSource = dmProduto.dtsPrdCRM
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
            Left = 96
            Top = 79
            Width = 211
            Height = 21
            Color = clWhite
            DataField = 'CODINTERNODESC'
            DataSource = dmProduto.dtsPrdCRM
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
            Left = 14
            Top = 125
            Width = 76
            Height = 21
            Color = clWhite
            DataField = 'CODIGO'
            DataSource = dmProduto.dtsPrdCRM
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
            Left = 96
            Top = 125
            Width = 211
            Height = 21
            Color = clWhite
            DataField = 'DESCRICAOEVENTO'
            DataSource = dmProduto.dtsPrdCRM
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            OnExit = dbedt_codigoExit
          end
          object dbedt_nParcelas: TDBEdit
            Left = 313
            Top = 125
            Width = 76
            Height = 21
            Color = clWhite
            DataField = 'NUMEROPARCELAS'
            DataSource = dmProduto.dtsPrdCRM
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
          end
          object ckIntegracaoFolha: TDBCheckBox
            Left = 14
            Top = 28
            Width = 212
            Height = 17
            Caption = 'Utilizar Integra'#231#227'o Folha de Pagamento'
            DataField = 'GERAFOLHA'
            DataSource = dmProduto.dtsPrdCRM
            TabOrder = 5
            ValueChecked = '1'
            ValueUnchecked = '0'
            OnClick = ckIntegracaoFolhaClick
          end
          object cxGrid4: TcxGrid
            Left = 40
            Top = 178
            Width = 349
            Height = 105
            TabOrder = 6
            object cxGridDBTableView2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = dmProduto.dtsDescontoFilial
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsView.GroupByBox = False
              object cxGridDBTableView2CODFILIAL: TcxGridDBColumn
                DataBinding.FieldName = 'CODFILIAL'
                Width = 58
              end
              object cxGridDBTableView2NOMEFANTASIA: TcxGridDBColumn
                DataBinding.FieldName = 'NOMEFANTASIA'
                Width = 226
              end
              object cxGridDBTableView2DESCONTO: TcxGridDBColumn
                DataBinding.FieldName = 'DESCONTO'
                Width = 54
              end
            end
            object cxGridLevel2: TcxGridLevel
              GridView = cxGridDBTableView2
            end
          end
          object btnAddFilial: TJvXPButton
            Left = 12
            Top = 178
            Width = 22
            Height = 22
            Hint = 'CRMi|Inserir Funcion'#225'rio'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 7
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              5449444154384F63C003BE01F17F28F60109900A609A41381424402A18490620
              8736A9181C3BD82488C5609761932016830D700462172C18596113540C1D0B03
              314E806CC0208F465C60E00D408E1D1CA1CDC00000BC0C598CE4C3FD39000000
              0049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnAddFilialClick
          end
          object btnExcluirFilial: TJvXPButton
            Left = 12
            Top = 234
            Width = 22
            Height = 22
            Hint = 'CRMi|Excluir Funcion'#225'rio'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 8
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              D949444154384FADD3CB0AC2301085E122DE51C1D7D7A5B815EF82B7857801D1
              67D2FF40A74CD314453CF02D4C93493AA6C9BF52C5182BB434509236D618A2A2
              01CB08AFD416B1225A7C80CD1B20CB1EF64034510B2CE16259228B76DCC14FB8
              A0872ECEE99899A18E5C3A38C14FBCE31A8C69A3D23EC54EE2CD51D8398C4EF2
              40B858AFE4FB521A1578222C70C3C7027DC4161B35534D8D26D644FDFEAA89FA
              BB74443F71821AD43435CF3F2B9CE4083F41D7B5014BEC222D90C55FE50D9A08
              A3227EA3DC55D6C7A42253C4165B54441B6871EE63FA3149F206063963A70004
              1AB30000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnExcluirFilialClick
          end
          object btEditarFilial: TJvXPButton
            Left = 12
            Top = 206
            Width = 22
            Height = 22
            Hint = 'CRMi|Editar Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 9
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
              000000200806000000737A7AF4000000206348524D00007A25000080830000F9
              FF000080E9000075300000EA6000003A980000176F925FC54600000009704859
              7300000B0C00000B0C013F4022C8000001A0494441545847C5D2B16A5A511CC7
              F194746F87DEBAA8E8031807A7BC426E8B8383431C2C38483088AFD03181AC3E
              400D66CBAB94DBFB14DAA943B859FCE77BC2B920F2D35C359C0A1FBC7EE5F03B
              822766F65FC918928C21C918928C21C918928CC79A4C269FF0417DB749C66330
              1C21C1B4C825643CD4783CFE82DF306F8A9D9790F150A3D1E8122BD89A29B65E
              42C67D0D87C30863FF7C8D156CCD8FCD3339198B1A0C069F112181E1C6F72BAC
              7C9BE174F36C4EC6A2FAFD7E84047F7107C3EB2578BFC22F6C1D77642CA2D7EB
              4548B044136D9877ABCE2832BEA5DBED4648B0441317C860DE0376FEF29C8CBB
              743A9D087FB0441331329837C747755691719B76BBFD15299668224606F3E628
              3CEEC8A8C4715C428A05CEE05E19CC9B63AF7147C64DAD56AB84140B34102383
              7973EC3DEEC8B8AE5EAF9790628106BE218379F728F4875364CCD56AB553A478
              4203DFF10CF3EE71F0B82363AE5AAD9EC3F0841B3CFBCFCE0C478D3B32E62A95
              CA4F9830C3D1E38E8C3946D405DE6DDC91715DB95CFEE73D6280771B77640C49
              C690640C49C690640C49C690640CC74E5E00167D0673DB624922000000004945
              4E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btEditarFilialClick
          end
        end
        object GroupBox13: TGroupBox
          Left = 2
          Top = 3
          Width = 399
          Height = 91
          Caption = 'Dados Integra'#231#227'o Financeira'
          TabOrder = 1
          object Label35: TLabel
            Left = 14
            Top = 23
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
          object dbedt_codtdo: TDBEdit
            Left = 15
            Top = 40
            Width = 76
            Height = 21
            Color = clWhite
            DataField = 'CODTDO'
            DataSource = dmProduto.dtsPrdCRM
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnExit = dbedt_codtdoExit
          end
          object dbedcodtdo_descricao: TDBEdit
            Left = 94
            Top = 40
            Width = 211
            Height = 21
            Color = clWhite
            DataField = 'CODTDODESC'
            DataSource = dmProduto.dtsPrdCRM
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnExit = dbedt_codtdoExit
          end
        end
        object GroupBox14: TGroupBox
          Left = 3
          Top = 394
          Width = 398
          Height = 74
          Caption = 'Dados da Ordem de Servi'#231'o '
          TabOrder = 2
          object DBCheckBox1: TDBCheckBox
            Left = 14
            Top = 30
            Width = 186
            Height = 17
            Caption = 'Utilizar Anexo Obrig'#225't'#243'rio na O.S'
            DataField = 'OBRIGATORIOANEXO'
            DataSource = dmProduto.dtsPrdCRM
            TabOrder = 0
            ValueChecked = '1'
            ValueUnchecked = '0'
          end
        end
        object pnlDescontoFilial: TJvCaptionPanel
          Left = 440
          Top = 196
          Width = 411
          Height = 149
          Buttons = []
          Caption = 'Percentual de Desconto - Por Filial'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -13
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = False
          TabOrder = 3
          Visible = False
          object Label38: TLabel
            Left = 6
            Top = 35
            Width = 20
            Height = 13
            Caption = 'Filial'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label39: TLabel
            Left = 305
            Top = 35
            Width = 45
            Height = 13
            Caption = 'Desconto'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtcodfilial_nomefantasia: TDBEdit
            Left = 88
            Top = 54
            Width = 211
            Height = 21
            Color = clWhite
            DataField = 'NOMEFANTASIA'
            DataSource = dmProduto.dtsDescontoFilial
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnExit = dbedt_codfilialExit
          end
          object dbedt_codfilial: TDBEdit
            Left = 6
            Top = 54
            Width = 76
            Height = 21
            Color = clWhite
            DataField = 'CODFILIAL'
            DataSource = dmProduto.dtsDescontoFilial
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnExit = dbedt_codfilialExit
          end
          object dbedt_desconto: TDBEdit
            Left = 305
            Top = 54
            Width = 76
            Height = 21
            Color = clWhite
            DataField = 'DESCONTO'
            DataSource = dmProduto.dtsDescontoFilial
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
          end
          object btnFilialCancelar: TJvXPButton
            Left = 187
            Top = 96
            Width = 94
            Height = 31
            Hint = 'CRMi|Cancelar Opera'#231#227'o|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = '  Cancelar '
            TabOrder = 3
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
              000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C00000193494441545847DDCEAF4B835118C5F10982D9BA5F6CA041933083
              D1302C0B131606B230615C160663D8048BCDBF416D36837151D0208849906BF3
              1FD032ED8FDFC13B7891B3C1F5C22B183E30CE73DEBB9333B33F25C32CC9304B
              32CC920CB324C34546A3D132B671805EE210BB5855DF2C22C379923FF1B03926
              3856DFCE234365381C6E6282779CA08EADC40EBA7882E148BDA1C850190C0667
              F8C09ABA4F715BC6186FEAAEC850E9F7FB37B850B7343A7B30ACA8FB4F324CEB
              F57A97F0F8C47BF27B9137185EF18275F5EE8C0C67BADD6E0B96B8C3758009A6
              DFDD6249BD3F25C3994EA7738A7B18EAAA330F7D8F0F9C634375A66498D66EB7
              1D0C4103E87B3CAB5B9A0CD35AAD96832168007D8FF801CD66D3C1103480BE47
              FC8046A3E160081A40DF237E40AD567330040DA0EF113FA05AAD3A188206D0F7
              881F50A9541C0C4103E87BC40F2897CB0E86A001F43DE207944A250743D000FA
              1EFF6040B1587430040DA0EF113FA0502838188206D0F7F85F031E310EF085F8
              01F97C7E1F0FBF74A5DE4C93619664982519664986D9B1DC37606AE2823F9667
              410000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnFilialCancelarClick
          end
          object btnFilialConfirmar: TJvXPButton
            Left = 287
            Top = 96
            Width = 94
            Height = 31
            Hint = 'CRMi|Confirmar Opera'#231#227'o|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Confirmar'
            TabOrder = 4
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
              000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C000001DB494441545847C5D1BD4A2B61100660955389880316923F922637
              10D86B10A244489126458AB0A408849CDE5A38C7664DA7C55E828560632596D6
              E2157817C2F8669985C9EE7C7E5943D6E261F9E62F2F6487997F95592C93592C
              93592C53AE309FCFF7E0C470909D75C1ECBEECEC5A7D2D57C012011B2EB3B32E
              980D656701DF86C81566B319011B9C01D00BE141B4E59DEE2DC0192257984EA7
              046C7006402F52730184EABDB4003344AE30994C08D8E00C805EA4E60208D53B
              7503B9102B8FA5F1784CC0066700F422351740A8DE5A3BBBBBF2581A8D46046C
              7006402F52730184EAADF9030C874302363803A017A9B90042F5D6FC01068301
              011B9C01D03B872B518310AC1BFE00FD7E9F800D5770BCA6BF60DDF007E8F57A
              04BC25FE00DD6E9780B7C41FA0D3E910B078CCF68BC28D58DDF30768B55A042C
              9200F85EC35D41B7B21B437ACF1FA0D96C12B04802E07B0F2F053DCB6E0CE93D
              7F8046A341C062E3BF00376275CF1FA05EAF13B04802E0FB0CEF05BDC96E0CE9
              BD1F07B884FF05FD93DD62016AB51A018B2400BE87705494ECC690DEF307A856
              AB042C9200F87EA8DABA3E653756B51F0738858B827AB2BB51805738DBD013AC
              1FA052A910F096AC15600F4EB6E44FF6F7561EBFC12C96C92C96C92C968777BE
              0023740476AA67A0A00000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnFilialConfirmarClick
          end
        end
      end
    end
  end
end
