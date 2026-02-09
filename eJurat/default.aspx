<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="BIIS_PORTAL.eJurat._default" Async="true" %>

<%@ Register TagPrefix="pdfviewerTag" TagName="PdfViewer" Src="~/ASCX/PdfViewer.ascx" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>eJurat</title>
    <noscript>
        <meta http-equiv="Refresh" content="0;URL=/error/js.html" />
    </noscript>

    <link href="../assets/css/materialize.min.css" rel="stylesheet" />
    <link href="../assets/css/font-awesome.min.css" rel="stylesheet" />
    <link href="../assets/css/main.css" rel="stylesheet" />
    <script src="../assets/js/jquery-3.1.1.min.js"></script>
    <script src="../assets/js/materialize.min.js"></script>
    <link href="../annualreport/css/style.css" rel="stylesheet" />

    <style>
        .title1 {
            letter-spacing: 1px !important;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container1" style="margin: 0px 50px;">

            <div style="padding-top: 20px; margin-bottom: 0px;">
                <div class="row">
                    <label class="flow-text" style="float: left; color: #D0D0D0; margin-left: 20px; font-weight: bold;">eJurat |</label>
                    <dx:ASPxLabel ID="lbldjc_refno" ClientInstanceName="lbldjc_refno" runat="server" CssClass="head1" Style="padding-top: 5px;"></dx:ASPxLabel>
                    <dx:ASPxLabel ID="lblTranType" ClientInstanceName="lblTranType" runat="server" CssClass="sm12" Style="padding-top: 15px;"></dx:ASPxLabel>
                </div>
            </div>

            <div class="iprofile">
                <div class="row">
                    <div class="col s12 m12 l5 xl5">
                        <div class="card" style="padding: 20px;">
                            <div class="card-header">
                                <dx:ASPxLabel ID="lblFullName" ClientInstanceName="lblFullName" runat="server" CssClass="title1"></dx:ASPxLabel>
                            </div>
                            <div class="card-body1">
                                <table id="tb_icarddetails">
                                    <tr>
                                        <th>Passport :</th>
                                        <td>
                                            <dx:ASPxLabel ID="lblPassportNo" ClientInstanceName="lblPassportNo" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>DOB :</th>
                                        <td>
                                            <dx:ASPxLabel ID="lblDOB" ClientInstanceName="lblDOB" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>Citizenship :</th>
                                        <td>
                                            <dx:ASPxLabel ID="lblCitz" ClientInstanceName="lblCitz" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>Gender :</th>
                                        <td>
                                            <dx:ASPxLabel ID="lblGender" ClientInstanceName="lblGender" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>Civil Status :</th>
                                        <td>
                                            <dx:ASPxLabel ID="lblCivil" ClientInstanceName="lblCivil" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>Address :</th>
                                        <td>
                                            <dx:ASPxLabel ID="lblAddress" ClientInstanceName="lblAddress" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>Barangay :</th>
                                        <td>
                                            <dx:ASPxLabel ID="lblBrgy" ClientInstanceName="lblBrgy" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>City :</th>
                                        <td>
                                            <dx:ASPxLabel ID="lblCity" ClientInstanceName="lblCity" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>Province :</th>
                                        <td>
                                            <dx:ASPxLabel ID="lblProv" ClientInstanceName="lblProv" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>Region :</th>
                                        <td>
                                            <dx:ASPxLabel ID="lblRegion" ClientInstanceName="lblRegion" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>Postal :</th>
                                        <td>
                                            <dx:ASPxLabel ID="lblPostal" ClientInstanceName="lblPostal" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>Email Address :</th>
                                        <td>
                                            <dx:ASPxLabel ID="lblEmail" ClientInstanceName="lblEmail" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>Phone Number :</th>
                                        <td>
                                            <dx:ASPxLabel ID="lblPhone" ClientInstanceName="lblPhone" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div>
                    <div class="col s12 m12 l7 xl7">
                        <div class="card">

                            <div class="row">
                                <dx:ASPxCallbackPanel runat="server" ID="cbPdfViewer" ClientInstanceName="cbPdfViewer">
                                    <PanelCollection>
                                        <dx:PanelContent>

                                            <dx:ASPxPageControl ID="TabPages1" ClientInstanceName="TabPages1" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#EEEEEE" ActiveTabStyle-Border-BorderColor="#507DC1" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true">
                                                <TabPages>
                                                    <dx:TabPage Text="eJurat Certificate">
                                                        <ContentCollection>
                                                            <dx:ContentControl>
                                                                <div class="card-header">
                                                                    <%--<p class="title1">eJurat Certificate</p>--%>
                                                                    <dx:ASPxLabel ID="lblAdminName" ClientInstanceName="lblAdminName" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                    <dx:ASPxLabel ID="lblJuratCreated" ClientInstanceName="lblJuratCreated" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                </div>
                                                                <div class="row">
                                                                    <pdfviewerTag:PdfViewer ID="pdfViewer_eJuratCert" runat="server" />
                                                                </div>
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="ID Presented">
                                                        <ContentCollection>
                                                            <dx:ContentControl>
                                                                <div class="card-header">
                                                                    <%--<p class="title1">Identification Presented</p>--%>
                                                                    <dx:ASPxLabel ID="lblIDType" ClientInstanceName="lblIDType" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                    <dx:ASPxLabel ID="lblIDNumber" ClientInstanceName="lblIDNumber" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                </div>
                                                                <div class="row">
                                                                    <dx:ASPxPageControl ID="TabPages2" ClientInstanceName="TabPages2" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#EEEEEE" ActiveTabStyle-Border-BorderColor="#507DC1" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true">
                                                                        <TabPages>
                                                                            <dx:TabPage Text="Front">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>
                                                                                        <%--<pdfviewerTag:PdfViewer ID="pdfViewer_IDFront" runat="server" />--%>
                                                                                        <dx:ASPxBinaryImage runat="server" ID="img_IDFront" ClientInstanceName="img_IDFront"></dx:ASPxBinaryImage>
                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>
                                                                            <dx:TabPage Text="Back">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>
                                                                                        <%--<pdfviewerTag:PdfViewer ID="pdfViewer_IDBack" runat="server" />--%>
                                                                                        <dx:ASPxBinaryImage runat="server" ID="img_IDBack" ClientInstanceName="img_IDBack"></dx:ASPxBinaryImage>
                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>
                                                                        </TabPages>
                                                                    </dx:ASPxPageControl>
                                                                </div>
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                </TabPages>
                                            </dx:ASPxPageControl>




                                        </dx:PanelContent>
                                    </PanelCollection>
                                </dx:ASPxCallbackPanel>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </form>
</body>
</html>
