unit untAprovacaoCotacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask,
  Vcl.DBCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons;

type
  TfrmAprovacaoCotacao = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    sbFluxo: TScrollBox;
    Panel3: TPanel;
    Panel4: TPanel;
    btSair: TJvXPButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure FormMouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure FormMouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
  private
    { Private declarations }
    procedure Titulo;
    procedure cabecalhoItens;
    procedure TituloFornecedor;
    procedure DadosFornecedor;
    procedure dadosItem;
    procedure TituloRodape;
    procedure Observacoes;

    procedure valorCotacao(topo : integer);
    procedure valorPedCompra(topo : integer);
    procedure valorICMS(topo : integer);
    procedure validadePreco(topo : integer);
    procedure condPagto(topo : integer);
    procedure prazoEntrega(topo : integer);
    procedure valorFrete(topo : integer);

    function CriarShape(nWidth, nHeigth, nLeft, nTop, Cor, NumTag : Integer;
             PenEstilo: TPenStyle; BrushEstilo: TBrushStyle; BrushColor : TColor): TShape;

    function CriarLabel(nWidth, nHeigth, nLeft, nTop : Integer; sCaption : String;
             Alinhamento : TAlignment = taCenter; TamanhoFonte: integer = 8) : TLabel;

    function RetornaValorForn(i, seq : integer):String;
  public
    { Public declarations }
    CodCotacao :String;
    codEmpresa :integer;
  end;

var
  frmAprovacaoCotacao: TfrmAprovacaoCotacao;
  alturaRodape : integer;
  codcfoGanhador : String;

implementation

uses udmAprovacao, udmPrincipal;

{$R *.dfm}

procedure TfrmAprovacaoCotacao.condPagto(topo: integer);

  function RetornaPagto(codcfo : String): String;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT A.CODCPG ||'' - ''|| B.NOME CONDPAGTO           '+
                             ' FROM TCORCAMENTO A                                     '+
                             ' INNER JOIN TCPG B ON A.CODCOLIGADA = B.CODCOLIGADA AND '+
                             ' A.CODCPGNEGOCIADA = B.CODCPG                           '+
                             ' WHERE A.CODCOLIGADA ='+ IntToStr(codEmpresa)            +
                             ' AND A.CODCOTACAO = '+ QuotedStr(codCotacao)             +
                             ' AND A.CODCFO ='+ QuotedStr(codcfo);
      sqlAux1.Open;
      if not sqlAux1.IsEmpty then
        result := sqlAux1.FieldByName('CONDPAGTO').AsString;
    end;
  end;

var
  ShapeCabecalho : TShape;
  LabelCabecalho : TLabel;
  i, alinhamento: Integer;
  Texto : String;
  cor : TColor;
begin
  with dmAprovacao do
  begin
    i := 0;
    cdsFornecedores.First;
    while not cdsFornecedores.Eof do
    begin
      case i of
        0: alinhamento := 610;
        1: alinhamento := 813;
        2: alinhamento := 1016;
      end;

      if cdsFornecedoresCODCFO.AsString = codcfoGanhador then
        cor := $00B3FFFF
      else
        cor := $00FCFCFC;

      ShapeCabecalho := TShape.Create(self);
      ShapeCabecalho := CriarShape(200, //width
                              25, //height
                              alinhamento, //left
                              topo, //top
                              clBlack, //penColor
                              1, //tag
                              psSolid, //penStyle
                              bsSolid, //brushStyle
                              cor); //brushColor

      LabelCabecalho := TLabel.Create(self);
      LabelCabecalho := CriarLabel(195, //widht
                              25, //height
                              alinhamento, //left
                              topo + 5, //top
                              RetornaPagto(cdsFornecedoresCODCFO.AsString));

      i := i +1;
      cdsFornecedores.Next;
    end;
  end;
end;

function TfrmAprovacaoCotacao.CriarLabel(nWidth, nHeigth, nLeft, nTop : Integer;
sCaption : String; Alinhamento : TAlignment = taCenter; TamanhoFonte: integer = 8): TLabel;
var
  LabelGrade : TLabel;
begin
  LabelGrade := TLabel.Create(Self);
  LabelGrade.Transparent := True;
  LabelGrade.AutoSize := False;
  LabelGrade.Parent := sbFluxo;
  LabelGrade.Width := nWidth;
  LabelGrade.Height := nHeigth;
  LabelGrade.Font.Color := clBlack;
  LabelGrade.Font.Style := [fsBold];
  LabelGrade.Alignment := Alinhamento;
  LabelGrade.Left := nLeft;
  LabelGrade.Top := nTop;
  LabelGrade.Tag := 1;
  LabelGrade.Font.Color := $0054362E;
  LabelGrade.Font.Size := TamanhoFonte;
  LabelGrade.Caption := sCaption;
