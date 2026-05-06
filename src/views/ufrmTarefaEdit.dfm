object frmTarefaEdit: TfrmTarefaEdit
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Nova Tarefa'
  ClientHeight = 250
  ClientWidth = 400
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 15
  object lblTitulo: TLabel
    Left = 16
    Top = 16
    Width = 33
    Height = 15
    Caption = 'T'#237'tulo'
  end
  object lblDescricao: TLabel
    Left = 16
    Top = 64
    Width = 51
    Height = 15
    Caption = 'Descri'#231#227'o'
  end
  object lblPrioridade: TLabel
    Left = 16
    Top = 160
    Width = 54
    Height = 15
    Caption = 'Prioridade'
  end
  object edtTitulo: TEdit
    Left = 16
    Top = 35
    Width = 360
    Height = 23
    TabOrder = 0
  end
  object memDescricao: TMemo
    Left = 16
    Top = 85
    Width = 360
    Height = 60
    TabOrder = 1
  end
  object cbPrioridade: TComboBox
    Left = 16
    Top = 181
    Width = 145
    Height = 23
    Style = csDropDownList
    TabOrder = 2
    Items.Strings = (
      '1 - Muito Baixa'
      '2 - Baixa'
      '3 - M'#233'dia'
      '4 - Alta'
      '5 - Muito Alta')
  end
  object btnSalvar: TButton
    Left = 220
    Top = 208
    Width = 75
    Height = 25
    Caption = 'Salvar'
    Default = True
    TabOrder = 3
    OnClick = btnSalvarClick
  end
  object btnCancelar: TButton
    Left = 301
    Top = 208
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 4
  end
end
