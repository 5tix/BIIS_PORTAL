<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="BIIS_PORTAL.bi_ims.WebForm1" %>
<%@ Register TagPrefix="dx" Namespace="DevExpress.Web.ASPxPivotGrid" Assembly="DevExpress.Web.ASPxPivotGrid.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" DataSourceID="SqlDataSource1"
                     KeyFieldName="TRAVEL_ID" Width="100%">
        <Columns>
            <%-- <dx:GridViewDataColumn FieldName="ContactName" SortOrder="Ascending" /> --%>
            <%-- <dx:GridViewDataColumn FieldName="CompanyName" /> --%>
            <%-- <dx:GridViewDataColumn FieldName="City" /> --%>
            <%-- <dx:GridViewDataColumn FieldName="Region" /> --%>
            <%-- <dx:GridViewDataColumn FieldName="Country" /> --%>
        </Columns>
    </dx:ASPxGridView>
    <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:TEST_DB %>' ProviderName='<%$ ConnectionStrings:TEST_DB.ProviderName %>' SelectCommand="SELECT * FROM ETRAVEL_MSTR">
    </asp:SqlDataSource>
</asp:Content>
