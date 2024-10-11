unit untVisaoImportacoes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, dxGDIPlusClasses, JvExControls,
  JvXPCore, JvXPButtons, Vcl.ExtCtrls, Data.FMTBcd, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TfrmVisaoImportacoes = class(TForm)
    pnlFundo: TPanel;
    pnlAbaixo: TPanel;
    btnEstornar: TJvXPButton;
    btnSair: TJvXPButton;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    sqlImportacao: TSQLDataSet;
    sqlImportacaoCODCOLIGADA: TFMTBCDField;
    sqlImportacaoIDCRMIMPORTACAO: TFMTBCDField;
    sqlImportacaoDATAIMPORTACAO: TSQLTimeStampField;
    sqlImportacaoUSUARIOIMPORTACAO: TWideStringField;
    dspImportacao: TDataSetProvider;
    cdsImportacao: TClientDataSet;
    dtsImportacao: TDataSource;
    cdsImportacaoCODCOLIGADA: TFMTBCDField;
    cdsImportacaoIDCRMIMPORTACAO: TFMTBCDField;
    cdsImportacaoDATAIMPORTACAO: TSQLTimeStampField;
    cdsImportacaoUSUARIOIMPORTACAO: TWideStringField;
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDCRMIMPORTACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAIMPORTACAO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOIMPORTACAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSairClick(Sender: TObject);
    procedure btnEstornarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVisaoImportacoes: TfrmVisaoImportacoes;

implementation

uses udmPrincipal, untFuncoes;

{$R *.dfm}

procedure TfrmVisaoImportacoes.btnEstornarClick(Sender: TObject);
var
  qryObj, qryInd : TSQLQuery;
  kmAntigo : Double;
begin
  if cdsImportacaoIDCRMIMPORTACAO.AsInteger > 0 then
  begin
    if ( Application.MessageBox('Deseja realmente estornar a importação realizada ?', 'CRMi',
         MB_ICONQUESTION + MB_YESNO) = idYes) then
    begin

      // PRIMEIRO TRAGO TODOS OS ABASTECIMENTOS DESSA IMPORTAÇÃO AGRUPADOS POR OBJETO.
      CriaQuery(qryObj);
      qryObj.CommandText := ' SELECT IDCRMOBJETO '+
                            ' FROM CRMABASTECIMENTO '+
                            ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                            ' AND IDCRMIMPORTACAO ='+ cdsImportacaoIDCRMIMPORTACAO.AsString +
                            ' GROUP BY IDCRMOBJETO ';
      qryObj.Open;
      if not qryObj.IsEmpty then
      begin
        CriaQuery(qryInd);
        qryObj.First;
        while not qryObj.Eof do
        begin
          // BUSCAMOS O ULTIMO ABASTECIMENTO FEITO PARA ESSE OBJETO.
          qryInd.Close;
          qryInd.CommandText := ' SELECT X.* '+
                                ' FROM ( '+
                                '   SELECT POSICAOATUALINDICADORUSO1 '+
                                '   FROM CRMABASTECIMENTO '+
                                '   WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                                '   AND IDCRMOBJETO ='+ qryObj.FieldByName('IDCRMOBJETO').AsString +
                                '   AND NVL(IDCRMIMPORTACAO,0) <> '+ cdsImportacaoIDCRMIMPORTACAO.AsString +
                                '   ORDER BY IDCRMABASTECIMENTO DESC '+
                                '  ) X '+
                                '  WHERE ROWNUM = 1 ';
          qryInd.Open;
          if qryInd.IsEmpty then
            kmAntigo := 0
           else
            kmAntigo := qryInd.FieldByName('POSICAOATUALINDICADORUSO1').AsFloat;

          // ATUALIZAMOS O INDICADOR DE USO PARA O ANTIGO ANTES DA IMPORTAÇÃO.
          pExec(' UPDATE CRMOBJETOINDICADORUSO SET POSICAOATUALINDICADORUSO ='+ FloatToStr(kmAntigo) +
                ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                ' AND IDCRMOBJETO = '+ qryObj.FieldByName('IDCRMOBJETO').AsString );

          qryObj.Next;
        end;
      end;

      qryObj.Free;
      qryInd.Free;

      // APAGAMOS TODOS OS KM DO PNEU VINCULADO A IMPORTAÇÃO.
      pExec(' DELETE CRMPNEUINDICADOR WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
            ' AND IDCRMIMPORTACAO ='+ cdsImportacaoIDCRMIMPORTACAO.AsString );

      // APAGAMOS TODOS OS ABASTECIMENTOS DESSA IMPORTAÇÃO.
      pExec(' DELETE CRMABASTECIMENTO WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
            ' AND IDCRMIMPORTACAO ='+ cdsImportacaoIDCRMIMPORTACAO.AsString );

      // APAGAMOS TODAS AS TARIFAS DESSA IMPORTAÇÃO.
      pExec(' DELETE CRMTARIFAS WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
            ' AND IDCRMIMPORTACAO ='+ cdsImportacaoIDCRMIMPORTACAO.AsString );

      // POR ULTIMO APAGAMOS A IMPORTAÇÃO EM SÍ.
      pExec(' DELETE CRMIMPORTACAO WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
            ' AND IDCRMIMPORTACAO ='+ cdsImportacaoIDCRMIMPORTACAO.AsString );

      Application.MessageBox('Estorno da importação realizado com sucesso!','CRMi', MB_OK);

      cdsImportacao.Close;
      cdsImportacao.Open;
    end;
  end;
end;

procedure TfrmVisaoImportacoes.btnSairClick(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmVisaoImportacoes.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmVisaoImportacoes := nil;
  action := caFree;
end;

procedure TfrmVisaoImportacoes.FormShow(Sender: TObject);
begin
  cdsImportacao.Close;
  sqlImportacao.Params[0].AsInteger := fGetColigada;
  cdsImportacao.Open;
end;

end.