end;

function TfrmAprovacaoCotacao.CriarShape(nWidth, nHeigth, nLeft, nTop, Cor, NumTag : Integer;
PenEstilo: TPenStyle; BrushEstilo: TBrushStyle; BrushColor : TColor): TShape;
var
  Shape : TShape;
begin
  Shape := TShape.Create(Self);
  Shape.Parent := sbFluxo;
  Shape.Width := nWidth;
  Shape.Height := nHeigth;
  Shape.Pen.Style := PenEstilo;
  Shape.Pen.Color := Cor;
  Shape.Brush.Style := BrushEstilo;
  Shape.Brush.Color := BrushColor;
  Shape.Left := nLeft;
  Shape.Top := nTop;
  Shape.Tag := NumTag;
end;

procedure TfrmAprovacaoCotacao.DadosFornecedor;
var
  ShapeDados : TShape;
  LabelDados : TLabel;
  Texto : String;
  i, nLeft, x, topo : integer;
  cor : TColor;
begin
  with dmAprovacao do
  begin
    cdsFornecedores.Close;
    sqlFornecedores.ParamByName('CODCOLIGADA').AsInteger := codEmpresa;
    sqlFornecedores.ParamByName('CODCOTACAO').AsString := codCotacao;
    cdsFornecedores.Open;

    for x := 0 to 3 do
    begin

      cdsFornecedores.First;
      i := 0;

      case x of
        0: topo := 0;
        1: topo := 28;
        2: topo := 56;
        3: topo := 84;
      end;

      while not cdsFornecedores.Eof do
      begin
        case i of
         0: nleft := 610;
         1: nleft := 813;
         2: nleft := 1016;
        end;

        if cdsFornecedoresCODCFO.AsString = codcfoGanhador then
          cor := $00B3FFFF
        else
          cor := $00FCFCFC;

        case x of
          0: Texto := cdsFornecedoresNOMEFANTASIA.AsString;
          1: Texto := cdsFornecedoresCODCFO.AsString;
          2: Texto := cdsFornecedoresTELEFONE.AsString;
          3: Texto := cdsFornecedoresCONTATO.AsString;
        end;

        ShapeDados := TShape.Create(self);
        ShapeDados := CriarShape(200, //width
                                25, //height
                                nLeft, //left
                                topo, //top
                                clBlack, //penColor
                                1, //tag
                                psSolid, //penStyle
                                bsSolid, //brushStyle
                                cor); //brushColor

        LabelDados := TLabel.Create(self);
        LabelDados := CriarLabel(200, //widht
                                25, //height
                                nLeft, //left
                                topo + 5, //top
                                Texto);
        i := i + 1;

        cdsFornecedores.Next;
      end;

    end;
  end;

end;

procedure TfrmAprovacaoCotacao.dadosItem;
var
  ShapeCabecalho : TShape;
  LabelCabecalho : TLabel;
  i, tamanho, alinhamento, altura: Integer;
  Texto : String;
  posicao : TAlignment;
begin
  with dmAprovacao do
  begin
    cdsCotItens.Close;
    sqlCotItens.ParamByName('CODCOLIGADA').AsInteger := codEmpresa;
    sqlCotItens.ParamByName('CODCOTACAO').AsString := codCotacao;
    cdsCotItens.Open;

    cdsCotItens.First;

    altura := 145;

    while not cdsCotItens.Eof do
    begin
      alinhamento := 5;

      for i := 0 to 7 do
      begin
        case i  of
          0: Texto := cdsCotItensSEQ.AsString;
          1: Texto := cdsCotItensCODIGOPRD.AsString;
          2: Texto := FormatFloat('##,###,###0.00', cdsCotItensQTD.AsFloat);
          3: Texto := cdsCotItensUND.AsString;
          4: Texto := '  ' + cdsCotItensDESCRICAO.AsString;
          5: Texto := RetornaValorForn(i, cdsCotItensSEQ.AsInteger);
          6: Texto := RetornaValorForn(i, cdsCotItensSEQ.AsInteger);
          7: Texto := RetornaValorForn(i, cdsCotItensSEQ.AsInteger);
        end;

        case i  of
          0: tamanho := 40;  //item
          1: tamanho := 150; //codigo
          2: tamanho := 60;  //qtde
          3: tamanho := 40;  //und
          4: tamanho := 300; //descricao
          5: tamanho := 200; //pr unit ipi 1
          6: tamanho := 200; //pr unit ipi 2
          7: tamanho := 200; //pr unit ipi 3
        end;

        case i  of
          0: posicao := taCenter;  //item
          1: posicao := taCenter; //codigo
          2: posicao := taRightJustify;  //qtde
          3: posicao := taCenter;  //und
          4: posicao := taLeftJustify; //descricao
          5: posicao := taRightJustify; //pr unit ipi 1
          6: posicao := taRightJustify; //pr unit ipi 2
          7: posicao := taRightJustify; //pr unit ipi 3
        end;

        ShapeCabecalho := TShape.Create(self);
        ShapeCabecalho := CriarShape(tamanho, //width
                                25, //height
                                alinhamento, //left
                                altura, //top
                                clBlack, //penColor
                                1, //tag
                                psSolid, //penStyle
                                bsSolid, //brushStyle
                                $00FFFFE8); //brushColor

        LabelCabecalho := TLabel.Create(self);

        LabelCabecalho := CriarLabel(tamanho - 5, //widht
                                25, //height
                                alinhamento, //left
                                altura + 5, //top
                                Texto,
                                posicao);

        alinhamento := alinhamento + tamanho + 3;

      end;

      altura := altura + 30;

      cdsCotItens.Next;
    end;
  end;
  alturaRodape := altura;
