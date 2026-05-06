unit ufrmTarefaEdit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TfrmTarefaEdit = class(TForm)
    lblTitulo: TLabel;
    edtTitulo: TEdit;
    lblDescricao: TLabel;
    memDescricao: TMemo;
    lblPrioridade: TLabel;
    cbPrioridade: TComboBox;
    btnSalvar: TButton;
    btnCancelar: TButton;
    procedure btnSalvarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTarefaEdit: TfrmTarefaEdit;

implementation

{$R *.dfm}

procedure TfrmTarefaEdit.btnSalvarClick(Sender: TObject);
begin
  if Trim(edtTitulo.Text) = '' then
  begin
    ShowMessage('O título é obrigatório.');
    edtTitulo.SetFocus;
    Exit;
  end;
  
  if cbPrioridade.ItemIndex = -1 then
  begin
    ShowMessage('Selecione uma prioridade.');
    cbPrioridade.SetFocus;
    Exit;
  end;

  ModalResult := mrOk;
end;

end.
