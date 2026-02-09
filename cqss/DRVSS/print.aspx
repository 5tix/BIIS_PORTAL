<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="print.aspx.cs" Inherits="BIIS_PORTAL.cqss.DRVSS.print" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <script type="text/javascript" >

       
    </script>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <dx:ASPxCallback ClientInstanceName="cb_imageprint" ID="cb_imageprint" runat="server" OnCallback="cb_imageprint_Callback" >
                <ClientSideEvents BeginCallback="function (s, e) { window.print();}"  EndCallback="function (s, e) {  window.close();  }" />
            </dx:ASPxCallback>
            <dx:ASPxImage runat="server" ID="imageprint" Height="100%" Width="100%" ClientInstanceName="imageprint">
                <ClientSideEvents Init="function (s, e) { cb_imageprint.PerformCallback(); }" />
            </dx:ASPxImage>

        </div>
    </form>
</body>
</html>
