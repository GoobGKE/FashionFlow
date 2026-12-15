program FashionFlow_p;

uses
  Vcl.Forms,
  frmLogin_u in 'frmLogin_u.pas' {frmLogin},
  frmDashboard_u in 'frmDashboard_u.pas' {frmDashboard},
  frmProducts_u in 'frmProducts_u.pas' {frmProducts},
  frmSuppliers_u in 'frmSuppliers_u.pas' {frmSuppliers},
  frmProduction_u in 'frmProduction_u.pas' {frmProduction},
  frmQualityControl_u in 'frmQualityControl_u.pas' {frmQualityControl},
  frmPricing_u in 'frmPricing_u.pas' {frmPricing},
  frmLogistics_u in 'frmLogistics_u.pas' {frmLogistics},
  frmReports_u in 'frmReports_u.pas' {frmReports},
  uGlobals_u in 'uGlobals_u.pas',
  frmRegister_u in 'frmRegister_u.pas' {frmRegister},
  clsBaseRecord_u in 'clsBaseRecord_u.pas',
  clsImportExportLog_u in 'clsImportExportLog_u.pas',
  clsQualityCheck_u in 'clsQualityCheck_u.pas',
  clsProductionOrder_u in 'clsProductionOrder_u.pas',
  clsSupplier_u in 'clsSupplier_u.pas',
  clsGarment_u in 'clsGarment_u.pas',
  dmFashionFlow_u in 'dmFashionFlow_u.pas' {dmFashionFlow: TDataModule},
  frmAdminVerify_u in 'frmAdminVerify_u.pas' {frmAdminVerify};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmFashionFlow, dmFashionFlow);
  Application.CreateForm(TfrmLogin, frmLogin);
  Application.Run;
end.
