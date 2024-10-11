unit udmEmail;

interface

uses
  System.SysUtils, System.Classes, IdIOHandler, IdIOHandlerSocket,
  IdIOHandlerStack, IdSSL, IdSSLOpenSSL, IdComponent, IdTCPConnection,
  IdTCPClient, IdExplicitTLSClientServerBase, IdMessageClient, IdSMTPBase,
  IdSMTP, IdMessage, IdBaseComponent, IdAntiFreezeBase, Vcl.IdAntiFreeze,
  Data.FMTBcd, Data.DB, Data.SqlExpr;

type
  TdmEmail = class(TDataModule)
    IdMessage1: TIdMessage;
    IdSMTP1: TIdSMTP;
    IdSSLIOHandlerSocketOpenSSL1: TIdSSLIOHandlerSocketOpenSSL;
    qryAux: TSQLQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmEmail: TdmEmail;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
