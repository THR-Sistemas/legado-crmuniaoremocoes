unit untVisaoObjeto;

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
  TfrmVisaoObjeto = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMOBJETO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1ATIVO: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROFROTA: TcxGridDBColumn;
    cxGrid1DBTableView1PREFIXO: TcxGridDBColumn;
    cxGrid1DBTableView1PLACA: TcxGridDBColumn;
    cxGrid1DBTableView1ANOFABRICACAO: TcxGridDBColumn;
    cxGrid1DBTableView1ANOMODELO: TcxGridDBColumn;
    cxGrid1DBTableView1DATACOMPRA: TcxGridDBColumn;
    cxGrid1DBTableView1DATAVENDA: TcxGridDBColumn;
    cxGrid1DBTableView1VALORCOMPRA: TcxGridDBColumn;
    cxGrid1DBTableView1VALORVENDA: TcxGridDBColumn;
    cxGrid1DBTableView1KMINICIAL: TcxGridDBColumn;
    cxGrid1DBTableView1MEDIDAPNEU: TcxGridDBColumn;
    cxGrid1DBTableView1TIPOCARROCERIA: TcxGridDBColumn;
    cxGrid1DBTableView1POTENCIAMOTOR: TcxGridDBColumn;
    cxGrid1DBTableView1MARCAMOTOR: TcxGridDBColumn;
    cxGrid1DBTableView1MODELOMOTOR: TcxGridDBColumn;
    cxGrid1DBTableView1RENAVAM: TcxGridDBColumn;
    cxGrid1DBTableView1CHASSI: TcxGridDBColumn;
    cxGrid1DBTableView1MEDIACONSUMO: TcxGridDBColumn;
    cxGrid1DBTableView1CHAPA: TcxGridDBColumn;
    cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn;
    btnTransferir: TJvXPButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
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
  frmVisaoObjeto: TfrmVisaoObjeto;

implementation

{$R *.dfm}

uses udmObjeto, untCadObjeto, untFuncoes, untPrincipal, untTransferenciaObj;

procedure TfrmVisaoObjeto.btnExcluirClick(Sender: TObject);
var txt : String;
begin
  try
    txt := ' DELETE FROM CRMOBJETOCHECKLIST ' +
           '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) ' +
           '    AND IDCRMOBJETO = ' + dmObjeto.cdsObjetoIDCRMOBJETO.AsString;
    pExec(txt);

    btnAtualizarClick(Nil);
  except
  end;

  inherited;
end;

procedure TfrmVisaoObjeto.btnFiltrarClick(Sender: TObject);
begin
  Application.CreateForm(TfrmTransferenciaObj, frmTransferenciaObj);
  frmTransferenciaObj.Show;
end;

procedure TfrmVisaoObjeto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadObjeto <> nil then
    frmCadObjeto.Close;

  frmVisaoObjeto := nil;
  FreeAndNil(dmObjeto);
end;

procedure TfrmVisaoObjeto.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmObjeto, dmObjeto);
  cdsPad := dmObjeto.cdsObjeto;
  sqlPad := dmObjeto.sqlObjeto;
  Tabela := 'CRMOBJETO';
end;

procedure TfrmVisaoObjeto.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmObjeto.cdsObjeto.Open;
end;

procedure TfrmVisaoObjeto.pAbrirTela;
begin
  if frmCadObjeto <> nil then
    frmCadObjeto.Show
  else
  begin
    Application.CreateForm(TfrmCadObjeto, frmCadObjeto);
    frmCadObjeto.Show;
  end;
end;

procedure TfrmVisaoObjeto.pEditar;
begin
  inherited;

  if (dmObjeto.cdsObjeto.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmObjeto.cdsObjeto.State <> dsBrowse then
    frmCadObjeto.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoObjeto.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmObjeto.cdsObjeto do
  begin
    Try
      txt := ' DELETE FROM CRMOBJETO ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMOBJETO = ' + dmObjeto.cdsObjetoIDCRMOBJETO.AsString;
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

procedure TfrmVisaoObjeto.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoObjeto.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmObjeto.cdsObjeto do
  begin
    if Active then
      chv := FieldByName('IDCRMOBJETO').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMOBJETO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoObjeto.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A00802.Enabled;
  btnEditar.Enabled := frmprincipal.A00803.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actObjeto.Enabled;
  btnExcluir.Enabled := frmprincipal.A00804.Enabled;
  Panel1.Enabled := frmprincipal.A00801.Enabled;
end;

end.
