<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="BIIS_PORTAL.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <div class="container">

        <h4>School</h4>

        <dx:ASPxGridView Width="100%" runat="server" ID="gridviewSchool" ClientInstanceName="gridviewSchool" AutoGenerateColumns="False" DataSourceID="SqlDataSourceSChool" KeyFieldName="ID">

              <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
            <Images>
                <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
            </Images>

            <SettingsLoadingPanel ImagePosition="Top" />

              <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
            <SettingsPager Position="Top" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>

            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                <SearchPanel CssClass="col l4 s12"></SearchPanel>
            </Styles>


            <Columns>
                <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" VisibleIndex="1"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="GOV_NO" VisibleIndex="2"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="AAFS_NO" VisibleIndex="3"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="SCHOOL_NAME" VisibleIndex="4"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="ACCREDITATION_DATE" VisibleIndex="5"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="REGION" VisibleIndex="6"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="PROVINCE" VisibleIndex="7"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="MUNICIPALITY" VisibleIndex="8"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="BARANGAY" VisibleIndex="9"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="ADDRESS_LINE" VisibleIndex="10"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="ZIP_CODE" VisibleIndex="11"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="SCHOOL_VALIDITY" VisibleIndex="12"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="13"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CQ_SEARCH" VisibleIndex="14"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CREATED_BY" VisibleIndex="15"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="CREATED_AT" VisibleIndex="16"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="UPDATED_BY" VisibleIndex="17"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="UPDATED_AT" VisibleIndex="18"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="DELETED_BY" VisibleIndex="19"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="DELETED_AT" VisibleIndex="20"></dx:GridViewDataDateColumn>
            </Columns>
        </dx:ASPxGridView>


        <h4>Courses</h4>

        <dx:ASPxGridView Width="100%" runat="server" ID="gridviewCourses" ClientInstanceName="gridviewCourses" AutoGenerateColumns="False" DataSourceID="SqlDataSourceCourse" KeyFieldName="ID">


            <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
            <Images>
                <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
            </Images>

            <SettingsLoadingPanel ImagePosition="Top" />

            <Columns>
                <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" VisibleIndex="0" ShowSelectCheckbox="true"></dx:GridViewCommandColumn>
                <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="SCHOOL_ID" VisibleIndex="1"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="COURSE_NAME" VisibleIndex="2"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="COURSE_DESCRIPTION" VisibleIndex="3"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="ACCREDITATION_TYPE" VisibleIndex="4"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="ACCREDITATION_VALIDITY" VisibleIndex="5"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="APP_TYPE" VisibleIndex="6"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CREATED_BY" VisibleIndex="7"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="CREATED_AT" VisibleIndex="8"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="UPDATED_BY" VisibleIndex="9"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="UPDATED_AT" VisibleIndex="10"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="DELETED_BY" VisibleIndex="11"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="DELETED_AT" VisibleIndex="12"></dx:GridViewDataDateColumn>
            </Columns>

            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
            <SettingsPager Position="Top" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>

            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                <SearchPanel CssClass="col l4 s12"></SearchPanel>
            </Styles>


        </dx:ASPxGridView>

        <br />
        <br />

        <dx:ASPxButton runat="server" Text="APPROVE" Width="100%" OnClick="Unnamed_Click"></dx:ASPxButton>

    </div>


    <asp:SqlDataSource ID="SqlDataSourceSChool" runat="server" ConnectionString='<%$ ConnectionStrings:STUD_TEST %>' ProviderName='<%$ ConnectionStrings:STUD_TEST.ProviderName %>' SelectCommand='SELECT * FROM "STUD_EFORMS_EXISTING_SCH_REG" WHERE REFERENCE_NO = :REFNO '>
        <SelectParameters>
            <asp:Parameter DefaultValue="BI23D1AA69024" Name="REFNO" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceCourse" runat="server" ConnectionString='<%$ ConnectionStrings:STUD_TEST %>' ProviderName='<%$ ConnectionStrings:STUD_TEST.ProviderName %>' SelectCommand='SELECT * FROM "STUD_EFORMS_EXIST_SCH_COURSES" WHERE SCHOOL_ID = :SCHID'>
          <SelectParameters>
            <asp:Parameter DefaultValue="E446B5CF9C824689A2662F81F4AC56B8" Name="SCHID" />
        </SelectParameters>
    </asp:SqlDataSource>

    


</asp:Content>
