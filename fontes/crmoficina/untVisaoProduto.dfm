inherited frmVisaoProduto: TfrmVisaoProduto
  Caption = 'Vis'#227'o de Produto'
  ClientHeight = 538
  ClientWidth = 913
  ExplicitWidth = 929
  ExplicitHeight = 577
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 515
    Width = 913
    ExplicitTop = 515
    ExplicitWidth = 913
  end
  inherited pnlBotoes: TPanel
    Height = 515
    ExplicitHeight = 515
    inherited pnlMovimento: TPanel
      Top = 486
      ExplicitTop = 486
    end
    inherited Panel1: TPanel
      Top = 457
      ExplicitTop = 457
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      Height = 457
      ExplicitHeight = 457
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 429
        inherited Panel2: TPanel
          Height = 429
          ExplicitHeight = 429
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 797
    Height = 515
    ExplicitWidth = 797
    ExplicitHeight = 515
    inherited cxGrid1: TcxGrid
      Width = 797
      Height = 484
      ExplicitWidth = 797
      ExplicitHeight = 484
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmProduto.dtsPrd
        object cxGrid1DBTableView1CODCOLPRD: TcxGridDBColumn
          DataBinding.FieldName = 'CODCOLPRD'
        end
        object cxGrid1DBTableView1IDPRD: TcxGridDBColumn
          DataBinding.FieldName = 'IDPRD'
        end
        object cxGrid1DBTableView1TIPO: TcxGridDBColumn
          DataBinding.FieldName = 'TIPO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = imgMenu
          Properties.Items = <
            item
              ImageIndex = 0
              Value = 'P'
            end
            item
              ImageIndex = 1
              Value = 'S'
            end>
          Width = 30
        end
        object cxGrid1DBTableView1ULTIMONIVEL: TcxGridDBColumn
          DataBinding.FieldName = 'ULTIMONIVEL'
        end
        object cxGrid1DBTableView1INATIVO: TcxGridDBColumn
          DataBinding.FieldName = 'INATIVO'
        end
        object cxGrid1DBTableView1PESAVEL: TcxGridDBColumn
          DataBinding.FieldName = 'PESAVEL'
        end
        object cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn
          DataBinding.FieldName = 'CODIGOPRD'
        end
        object cxGrid1DBTableView1CODIGOAUXILIAR: TcxGridDBColumn
          DataBinding.FieldName = 'CODIGOAUXILIAR'
        end
        object cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn
          DataBinding.FieldName = 'NOMEFANTASIA'
        end
        object cxGrid1DBTableView1DTCADASTRAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'DTCADASTRAMENTO'
        end
        object cxGrid1DBTableView1USUARIOCRIACAO: TcxGridDBColumn
          DataBinding.FieldName = 'USUARIOCRIACAO'
        end
        object cxGrid1DBTableView1DATAULTALTERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DATAULTALTERACAO'
        end
        object cxGrid1DBTableView1CODUSUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'CODUSUARIO'
        end
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
        end
        object cxGrid1DBTableView1DESCRICAOAUX: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOAUX'
        end
        object cxGrid1DBTableView1REFERENCIACCF: TcxGridDBColumn
          DataBinding.FieldName = 'REFERENCIACCF'
        end
        object cxGrid1DBTableView1NUMEROCCF: TcxGridDBColumn
          DataBinding.FieldName = 'NUMEROCCF'
        end
        object cxGrid1DBTableView1CODIGOEX: TcxGridDBColumn
          DataBinding.FieldName = 'CODIGOEX'
        end
        object cxGrid1DBTableView1REFERENCIACP: TcxGridDBColumn
          DataBinding.FieldName = 'REFERENCIACP'
        end
        object cxGrid1DBTableView1CODIGOREDUZIDO: TcxGridDBColumn
          DataBinding.FieldName = 'CODIGOREDUZIDO'
        end
        object cxGrid1DBTableView1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
        end
        object cxGrid1DBTableView1RECCREATEDBY: TcxGridDBColumn
          DataBinding.FieldName = 'RECCREATEDBY'
        end
        object cxGrid1DBTableView1RECCREATEDON: TcxGridDBColumn
          DataBinding.FieldName = 'RECCREATEDON'
        end
        object cxGrid1DBTableView1RECMODIFIEDBY: TcxGridDBColumn
          DataBinding.FieldName = 'RECMODIFIEDBY'
        end
        object cxGrid1DBTableView1RECMODIFIEDON: TcxGridDBColumn
          DataBinding.FieldName = 'RECMODIFIEDON'
        end
        object cxGrid1DBTableView1CODFAB: TcxGridDBColumn
          DataBinding.FieldName = 'CODFAB'
        end
        object cxGrid1DBTableView1NOMEFAB: TcxGridDBColumn
          DataBinding.FieldName = 'NOMEFAB'
        end
        object cxGrid1DBTableView1CODTB1FAT: TcxGridDBColumn
          DataBinding.FieldName = 'CODTB1FAT'
        end
        object cxGrid1DBTableView1NOMETRIBUTACAO: TcxGridDBColumn
          DataBinding.FieldName = 'NOMETRIBUTACAO'
        end
        object cxGrid1DBTableView1CODTB2FAT: TcxGridDBColumn
          DataBinding.FieldName = 'CODTB2FAT'
        end
        object cxGrid1DBTableView1TIPOPRODUTO: TcxGridDBColumn
          DataBinding.FieldName = 'TIPOPRODUTO'
        end
        object cxGrid1DBTableView1CODTB3FAT: TcxGridDBColumn
          DataBinding.FieldName = 'CODTB3FAT'
        end
        object cxGrid1DBTableView1GRUPOPRODUTOS: TcxGridDBColumn
          DataBinding.FieldName = 'GRUPOPRODUTOS'
        end
        object cxGrid1DBTableView1CODUNDCONTROLE: TcxGridDBColumn
          DataBinding.FieldName = 'CODUNDCONTROLE'
        end
        object cxGrid1DBTableView1UNDCONTROLE_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'UNDCONTROLE_NOME'
        end
        object cxGrid1DBTableView1CODUNDCOMPRA: TcxGridDBColumn
          DataBinding.FieldName = 'CODUNDCOMPRA'
        end
        object cxGrid1DBTableView1UNDCOMPRA_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'UNDCOMPRA_NOME'
        end
        object cxGrid1DBTableView1CODUNDVENDA: TcxGridDBColumn
          DataBinding.FieldName = 'CODUNDVENDA'
        end
        object cxGrid1DBTableView1UNDVENDA_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'UNDVENDA_NOME'
        end
      end
    end
    inherited Panel3: TPanel
      Width = 797
      ExplicitWidth = 797
    end
  end
  object imgMenu: TcxImageList
    CompressData = True
    DrawingStyle = dsTransparent
    FormatVersion = 1
    DesignInfo = 20971656
    ImageInfo = <
      item
        Image.Data = {
          340300005844424D020004023604850000424D36040000000000003600000028
          000000021000000083010020000000000000040000040000000081000000320E
          000000409C000000324D80B1FF4D7FB0FF4E80B1FF4E7FB0FF4E7FB1FF4E7FB0
          FF4E80B1FF4E7FB1FF4E80B0FF4D80B0FF4E7FB0FF4D80B1FF4E7FB1FF4D80B1
          FF4E80B0FF4E7FB1FF4E81B2FF6195CAFF5487BAFF5789BDFF598CC0FF5B8FC2
          FF5D91C5FF5F93C8FF6295CBFF6296CBFF6598CEFF02669AD0FF8F669BD0FF67
          9AD0FF4F80B1FF5082B3FF679BD2FF5689BDFF578ABEFF598DC1FF5B8FC3FF5E
          91C7FF6094C9FF6297CBFF6297CCFF6698CFFF689CD2FF02679CD2FF95689CD1
          FF4F81B3FF5083B4FF6CA0D5FF6094C9FF5A8DC1FF5D90C4FF5F92C7FF6194C9
          FF6498CCFF6499CDFF669ACFFF699DD2FF689DD3FF699CD2FF699DD2FF689DD3
          FF5082B4FF5284B6FF70A4DAFF6A9FD4FF025D90C6FF856093C9FF6296CDFF65
          99D0FF6499D0FF679BD3FF056BA0D7FF935286B7FF5385B7FF6DA2D8FF6FA2DA
          FF699DD4FF6195CBFF6397CDFF7E8CA1FF669AD0FF699DD5FF7E8CA1FF6DA1D9
          FF70A4DBFF6FA2DAFF6CA1D8FF6DA1D9FF5487B8FF5486B8FF6CA1D8FF026EA2
          D9FF826B9FD6FF679CD2FF047E8CA1FF836EA2DAFF6FA3DBFF74A8DEFF026EA2
          DAFF025588BAFF836DA2DAFF6FA3DAFF6DA2DAFF026EA2DAFF047E8CA1FF886F
          A4DBFF6FA4DCFF78ACE1FF74A8DEFF6FA4DBFF568ABBFF578ABCFF70A6DCFF02
          70A5DDFF8270A6DCFF70A5DDFF047E8CA1FF8771A5DDFF70A5DDFF77ABE0FF7B
          AFE4FF71A6DDFF588ABDFF598CBEFF0272A7DEFF8172A6DEFF0272A7DEFF047E
          8CA1FF8C71A7DDFFE0E0E0FFD8DDE2FFBAD4EAFF75AAE0FF598CBDFF598DBEFF
          73A8DFFF73A8DEFF73A8DFFF73A7DFFF73A8DFFF047E8CA1FF8C73A8DEFFE0E0
          E0FFDCDFE1FFB2D1ECFF81B4E7FF598CBEFF5A8DBFFF73A8E0FF74A8E0FF74A9
          DFFF74A9E0FF73A8E0FF047E8CA1FF8374A9E0FF74A8E0FF74A8DFFF0289BDED
          FF825D90C2FF5A8DBFFF0594C7F4FF04C0C8D5FF0594C7F4FF835A8DBFFF0000
          00005A8DBFFF0482B5E5FF04B3BBC8FF0482B5E5FF845A8DBFFF425C75820000
          00002D3E4F580470A3D4FF04849AB3FF0470A3D4FF82547493A4090D1012}
      end
      item
        Image.Data = {
          660300005844424D020004023604850000424D36040000000000003600000028
          0000000210000000830100200000000000000400000400000000860B0B0B0F26
          26263F4141417A5959599C7C7C7CB49C9C9CD503BBBBBBFF849E9E9ED8888888
          BA7070719A8097B4D30222456FFF8369809DB3000000004B4C459C02808175F2
          824B4C45A10000000B04000000008D0001020269809DB322456FFF346AABFF2D
          5B94FF447FC7FF00000000828377F2CFD0C1FFC4C5B7FF828377F24C4D45A500
          00000B0200000000A60101020369809DB322456FFF346AABFF2D5B94FF568BCC
          FF447FC7FF00000000858679F2E4E5D6FF858679F2B6B7AAFF858679F24E4E47
          A50000000B0103050669809DB322456FFF346AABFF2D5B94FF568BCCFF447FC7
          FF69809DB3000000005050498E88897CF2E0E1D2FFC2C3B6FFB4B4A8FF88897C
          F24F514BA669809DB622456FFF346AABFF2D5B94FF568BCCFF447FC7FF69809D
          B303000000008551524B8E8B8C7FF2E0E2D3FFC5C5B8FFB5B6ABFF0222456FFF
          85346AABFF2D5B94FF65A2E3FF447FC7FF69809DB305000000008554544D8E8E
          8F83F2E2E3D4FF2D5B94FF3063A0FF022D5B94FF837AB9F7FF447FC7FF69809D
          B307000000008A56564F8E929387F2E3E4D5FF2D5B94FF447FC7FF3063A0FF44
          7FC7FF69809DC0000000220000000B0700000000865759518E737373FFBCBCBC
          FF2D5B94FF3063A0FF447FC7FF0295978AF282575951A50000000B0600000000
          8B737373FFBCBCBCFF737373FFE1E3D5FF2D5B94FFBBBCB3FFBFC0B6FFCACCC1
          FF999B8DF25A5B53A10000000B04000000008C737373FFBCBCBCFF737373FF5C
          5C558E9D9E91F2CDCFC4FFC3C4BAFFD1D2C7FFE3E4D6FFE6E8D9FF9D9E91F25C
          5C5597030000000083737373FFBCBCBCFF737373FF0200000000849FA194F2D6
          D8CCFFD0D1C6FFE4E5D7FF029FA194F287F1F3E3FF9FA194F200000000C8C8C8
          FF737373FFBCBCBCFF737373FF030000000088A2A497F2E8EADBFFDFE0D3FFA2
          A497F25F6058935F60598EA2A497F25F60598E02999999FF82BCBCBCFF737373
          FF04000000008561625A8EA5A79AF2ECEDDFFFA5A79AF261625A970300000000
          84A6A6A6FFFFFFFFFFAEAEAEFFC8C8C8FF05000000008462635B8EA7A99CF2F2
          F4E4FFA7A99CF2030000000083B9B9B9FFB3B3B3FFAEAEAEFF07000000008363
          645C8EA9AB9EF263645C8E0300000000}
      end>
  end
end