end;

procedure TfrmAprovacaoCotacao.Titulo;

  function retornaDataCotacao : String;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT A.DATCOTACAO '+
                             ' FROM TCCOTACAO A    '+
                             ' WHERE A.CODCOLIGADA ='+ IntToStr(codEmpresa) +
                             ' AND A.CODCOTACAO = '+ QuotedStr(codCotacao) ;
      sqlAux1.Open;
      if not sqlAux1.IsEmpty then
        result := sqlAux1.FieldByName('DATCOTACAO').AsString;
    end;
  end;

  function retornaSolicitante : String;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT B.NOME  '+
                             ' FROM TCCOTACAO A '+
                             ' INNER JOIN TVEN B ON A.CODCOLIGADA = B.CODCOLIGADA AND '+
                             ' A.CODCOMPRADOR = B.CODVEN '+
                             ' WHERE A.CODCOLIGADA ='+ IntToStr(codEmpresa) +
                             ' AND A.CODCOTACAO = '+ QuotedStr(codCotacao);
      sqlAux1.Open;
      if not sqlAux1.IsEmpty then
        result := sqlAux1.FieldByName('NOME').AsString;
    end;
  end;

var
  ShapeFornecedor : TShape;
  LabelFornecedor : TLabel;
begin
  ShapeFornecedor := TShape.Create(self);
  ShapeFornecedor := CriarShape(495, //width
                          109, //height
                          5, //left
                          0, //top
                          clBlack, //penColor
                          1, //tag
                          psSolid, //penStyle
                          bsSolid, //brushStyle
                          $00B3FFFF); //brushColor


  //Coleta
  LabelFornecedor := TLabel.Create(self);
  LabelFornecedor := CriarLabel(80, //widht
                          25, //height
                          10, //left
                          2, //top
                          'COLETA',
                          taLeftJustify,
                          9);

  //Numero da Coleta
  LabelFornecedor := TLabel.Create(self);
  LabelFornecedor := CriarLabel(80, //widht
                          25, //height
                          15, //left
                          20, //top
                          CodCotacao,
                          taLeftJustify,
                          10);

  //data
  LabelFornecedor := TLabel.Create(self);
  LabelFornecedor := CriarLabel(80, //widht
                          25, //height
                          130, //left
                          2, //top
                          'DATA',
                          taLeftJustify,
                          9);

  //Hoje
  LabelFornecedor := TLabel.Create(self);
  LabelFornecedor := CriarLabel(80, //widht
                          25, //height
                          135, //left
                          20, //top
                          FormatDateTime('DD/MM/YYYY', Date),
                          taLeftJustify,
                          10);

  //data cotação
  LabelFornecedor := TLabel.Create(self);
  LabelFornecedor := CriarLabel(120, //widht
                          25, //height
                          240, //left
                          2, //top
                          'DATA COTAÇÃO',
                          taLeftJustify,
                          9);

  //Data Cotação GCOTACAO
  LabelFornecedor := TLabel.Create(self);
  LabelFornecedor := CriarLabel(80, //widht
                          25, //height
                          245, //left
                          20, //top
                          retornaDataCotacao,
                          taLeftJustify,
                          10);

  //Solicitante
  LabelFornecedor := TLabel.Create(self);
  LabelFornecedor := CriarLabel(120, //widht
                          25, //height
                          10, //left
                          60, //top
                          'SOLICITANTE',
                          taLeftJustify,
                          9);

  //Solicitante TVEN.NOME
  LabelFornecedor := TLabel.Create(self);
  LabelFornecedor := CriarLabel(300, //widht
                          25, //height
                          15, //left
                          80, //top
                          retornaSolicitante,
                          taLeftJustify,
                          9);


