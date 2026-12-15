unit frmProducts_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, uGlobals_u, dmFashionFlow_u, clsGarment_u;

type
  TfrmProducts = class(TForm)
    pnlTopBar      : TPanel;
    lblFormTitle   : TLabel;
    btnBack        : TButton;
    pnlFilter      : TPanel;
    lblSearch      : TLabel;
    edtSearch      : TEdit;
    lblFilterCat   : TLabel;
    cmbCategory    : TComboBox;
    pnlButtonBar   : TPanel;
    btnAdd         : TButton;
    btnEdit        : TButton;
    btnRefresh     : TButton;
    btnDelete      : TButton;
    pnlMain        : TPanel;
    grdProducts    : TDBGrid;
    pnlInputArea   : TPanel;
    lblInputTitle  : TLabel;
    edtProductName : TEdit;
    cmbCatInput    : TComboBox;
    cmbSeasonInput : TComboBox;
    cmbCollInput   : TComboBox;
    cmbStatusInput : TComboBox;
    dtpDateAdded   : TDateTimePicker;
    memDescription : TMemo;
    btnSave        : TButton;
    btnCancelEdit  : TButton;
    sbrStatus      : TStatusBar;
    lblProdName: TLabel;
    lblProdCategory: TLabel;
    lblProdSeason: TLabel;
    lblProdCollection: TLabel;
    lblProdStatus: TLabel;
    lblProdDate: TLabel;
    lblProdDesc: TLabel;
    lblValidation: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAddClick(Sender: TObject);
    procedure btnEditClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnCancelEditClick(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
    procedure edtSearchChange(Sender: TObject);
    procedure cmbCategoryChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    bEditMode  : Boolean;
    iCurrentID : Integer;
    objGarment   : TGarment;
    procedure LoadCollectionDropDown;
    procedure RefreshGrid;
    procedure ShowInputPanel(bEdit: Boolean);
    procedure HideInputPanel;
    procedure ClearInputFields;
    function  ValidateInputs: Boolean;
    function  GetSelectedID: Integer;
    function  GetSelectedField(sFieldName: String): String;
    procedure ShowError(sMsg: String);
    procedure ClearError;
    procedure SetupGridColumns;
  public
    { Public declarations }
  end;

var
  frmProducts: TfrmProducts;

implementation

{$R *.dfm}

procedure TfrmProducts.btnAddClick(Sender: TObject);
begin
  ClearInputFields;
  ShowInputPanel(False);
end;

procedure TfrmProducts.btnBackClick(Sender: TObject);
begin
  self.Close
end;

procedure TfrmProducts.btnCancelEditClick(Sender: TObject);
begin
  HideInputPanel;
end;

procedure TfrmProducts.btnDeleteClick(Sender: TObject);
var
  iID       : Integer;
  sProdName : String;
begin
  iID := GetSelectedID;

  if iID = 0 then
    begin
      ShowMessage('Please select a product to delete.');
      Exit;
    end;

  sProdName := GetSelectedField('ProductName');

  if MessageDlg('Are you sure you want to delete:' + #13#10 +'"' + sProdName +
                '"?' + #13#10 + #13#10 +'This cannot be undone.', mtWarning,
                [mbYes, mbNo], 0) <> mrYes then
    Exit;

  try
    dmFashionFlow.ExecSQL('DELETE FROM tblProduct WHERE ProductID = ' + IntToStr(iID));

    WriteToLog('PRODUCT_DEL','ProductID=' + IntToStr(iID) +
                ' (' + sProdName + ') deleted by ' + GsActiveUser);

    RefreshGrid;
    SetupGridColumns;
    HideInputPanel;

  except
    on E: Exception do
      ShowMessage('Cannot delete this product.' + #13#10 +
        'It may be linked to pricing or production records.' + #13#10 + #13#10 +
        'Error: ' + E.Message);
  end;

end;

procedure TfrmProducts.btnEditClick(Sender: TObject);
var
  iIdx : Integer;
begin
  iCurrentID := GetSelectedID;

  if iCurrentID = 0 then
    begin
      ShowMessage('Please select a product to edit.');
      Exit;
    end;

  {Load all field values from the selected row into the input controls}
  edtProductName.Text := GetSelectedField('ProductName');
  memDescription.Text := GetSelectedField('Description');

  { Set combo boxes — find the matching item by text }
  iIdx := cmbCatInput.Items.IndexOf(GetSelectedField('Category'));
  if iIdx >= 0 then
    cmbCatInput.ItemIndex := iIdx
  else
    cmbCatInput.ItemIndex := 0;

  iIdx := cmbSeasonInput.Items.IndexOf(GetSelectedField('Season'));
  if iIdx >= 0 then
    cmbSeasonInput.ItemIndex := iIdx
  else
    cmbSeasonInput.ItemIndex := 0;

  iIdx := cmbStatusInput.Items.IndexOf(GetSelectedField('Status'));
  if iIdx >= 0 then
    cmbStatusInput.ItemIndex := iIdx
  else
    cmbStatusInput.ItemIndex := 0;

  { Collection name — match against the drop-down }
  iIdx := cmbCollInput.Items.IndexOf(GetSelectedField('CollectionName'));
  if iIdx >= 0 then
    cmbCollInput.ItemIndex := iIdx
  else
    cmbCollInput.ItemIndex := 0;

  {Date field}
  try
    dtpDateAdded.Date := dmFashionFlow.qryProducts.FieldByName('DateAdded').AsDateTime;
  except
    dtpDateAdded.Date := Now;
  end;

  ShowInputPanel(True);

end;

procedure TfrmProducts.btnRefreshClick(Sender: TObject);
begin
  RefreshGrid;
  SetupGridColumns
end;

procedure TfrmProducts.btnSaveClick(Sender: TObject);
var
  sSQL    : String;
  iCollID : Integer;
begin
  if NOT ValidateInputs then
    Exit;

  { Get the CollectionID that matches the selected collection name.
    If (None) selected, CollectionID 0}
  with dmFashionFlow do
    begin
      iCollID := 0;
      try

        if cmbCollInput.ItemIndex > 0 then
          begin
            OpenCollections;
            qryCollection.First;

            {Move to the selected index}
            qryCollection.MoveBy(cmbCollInput.ItemIndex - 1);
            iCollID := qryCollection.FieldByName('CollectionID').AsInteger;
          end;

      except
        iCollID := 0;
      end;

      {Create TGarment object for the product to hold data and generate log summary.}
      if Assigned(objGarment) then
        FreeAndNil(objGarment);

      objGarment := TGarment.Create(iCurrentID,Trim(edtProductName.Text),
                                  cmbCatInput.Text,cmbSeasonInput.Text);
      objGarment.Status := cmbStatusInput.Text;

      {SQL statement INSERT for new, UPDATE for existing}
      if bEditMode then
        sSQL :='UPDATE tblProduct SET ' +
          '  ProductName  = :pn,  ' +
          '  Category     = :cat, ' +
          '  Season       = :sea, ' +
          '  [Description]  = :desc,' +
          '  CollectionID = :cid, ' +
          '  [Status]       = :st,  ' +
          '  DateAdded    = :da   ' +
          'WHERE ProductID = :pid'
      else
        sSQL :='INSERT INTO tblProduct ' +
          '  (ProductName, Category, Season, Description, ' +
          '   CollectionID, Status, DateAdded) ' +
          'VALUES ' +
          '  (:pn, :cat, :sea, :desc, :cid, :st, :da)';

      try
        qryProducts.Close;
        qryProducts.SQL.Text := sSQL;

        with qryProducts.Parameters do
          begin
            ParamByName('pn').DataType := ftString;
            ParamByName('cat').DataType := ftString;
            ParamByName('sea').DataType := ftString;
            ParamByName('desc').DataType := ftString;
            ParamByName('cid').DataType := ftInteger;
            ParamByName('st').DataType := ftString;
            ParamByName('da').DataType := ftDateTime;

            ParamByName('pn').Value := Trim(edtProductName.Text);
            ParamByName('cat').Value := cmbCatInput.Items[cmbCatInput.ItemIndex];
            ParamByName('sea').Value := cmbSeasonInput.Items[cmbSeasonInput.ItemIndex];
            ParamByName('desc').Value := Trim(memDescription.Text);
            ParamByName('cid').Value := iCollID;
            ParamByName('st').Value := cmbStatusInput.Items[cmbStatusInput.ItemIndex];
            ParamByName('da').Value := dtpDateAdded.Date;

            {ProductID only for UPDATE}
            if bEditMode then
              ParamByName('pid').Value := iCurrentID;
          end;

        qryProducts.ExecSQL;

        {Write to the activity log}
        if bEditMode then
          WriteToLog('PRODUCT_EDIT',
            'ProductID=' + IntToStr(iCurrentID) +
            ' | Updated: ' + objGarment.GetSummary)
        else
          WriteToLog('PRODUCT_ADD','New product added: ' + objGarment.GetSummary);

        {Refresh the grid so the new/updated record appears}
        RefreshGrid;
        SetupGridColumns;

        {Close the input panel}
        HideInputPanel;

        ShowMessage('Product saved successfully.');

      except
        on E: Exception do
          ShowError('Save failed: ' + E.Message);
      end;
    end;

end;

procedure TfrmProducts.ClearError;
begin
  lblValidation.Caption    := '';
  lblValidation.Visible    := False;
end;

procedure TfrmProducts.ClearInputFields;
begin
  edtProductName.Text      := '';
  cmbCatInput.ItemIndex    := 0;
  cmbSeasonInput.ItemIndex := 0;
  cmbCollInput.ItemIndex   := 0;
  cmbStatusInput.ItemIndex := 0;
  dtpDateAdded.Date        := Now;
  memDescription.Clear;
  ClearError;
end;

procedure TfrmProducts.cmbCategoryChange(Sender: TObject);
begin
  RefreshGrid;
  SetupGridColumns;
end;

procedure TfrmProducts.edtSearchChange(Sender: TObject);
begin
  RefreshGrid;
  SetupGridColumns;
end;

procedure TfrmProducts.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  {Free the TGarment object if it was created}
  if Assigned(objGarment) then
    FreeAndNil(objGarment);

  {Close the products query so it does not hold a lock}
  with dmFashionFlow do
    begin
      if qryProducts.Active then
        qryProducts.Close;
    end;

  Action := caFree;
  frmProducts := nil;
end;

procedure TfrmProducts.FormCreate(Sender: TObject);
begin
  bEditMode  := False;
  iCurrentID := 0;
  objGarment   := nil;

  {grid updates automatically whenever qryProducts changes.}
  grdProducts.DataSource := dmFashionFlow.srcProducts;

  {Populate the cmbCollection in the input panel}
  LoadCollectionDropDown;

  {Load the initial grid data}
  RefreshGrid;
  SetupGridColumns;

  {Keep the input panel hidden until Add or Edit is clicked}
  HideInputPanel;

  sbrStatus.SimpleText := ' Ready  |  Logged in as: ' + GsActiveUser;
end;

procedure TfrmProducts.FormShow(Sender: TObject);
begin
  cmbCategory.Items.Add('(None)');
  cmbCategory.Items.Add('All Categories');
  cmbCategory.Items.Add('Garment');
  cmbCategory.Items.Add('Jewellery');
  cmbCategory.Items.Add('Accessory');
  cmbCategory.Items.Add('Wearable');

  cmbCatInput.Items.Add('(None)');
  cmbCatInput.Items.Add('Garment');
  cmbCatInput.Items.Add('Jewellery');
  cmbCatInput.Items.Add('Accessory');
  cmbCatInput.Items.Add('Wearable');

  cmbSeasonInput.Items.Add('(None)');
  cmbSeasonInput.Items.Add('Winter 2026');
  cmbSeasonInput.Items.Add('Summer 2026');
  cmbSeasonInput.Items.Add('Spring 2026');
  cmbSeasonInput.Items.Add('Autumn 2026');

  cmbStatusInput.Items.Add('(None)');
  cmbStatusInput.Items.Add('Active');
  cmbStatusInput.Items.Add('Prototype');
  cmbStatusInput.Items.Add('Discontinued');

  cmbCategory.ItemIndex := 0;
  cmbCatInput.ItemIndex := 0;
  cmbSeasonInput.ItemIndex := 0;
  cmbStatusInput.ItemIndex := 0;
  cmbCollInput.ItemIndex := 0;
end;

function TfrmProducts.GetSelectedField(sFieldName: String): String;
begin
  Result := '';
  with dmFashionFlow do
    begin
      if qryProducts.IsEmpty then Exit;
      try
        Result := qryProducts.FieldByName(sFieldName).AsString;
      except
        Result := '';
      end;
    end;
end;

function TfrmProducts.GetSelectedID: Integer;
begin
  Result := 0;

  with dmFashionFlow do
    begin
      if qryProducts.IsEmpty then Exit;
      try
        Result := qryProducts.FieldByName('ProductID').AsInteger;
      except
        Result := 0;
      end;
    end;
end;

procedure TfrmProducts.HideInputPanel;
begin
  pnlInputArea.Visible := False;
  ClearInputFields;
  iCurrentID := 0;

  if Assigned(objGarment) then
    FreeAndNil(objGarment);

end;

procedure TfrmProducts.LoadCollectionDropDown;
begin
  cmbCollInput.Items.Clear;
  cmbCollInput.Items.Add('(None)');

  with dmFashionFlow do
    begin
      try
        OpenCollections;
        qryCollection.First;
        while NOT qryCollection.EOF do
          begin
            cmbCollInput.Items.Add(
            qryCollection.FieldByName('CollectionName').AsString);
            qryCollection.Next;
          end;
      except
       {If collections fails load, drop-down shows (None)}
      end;
    end;

  cmbCollInput.ItemIndex := 0;
end;

procedure TfrmProducts.RefreshGrid;
var
  sSearch   : String;
  sCategory : String;
begin
  sSearch := Trim(edtSearch.Text);

  {If All Categories selected pass empty string, no filter applied}
  if cmbCategory.ItemIndex <= 0 then
    sCategory := ''
  else
    sCategory := cmbCategory.Text;

  with dmFashionFlow do
    begin
      try
        OpenProducts(sSearch, sCategory);

        sbrStatus.SimpleText :=
          ' ' + IntToStr(qryProducts.RecordCount) +
          ' product(s) found  |  Logged in as: ' + GsActiveUser;

        {Add the search term to the history array}
        if sSearch <> '' then
          AddToSearchHistory(sSearch);

      except
        on E: Exception do
          sbrStatus.SimpleText := ' Error loading products: ' + E.Message;
      end;
    end;

end;

procedure TfrmProducts.SetupGridColumns;
begin
  if grdProducts.Columns.Count < 9 then Exit;
  grdProducts.Columns[0].Visible := False;
  grdProducts.Columns[1].Width := 200;

  grdProducts.Columns[1].Title.Caption := 'Product Name';
  grdProducts.Columns[2].Width := 100;

  grdProducts.Columns[2].Title.Caption := 'Category';
  grdProducts.Columns[3].Visible := False;
  grdProducts.Columns[4].Width := 100;

  grdProducts.Columns[4].Title.Caption := 'Season';
  grdProducts.Columns[5].Visible := False;
  grdProducts.Columns[6].Width := 85;

  grdProducts.Columns[6].Title.Caption := 'Status';
  grdProducts.Columns[7].Width := 90;

  grdProducts.Columns[7].Title.Caption := 'Date Added';
  grdProducts.Columns[8].Width := 160;

  grdProducts.Columns[8].Title.Caption := 'Collection';
end;

procedure TfrmProducts.ShowError(sMsg: String);
begin
  lblValidation.Caption := sMsg;
  lblValidation.Visible := True;
end;

procedure TfrmProducts.ShowInputPanel(bEdit: Boolean);
begin
  bEditMode := bEdit;
  pnlInputArea.Visible := True;

  if bEdit then
    lblInputTitle.Caption := 'Edit Product'
  else
    lblInputTitle.Caption := 'Add New Product';

  ClearError;
  edtProductName.SetFocus;
end;

function TfrmProducts.ValidateInputs: Boolean;
begin
  Result := False;
  ClearError;

  {Product name is required}
  if Trim(edtProductName.Text) = '' then
    begin
      ShowError('Product name is required.');
      edtProductName.SetFocus;
      Exit;
    end;

  {Category must be selected }
  if cmbCatInput.ItemIndex < 0 then
    begin
      ShowError('Please select a category.');
      cmbCatInput.SetFocus;
      Exit;
    end;

  {Season must be selected }
  if cmbSeasonInput.ItemIndex < 0 then
    begin
      ShowError('Please select a season.');
      cmbSeasonInput.SetFocus;
      Exit;
    end;

  {Date cannot be in the future }
  if dtpDateAdded.Date > Now then
    begin
      ShowError('Date added cannot be in the future.');
      dtpDateAdded.SetFocus;
      Exit;
    end;

  Result := True;
end;

end.
