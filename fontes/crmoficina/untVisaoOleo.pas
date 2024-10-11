unit untVisaoOleo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  Data.DB, cxDBData, Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ComCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, JvLabel,
  Vcl.ExtCtrls, cxImageComboBox;

type
  TfrmVisaoOleo = class(TfrmBaseVisao)
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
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
  frmVisaoOleo: TfrmVisaoOleo;

implementation

{$R *.dfm}

uses udmOleo, untCadOleo, untFuncoes, untPrincipal;

procedure TfrmVisaoOleo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadOleo <> nil then
    frmCadOleo.Close;

  frmVisaoOleo := nil;
  FreeAndNil(dmOleo);
end;

procedure TfrmVisaoOleo.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmOleo, dmOleo);
  cdsPad := dmOleo.cdsOleo;
  sqlPad := dmOleo.sqlOleo;
  Tabela := 'CRMOLEO';
end;

procedure TfrmVisaoOleo.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmOleo.cdsOleo.Open;
end;

procedure TfrmVisaoOleo.pAbrirTela;
begin
  if frmCadOleo <> nil then
    frmCadOleo.Show
  else
  begin
    Application.CreateForm(TfrmCadOleo, frmCadOleo);
    frmCadOleo.Show;
  end;
end;

procedure TfrmVisaoOleo.pEditar;
begin
  inherited;

  if (dmOleo.cdsOleo.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmOleo.cdsOleo.State <> dsBrowse then
    frmCadOleo.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoOleo.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmOleo.cdsOleo do
  begin
    Try
      txt := ' DELETE FROM CRMOLEO ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMOLEO = ' + dmOleo.cdsOleoIDCRMOLEO.AsString;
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

procedure TfrmVisaoOleo.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoOleo.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmOleo.cdsOleo do
  begin
    if Active then
      chv := FieldByName('IDCRMOLEO').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMOLEO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoOleo.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01102.Enabled;
  btnEditar.Enabled := frmprincipal.A01103.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actOleo.Enabled;
  btnExcluir.Enabled := frmprincipal.A01104.Enabled;
  Panel1.Enabled := frmprincipal.A01101.Enabled;
end;

end.