end;

procedure TfrmAprovacaoCotacao.tituloFornecedor;
var
  ShapeFornecedor : TShape;
  LabelFornecedor : TLabel;
  i, topo: Integer;
  Texto : String;
begin
  for i := 0 to 3 do
  begin
    case i  of
      0: Texto := 'FORNECEDOR';
      1: Texto := 'CÓDIGO';
      2: Texto := 'TELEFONE';
      3: Texto := 'CONTATO';
    end;

    case i  of
      0: topo := 0;
      1: topo := 28;
      2: topo := 56;
      3: topo := 84;
    end;

    ShapeFornecedor := TShape.Create(self);
    ShapeFornecedor := CriarShape(100, //width
                            25, //height
                            506, //left
                            topo, //top
                            clBlack, //penColor
                            1, //tag
                            psSolid, //penStyle
                            bsSolid, //brushStyle
                            $00E3DDD2); //brushColor

    LabelFornecedor := TLabel.Create(self);
    LabelFornecedor := CriarLabel(100, //widht
                            25, //height
                            506, //left
                            topo + 5, //top
                            Texto);

  end;
end;

procedure TfrmAprovacaoCotacao.TituloRodape;
var
  ShapeFornecedor : TShape;
  LabelFornecedor : TLabel;
  i, topo: Integer;
  Texto : String;
begin
  for i := 0 to 6 do
  begin
    case i  of
      0: Texto := 'VALOR COTAÇÃO';
      1: Texto := 'VALOR PED. COMPRA ';
      2: Texto := 'ICMS';
      3: Texto := 'VALIDADE PREÇO';
      4: Texto := 'COND.PAGTO';
      5: Texto := 'PRAZO ENTREGA';
      6: Texto := 'VALOR FRETE';
    end;

    case i  of
      0: topo := alturaRodape + 0;
      1: topo := alturaRodape + 28;
      2: topo := alturaRodape + 56;
      3: topo := alturaRodape + 84;
      4: topo := alturaRodape + 112;
      5: topo := alturaRodape + 140;
      6: topo := alturaRodape + 168;
    end;

    ShapeFornecedor := TShape.Create(self);
    ShapeFornecedor := CriarShape(150, //width
                            25, //height
                            456, //left
                            topo, //top
                            clBlack, //penColor
                            1, //tag
                            psSolid, //penStyle
                            bsSolid, //brushStyle
                            $00E3DDD2); //brushColor

    LabelFornecedor := TLabel.Create(self);
    LabelFornecedor := CriarLabel(150, //widht
                            25, //height
                            456, //left
                            topo + 5, //top
                            Texto);

    case i  of
      0: valorCotacao(topo);
      1: valorPedCompra(topo);
      2: valorICMS(topo);
      3: validadePreco(topo);
      4: condPagto(topo);
      5: prazoEntrega(topo);
      6: valorFrete(topo);
    end;

  end;
end;

procedure TfrmAprovacaoCotacao.validadePreco(topo: integer);

  function RetornaValidade(codcfo : String): String;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT A.VALPRAZOVALIDADE                   '+
                             ' FROM TCORCAMENTO A                          '+
                             ' WHERE A.CODCOLIGADA ='+ IntToStr(codEmpresa) +
                             ' AND A.CODCOTACAO = '+ QuotedStr(codCotacao)  +
                             ' AND A.CODCFO ='+ QuotedStr(codcfo);
      sqlAux1.Open;
      if not sqlAux1.IsEmpty then
      begin
        if sqlAux1.FieldByName('VALPRAZOVALIDADE').AsInteger > 1 then
          result := sqlAux1.FieldByName('VALPRAZOVALIDADE').AsString +' dias'
        else
          result := sqlAux1.FieldByName('VALPRAZOVALIDADE').AsString +' dia';
      end;
    end;
  end;

var
  ShapeCabecalho : TShape;
  LabelCabecalho : TLabel;
  i, alinhamento: Integer;
  Texto : String;
  cor : TColor;
