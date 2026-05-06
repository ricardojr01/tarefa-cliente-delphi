unit ufrmMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.ComCtrls,
  System.Threading, TarefaService, TarefaModel, System.Generics.Collections;

type
  TfrmMain = class(TForm)
    pnlTop: TPanel;
    pnlStats: TPanel;
    pnlTotal: TPanel;
    lblTotalTitle: TLabel;
    lblTotalValue: TLabel;
    pnlMedia: TPanel;
    lblMediaTitle: TLabel;
    lblMediaValue: TLabel;
    pnlConcluidas: TPanel;
    lblConcluidasTitle: TLabel;
    lblConcluidasValue: TLabel;
    pnlActions: TPanel;
    btnNova: TButton;
    btnEditar: TButton;
    btnExcluir: TButton;
    btnAtualizar: TButton;
    lvTarefas: TListView;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure btnNovaClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    procedure LoadEstatisticas;
    procedure LoadTarefas;
    procedure SetupListView;
    function GetStatusText(AStatus: Integer): string;
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

uses
  ufrmTarefaEdit;

{$R *.dfm}

{ TfrmMain }

procedure TfrmMain.FormCreate(Sender: TObject);
begin
  SetupListView;
  btnAtualizarClick(nil);
end;

procedure TfrmMain.FormDestroy(Sender: TObject);
begin
  // Nada a liberar
end;

procedure TfrmMain.SetupListView;
var
  Col: TListColumn;
begin
  lvTarefas.Columns.Clear;

  Col := lvTarefas.Columns.Add;
  Col.Caption := 'ID';
  Col.Width := 50;

  Col := lvTarefas.Columns.Add;
  Col.Caption := 'Título';
  Col.Width := 200;

  Col := lvTarefas.Columns.Add;
  Col.Caption := 'Status';
  Col.Width := 120;

  Col := lvTarefas.Columns.Add;
  Col.Caption := 'Prioridade';
  Col.Width := 80;

  Col := lvTarefas.Columns.Add;
  Col.Caption := 'Data Criação';
  Col.Width := 150;
end;

function TfrmMain.GetStatusText(AStatus: Integer): string;
begin
  case AStatus of
    0: Result := 'Pendente';
    1: Result := 'Concluída';
    2: Result := 'Cancelada';
    else Result := 'Desconhecido';
  end;
end;

procedure TfrmMain.LoadTarefas;
begin
  TTask.Run(
    procedure
    var
      LService: TTarefaService;
      LLista: TObjectList<TTarefa>;
    begin
      LService := TTarefaService.Create;
      try
        try
          LLista := LService.ListarTarefas;
          try
            TThread.Synchronize(nil,
              procedure
              var
                LTarefa: TTarefa;
                LItem: TListItem;
              begin
                lvTarefas.Items.BeginUpdate;
                try
                  lvTarefas.Items.Clear;
                  if Assigned(LLista) then
                  begin
                    for LTarefa in LLista do
                    begin
                      LItem := lvTarefas.Items.Add;
                      LItem.Caption := LTarefa.Id.ToString;
                      LItem.SubItems.Add(LTarefa.Titulo);
                      LItem.SubItems.Add(GetStatusText(LTarefa.Status));
                      LItem.SubItems.Add(LTarefa.Prioridade.ToString);
                      LItem.SubItems.Add(FormatDateTime('dd/mm/yyyy hh:nn:ss', LTarefa.DataCriacaoAsDateTime));
                    end;
                  end;
                finally
                  lvTarefas.Items.EndUpdate;
                end;
              end);
          finally
            LLista.Free;
          end;
        except
          on E: Exception do
          begin
            var LMsg := E.Message;
            TThread.Queue(nil,
              procedure
              begin
                ShowMessage('Erro ao carregar tarefas: ' + LMsg);
              end);
          end;
        end;
      finally
        LService.Free;
      end;
    end);
end;

procedure TfrmMain.LoadEstatisticas;
begin
  TTask.Run(
    procedure
    var
      LService: TTarefaService;
      LTotal: Integer;
      LMedia: Double;
      LConcluidas: Integer;
    begin
      LService := TTarefaService.Create;
      try
        try
          LTotal := LService.ObterTotalTarefas;
          LMedia := LService.ObterMediaPrioridade;
          LConcluidas := LService.ObterConcluidas7Dias;

          TThread.Queue(nil,
            procedure
            begin
              lblTotalValue.Caption := LTotal.ToString;
              lblMediaValue.Caption := FormatFloat('0.0', LMedia);
              lblConcluidasValue.Caption := LConcluidas.ToString;
            end);
        except
          // Ignorar erros silenciosos de stats ou tratar de forma não intrusiva
        end;
      finally
        LService.Free;
      end;
    end);
end;

procedure TfrmMain.btnAtualizarClick(Sender: TObject);
begin
  LoadTarefas;
  LoadEstatisticas;
end;

procedure TfrmMain.btnNovaClick(Sender: TObject);
var
  frm: TfrmTarefaEdit;
  LTarefa: TTarefa;
begin
  frm := TfrmTarefaEdit.Create(nil);
  try
    if frm.ShowModal = mrOk then
    begin
      LTarefa := TTarefa.Create;
      try
        LTarefa.Titulo := frm.edtTitulo.Text;
        LTarefa.Descricao := frm.memDescricao.Text;
        LTarefa.Prioridade := frm.cbPrioridade.ItemIndex + 1; // 1 to 5
        LTarefa.Status := 0; // Pendente

        var LService := TTarefaService.Create;
        try
          LService.AdicionarTarefa(LTarefa);
          btnAtualizarClick(nil);
        except
          on E: Exception do
            ShowMessage('Erro ao adicionar tarefa: ' + E.Message);
        end;
        LService.Free;
      finally
        LTarefa.Free;
      end;
    end;
  finally
    frm.Free;
  end;
end;

procedure TfrmMain.btnEditarClick(Sender: TObject);
var
  LId: Integer;
  LStatusStr: string;
  LStatus: Integer;
begin
  if not Assigned(lvTarefas.Selected) then
  begin
    ShowMessage('Selecione uma tarefa para mudar o status.');
    Exit;
  end;

  LId := StrToIntDef(lvTarefas.Selected.Caption, 0);
  if LId > 0 then
  begin
    LStatusStr := InputBox('Mudar Status', 'Informe o novo status:'#13#10'0 = Pendente'#13#10'1 = Concluída'#13#10'2 = Cancelada', '');
    LStatus := StrToIntDef(LStatusStr, -1);
    if LStatus in [0, 1, 2] then
    begin
      var LService := TTarefaService.Create;
      try
        LService.AtualizarStatus(LId, LStatus);
        btnAtualizarClick(nil);
      except
        on E: Exception do
          ShowMessage('Erro ao mudar status: ' + E.Message);
      end;
      LService.Free;
    end
    else if LStatusStr <> '' then
      ShowMessage('Status inválido.');
  end;
end;

procedure TfrmMain.btnExcluirClick(Sender: TObject);
var
  LId: Integer;
begin
  if not Assigned(lvTarefas.Selected) then
  begin
    ShowMessage('Selecione uma tarefa para excluir.');
    Exit;
  end;

  if MessageDlg('Deseja realmente excluir a tarefa selecionada?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    LId := StrToIntDef(lvTarefas.Selected.Caption, 0);
    if LId > 0 then
    begin
      var LService := TTarefaService.Create;
      try
        LService.ExcluirTarefa(LId);
        btnAtualizarClick(nil);
      except
        on E: Exception do
          ShowMessage('Erro ao excluir: ' + E.Message);
      end;
      LService.Free;
    end;
  end;
end;

end.
