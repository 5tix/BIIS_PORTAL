<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="DAL_TestUse.aspx.cs" Inherits="BIIS_PORTAL.DAL_TestUse" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <script>

        function cboType_SelectedIndexChanged(s, e) {

            var val = s.GetValue();

            if (val == "DEPED") {
                alert(val);
            }
            else {
                alert(val);
            }

        }

    </script>


    <dx:ASPxGridView runat="server" ID="grid1" ClientInstanceName="grid1">
        <Columns>

        </Columns>
    </dx:ASPxGridView>

    <dx:ASPxComboBox runat="server" ClientInstanceName="cboType" >
        <Items>
            <dx:ListEditItem Text="DEPED" Value="DEPED" />
             <dx:ListEditItem Text="HINDI" Value="HINDI" />
        </Items>
        <ClientSideEvents SelectedIndexChanged="cboType_SelectedIndexChanged" />
    </dx:ASPxComboBox>

    <dx:ASPxDateEdit ID="ASPxDateEdit1" runat="server" EditFormat="Custom" PickerType="Months">
        
    </dx:ASPxDateEdit>

     <dx:ASPxDateEdit ID="ASPxDateEdit2" runat="server" EditFormat="Custom" PickerType="Months">
        
    </dx:ASPxDateEdit>


</asp:Content>