begin
  with dmAprovacao do
  begin
    i := 0;
    cdsFornecedores.First;
    while not cdsFornecedores.Eof do
    begin
      case i of
        0: alinhamento := 610;
        1: alinhamento := 813;
        2: alinhamento := 1016;
      end;

      if cdsFornecedoresCODCFO.AsString = codcfoGanhador then
        cor := $00B3FFFF
      else
        cor := $00FCFCFC;

      ShapeCabecalho := TShape.Create(self);
      ShapeCabecalho := CriarShape(200, //width
                              25, //height
                              alinhamento, //left
                              topo, //top
                              clBlack, //penColor
                              1, //tag
                              psSolid, //penStyle
                              bsSolid, //brushStyle
                              cor); //brushColor

      LabelCabecalho := TLabel.Create(self);
      LabelCabecalho := CriarLabel(195, //widht
                              25, //height
                              alinhamento, //left
                              topo + 5, //top
                              RetornaValidade(cdsFornecedoresCODCFO.AsString));

      i := i +1;
      cdsFornecedores.Next;
    end;
  end;
end;

procedure TfrmAprovacaoCotacao.valorCotacao(topo : integer);

  function RetornaValorCotacao(codcfo : String) : String;
  begin
    dmPrincipal.SqlAux1.Close;
    dmPrincipal.sqlAux1.CommandText := ' SELECT to_char(NVL(SUM(T.VALNEGOCIADO),0), ''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALORCOTACAO '+
                                       ' FROM TCITMORCAMENTO T , TCORCAMENTO TC WHERE                        '+
                                       ' T.CODCOTACAO = TC.CODCOTACAO AND T.CODCOLIGADA = TC.CODCOLIGADA AND '+
                                       ' T.CODCFO = TC.CODCFO AND T.CODCOLCFO = TC.CODCOLCFO AND             '+
                                       ' T.CODCOLIGADA ='+ IntToStr(codEmpresa) +' AND                       '+
                                       ' T.CODCFO ='+ QuotedStr(codcfo)                                       +
                                       ' AND T.CODCOTACAO ='+ QuotedStr(CodCotacao)                           ;
    dmPrincipal.SqlAux1.Open;
//    result := FormatFloat('##,###,###0.00', dmPrincipal.sqlAux1.FieldByName('VALORCOTACAO').AsFloat);
    result := dmPrincipal.sqlAux1.FieldByName('VALORCOTACAO').AsString;
  end;

var
  ShapeCabecalho : TShape;
  LabelCabecalho : TLabel;
  i, alinhamento: Integer;
  Texto : String;
  cor : TColor;
begin
  with dmAprovacao do
  begin
    i := 0;
    cdsFornecedores.First;
    while not cdsFornecedores.Eof do
    begin
      case i of
        0: alinhamento := 610;
        1: alinhamento := 813;
        2: alinhamento := 1016;
      end;

      if cdsFornecedoresCODCFO.AsString = codcfoGanhador then
        cor := $00B3FFFF
      else
        cor := $00FCFCFC;

      ShapeCabecalho := TShape.Create(self);
      ShapeCabecalho := CriarShape(200, //width
                              25, //height
                              alinhamento, //left
                              topo, //top
                              clBlack, //penColor
                              1, //tag
                              psSolid, //penStyle
                              bsSolid, //brushStyle
                              cor); //brushColor

      LabelCabecalho := TLabel.Create(self);
      LabelCabecalho := CriarLabel(195, //widht
                              25, //height
                              alinhamento, //left
                              topo + 5, //top
                              RetornaValorCotacao(cdsFornecedoresCODCFO.AsString),
                              taRightJustify);


        i := i +1;
        cdsFornecedores.Next;

    end;
  end;
end;

