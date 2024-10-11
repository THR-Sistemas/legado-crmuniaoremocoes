unit untCadCoeficiente;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseCad, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore,
  JvXPButtons, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, JvExComCtrls,
  JvDBTreeView,
  Grids, DBGrids, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxCheckBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxSkinsCore, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinscxPCPainter, Vcl.Mask, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxNavigator;

type
  TfrmCadCoeficiente = class(TfrmBaseCad)
    Label6: TLabel;
    dbID: TDBEdit;
    Label3: TLabel;
    lcbModeloObjeto: TDBLookupComboBox;
    btInserir: TJvXPButton;
    btEditar: TJvXPButton;
    btExcluir: TJvXPButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1ANO: TcxGridDBColumn;
    cxGrid1DBTableView1KMINICIAL: TcxGridDBColumn;
    cxGrid1DBTableView1KMFINAL: TcxGridDBColumn;
    cxGrid1DBTableView1COEFICIENTE: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure btInserirClick(Sender: TObject);
    procedure btEditarClick(Sender: TObject);
    procedure btExcluirClick(Sender: TObject);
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
    // --
    Function fValidaCampos: boolean; override;
    Function pGravar: boolean; override;
    procedure pCancelar; override;
  end;

var
  frmCadCoeficiente: TfrmCadCoeficiente;

implementation

{$R *.dfm}

uses untPrincipal, udmCoeficiente, udmPrincipal, untFuncoes, untCadCoeficienteItens;

{ TfrmCadCoeficiente }

procedure TfrmCadCoeficiente.btEditarClick(Sender: TObject);
begin
  inherited;

  if (dmCoeficiente.cdsCoeficienteItens.IsEmpty) then
    Exit;

  if not (dmCoeficiente.cdsCoeficienteItens.State in [dsInsert, dsEdit]) then
    dmCoeficiente.cdsCoeficienteItens.Edit;

  if frmCadCoeficienteItens <> nil then
    frmCadCoeficienteItens.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadCoeficienteItens, frmCadCoeficienteItens);
    frmCadCoeficienteItens.ShowModal;
  end;

  if dmCoeficiente.cdsCoeficienteItens.State <> dsBrowse then
    dmCoeficiente.cdsCoeficienteItens.Cancel;

end;

procedure TfrmCadCoeficiente.btExcluirClick(Sender: TObject);
var
  txt :string;
begin
  inherited;

  if (dmCoeficiente.cdsCoeficienteItens.IsEmpty) or
     (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmCoeficiente.cdsCoeficienteItens do
  begin
    try
      txt := ' DELETE FROM CRMCOEFICIENTEITENS ' +
             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+
             '    AND IDCRMCOEFICIENTEITEM = ' + dmCoeficiente.cdsCoeficienteItensIDCRMCOEFICIENTEITEM.AsString;
      pExec(txt);

      dmCoeficiente.dtsCoeficienteDataChange(Nil, Nil);
    except
    end;
  end;

end;

procedure TfrmCadCoeficiente.btInserirClick(Sender: TObject);
begin
  inherited;
  if (dmCoeficiente.cdsCoeficiente.State in [dsInsert]) and (dmCoeficiente.cdsCoeficienteIDCRMCOEFICIENTE.AsInteger = 0) then
    pGravar;

  dmCoeficiente.cdsCoeficienteItens.Insert;

  if frmCadCoeficienteItens <> nil then
    frmCadCoeficienteItens.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadCoeficienteItens, frmCadCoeficienteItens);
    frmCadCoeficienteItens.ShowModal;
  end;

end;

procedure TfrmCadCoeficiente.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  lcbModeloObjeto.SetFocus;
end;

procedure TfrmCadCoeficiente.btnEditarClick(Sender: TObject);
begin
  inherited;

  lcbModeloObjeto.SetFocus;
end;

procedure TfrmCadCoeficiente.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadCoeficiente := nil;
end;

procedure TfrmCadCoeficiente.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmCoeficiente.cdsCoeficiente;
end;

procedure TfrmCadCoeficiente.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;


  lcbModeloObjeto.SetFocus;


  with dmCoeficiente do
  begin
    cdsCoeficienteItens.Close;
    sqlCoeficienteItens.Params[0].AsInteger := cdsCoeficienteCODCOLIGADA.AsInteger;
    sqlCoeficienteItens.Params[1].AsInteger := cdsCoeficienteIDCRMCOEFICIENTE.AsInteger;
    cdsCoeficienteItens.Open;
  end;

end;

function TfrmCadCoeficiente.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if lcbModeloObjeto.KeyValue = 0 then
    Erro := Erro + 'Modelo do Objeto' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;

end;

procedure TfrmCadCoeficiente.pCancelar;
begin
  inherited;

  with dmCoeficiente.cdsCoeficiente do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadCoeficiente.pEditar;
begin
  inherited;

  with dmCoeficiente.cdsCoeficiente do
    if (FieldByName('IDCRMCOEFICIENTE').AsString <> '') then
      Edit;
end;

procedure TfrmCadCoeficiente.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmCoeficiente.cdsCoeficiente do
    if (FieldByName('IDCRMCOEFICIENTE').AsString <> '') then
    begin
      Try
        txt := ' delete ' + ' from CRMCOEFICIENTE ' + ' where CODCOLIGADA = ' +
          inttostr(fGetColigada) + ' ' + ' and IDCRMCOEFICIENTE = ' +
          QuotedStr(dmCoeficiente.cdsCoeficiente.FieldByName('IDCRMCOEFICIENTE').AsString);
        pExec(txt);
        btnAtualizarClick(Nil);
      Except
      End;
    end;
end;

function TfrmCadCoeficiente.pGravar: boolean;
begin
  result := false;
  with dmCoeficiente.cdsCoeficiente do
  begin
    // pGrardarDireitos;
    if state in [dsInsert, dsEdit] then
    begin
      Post;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao incluir registro');
      result := true;
    end
    else
     result := true;
  end;
end;

procedure TfrmCadCoeficiente.pNovo;
begin
  inherited;

  with dmCoeficiente.cdsCoeficiente do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadCoeficiente.pRefresh;
var
  chv: String;
begin
  inherited;

  with dmCoeficiente.cdsCoeficiente do
  begin
    chv := FieldByName('IDCRMCOEFICIENTE').AsString;
    Close;
    Open;
    Locate('IDCRMCOEFICIENTE', chv, []);
  end;
end;

procedure TfrmCadCoeficiente.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A10602.Enabled;
  btnEditar.Enabled := frmprincipal.A10603.Enabled;
  btnExcluir.Enabled := frmprincipal.A10604.Enabled;
  btnConfirmar.Enabled := frmprincipal.A10601.Enabled;
end;

end.
