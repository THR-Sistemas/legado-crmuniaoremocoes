object dmEmail: TdmEmail
  OldCreateOrder = False
  Height = 201
  Width = 612
  object IdMessage1: TIdMessage
    AttachmentEncoding = 'UUE'
    BccList = <>
    CCList = <>
    Encoding = meDefault
    FromList = <
      item
      end>
    Recipients = <>
    ReplyTo = <>
    ConvertPreamble = True
    Left = 39
    Top = 86
  end
  object IdSMTP1: TIdSMTP
    SASLMechanisms = <>
    Left = 175
    Top = 86
  end
  object IdSSLIOHandlerSocketOpenSSL1: TIdSSLIOHandlerSocketOpenSSL
    MaxLineAction = maException
    Port = 0
    DefaultPort = 0
    SSLOptions.Mode = sslmUnassigned
    SSLOptions.VerifyMode = []
    SSLOptions.VerifyDepth = 0
    Left = 175
    Top = 22
  end
  object qryAux: TSQLQuery
    MaxBlobSize = -1
    Params = <>
    SQLConnection = srvPrincipal.Conn
    Left = 376
    Top = 72
  end
end
