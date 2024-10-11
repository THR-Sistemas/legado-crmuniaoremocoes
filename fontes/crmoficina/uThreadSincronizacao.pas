unit uThreadSincronizacao;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB,
  DBTables, SqlExpr;

type
  ThreadSincronizacao = class(TThread)
  private
    { Private declarations }
  protected
    { Protected declaration}
    procedure Progresso;
    procedure Execute; override;
  private
    { Private declaration }
    Erro: String;
  public
    { Public declaration}
    constructor Cria;
  end;

implementation

Uses Variants, udmPrincipal, untFuncoes;

procedure ThreadSincronizacao.Progresso;
var qAuxRM, qAuxCRM : TSQLQuery;
    HorarioInicial, HorarioFinal : TTime;
begin
  qAuxRM := TSQLQuery.Create(dmPrincipal);
  qAuxRM.SQLConnection := dmPrincipal.Conn;

  qAuxCRM := TSQLQuery.Create(dmPrincipal);
  qAuxCRM.SQLConnection := dmPrincipal.Conn;

  { FUNCAO }
  qAuxRM.Close;
  qAuxRM.SQL.Clear;
  qAuxRM.SQL.Add(' SELECT * FROM PFUNCAO WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 ' AND INATIVA = 0 AND CODIGO NOT IN (SELECT NVL(CODIGO, 0) FROM CRMFUNCAO WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ') ');
  try
    qAuxRM.Open;
  except on e: exception do
//    ShowMessage(e.Message);
  end;

  while not qAuxRM.Eof do
  begin
    try
      qAuxCRM.Close;
      qAuxCRM.SQL.Clear;
      qAuxCRM.SQL.Add(' INSERT INTO CRMFUNCAO       ( '+
                                                    'IDCRMFUNCAO, ' +
                                                    'CODCOLIGADA, ' +
                                                    'DESCRICAO, ' +
                                                    'CODIGO) ' +
                                           ' VALUES ( ' +
                                                     IntToStr(GeraCodigo('IDCRMFUNCAO')) + ', ' +
                                                     QuotedStr(Trim(qAuxRM.FieldByName('CODCOLIGADA').AsString)) + ', ' +
                                                     QuotedStr(Trim(UpperCase(qAuxRM.FieldByName('NOME').AsString))) + ', ' +
                                                     QuotedStr(Trim(qAuxRM.FieldByName('CODIGO').AsString)) + ')'
                                                    );

      qAuxCRM.ExecSQL;
    except
    end;

    Application.ProcessMessages;
    qAuxRM.Next;
  end;

  { MAODEOBRA }
  qAuxRM.Close;
  qAuxRM.SQL.Clear;
  qAuxRM.SQL.Add(' SELECT ' + IntToStr(fGetColigada) + ' CODCOLIGADA, ' +
                 '        A.NOME, ' +
                 '        C.IDCRMFUNCAO, ' +
                 '        A.CODIGO, ' +
                 '        B.SALARIO, ' +
                 '        (B.SALARIO / (B.JORNADAMENSAL / 60)) CUSTOHORA ' +
                 '   FROM PPESSOA A, ' +
                 '        PFUNC B, ' +
                 '       CRMFUNCAO C ' +
                 '  WHERE B.CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 '    AND A.CODIGO = B.CODPESSOA ' +
                 '    AND B.CODFUNCAO IN (''023'') ' +
                 '    AND A.CODIGO NOT IN (SELECT NVL(CODIGO, 0) FROM CRMMAODEOBRA WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) ) ' +
                 '    AND ((B.CODCOLIGADA = C.CODCOLIGADA) OR (C.CODCOLIGADA = 0)) ' +
                 '    AND B.CODFUNCAO = C.CODIGO ');
  qAuxRM.Open;

  while not qAuxRM.Eof do
  begin
    try
      qAuxCRM.Close;
      qAuxCRM.SQL.Clear;
      qAuxCRM.SQL.Add(' INSERT INTO CRMMAODEOBRA    ( '+
                                                    'CODCOLIGADA, ' +
                                                    'IDCRMMAODEOBRA, ' +
                                                    'CODIGO, ' +
                                                    'IDCRMFUNCAO, ' +
                                                    'NOME, ' +
                                                    'SALARIO, ' +
                                                    'CUSTOHORA, ' +
                                                    'ATIVO) ' +
                                           ' VALUES ( ' +
                                                     QuotedStr(Trim(qAuxRM.FieldByName('CODCOLIGADA').AsString)) + ', ' +
                                                     IntToStr(GeraCodigo('IDCRMMAODEOBRA')) + ', ' +
                                                     Trim(qAuxRM.FieldByName('CODIGO').AsString) + ', ' +
                                                     Trim(qAuxRM.FieldByName('IDCRMFUNCAO').AsString) + ', ' +
                                                     QuotedStr(Trim(UpperCase(qAuxRM.FieldByName('NOME').AsString))) + ', ' +
                                                     FormataFloatSQL(qAuxRM.FieldByName('SALARIO').AsFloat) + ', ' +
                                                     FormataFloatSQL(qAuxRM.FieldByName('CUSTOHORA').AsFloat) + ', ' +
                                                     QuotedStr('S') + ')');

      qAuxCRM.ExecSQL;
    except on e: exception do
//      ShowMessage(e.Message);
    end;

    Application.ProcessMessages;
    qAuxRM.Next;
  end;

  { CUSTO HORA MAO DE OBRA }
  qAuxRM.Close;
  qAuxRM.SQL.Clear;
  qAuxRM.SQL.Add(' SELECT A.CODPESSOA, ' +
                 '        A.NOME, ' +
                 '        C.NOME DESCRICAOFUNCAO, ' +
                 '        B.CPF, ' +
                 '        B.TELEFONE1, ' +
                 '        B.APELIDO, ' +
                 '        A.CODFILIAL, ' +
                 '        A.DATAADMISSAO, ' +
                 '        A.DTDESLIGAMENTO, ' +
                 '        A.SALARIO, ' +
                 '        (A.SALARIO / (A.JORNADAMENSAL / 60)) CUSTOHORA ' +
                 '   FROM PFUNC A, ' +
                 '        PPESSOA B, ' +
                 '        PFUNCAO C ' +
                 '  WHERE A.CODPESSOA = B.CODIGO ' +
                 '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                 '    AND A.CODFUNCAO = C.CODIGO ' +
                 '    AND A.CODPESSOA IN (SELECT CODIGO FROM CRMMAODEOBRA WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ')' +
                 '    AND A.CODCOLIGADA = ' + IntToStr(fGetColigada));
  qAuxRM.Open;

  while not qAuxRM.Eof do
  begin
    try
      qAuxCRM.Close;
      qAuxCRM.SQL.Clear;

      if qAuxRM.FieldByName('DTDESLIGAMENTO').AsDateTime <> 0 then
        qAuxCRM.SQL.Add(' UPDATE CRMMAODEOBRA SET ATIVO = ''N'', CUSTOHORA = ' + FormataFloatSQL(qAuxRM.FieldByName('CUSTOHORA').AsFloat) +
                        ' , SALARIO = ' + FormataFloatSQL(qAuxRM.FieldByName('SALARIO').AsFloat) +
                        ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND CODIGO = ' + QuotedStr(qAuxRM.FieldByName('CODPESSOA').AsString))
      else
        qAuxCRM.SQL.Add(' UPDATE CRMMAODEOBRA SET CUSTOHORA = ' + Decimal(qAuxRM.FieldByName('CUSTOHORA').AsFloat) +
                        ' , SALARIO = ' + FormataFloatSQL(qAuxRM.FieldByName('SALARIO').AsFloat) +
                        ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND CODIGO = ' + QuotedStr(qAuxRM.FieldByName('CODPESSOA').AsString));

      qAuxCRM.ExecSQL;
    except
    end;

    Application.ProcessMessages;
    qAuxRM.Next;
  end;

  qAuxRM.Free;
  qAuxCRM.Free;

  Terminate;
end;

constructor ThreadSincronizacao.Cria;
begin
  Create(False);
  FreeOnTerminate:= True;
  Priority := tpNormal;
//  Resume;
end;

procedure ThreadSincronizacao.Execute;
begin
  { Place thread code here }
  try
    while not Terminated do
    begin
      Synchronize(Progresso);
      Application.ProcessMessages;
    end;
  except on E : Exception do
    begin
      Erro := (Pchar(E.message));

      if Pos('ACCESS VIOLATION',UpperCase(Erro)) <> 0  then
      begin
        Application.Terminate;
        Halt;
      end;
    end;
  end;
end;


end.