procedure TfrmAprovacaoCotacao.valorFrete(topo: integer);

  function RetornaFrete(codcfo : String): String;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT TO_CHAR(A.VALFRETE, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALFRETE '+
                             ' FROM TCORCAMENTO A                          '+
                             ' WHERE A.CODCOLIGADA ='+ IntToStr(codEmpresa) +
                             ' AND A.CODCOTACAO = '+ QuotedStr(codCotacao)  +
                             ' AND A.CODCFO ='+ QuotedStr(codcfo);
      sqlAux1.Open;
      if not sqlAux1.IsEmpty then
        result := sqlAux1.FieldByName('VALFRETE').AsString;
    end;
  end;

var
  ShapeCabecalho : TShape;
  LabelCabecalho : TLabel;
  i, alinhamento: Integer;
  Texto : String;
  cor : TColor;
begin
  with dmAprovacao do
  begin
    i := 0;
    cdsFornecedores.First;
    while not cdsFornecedores.Eof do
    begin
      case i of
        0: alinhamento := 610;
        1: alinhamento := 813;
        2: alinhamento := 1016;
      end;

      if cdsFornecedoresCODCFO.AsString = codcfoGanhador then
        cor := $00B3FFFF
      else
        cor := $00FCFCFC;

      ShapeCabecalho := TShape.Create(self);
      ShapeCabecalho := CriarShape(200, //width
                              25, //height
                              alinhamento, //left
                              topo, //top
                              clBlack, //penColor
                              1, //tag
                              psSolid, //penStyle
                              bsSolid, //brushStyle
                              cor); //brushColor

      LabelCabecalho := TLabel.Create(self);
      LabelCabecalho := CriarLabel(195, //widht
                              25, //height
                              alinhamento, //left
                              topo + 5, //top
                              RetornaFrete(cdsFornecedoresCODCFO.AsString),
                              taRightJustify);

      i := i +1;
      cdsFornecedores.Next;
    end;
  end;
end;

procedure TfrmAprovacaoCotacao.ValorICMS(topo: integer);

  function RetornaICMS(codcfo : String): String;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT to_char(A.VALICMSST, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALICMSST '+
                             ' FROM TCORCAMENTO A                          '+
                             ' WHERE A.CODCOLIGADA ='+ IntToStr(codEmpresa) +
                             ' AND A.CODCOTACAO = '+ QuotedStr(codCotacao)  +
                             ' AND A.CODCFO ='+ QuotedStr(codcfo);
      sqlAux1.Open;
      if not sqlAux1.IsEmpty then
//        result := FormatFloat('##,###,###0.00', sqlAux1.FieldByName('VALICMSST').AsFloat)
        result := sqlAux1.FieldByName('VALICMSST').AsString
      else
        result := '0,00';
    end;
  end;

var
  ShapeCabecalho : TShape;
  LabelCabecalho : TLabel;
  i, alinhamento: Integer;
  Texto : String;
  cor : TColor;
begin
  with dmAprovacao do
  begin
    i := 0;
    cdsFornecedores.First;
    while not cdsFornecedores.Eof do
    begin
      case i of
        0: alinhamento := 610;
        1: alinhamento := 813;
        2: alinhamento := 1016;
      end;

      if cdsFornecedoresCODCFO.AsString = codcfoGanhador then
        cor := $00B3FFFF
      else
        cor := $00FCFCFC;


      ShapeCabecalho := TShape.Create(self);
      ShapeCabecalho := CriarShape(200, //width
                              25, //height
                              alinhamento, //left
                              topo, //top
                              clBlack, //penColor
                              1, //tag
                              psSolid, //penStyle
                              bsSolid, //brushStyle
                              cor); //brushColor

      LabelCabecalho := TLabel.Create(self);
      LabelCabecalho := CriarLabel(195, //widht
                              25, //height
                              alinhamento, //left
                              topo + 5, //top
                              RetornaICMS(cdsFornecedoresCODCFO.AsString),
                              taRightJustify);

      i := i +1;
      cdsFornecedores.Next;
    end;
  end;
end;

procedure TfrmAprovacaoCotacao.valorPedCompra(topo : integer);
var
  ShapeCabecalho : TShape;
  LabelCabecalho : TLabel;
  Texto, Codcfo, Valor : String;
  i, alinhamento : integer;
  cor : TColor;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT DISTINCT                                               '+
                           '        (   SELECT to_char(SUM(T.VALORLIQUIDO), ''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALORLIQUIDO '+
                           '            FROM TMOV T                                        '+
                           '            WHERE T.CODCOLIGADA = Y.CODCOLIGADA AND            '+
                           '            T.IDMOV IN (                                       '+
                           '                         SELECT X.IDMOVDESTINO                 '+
                           '                         FROM TMOVRELAC X                      '+
                           '                         WHERE Y.CODCOLIGADA = X.CODCOLORIGEM  '+
                           '                         AND Y.IDMOV = X.IDMOVORIGEM           '+
                           '                       ) AND T.CODCFO = Y.CODCFO               '+
                           '        ) VALORLIQUIDO, Y.CODCFO                               '+
                           ' FROM(                                                         '+
                           '                                                               '+
                           '   SELECT A.CODCOLIGADA, A.CODCFO, A.IDMOV                     '+
                           '   FROM TCITMORCAMENTO A                                       '+
                           '   WHERE A.CODCOLIGADA ='+ IntToStr(codEmpresa)                 +
                           '   AND A.CODCOTACAO ='+ QuotedStr(codCotacao)                   +
                           '   AND A.CFOVENCEDOR = 1                                       '+
                           ' ) Y                                                           ';
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
    begin
      sqlAux1.First;
      while not sqlAux1.Eof do
      begin
        CodCfo := sqlAux1.FieldByName('CODCFO').AsString;
//        Valor := FormatFloat('##,###,###0.00', sqlAux1.FieldByName('VALORLIQUIDO').AsFloat);
        Valor := sqlAux1.FieldByName('VALORLIQUIDO').AsString;

        i := 0;
        dmAprovacao.cdsFornecedores.First;
        while not dmAprovacao.cdsFornecedores.Eof do
        begin
          case i of
            0: alinhamento := 610;
            1: alinhamento := 813;
            2: alinhamento := 1016;
          end;

          if dmAprovacao.cdsFornecedoresCODCFO.AsString = CodCfo then
            Texto := Valor
          else
           Texto := '0,00';

          if dmAprovacao.cdsFornecedoresCODCFO.AsString = codcfoGanhador then
            cor := $00B3FFFF
          else
            cor := $00FCFCFC;


          ShapeCabecalho := TShape.Create(self);
          ShapeCabecalho := CriarShape(200, //width
                                  25, //height
                                  alinhamento, //left
                                  topo, //top
                                  clBlack, //penColor
                                  1, //tag
                                  psSolid, //penStyle
                                  bsSolid, //brushStyle
                                  cor); //brushColor

          LabelCabecalho := TLabel.Create(self);
          LabelCabecalho := CriarLabel(195, //widht
                                  25, //height
                                  alinhamento, //left
                                  topo + 5, //top
                                  Texto,
                                  taRightJustify);
          i := i + 1;
          dmAprovacao.cdsFornecedores.Next;
        end;
        sqlAux1.Next;
      end;
    end;
  end;



end;

procedure TfrmAprovacaoCotacao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmAprovacaoCotacao := nil;
  action := caFree;
end;

procedure TfrmAprovacaoCotacao.FormMouseWheelDown(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  with sbFluxo.VertScrollBar do
  begin
    if (Position <= (Range - Increment)) then
      Position := Position + Increment
    else
      Position := Range - Increment;
  end;
end;

procedure TfrmAprovacaoCotacao.FormMouseWheelUp(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  with sbFluxo.VertScrollBar do
  begin
    if (Position >= Increment) then
      Position := Position - Increment
    else
      Position := 0;
  end;
end;

procedure TfrmAprovacaoCotacao.FormShow(Sender: TObject);
begin
  self.Width := 1297;

  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT CODCFO '+
                           ' FROM TCITMORCAMENTO '+
                           ' WHERE CODCOLIGADA ='+ IntToStr(codEmpresa) +
                           ' AND CODCOTACAO = '+ QuotedStr(CodCotacao) +
                           ' AND CFOVENCEDOR = 1';
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
      codcfoGanhador := sqlAux1.FieldByName('CODCFO').AsString;
  end;

  Titulo;
  TituloFornecedor;
  cabecalhoItens;
  DadosFornecedor;
  dadosItem;
  TituloRodape;
  Observacoes;
end;

procedure TfrmAprovacaoCotacao.Observacoes;

  function retornaObs : String;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT OBSERVACAO '+
                             ' FROM TCCOTACAO    '+
                             ' WHERE CODCOLIGADA ='+ IntToStr(CodEmpresa) +
                             ' AND CODCOTACAO ='+ QuotedStr(CodCotacao);
      sqlAux1.Open;
      if not sqlAux1.IsEmpty then
        result := sqlAux1.FieldByName('OBSERVACAO').AsString;
    end;
  end;

var
  ShapeFornecedor : TShape;
  LabelFornecedor : TLabel;
  MemoObs : TMemo;
  i, topo: Integer;
  Texto : String;
begin
  ShapeFornecedor := TShape.Create(self);
  ShapeFornecedor := CriarShape(443, //width
                          193, //height
                          5, //left
                          alturaRodape, //top
                          clBlack, //penColor
                          1, //tag
                          psSolid, //penStyle
                          bsSolid, //brushStyle
                          $00B3FFFF); //brushColor

  MemoObs := TMemo.Create(self);
  MemoObs.Parent := sbFluxo;
  MemoObs.Left := 7;
  MemoObs.Width := 430;
  MemoObs.Height := 180;
  MemoObs.Top := alturaRodape + 5;
  MemoObs.Text := 'OBSERVAÇÕES: ' + retornaObs;
  MemoObs.ReadOnly := True;
  MemoObs.Color := $00B3FFFF;
  MemoObs.BorderStyle := bsNone;
  MemoObs.Font.Style := [fsBold];
  MemoOBS.TabStop := false;
end;

procedure TfrmAprovacaoCotacao.prazoEntrega(topo: integer);

  function RetornaPrazo(codcfo : String): String;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT A.DATAENTREGA                        '+
                             ' FROM TCITMORCAMENTO A                       '+
                             ' WHERE A.CODCOLIGADA ='+ IntToStr(codEmpresa) +
                             ' AND A.CODCOTACAO = '+ QuotedStr(codCotacao)  +
                             ' AND A.CODCFO ='+ QuotedStr(codcfo);
      sqlAux1.Open;
      if not sqlAux1.IsEmpty then
        result := sqlAux1.FieldByName('DATAENTREGA').AsString;
    end;
  end;

var
  ShapeCabecalho : TShape;
  LabelCabecalho : TLabel;
  i, alinhamento: Integer;
  Texto : String;
  cor : TColor;
begin
  with dmAprovacao do
  begin
    i := 0;
    cdsFornecedores.First;
    while not cdsFornecedores.Eof do
    begin
      case i of
        0: alinhamento := 610;
        1: alinhamento := 813;
        2: alinhamento := 1016;
      end;

      if cdsFornecedoresCODCFO.AsString = codcfoGanhador then
        cor := $00B3FFFF
      else
        cor := $00FCFCFC;

      ShapeCabecalho := TShape.Create(self);
      ShapeCabecalho := CriarShape(200, //width
                              25, //height
                              alinhamento, //left
                              topo, //top
                              clBlack, //penColor
                              1, //tag
                              psSolid, //penStyle
                              bsSolid, //brushStyle
                              cor); //brushColor

      LabelCabecalho := TLabel.Create(self);
      LabelCabecalho := CriarLabel(195, //widht
                              25, //height
                              alinhamento, //left
                              topo + 5, //top
                              RetornaPrazo(cdsFornecedoresCODCFO.AsString));

      i := i +1;
      cdsFornecedores.Next;
    end;
  end;
end;

function TfrmAprovacaoCotacao.RetornaValorForn(i, seq: integer): String;
var
  x : integer;
begin
  with dmAprovacao do
  begin
    cdsFornecedores.Close;
    sqlFornecedores.ParamByName('CODCOLIGADA').AsInteger := codEmpresa;
    sqlFornecedores.ParamByName('CODCOTACAO').AsString := codCotacao;
    cdsFornecedores.Open;
    if not cdsFornecedores.IsEmpty then
    begin
      cdsFornecedores.First;
      x := 5;
      while not cdsFornecedores.Eof do
      begin
        if x = i then
        begin
          cdsCotValores.Close;
          sqlCotValores.ParamByName('CODCOLIGADA').AsInteger := codEmpresa;
          sqlCotValores.ParamByName('CODCFO').AsString := cdsFornecedoresCODCFO.AsString;
          sqlCotValores.ParamByName('NSEQITMMOV').AsInteger := seq;
          sqlCotValores.ParamByName('CODCOTACAO').AsString := codCotacao;
          cdsCotValores.Open;
          if not cdsCotValores.IsEmpty then
            result := FormatFloat('##,###,###0.00', cdsCotValoresVALNEGOCIADO.AsFloat)
          else
            result := 'Não Cotado';
        end;

        x := x + 1;
        cdsFornecedores.Next;
      end;
    end;
  end;
end;

procedure TfrmAprovacaoCotacao.btSairClick(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmAprovacaoCotacao.cabecalhoItens;
var
  ShapeCabecalho : TShape;
  LabelCabecalho : TLabel;
  i, tamanho, alinhamento: Integer;
  Texto : String;
begin
  alinhamento := 5;

  for i := 0 to 7 do
  begin
    case i  of
      0: Texto := 'ITEM';
      1: Texto := 'CÓDIGO';
      2: Texto := 'QTDE';
      3: Texto := 'UND';
      4: Texto := 'DESCRIÇÃO';
      5: Texto := 'Pr.Unit.';
      6: Texto := 'Pr.Unit.';
      7: Texto := 'Pr.Unit.';
    end;

    case i  of
      0: tamanho := 40;  //item
      1: tamanho := 150; //codigo
      2: tamanho := 60;  //qtde
      3: tamanho := 40;  //und
      4: tamanho := 300; //descricao
      5: tamanho := 200; //pr unit ipi 1
      6: tamanho := 200; //pr unit ipi 2
      7: tamanho := 200; //pr unit ipi 3
    end;

    ShapeCabecalho := TShape.Create(self);
    ShapeCabecalho := CriarShape(tamanho, //width
                            25, //height
                            alinhamento, //left
                            115, //top
                            clBlack, //penColor
                            1, //tag
                            psSolid, //penStyle
                            bsSolid, //brushStyle
                            $00E3DDD2); //brushColor

    LabelCabecalho := TLabel.Create(self);
    LabelCabecalho := CriarLabel(tamanho, //widht
                            25, //height
                            alinhamento, //left
                            120, //top
                            Texto);

    alinhamento := alinhamento + tamanho + 3;
  end;


end;

end.
