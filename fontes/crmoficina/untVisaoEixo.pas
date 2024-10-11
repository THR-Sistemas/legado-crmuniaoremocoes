unit untVisaoEixo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  Data.DB, cxDBData, Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ComCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, JvLabel,
  Vcl.ExtCtrls, cxImageComboBox, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxNavigator;

type
  TfrmVisaoEixo = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMEIXO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    Procedure pAbrirTela;
  end;

var
  frmVisaoEixo: TfrmVisaoEixo;

implementation

{$R *.dfm}

uses udmEixo, untCadEixo, untFuncoes, untPrincipal;

procedure TfrmVisaoEixo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadEixo <> nil then
    frmCadEixo.Close;

  frmVisaoEixo := nil;
  FreeAndNil(dmEixo);
end;

procedure TfrmVisaoEixo.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmEixo, dmEixo);
  cdsPad := dmEixo.cdsEixo;
  sqlPad := dmEixo.sqlEixo;
  Tabela := 'CRMEIXO';
end;

procedure TfrmVisaoEixo.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmEixo.cdsEixo.Open;
end;

procedure TfrmVisaoEixo.pAbrirTela;
begin
  if frmCadEixo <> nil then
    frmCadEixo.Show
  else
  begin
    Application.CreateForm(TfrmCadEixo, frmCadEixo);
    frmCadEixo.Show;
  end;
end;

procedure TfrmVisaoEixo.pEditar;
begin
  inherited;

  if (dmEixo.cdsEixo.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmEixo.cdsEixo.State <> dsBrowse then
    frmCadEixo.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoEixo.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmEixo.cdsEixo do
  begin
    Try
      txt := ' DELETE FROM CRMEIXOITEM ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMEIXO = ' + dmEixo.cdsEixoIDCRMEIXO.AsString;
      //
      pExec(txt);

      txt := ' DELETE FROM CRMEIXO ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMEIXO = ' + dmEixo.cdsEixoIDCRMEIXO.AsString;
      //
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
    //Delete;
    //if ApplyUpdates(0) > 0 then
    //  raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;

procedure TfrmVisaoEixo.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoEixo.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmEixo.cdsEixo do
  begin
    if Active then
      chv := FieldByName('IDCRMEIXO').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMEIXO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoEixo.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02502.Enabled;
  btnEditar.Enabled := frmprincipal.A02503.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actEixo.Enabled;
  btnExcluir.Enabled := frmprincipal.A02504.Enabled;
  Panel1.Enabled := frmprincipal.A02501.Enabled;
end;

end.
