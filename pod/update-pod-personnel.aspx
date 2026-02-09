<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="update-pod-personnel.aspx.cs" Inherits="BIIS_PORTAL.pod.update_pod_personnel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        #ctl00_navTop {
            display: none;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <br />
        <a href="#" onclick="window.close();" class="flow-text"><i class="fa fa-long-arrow-left"></i>&nbsp;Back</a>
        <div class="row">
            <div class="col s12">
                <br />
                <dx:ASPxRoundPanel runat="server" Width="100%" ShowCollapseButton="true" HeaderText="Employment Information" AllowCollapsingByHeaderClick="true">
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout ID="formlayoutEmpInfo" Width="100%" runat="server" DataSourceID="SqlDataSourceEmpInfo">
                                <SettingsItemCaptions Location="Top" />
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                <Items>
                                    <dx:LayoutGroup ShowCaption="False" GroupBoxDecoration="None">
                                        <Items>
                                            <dx:LayoutItem FieldName="FULLNAME" ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxLabel runat="server" ReadOnly="true" Width="100%" ID="formlayoutEmpInfo_E11" CssClass="flow-text"></dx:ASPxLabel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>

                                    <dx:LayoutGroup ColCount="3" Caption="Appointment" GroupBoxDecoration="HeadingLine">
                                        <Items>
                                            <%--<dx:LayoutItem FieldName="EMP_NO" Caption="Emp. No.">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxSpinEdit runat="server" ID="formlayoutEmpInfo_E2"></dx:ASPxSpinEdit>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>--%>
                                            
                                            <%--<dx:EmptyLayoutItem></dx:EmptyLayoutItem>--%>
                                            <dx:LayoutItem FieldName="EMP_ID_NO" Caption="ID No.">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutEmpInfo_E3"></dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem FieldName="NATURE_APPOINT" Caption="Nature of Appointment">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxComboBox runat="server" Width="100%" ID="formlayoutEmpInfo_E5" DataSourceID="SqlDataSourceNatureAppointment" ValueField="ID" TextField="NATURE_APPOINT">
                                                            <ClientSideEvents Init="function(s,e) { s.InsertItem(0, 'NONE', null); }" />
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem FieldName="EMPLOY_STATUS" Caption="Employment Status">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxComboBox runat="server" Width="100%" ID="formlayoutEmpInfo_E6" DataSourceID="SqlDataSourceEmploymentStatus" ValueField="ID" TextField="EMPLOY_STATUS">
                                                            <ClientSideEvents Init="function(s,e) { s.InsertItem(0, 'NONE', null); }" />
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <%--<dx:EmptyLayoutItem></dx:EmptyLayoutItem>--%>
                                            <dx:LayoutItem FieldName="PLANTILLA" Caption="Position">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxComboBox runat="server" Width="100%" ID="formlayoutEmpInfo_E8" DataSourceID="SqlDataSourcePlantilla" ValueField="ID" TextField="PLANTILLA" NullText="FOR PERMANENT" NullTextDisplayMode="UnfocusedAndFocused" AllowMouseWheel="false">
                                                            <ClientSideEvents Init="function(s,e) { s.InsertItem(0, 'NONE', null); }" />
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem FieldName="MOTHER_UNIT" Caption="Mother Unit">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxComboBox runat="server" Width="100%" ID="formlayoutEmpInfo_E7" DataSourceID="SqlDataSourceDivisionCluster" ValueField="ID" TextFormatString="{0} ({1})" NullText="FOR PERMANENT" NullTextDisplayMode="UnfocusedAndFocused" AllowMouseWheel="false">
                                                            <ClientSideEvents Init="function(s,e) { s.InsertItem(0, ['NONE', 'N/A'], null); }" />
                                                            <Columns>
                                                                <dx:ListBoxColumn FieldName="CLUSTER_NAME" Caption="Office" />
                                                                <dx:ListBoxColumn FieldName="CLUSTER_ABBR" Caption=" " />
                                                            </Columns>
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem FieldName="DATE_APPOINT" Caption="Appointment Date">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxDateEdit runat="server" ID="formlayoutEmpInfo_E10" NullText="MM/DD/YYYY" NullTextDisplayMode="UnfocusedAndFocused"></dx:ASPxDateEdit>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                    <dx:LayoutGroup ColCount="3" Caption="Present Assignment" GroupBoxDecoration="HeadingLine">
                                        <Items>
                                            <dx:LayoutItem FieldName="PRESENT_DIV_CLUSTER" Caption="Present Office">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxComboBox runat="server" Width="100%" ID="formlayoutEmpInfo_E4" DataSourceID="SqlDataSourceDivisionCluster" ValueField="ID" TextFormatString="{0} ({1})">
                                                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                            </ValidationSettings>
                                                            <Columns>
                                                                <dx:ListBoxColumn FieldName="CLUSTER_NAME" Caption="Office" />
                                                                <dx:ListBoxColumn FieldName="CLUSTER_ABBR" Caption=" " />
                                                            </Columns>
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem FieldName="DESIGNATION" Caption="Designation">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutEmpInfo_E9"></dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem FieldName="ADDITIONAL_DUTIES" Caption="Additional Duties" ColumnSpan="3">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutEmpInfo_E15"></dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>

                                    <dx:LayoutGroup ColCount="3" Caption="Previous Assignment" GroupBoxDecoration="HeadingLine">
                                        <Items>
                                            <dx:LayoutItem FieldName="PREV_DIV_CLUSTER" Caption="Previous Office">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxComboBox runat="server" Width="100%" ID="formlayoutEmpInfo_E16" DataSourceID="SqlDataSourceDivisionCluster" ValueField="ID" TextFormatString="{0} ({1})">
                                                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                            </ValidationSettings>
                                                            <Columns>
                                                                <dx:ListBoxColumn FieldName="CLUSTER_NAME" Caption="Office" />
                                                                <dx:ListBoxColumn FieldName="CLUSTER_ABBR" Caption=" " />
                                                            </Columns>
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem FieldName="PREV_DESIGNATION" Caption="Previous Designation">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutEmpInfo_E17"></dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>

                                    <dx:LayoutItem FieldName="UP_DATE" ClientVisible="false">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxDateEdit runat="server" ID="formlayoutEmpInfo_E14" Enabled="false" EditFormat="DateTime"></dx:ASPxDateEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>

                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxRoundPanel>
            </div>
            <div class="col s12">
                <br />
                <dx:ASPxRoundPanel runat="server" Width="100%" ShowCollapseButton="true" HeaderText="Personal Data Sheet" AllowCollapsingByHeaderClick="true">
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxPageControl runat="server" ClientInstanceName="pagecontrolPDS" Width="100%" TabPosition="Left">
                                <ClientSideEvents ActiveTabChanged="function(s,e){ SetBtnFocus(s,e); }" />
                                <TabPages>
                                    <dx:TabPage Text="&#xf007;" ToolTip="Personal">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ASPxFormLayout ID="formlayoutPersonal" ClientInstanceName="formlayoutPersonal" OnLayoutItemDataBinding="formlayoutPersonal_LayoutItemDataBinding" OnLayoutItemDataBound="formlayoutPersonal_LayoutItemDataBound" Width="100%" runat="server" DataSourceID="SqlDataSourcePDSPersonal">
                                                    <SettingsItemCaptions Location="Top" />
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />

                                                    <Items>
                                                        <dx:LayoutGroup ColCount="3" Caption="Personal" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem FieldName="LASTNAME" Caption="Last Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E3">
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="FIRSTNAME" Caption="First Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E4">
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="MIDDLENAME" Caption="Middle Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E5">
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="EXTNAME" Caption="Extension Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E6"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="BIRTHDATE" Caption="Date of Birth">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxDateEdit runat="server" ID="formlayoutPersonal_E7" NullText="MM/DD/YYYY" NullTextDisplayMode="UnfocusedAndFocused">
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </dx:ASPxDateEdit>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="BIRTHPLACE" Caption="Place of Birth">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E8"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="SEX" Caption="Sex">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="formlayoutPersonal_E99">
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                                <Items>
                                                                                    <dx:ListEditItem Value="MALE" Text="MALE" />
                                                                                    <dx:ListEditItem Value="FEMALE" Text="FEMALE" />
                                                                                </Items>
                                                                            </dx:ASPxComboBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="CIVIL_STATUS" Caption="Civil Status">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="formlayoutPersonal_E100">
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                                <Items>
                                                                                    <dx:ListEditItem Text="ANNULLED" Value="ANNULLED"></dx:ListEditItem>
                                                                                    <dx:ListEditItem Text="MARRIED" Value="MARRIED"></dx:ListEditItem>
                                                                                    <dx:ListEditItem Text="OTHERS" Value="OTHERS"></dx:ListEditItem>
                                                                                    <dx:ListEditItem Text="SEPARATED" Value="SEPARATED"></dx:ListEditItem>
                                                                                    <dx:ListEditItem Text="SINGLE" Value="SINGLE"></dx:ListEditItem>
                                                                                    <dx:ListEditItem Text="WIDOWED" Value="WIDOWED"></dx:ListEditItem>
                                                                                </Items>
                                                                            </dx:ASPxComboBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="WEIGHT" Caption="Weight (kg)">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxSpinEdit runat="server" Width="100%" MinValue="0" MaxValue="999" DecimalPlaces="2" Increment=".01" ID="formlayoutPersonal_E155"></dx:ASPxSpinEdit>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="HEIGHT" Caption="Height (m)">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxSpinEdit runat="server" Width="100%" MinValue="0" DecimalPlaces="2" Increment=".01" MaxValue="99" ID="formlayoutPersonal_E166"></dx:ASPxSpinEdit>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="BLOOD_TYPE" Caption="Blood Type">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="formlayoutPersonal_E177">
                                                                                <Items>
                                                                                    <dx:ListEditItem Text="A" Value="A" />
                                                                                    <dx:ListEditItem Text="AB" Value="AB" />
                                                                                    <dx:ListEditItem Text="B" Value="B" />
                                                                                    <dx:ListEditItem Text="O" Value="O" />
                                                                                </Items>
                                                                            </dx:ASPxComboBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="CITIZENSHIP" Caption="Citizenship">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="formlayoutPersonal_E111" ClientInstanceName="cboCitizenship">

                                                                                <ClientSideEvents SelectedIndexChanged="function(s,e) { citizenshipChanged(s, e, 'CITZ_DUAL_CTRY'); }" />
                                                                                <ClientSideEvents Init="function(s,e) { citizenshipChanged(s, e, 'CITZ_DUAL_CTRY'); } " />

                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                                <Items>
                                                                                    <dx:ListEditItem Value="FILIPINO" Text="FILIPINO" />
                                                                                    <dx:ListEditItem Value="DUAL CITIZENSHIP (BY BIRTH)" Text="DUAL CITIZENSHIP (BY BIRTH)" />
                                                                                    <dx:ListEditItem Value="DUAL CITIZENSHIP (BY NATURALIZATION)" Text="DUAL CITIZENSHIP (BY NATURALIZATION)" />
                                                                                </Items>
                                                                            </dx:ASPxComboBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="CITZ_DUAL_CTRY" Name="CITZ_DUAL_CTRY" Caption="Country (dual citizenship)">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="ASPxComboBox4" DataSourceID="SqlDataSourceCountries" ValueField="ALPHA_3_CODE" TextField="EN_SHORT_NAME">
                                                                                <ValidationSettings Display="Dynamic" EnableCustomValidation="true" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                                <ClientSideEvents Validation="function(s,e) { validationDependentValue(cboCitizenship, 'FILIPINO', s, e); }" />

                                                                            </dx:ASPxComboBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>

                                                        <dx:LayoutGroup ColCount="3" Caption="Contact" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem FieldName="EMAIL" Caption="E-mail Address">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E12">
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RegularExpression ErrorText="Invalid email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
                                                                                </ValidationSettings>
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="MOBILE_NO" Caption="Mobile No.">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E13"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="TEL_NO" Caption="Telephone No">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E14"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup ColCount="3" Caption="Residential Address" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem FieldName="RES_PROVINCE" Caption="Province">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cboResProvince" ClientInstanceName="cboResProvince" DataSourceID="SqlDataSourceProvince" ValueField="PROVCODE" TextField="PROVDESC">
                                                                                <ClientSideEvents SelectedIndexChanged="function(s,e) { cboResCityMun.PerformCallback(s.GetValue()); cboResBrgy.ClearItems(); }" />
                                                                            </dx:ASPxComboBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="RES_CITY_MUN" Caption="City/Municipality">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cboResCityMun" ClientInstanceName="cboResCityMun" DataSourceID="SqlDataSourceResCityMun" ValueField="CITYMUNCODE" TextField="CITYMUNDESC" OnCallback="cboCityMun_Callback">
                                                                                <ClientSideEvents SelectedIndexChanged="function(s,e) { cboResBrgy.PerformCallback(s.GetValue()); }" />
                                                                            </dx:ASPxComboBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="RES_BRGY" Caption="Barangay">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cboResBrgy" ClientInstanceName="cboResBrgy" DataSourceID="SqlDataSourceResBrgy" ValueField="BRGYCODE" TextField="BRGYDESC" OnCallback="cboBrgy_Callback">
                                                                            </dx:ASPxComboBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="RES_ADDRESS" Caption="Address">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E27" NullText="House/Block/Lot No. | Street | Subdivision/Village"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="RES_ZIPCODE" Caption="Zipcode">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E28"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup ColCount="3" Caption="Permanent Address" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem FieldName="PERMA_PROVINCE" Caption="Province">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cboPermaProvince" DataSourceID="SqlDataSourceProvince" ValueField="PROVCODE" TextField="PROVDESC">
                                                                                <ClientSideEvents SelectedIndexChanged="function(s,e) { cboPermaCityMun.PerformCallback(s.GetValue()); cboPermaBrgy.ClearItems(); }" />
                                                                            </dx:ASPxComboBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="PERMA_CITY_MUN" Caption="City/Municipality">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cboPermaCityMun" ClientInstanceName="cboPermaCityMun" DataSourceID="SqlDataSourcePermaCityMun" ValueField="CITYMUNCODE" TextField="CITYMUNDESC" OnCallback="cboCityMun_Callback">
                                                                                <ClientSideEvents SelectedIndexChanged="function(s,e) { cboPermaBrgy.PerformCallback(s.GetValue()); }" />
                                                                            </dx:ASPxComboBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="PERMA_BRGY" Caption="Barangay">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cboPermaBrgy" ClientInstanceName="cboPermaBrgy" DataSourceID="SqlDataSourcePermaBrgy" ValueField="BRGYCODE" TextField="BRGYDESC" OnCallback="cboBrgy_Callback"></dx:ASPxComboBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="PERMA_ADDRESS" Caption="Address">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E31" NullText="House/Block/Lot No. | Street | Subdivision/Village"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="PERMA_ZIPCODE" Caption="Zipcode">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E33"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup ColCount="3" Caption="Gov't Issuances" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem FieldName="GSIS_NO" Caption="GSIS">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E18"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="PAGIBIG_NO" Caption="Pag-IBIG No.">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E19"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="PHILHEALTH_NO" Caption="PhilHeatlh No.">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E20"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="SSS_NO" Caption="SSS No.">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E21"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="TIN" Caption="TIN">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E22"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="AGENCY_EMP_NO" Caption="Agency Employee No.">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E23"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup ColCount="3" Caption="Spouse" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem FieldName="SPO_LASTNAME" Caption="Last Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E34"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="SPO_FIRSTNAME" Caption="First Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E35"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="SPO_MIDDLENAME" Caption="Middle Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E36"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="SPO_EXTNAME" Caption="Extension Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E37"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="SPO_OCCUPATION" Caption="Occupation">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E38"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="SPO_COMP_NAME" Caption="Employer/Business Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E39"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="SPO_COMP_ADDRESS" Caption="Business Address">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E40"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="SPO_COMP_CONTACT_NO" Caption="Telephone No">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E41"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup ColCount="3" Caption="Father's Name" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem FieldName="FATHER_LASTNAME" Caption="Last Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E42"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="FATHER_FIRSTNAME" Caption="First Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E43"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="FATHER_MIDDLENAME" Caption="Middle Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E44"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="FATHER_NAME_EXT" Caption="Name Extension">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E45"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup ColCount="3" Caption="Mother's Maiden Name" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem FieldName="MOTHER_LASTNAME" Caption="Last Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E46"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="MOTHER_FIRSTNAME" Caption="First Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E47"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="MOTHER_MIDDLENAME" Caption="Middle Name">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPersonal_E48"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup ColCount="3" Caption="Government Issued ID" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem FieldName="GOVT_ID" Caption="ID">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="ASPxTextBox4" NullText="PASSPORT, DRIVER'S LICENSE, ETC." NullTextDisplayMode="UnfocusedAndFocused"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="GOVT_ID_NO" Caption="ID No.">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="ASPxTextBox5"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="GOVT_ID_ISSUE" Caption="Date & Place of Issuance">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" Width="100%" ID="ASPxTextBox6"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>

                                                        <dx:LayoutItem FieldName="UP_DATE" ClientVisible="false">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxDateEdit runat="server" ID="formlayoutPersonal_E51"></dx:ASPxDateEdit>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>

                                                    </Items>

                                                </dx:ASPxFormLayout>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="&#xf1ae;" ToolTip="Children">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <span>Children</span>
                                                <dx:ASPxGridView ID="gridviewChildren" ClientInstanceName="gridviewChildren" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="SqlDataSourceChildren" KeyFieldName="ID" OnRowDeleting="Gridview_RowDeleting" OnRowInserting="Gridview_RowInserting" OnRowUpdating="Gridview_RowUpdating">
                                                    <ClientSideEvents EndCallback="function(s,e) { btnAddChild.Focus(); }" />
                                                    <SettingsBehavior ConfirmDelete="true" AllowDragDrop="false" AllowSort="false" />
                                                    <SettingsCommandButton>
                                                        <CancelButton Text=" Cancel">
                                                            <Styles>
                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                            </Styles>
                                                        </CancelButton>
                                                        <DeleteButton Text="&#xf00d;">
                                                            <Styles>
                                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                                            </Styles>
                                                        </DeleteButton>
                                                        <EditButton Text="&#xf040;">
                                                            <Styles>
                                                                <Style Font-Size="Large"></Style>
                                                            </Styles>
                                                        </EditButton>
                                                        <NewButton Text=" ">
                                                            <Styles>
                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                            </Styles>
                                                        </NewButton>
                                                        <UpdateButton Text=" Save">
                                                            <Styles>
                                                                <Style CssClass="fa fa-save pull-right"></Style>
                                                            </Styles>
                                                        </UpdateButton>
                                                    </SettingsCommandButton>
                                                    <SettingsEditing UseFormLayout="true"></SettingsEditing>
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                    <Toolbars>
                                                        <dx:GridViewToolbar ItemAlign="Right">
                                                            <Items>
                                                                <dx:GridViewToolbarItem BeginGroup="true">
                                                                    <Template>
                                                                        <dx:ASPxButton ID="btnAddChild" ClientInstanceName="btnAddChild" runat="server" Text="&#xf067; Add" ToolTip="Add new record" UseSubmitBehavior="false" AutoPostBack="false" CausesValidation="false">
                                                                            <ClientSideEvents Click="function(s,e) { gridviewChildren.AddNewRow(); }" />
                                                                        </dx:ASPxButton>
                                                                    </Template>
                                                                </dx:GridViewToolbarItem>
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="CHILD_NAME" Caption="Name">
                                                            <EditFormSettings CaptionLocation="Top" />
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="CHILD_BIRTHDATE" Caption="Date of Birth" SortIndex="0" SortOrder="Descending">
                                                            <EditFormSettings CaptionLocation="Top" />
                                                            <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY" NullTextDisplayMode="UnfocusedAndFocused" UseMaskBehavior="true">
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesDateEdit>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewCommandColumn Caption=" " ShowEditButton="True" ShowDeleteButton="True" Width="3%"></dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <EditFormLayoutProperties ColCount="2">
                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:GridViewColumnLayoutItem ColumnName="CHILD_NAME"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="CHILD_BIRTHDATE"></dx:GridViewColumnLayoutItem>
                                                            <dx:EditModeCommandLayoutItem Width="100%"></dx:EditModeCommandLayoutItem>
                                                        </Items>
                                                    </EditFormLayoutProperties>
                                                </dx:ASPxGridView>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="&#xf19d;" ToolTip="Educational">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <span>Educational Background</span>
                                                <dx:ASPxGridView ID="gridviewEducational" ClientInstanceName="gridviewEducational" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="SqlDataSourceStudy" KeyFieldName="ID" OnRowDeleting="Gridview_RowDeleting" OnRowInserting="Gridview_RowInserting" OnRowUpdating="Gridview_RowUpdating">
                                                    <ClientSideEvents EndCallback="function(s,e) { btnAddEduc.Focus(); }" />
                                                    <SettingsBehavior ConfirmDelete="true" AllowDragDrop="false" AllowSort="false" />
                                                    <SettingsCommandButton>
                                                        <CancelButton Text=" Cancel">
                                                            <Styles>
                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                            </Styles>
                                                        </CancelButton>
                                                        <DeleteButton Text="&#xf00d;">
                                                            <Styles>
                                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                                            </Styles>
                                                        </DeleteButton>
                                                        <EditButton Text="&#xf040;">
                                                            <Styles>
                                                                <Style Font-Size="Large"></Style>
                                                            </Styles>
                                                        </EditButton>
                                                        <NewButton Text=" ">
                                                            <Styles>
                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                            </Styles>
                                                        </NewButton>
                                                        <UpdateButton Text=" Save">
                                                            <Styles>
                                                                <Style CssClass="fa fa-save pull-right"></Style>
                                                            </Styles>
                                                        </UpdateButton>
                                                    </SettingsCommandButton>
                                                    <SettingsEditing UseFormLayout="true"></SettingsEditing>
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                    <Toolbars>
                                                        <dx:GridViewToolbar ItemAlign="Right">
                                                            <Items>
                                                                <dx:GridViewToolbarItem BeginGroup="true">
                                                                    <Template>
                                                                        <dx:ASPxButton ID="btnAddEduc" ClientInstanceName="btnAddEduc" runat="server" Text="&#xf067; Add" ToolTip="Add new record" UseSubmitBehavior="false" AutoPostBack="false" CausesValidation="false">
                                                                            <ClientSideEvents Click="function(s,e) { gridviewEducational.AddNewRow(); }" />
                                                                        </dx:ASPxButton>
                                                                    </Template>
                                                                </dx:GridViewToolbarItem>
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataComboBoxColumn FieldName="SCH_LEVEL" Caption="Level">
                                                            <EditFormSettings CaptionLocation="Top" />
                                                            <PropertiesComboBox>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                                <Items>
                                                                    <dx:ListEditItem Value="ELEMENTARY" Text="ELEMENTARY" />
                                                                    <dx:ListEditItem Value="SECONDARY" Text="SECONDARY" />
                                                                    <dx:ListEditItem Value="VOCATIONAL/TRADE COURSE" Text="VOCATIONAL/TRADE COURSE" />
                                                                    <dx:ListEditItem Value="COLLEGE" Text="COLLEGE" />
                                                                    <dx:ListEditItem Value="GRADUATE STUDIES " Text="GRADUATE STUDIES " />
                                                                </Items>
                                                            </PropertiesComboBox>
                                                        </dx:GridViewDataComboBoxColumn>
                                                        <dx:GridViewDataTextColumn FieldName="SCH_NAME" Caption="School">
                                                            <EditFormSettings CaptionLocation="Top" />
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="COURSE" Caption="Course">
                                                            <EditFormSettings CaptionLocation="Top" />
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_START" Caption="From" SortIndex="0" SortOrder="Descending">
                                                            <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY" NullTextDisplayMode="UnfocusedAndFocused" UseMaskBehavior="true">
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesDateEdit>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_END" Caption="To">
                                                            <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY" NullTextDisplayMode="UnfocusedAndFocused" UseMaskBehavior="true"></PropertiesDateEdit>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataComboBoxColumn FieldName="HIGH_LEVEL" Caption="Highest Level">
                                                            <EditFormSettings CaptionLocation="Top" />
                                                            <PropertiesComboBox AllowMouseWheel="false">
                                                                <Items>
                                                                    <dx:ListEditItem Text="GRADUATE" Value="GRADUATE" />
                                                                    <dx:ListEditItem Text="UNDERGRADUATE" Value="UNDERGRADUATE" />
                                                                </Items>
                                                            </PropertiesComboBox>
                                                        </dx:GridViewDataComboBoxColumn>
                                                        <dx:GridViewDataSpinEditColumn FieldName="YEAR_GRAD" Caption="Year Graduated">
                                                            <EditFormSettings CaptionLocation="Top" />
                                                            <PropertiesSpinEdit MinValue="0" MaxValue="3000">
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesSpinEdit>
                                                        </dx:GridViewDataSpinEditColumn>
                                                        <dx:GridViewDataTextColumn FieldName="HONORS" Caption="Scholarship/Academic Rcvd">
                                                            <EditFormSettings CaptionLocation="Top" />
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewCommandColumn ShowEditButton="True" ShowDeleteButton="True" Caption=" "></dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <EditFormLayoutProperties ColCount="3">
                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:GridViewColumnLayoutItem ColumnName="SCH_LEVEL"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="SCH_NAME"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="COURSE"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="DATE_START"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="DATE_END"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="HIGH_LEVEL"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="YEAR_GRAD"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="HONORS"></dx:GridViewColumnLayoutItem>
                                                            <dx:EditModeCommandLayoutItem Width="100%"></dx:EditModeCommandLayoutItem>
                                                        </Items>
                                                    </EditFormLayoutProperties>
                                                </dx:ASPxGridView>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="&#xf19c;" ToolTip="Civil Service Eligibility">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <span>Civil Service Eligibility</span>
                                                <dx:ASPxGridView ID="gridviewEligibility" ClientInstanceName="gridviewEligibility" runat="server" Width="100%" AutoGenerateColumns="False" OnRowDeleting="Gridview_RowDeleting" OnRowInserting="Gridview_RowInserting" OnRowUpdating="Gridview_RowUpdating" DataSourceID="SqlDataSourceEligibility" KeyFieldName="ID">
                                                    <ClientSideEvents EndCallback="function(s,e) { btnAddElig.Focus(); }" />
                                                    <SettingsBehavior ConfirmDelete="true" AllowDragDrop="false" AllowSort="false" />
                                                    <SettingsCommandButton>
                                                        <CancelButton Text=" Cancel">
                                                            <Styles>
                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                            </Styles>
                                                        </CancelButton>
                                                        <DeleteButton Text="&#xf00d;">
                                                            <Styles>
                                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                                            </Styles>
                                                        </DeleteButton>
                                                        <EditButton Text="&#xf040;">
                                                            <Styles>
                                                                <Style Font-Size="Large"></Style>
                                                            </Styles>
                                                        </EditButton>
                                                        <NewButton Text=" ">
                                                            <Styles>
                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                            </Styles>
                                                        </NewButton>
                                                        <UpdateButton Text=" Save">
                                                            <Styles>
                                                                <Style CssClass="fa fa-save pull-right"></Style>
                                                            </Styles>
                                                        </UpdateButton>
                                                    </SettingsCommandButton>
                                                    <SettingsEditing UseFormLayout="true"></SettingsEditing>
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                    <Toolbars>
                                                        <dx:GridViewToolbar ItemAlign="Right">
                                                            <Items>
                                                                <dx:GridViewToolbarItem BeginGroup="true">
                                                                    <Template>
                                                                        <dx:ASPxButton ID="btnAddElig" ClientInstanceName="btnAddElig" runat="server" Text="&#xf067; Add" ToolTip="Add new record" UseSubmitBehavior="false" AutoPostBack="false" CausesValidation="false">
                                                                            <ClientSideEvents Click="function(s,e) { gridviewEligibility.AddNewRow(); }" />
                                                                        </dx:ASPxButton>
                                                                    </Template>
                                                                </dx:GridViewToolbarItem>
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="CS_NAME" Caption="Eligibility">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataSpinEditColumn FieldName="RATING" Caption="Rating">
                                                            <PropertiesSpinEdit MinValue="0" MaxValue="200" DecimalPlaces="2"></PropertiesSpinEdit>
                                                        </dx:GridViewDataSpinEditColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_EXAM" Caption="Exam Date" SortIndex="0" SortOrder="Descending">
                                                            <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY" NullTextDisplayMode="UnfocusedAndFocused" UseMaskBehavior="true">
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesDateEdit>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PLACE_EXAM" Caption="Exam Place">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="LICENSE_NO" Caption="License No"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_LICENSE" Caption="License Date">
                                                            <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY" NullTextDisplayMode="UnfocusedAndFocused" UseMaskBehavior="true"></PropertiesDateEdit>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewCommandColumn Caption=" " ShowEditButton="True" ShowDeleteButton="True"></dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <EditFormLayoutProperties ColCount="3">
                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:GridViewColumnLayoutItem ColumnName="CS_NAME"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="RATING"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="DATE_EXAM"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="PLACE_EXAM"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="LICENSE_NO"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="DATE_LICENSE"></dx:GridViewColumnLayoutItem>
                                                            <dx:EditModeCommandLayoutItem Width="100%"></dx:EditModeCommandLayoutItem>
                                                        </Items>
                                                    </EditFormLayoutProperties>
                                                </dx:ASPxGridView>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="&#xf0b1;" ToolTip="Work Experience">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <span>Work Experience</span>
                                                <dx:ASPxGridView ID="gridviewWorkExp" ClientInstanceName="gridviewWorkExp" runat="server" Width="100%" AutoGenerateColumns="False" OnRowDeleting="Gridview_RowDeleting" OnRowInserting="Gridview_RowInserting" OnRowUpdating="Gridview_RowUpdating" DataSourceID="SqlDataSourceWorkExp" KeyFieldName="ID">
                                                    <ClientSideEvents EndCallback="function(s,e) { btnAddWorkExp.Focus(); }" />
                                                    <SettingsBehavior ConfirmDelete="true" AllowDragDrop="false" AllowSort="false" />
                                                    <SettingsCommandButton>
                                                        <CancelButton Text=" Cancel">
                                                            <Styles>
                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                            </Styles>
                                                        </CancelButton>
                                                        <DeleteButton Text="&#xf00d;">
                                                            <Styles>
                                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                                            </Styles>
                                                        </DeleteButton>
                                                        <EditButton Text="&#xf040;">
                                                            <Styles>
                                                                <Style Font-Size="Large"></Style>
                                                            </Styles>
                                                        </EditButton>
                                                        <NewButton Text=" ">
                                                            <Styles>
                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                            </Styles>
                                                        </NewButton>
                                                        <UpdateButton Text=" Save">
                                                            <Styles>
                                                                <Style CssClass="fa fa-save pull-right"></Style>
                                                            </Styles>
                                                        </UpdateButton>
                                                    </SettingsCommandButton>
                                                    <SettingsEditing UseFormLayout="true"></SettingsEditing>
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                    <Toolbars>
                                                        <dx:GridViewToolbar ItemAlign="Right">
                                                            <Items>
                                                                <dx:GridViewToolbarItem BeginGroup="true">
                                                                    <Template>
                                                                        <dx:ASPxButton ID="btnAddWorkExp" ClientInstanceName="btnAddWorkExp" runat="server" Text="&#xf067; Add" ToolTip="Add new record" UseSubmitBehavior="false" AutoPostBack="false" CausesValidation="false">
                                                                            <ClientSideEvents Click="function(s,e) { gridviewWorkExp.AddNewRow(); }" />
                                                                        </dx:ASPxButton>
                                                                    </Template>
                                                                </dx:GridViewToolbarItem>
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_START" Caption="Date Start" SortIndex="0" SortOrder="Descending">
                                                            <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY" NullTextDisplayMode="UnfocusedAndFocused" UseMaskBehavior="true">
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesDateEdit>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_END" Caption="Date End">
                                                            <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY" NullTextDisplayMode="UnfocusedAndFocused" UseMaskBehavior="true">
                                                            </PropertiesDateEdit>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataTextColumn FieldName="POS_TITLE" Caption="Position">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="COMP_NAME" Caption="Company Name">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="MONTHLY_SALARY" Caption="M. Salary">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="SALARY_GRADE" Caption="S. Grade">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="STATUS_APPOINT" Caption="Status Appt.">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataComboBoxColumn FieldName="IS_GOVT" Caption="Gov't?">
                                                            <PropertiesComboBox>
                                                                <Items>
                                                                    <dx:ListEditItem Value="YES" Text="YES" />
                                                                    <dx:ListEditItem Value="NO" Text="NO" />
                                                                </Items>
                                                            </PropertiesComboBox>
                                                        </dx:GridViewDataComboBoxColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewCommandColumn Caption=" " ShowEditButton="True" ShowDeleteButton="True"></dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <EditFormLayoutProperties ColCount="3">
                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:GridViewColumnLayoutItem ColumnName="DATE_START"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="DATE_END"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="POS_TITLE"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="COMP_NAME"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="MONTHLY_SALARY"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="SALARY_GRADE"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="STATUS_APPOINT"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="IS_GOVT"></dx:GridViewColumnLayoutItem>
                                                            <dx:EditModeCommandLayoutItem Width="100%"></dx:EditModeCommandLayoutItem>
                                                        </Items>
                                                    </EditFormLayoutProperties>
                                                </dx:ASPxGridView>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="&#xf164;" ToolTip="Voluntary Work">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <span>Voluntary Work or Involvement in Civic/Non-government/People/Voluntary Organizations</span>
                                                <dx:ASPxGridView ID="gridviewVolWork" ClientInstanceName="gridviewVolWork" runat="server" Width="100%" AutoGenerateColumns="False" OnRowDeleting="Gridview_RowDeleting" OnRowInserting="Gridview_RowInserting" OnRowUpdating="Gridview_RowUpdating" DataSourceID="SqlDataSourceVoluntary" KeyFieldName="ID">
                                                    <ClientSideEvents EndCallback="function(s,e) { btnAddVolWork.Focus(); }" />
                                                    <SettingsBehavior ConfirmDelete="true" AllowDragDrop="false" AllowSort="false" />
                                                    <SettingsCommandButton>
                                                        <CancelButton Text=" Cancel">
                                                            <Styles>
                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                            </Styles>
                                                        </CancelButton>
                                                        <DeleteButton Text="&#xf00d;">
                                                            <Styles>
                                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                                            </Styles>
                                                        </DeleteButton>
                                                        <EditButton Text="&#xf040;">
                                                            <Styles>
                                                                <Style Font-Size="Large"></Style>
                                                            </Styles>
                                                        </EditButton>
                                                        <NewButton Text=" ">
                                                            <Styles>
                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                            </Styles>
                                                        </NewButton>
                                                        <UpdateButton Text=" Save">
                                                            <Styles>
                                                                <Style CssClass="fa fa-save pull-right"></Style>
                                                            </Styles>
                                                        </UpdateButton>
                                                    </SettingsCommandButton>
                                                    <SettingsEditing UseFormLayout="true"></SettingsEditing>
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                    <Toolbars>
                                                        <dx:GridViewToolbar ItemAlign="Right">
                                                            <Items>
                                                                <dx:GridViewToolbarItem BeginGroup="true">
                                                                    <Template>
                                                                        <dx:ASPxButton ID="btnAddVolWork" ClientInstanceName="btnAddVolWork" runat="server" Text="&#xf067; Add" ToolTip="Add new record" UseSubmitBehavior="false" AutoPostBack="false" CausesValidation="false">
                                                                            <ClientSideEvents Click="function(s,e) { gridviewVolWork.AddNewRow(); }" />
                                                                        </dx:ASPxButton>
                                                                    </Template>
                                                                </dx:GridViewToolbarItem>
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="ORG_NAME" Caption="Organization">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_START" Caption="Date Start" SortIndex="0" SortOrder="Descending">
                                                            <PropertiesDateEdit UseMaskBehavior="true">
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesDateEdit>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_END" Caption="Date End">
                                                            <PropertiesDateEdit UseMaskBehavior="true"></PropertiesDateEdit>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataTextColumn FieldName="NO_OF_HOUR" Caption="No of Hour">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="POS_TITLE" Caption="Position">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewCommandColumn Caption=" " ShowEditButton="True" ShowDeleteButton="True"></dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <EditFormLayoutProperties ColCount="3">
                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:GridViewColumnLayoutItem ColumnName="ORG_NAME"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="DATE_START"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="DATE_END"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="NO_OF_HOUR"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="POS_TITLE"></dx:GridViewColumnLayoutItem>
                                                            <dx:EditModeCommandLayoutItem Width="100%"></dx:EditModeCommandLayoutItem>
                                                        </Items>
                                                    </EditFormLayoutProperties>
                                                </dx:ASPxGridView>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="&#xf140;" ToolTip="Learning & Development">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <span>Learning and Development Interventions/Training Programs Attended</span>
                                                <dx:ASPxGridView ID="gridviewTraining" ClientInstanceName="gridviewTraining" runat="server" Width="100%" AutoGenerateColumns="False" OnRowDeleting="Gridview_RowDeleting" OnRowInserting="Gridview_RowInserting" OnRowUpdating="Gridview_RowUpdating" DataSourceID="SqlDataSourceTraining" KeyFieldName="ID">
                                                    <ClientSideEvents EndCallback="function(s,e) { btnAddTraining.Focus(); }" />
                                                    <SettingsBehavior ConfirmDelete="true" AllowDragDrop="false" AllowSort="false" />
                                                    <SettingsCommandButton>
                                                        <CancelButton Text=" Cancel">
                                                            <Styles>
                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                            </Styles>
                                                        </CancelButton>
                                                        <DeleteButton Text="&#xf00d;">
                                                            <Styles>
                                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                                            </Styles>
                                                        </DeleteButton>
                                                        <EditButton Text="&#xf040;">
                                                            <Styles>
                                                                <Style Font-Size="Large"></Style>
                                                            </Styles>
                                                        </EditButton>
                                                        <NewButton Text=" ">
                                                            <Styles>
                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                            </Styles>
                                                        </NewButton>
                                                        <UpdateButton Text=" Save">
                                                            <Styles>
                                                                <Style CssClass="fa fa-save pull-right"></Style>
                                                            </Styles>
                                                        </UpdateButton>
                                                    </SettingsCommandButton>
                                                    <SettingsEditing UseFormLayout="true"></SettingsEditing>
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                    <Toolbars>
                                                        <dx:GridViewToolbar ItemAlign="Right">
                                                            <Items>
                                                                <dx:GridViewToolbarItem BeginGroup="true">
                                                                    <Template>
                                                                        <dx:ASPxButton ID="btnAddTraining" ClientInstanceName="btnAddTraining" runat="server" Text="&#xf067; Add" ToolTip="Add new record" UseSubmitBehavior="false" AutoPostBack="false" CausesValidation="false">
                                                                            <ClientSideEvents Click="function(s,e) { gridviewTraining.AddNewRow(); }" />
                                                                        </dx:ASPxButton>
                                                                    </Template>
                                                                </dx:GridViewToolbarItem>
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="TITLE" Caption="Learning & Development">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_START" Caption="Date Start" SortIndex="0" SortOrder="Descending">
                                                            <PropertiesDateEdit UseMaskBehavior="true">
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesDateEdit>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_END" Caption="Date End">
                                                            <PropertiesDateEdit UseMaskBehavior="true"></PropertiesDateEdit>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataTextColumn FieldName="NO_OF_HOUR" Caption="No of hour">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="LD_TYPE" Caption="LD Type">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="CONDUCTED_BY" Caption="Conducted By">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewCommandColumn Caption=" " ShowEditButton="True" ShowDeleteButton="True"></dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <EditFormLayoutProperties ColCount="3">
                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:GridViewColumnLayoutItem ColumnName="TITLE"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="DATE_START"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="DATE_END"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="NO_OF_HOUR"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="LD_TYPE"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="CONDUCTED_BY"></dx:GridViewColumnLayoutItem>
                                                            <dx:EditModeCommandLayoutItem Width="100%"></dx:EditModeCommandLayoutItem>
                                                        </Items>
                                                    </EditFormLayoutProperties>
                                                </dx:ASPxGridView>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="&#xf0c0;" ToolTip="Character Reference">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <span>References</span>
                                                <dx:ASPxGridView ID="gridviewCharRef" ClientInstanceName="gridviewCharRef" runat="server" Width="100%" AutoGenerateColumns="False" OnRowDeleting="Gridview_RowDeleting" OnRowInserting="Gridview_RowInserting" OnRowUpdating="Gridview_RowUpdating" DataSourceID="SqlDataSourceCharRef" KeyFieldName="ID">
                                                    <ClientSideEvents EndCallback="function(s,e) { btnAddRef.Focus(); }" />
                                                    <SettingsBehavior ConfirmDelete="true" AllowDragDrop="false" AllowSort="false" />
                                                    <SettingsCommandButton>
                                                        <CancelButton Text=" Cancel">
                                                            <Styles>
                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                            </Styles>
                                                        </CancelButton>
                                                        <DeleteButton Text="&#xf00d;">
                                                            <Styles>
                                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                                            </Styles>
                                                        </DeleteButton>
                                                        <EditButton Text="&#xf040;">
                                                            <Styles>
                                                                <Style Font-Size="Large"></Style>
                                                            </Styles>
                                                        </EditButton>
                                                        <NewButton Text=" ">
                                                            <Styles>
                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                            </Styles>
                                                        </NewButton>
                                                        <UpdateButton Text=" Save">
                                                            <Styles>
                                                                <Style CssClass="fa fa-save pull-right"></Style>
                                                            </Styles>
                                                        </UpdateButton>
                                                    </SettingsCommandButton>
                                                    <SettingsEditing UseFormLayout="true"></SettingsEditing>
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                    <Toolbars>
                                                        <dx:GridViewToolbar ItemAlign="Right">
                                                            <Items>
                                                                <dx:GridViewToolbarItem BeginGroup="true">
                                                                    <Template>
                                                                        <dx:ASPxButton ID="btnAddRef" ClientInstanceName="btnAddRef" runat="server" Text="&#xf067; Add" ToolTip="Add new record" UseSubmitBehavior="false" AutoPostBack="false" CausesValidation="false">
                                                                            <ClientSideEvents Click="function(s,e) { gridviewCharRef.AddNewRow(); }" />
                                                                        </dx:ASPxButton>
                                                                    </Template>
                                                                </dx:GridViewToolbarItem>
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Name">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="ADDRESS" Caption="Address">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="CONTACT_NO" Caption="Contact No">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewCommandColumn Caption=" " ShowEditButton="True" ShowDeleteButton="True" Width="3%"></dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <EditFormLayoutProperties ColCount="3">
                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:GridViewColumnLayoutItem ColumnName="FULLNAME"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="ADDRESS"></dx:GridViewColumnLayoutItem>
                                                            <dx:GridViewColumnLayoutItem ColumnName="CONTACT_NO"></dx:GridViewColumnLayoutItem>
                                                            <dx:EditModeCommandLayoutItem Width="100%"></dx:EditModeCommandLayoutItem>
                                                        </Items>
                                                    </EditFormLayoutProperties>
                                                </dx:ASPxGridView>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="&#xf005;" ToolTip="Others">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <span>Other Information</span>
                                                <dx:ASPxGridView ID="gridviewSkills" runat="server" Width="100%" AutoGenerateColumns="False" OnRowDeleting="Gridview_RowDeleting" OnRowInserting="Gridview_RowInserting" OnRowUpdating="Gridview_RowUpdating" DataSourceID="SqlDataSourceSkills" KeyFieldName="ID">
                                                    <SettingsBehavior ConfirmDelete="true" AllowDragDrop="false" AllowSort="false" />
                                                    <SettingsCommandButton>
                                                        <CancelButton Text=" Cancel">
                                                            <Styles>
                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                            </Styles>
                                                        </CancelButton>
                                                        <DeleteButton Text="&#xf00d;">
                                                            <Styles>
                                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                                            </Styles>
                                                        </DeleteButton>
                                                        <EditButton Text="&#xf040;">
                                                            <Styles>
                                                                <Style Font-Size="Large"></Style>
                                                            </Styles>
                                                        </EditButton>
                                                        <NewButton Text=" ">
                                                            <Styles>
                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                            </Styles>
                                                        </NewButton>
                                                        <UpdateButton Text=" Save">
                                                            <Styles>
                                                                <Style CssClass="fa fa-save pull-right"></Style>
                                                            </Styles>
                                                        </UpdateButton>
                                                    </SettingsCommandButton>
                                                    <SettingsEditing UseFormLayout="true"></SettingsEditing>
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="SPECIAL_SKILL" Caption="Skills/Hobbies">
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" ShowDeleteButton="True"></dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <EditFormLayoutProperties ColCount="1">
                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:GridViewColumnLayoutItem ColumnName="SPECIAL_SKILL"></dx:GridViewColumnLayoutItem>
                                                            <dx:EditModeCommandLayoutItem Width="100%"></dx:EditModeCommandLayoutItem>
                                                        </Items>
                                                    </EditFormLayoutProperties>
                                                </dx:ASPxGridView>
                                                <br />
                                                <dx:ASPxGridView ID="gridviewNonAcademic" runat="server" Width="100%" AutoGenerateColumns="False" OnRowDeleting="Gridview_RowDeleting" OnRowInserting="Gridview_RowInserting" OnRowUpdating="Gridview_RowUpdating" DataSourceID="SqlDataSourceNonAcademic" KeyFieldName="ID">
                                                    <SettingsBehavior ConfirmDelete="true" AllowDragDrop="false" AllowSort="false" />
                                                    <SettingsCommandButton>
                                                        <CancelButton Text=" Cancel">
                                                            <Styles>
                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                            </Styles>
                                                        </CancelButton>
                                                        <DeleteButton Text="&#xf00d;">
                                                            <Styles>
                                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                                            </Styles>
                                                        </DeleteButton>
                                                        <EditButton Text="&#xf040;">
                                                            <Styles>
                                                                <Style Font-Size="Large"></Style>
                                                            </Styles>
                                                        </EditButton>
                                                        <NewButton Text=" ">
                                                            <Styles>
                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                            </Styles>
                                                        </NewButton>
                                                        <UpdateButton Text=" Save">
                                                            <Styles>
                                                                <Style CssClass="fa fa-save pull-right"></Style>
                                                            </Styles>
                                                        </UpdateButton>
                                                    </SettingsCommandButton>
                                                    <SettingsBehavior ConfirmDelete="true" />
                                                    <SettingsEditing UseFormLayout="true"></SettingsEditing>
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="NON_ACADEMIC" Caption="Non-Academic Distinction/Recognition"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" ShowDeleteButton="True"></dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <EditFormLayoutProperties ColCount="1">
                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:GridViewColumnLayoutItem ColumnName="NON_ACADEMIC"></dx:GridViewColumnLayoutItem>
                                                            <dx:EditModeCommandLayoutItem Width="100%"></dx:EditModeCommandLayoutItem>
                                                        </Items>
                                                    </EditFormLayoutProperties>
                                                </dx:ASPxGridView>
                                                <br />
                                                <dx:ASPxGridView ID="gridviewMembership" runat="server" Width="100%" AutoGenerateColumns="False" OnRowDeleting="Gridview_RowDeleting" OnRowInserting="Gridview_RowInserting" OnRowUpdating="Gridview_RowUpdating" DataSourceID="SqlDataSourceMembership" KeyFieldName="ID">
                                                    <SettingsBehavior ConfirmDelete="true" AllowDragDrop="false" AllowSort="false" />
                                                    <SettingsCommandButton>
                                                        <CancelButton Text=" Cancel">
                                                            <Styles>
                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                            </Styles>
                                                        </CancelButton>
                                                        <DeleteButton Text="&#xf00d;">
                                                            <Styles>
                                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                                            </Styles>
                                                        </DeleteButton>
                                                        <EditButton Text="&#xf040;">
                                                            <Styles>
                                                                <Style Font-Size="Large"></Style>
                                                            </Styles>
                                                        </EditButton>
                                                        <NewButton Text=" ">
                                                            <Styles>
                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                            </Styles>
                                                        </NewButton>
                                                        <UpdateButton Text=" Save">
                                                            <Styles>
                                                                <Style CssClass="fa fa-save pull-right"></Style>
                                                            </Styles>
                                                        </UpdateButton>
                                                    </SettingsCommandButton>
                                                    <SettingsBehavior ConfirmDelete="true" />
                                                    <SettingsEditing UseFormLayout="true"></SettingsEditing>
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="MEMBERSHIP" Caption="Membership in Association/Organization"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" ShowDeleteButton="True"></dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <EditFormLayoutProperties ColCount="1">
                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:GridViewColumnLayoutItem ColumnName="MEMBERSHIP"></dx:GridViewColumnLayoutItem>
                                                            <dx:EditModeCommandLayoutItem Width="100%"></dx:EditModeCommandLayoutItem>
                                                        </Items>
                                                    </EditFormLayoutProperties>
                                                </dx:ASPxGridView>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="&#xf059;" ToolTip="PDS Question">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ASPxFormLayout runat="server" RequiredMarkDisplayMode="None" ID="formlayoutPDSQuestion" ClientInstanceName="formlayoutPDSQuestion" Width="100%" ShowItemCaptionColon="false" ColCount="1" DataSourceID="SqlDataSourcePDSQuestion">
                                                    <SettingsItemCaptions Location="Top" />
                                                    <SettingsItems Width="100%" />
                                                    <Styles>
                                                        <LayoutItem>
                                                            <Caption Font-Size="Medium"></Caption>
                                                        </LayoutItem>
                                                    </Styles>
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                    <Items>
                                                        <dx:LayoutGroup ShowCaption="False">
                                                            <Items>
                                                                <dx:LayoutItem ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel runat="server" ForeColor="#8E8E8E" Font-Size="Medium" Wrap="True" Text="Are you related by consanguinity or affinity to the appointing or recommending authority, or to the chief of bureau or office or to the person who has immediate supervision over you in the Office, Bureau or Department where you will be apppointed,"></dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="AFFINITY_3RD" Caption="within the third degree?">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col l3 m4 s12">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="formlayoutPDSQuestion_E3" ClientInstanceName="cboAffinity3rd">
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e) { UpdateItemsVisibility(s,e, 'AFFINITY_3RD_YES'); }" />
                                                                                    <ClientSideEvents Init="function(s,e) { UpdateItemsVisibility(s,e, 'AFFINITY_3RD_YES'); }" />
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <Items>
                                                                                        <dx:ListEditItem Value="YES" Text="YES" />
                                                                                        <dx:ListEditItem Value="NO" Text="NO" />
                                                                                    </Items>
                                                                                </dx:ASPxComboBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="AFFINITY_3RD_YES" Name="AFFINITY_3RD_YES" Caption="If YES, give details:">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col s12">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPDSQuestion_E4" MaxLength="499">
                                                                                    <ValidationSettings Display="Dynamic" EnableCustomValidation="true" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents Validation="function(s,e) { validationDependentValue(cboAffinity3rd, 'NO', s, e); }" />
                                                                                </dx:ASPxTextBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel runat="server" ForeColor="#8E8E8E" Wrap="True" Font-Size="Medium" Text="within the fourth degree (for Local Government Unit - Career Employees)?"></dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="AFFINITY_4TH" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col l3 m4 s12">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="ASPxComboBox1" ClientInstanceName="cboAffinity4th">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e) { UpdateItemsVisibility(s,e, 'AFFINITY_4TH_YES'); }" />
                                                                                    <ClientSideEvents Init="function(s,e) { UpdateItemsVisibility(s,e, 'AFFINITY_4TH_YES'); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Value="YES" Text="YES" />
                                                                                        <dx:ListEditItem Value="NO" Text="NO" />
                                                                                    </Items>
                                                                                </dx:ASPxComboBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="AFFINITY_4TH_YES" Name="AFFINITY_4TH_YES" Caption="If YES, give details:">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col s12">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPDSQuestion_E6" MaxLength="499">
                                                                                    <ValidationSettings Display="Dynamic" EnableCustomValidation="true" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents Validation="function(s,e) { validationDependentValue(cboAffinity4th, 'NO', s, e); }" />
                                                                                </dx:ASPxTextBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup ShowCaption="False">
                                                            <Items>
                                                                <dx:LayoutItem ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel runat="server" ForeColor="#8E8E8E" Wrap="True" Font-Size="Medium" Text="Have you ever been found guilty of any administrative offense?"></dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="ADMINISTRATIVE_OFFENSE" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col l3 m4 s12">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="ASPxComboBox2" ClientInstanceName="cboadminoffense">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e) { UpdateItemsVisibility(s,e, 'ADMINISTRATIVE_OFFENSE_YES'); }" />
                                                                                    <ClientSideEvents Init="function(s,e) { UpdateItemsVisibility(s,e, 'ADMINISTRATIVE_OFFENSE_YES'); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Value="YES" Text="YES" />
                                                                                        <dx:ListEditItem Value="NO" Text="NO" />
                                                                                    </Items>
                                                                                </dx:ASPxComboBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="ADMINISTRATIVE_OFFENSE_YES" Name="ADMINISTRATIVE_OFFENSE_YES" Caption="If YES, give details:">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col s12">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPDSQuestion_E8" MaxLength="499">
                                                                                    <ValidationSettings Display="Dynamic" EnableCustomValidation="true" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents Validation="function(s,e) { validationDependentValue(cboadminoffense, 'NO', s, e); }" />
                                                                                </dx:ASPxTextBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel runat="server" ForeColor="#8E8E8E" Wrap="True" Font-Size="Medium" Text="Have you been criminally charged before any court?"></dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="CRIMINALLY_CHARGED" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col l3 m4 s12">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="ASPxComboBox3" ClientInstanceName="cboCriminally">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e) { UpdateItemsVisibility(s,e, 'CRIMINALLY_CHARGED_YES'); }" />
                                                                                    <ClientSideEvents Init="function(s,e) { UpdateItemsVisibility(s,e, 'CRIMINALLY_CHARGED_YES'); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Value="YES" Text="YES" />
                                                                                        <dx:ListEditItem Value="NO" Text="NO" />
                                                                                    </Items>
                                                                                </dx:ASPxComboBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="CRIMINALLY_CHARGED_YES" Name="CRIMINALLY_CHARGED_YES" Caption="If YES, give details:">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col s12">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="ASPxTextBox1" MaxLength="499" NullText="DATE FILED / STATUS OF CASE(S)" NullTextDisplayMode="UnfocusedAndFocused">
                                                                                    <ValidationSettings Display="Dynamic" EnableCustomValidation="true" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents Validation="function(s,e) { validationDependentValue(cboCriminally, 'NO', s, e); }" />
                                                                                </dx:ASPxTextBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>

                                                        <dx:LayoutGroup ShowCaption="False">
                                                            <Items>
                                                                <dx:LayoutItem ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel runat="server" ForeColor="#8E8E8E" Font-Size="Medium" Wrap="True" Text="Have you ever been convicted of any crime or violation of any law, decree, ordinance or regulation by any court or tribunal?"></dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="CONVICTED" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col l3 m4 s12">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="ASPxComboBox5" ClientInstanceName="cboConvicted">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e) { UpdateItemsVisibility(s,e, 'CONVICTED_YES'); }" />
                                                                                    <ClientSideEvents Init="function(s,e) { UpdateItemsVisibility(s,e, 'CONVICTED_YES'); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Value="YES" Text="YES" />
                                                                                        <dx:ListEditItem Value="NO" Text="NO" />
                                                                                    </Items>
                                                                                </dx:ASPxComboBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="CONVICTED_YES" Name="CONVICTED_YES" Caption="If YES, give details:">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col s12">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="ASPxTextBox2" MaxLength="499">
                                                                                    <ValidationSettings Display="Dynamic" EnableCustomValidation="true" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents Validation="function(s,e) { validationDependentValue(cboConvicted, 'NO', s, e); }" />
                                                                                </dx:ASPxTextBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>

                                                        <dx:LayoutGroup ShowCaption="False">
                                                            <Items>
                                                                <dx:LayoutItem ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel runat="server" ForeColor="#8E8E8E" Wrap="True" Font-Size="Medium" Text="Have you ever been separated from the service in any of the following modes: resignation, retirement, dropped from the rolls, dismissal, termination, end of term, finished contract or phased out (abolition) in the public or private sector?"></dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="SEPARATE_SERVICE" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col l3 m4 s12">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="ASPxComboBox7" ClientInstanceName="cboSeparateService">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e) { UpdateItemsVisibility(s,e, 'SEPARATE_SERVICE_YES'); }" />
                                                                                    <ClientSideEvents Init="function(s,e) { UpdateItemsVisibility(s,e, 'SEPARATE_SERVICE_YES'); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Value="YES" Text="YES" />
                                                                                        <dx:ListEditItem Value="NO" Text="NO" />
                                                                                    </Items>
                                                                                </dx:ASPxComboBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="SEPARATE_SERVICE_YES" Name="SEPARATE_SERVICE_YES" Caption="If YES, give details:">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col s12">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPDSQuestion_E14" MaxLength="499">
                                                                                    <ValidationSettings Display="Dynamic" EnableCustomValidation="true" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents Validation="function(s,e) { validationDependentValue(cboSeparateService, 'NO', s, e); }" />
                                                                                </dx:ASPxTextBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup ShowCaption="False">
                                                            <Items>
                                                                <dx:LayoutItem ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel runat="server" ForeColor="#8E8E8E" Wrap="True" Font-Size="Medium" Text="Have you ever been a candidate in a national or local election held within the last year (except Barangay election)?"></dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="CANDIDATE" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col l3 m4 s12">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="ASPxComboBox8" ClientInstanceName="cboCandidate">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e) { UpdateItemsVisibility(s,e, 'CANDIDATE_YES'); }" />
                                                                                    <ClientSideEvents Init="function(s,e) { UpdateItemsVisibility(s,e, 'CANDIDATE_YES'); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Value="YES" Text="YES" />
                                                                                        <dx:ListEditItem Value="NO" Text="NO" />
                                                                                    </Items>
                                                                                </dx:ASPxComboBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="CANDIDATE_YES" Name="CANDIDATE_YES" Caption="If YES, give details:">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col s12">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPDSQuestion_E16" MaxLength="499">
                                                                                    <ValidationSettings Display="Dynamic" EnableCustomValidation="true" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents Validation="function(s,e) { validationDependentValue(cboCandidate, 'NO', s, e); }" />
                                                                                </dx:ASPxTextBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel runat="server" ForeColor="#8E8E8E" Wrap="True" Font-Size="Medium" Text="Have you resigned from the government service during the three (3)-month period before the last election to promote/actively campaign for a national or local candidate?"></dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="RESIGNED" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col l3 m4 s12">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="ASPxComboBox9" ClientInstanceName="cboResigned">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e) { UpdateItemsVisibility(s,e, 'RESIGNED_YES'); }" />
                                                                                    <ClientSideEvents Init="function(s,e) { UpdateItemsVisibility(s,e, 'RESIGNED_YES'); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Value="YES" Text="YES" />
                                                                                        <dx:ListEditItem Value="NO" Text="NO" />
                                                                                    </Items>
                                                                                </dx:ASPxComboBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="RESIGNED_YES" Name="RESIGNED_YES" Caption="If YES, give details:">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col s12">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPDSQuestion_E18" MaxLength="499">
                                                                                    <ValidationSettings Display="Dynamic" EnableCustomValidation="true" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents Validation="function(s,e) { validationDependentValue(cboResigned, 'NO', s, e); }" />
                                                                                </dx:ASPxTextBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>

                                                        <dx:LayoutGroup ShowCaption="False">
                                                            <Items>
                                                                <dx:LayoutItem ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel runat="server" ForeColor="#8E8E8E" Wrap="True" Font-Size="Medium" Text="Have you acquired the status of an immigrant or permanent resident of another country?"></dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="IMMIG_PERMA" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col l3 m4 s12">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="ASPxComboBox10" ClientInstanceName="cboImmigPerma">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e) { UpdateItemsVisibility(s,e, 'IMMIG_PERMA_YES'); }" />
                                                                                    <ClientSideEvents Init="function(s,e) { UpdateItemsVisibility(s,e, 'IMMIG_PERMA_YES'); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Value="YES" Text="YES" />
                                                                                        <dx:ListEditItem Value="NO" Text="NO" />
                                                                                    </Items>
                                                                                </dx:ASPxComboBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="IMMIG_PERMA_YES" Name="IMMIG_PERMA_YES" Caption="If YES, give details:">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col s12">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPDSQuestion_E20" MaxLength="499" NullText="COUNTRY" NullTextDisplayMode="UnfocusedAndFocused">
                                                                                    <ValidationSettings Display="Dynamic" EnableCustomValidation="true" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents Validation="function(s,e) { validationDependentValue(cboImmigPerma, 'NO', s, e); }" />
                                                                                </dx:ASPxTextBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>

                                                        <dx:LayoutGroup ShowCaption="False">
                                                            <Items>
                                                                <dx:LayoutItem ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel runat="server" ForeColor="#8E8E8E" Wrap="True" Font-Size="Medium" Text="Pursuant to: (a) Indigenous People's Act (RA 8371); (b) Magna Carta for Disabled Persons (RA 7277); and (c) Solo Parents Welfare Act of 2000 (RA 8972), please answer the following items:"></dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel runat="server" ForeColor="#8E8E8E" Wrap="True" Font-Size="Medium" Text="Are you a member of any indigenous group?"></dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="INDIGENOUS" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col l3 m4 s12">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="ASPxComboBox11" ClientInstanceName="cboIndigenous">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e) { UpdateItemsVisibility(s,e, 'INDIGENOUS_YES'); }" />
                                                                                    <ClientSideEvents Init="function(s,e) { UpdateItemsVisibility(s,e, 'INDIGENOUS_YES'); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Value="YES" Text="YES" />
                                                                                        <dx:ListEditItem Value="NO" Text="NO" />
                                                                                    </Items>
                                                                                </dx:ASPxComboBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="INDIGENOUS_YES" Name="INDIGENOUS_YES" Caption="If YES, please specify:">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col s12">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="ASPxTextBox3" MaxLength="499">
                                                                                    <ValidationSettings Display="Dynamic" EnableCustomValidation="true" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents Validation="function(s,e) { validationDependentValue(cboIndigenous, 'NO', s, e); }" />
                                                                                </dx:ASPxTextBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="DISABILITY" Caption="Are you a person with disability?">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col l3 m4 s12">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="ASPxComboBox12" ClientInstanceName="cboDisability">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e) { UpdateItemsVisibility(s,e, 'DISABILITY_YES'); }" />
                                                                                    <ClientSideEvents Init="function(s,e) { UpdateItemsVisibility(s,e, 'DISABILITY_YES'); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Value="YES" Text="YES" />
                                                                                        <dx:ListEditItem Value="NO" Text="NO" />
                                                                                    </Items>
                                                                                </dx:ASPxComboBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="DISABILITY_YES" Name="DISABILITY_YES" Caption="If YES, please specify:">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col s12">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPDSQuestion_E24" MaxLength="499">
                                                                                    <ValidationSettings Display="Dynamic" EnableCustomValidation="true" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents Validation="function(s,e) { validationDependentValue(cboDisability, 'NO', s, e); }" />
                                                                                </dx:ASPxTextBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="SOLO_PARENT" Caption="Are you a solo parent?">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col l3 m4 s12">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="ASPxComboBox13" ClientInstanceName="cboSoloParent">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e) { UpdateItemsVisibility(s,e, 'SOLO_PARENT_YES'); }" />
                                                                                    <ClientSideEvents Init="function(s,e) { UpdateItemsVisibility(s,e, 'SOLO_PARENT_YES'); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Value="YES" Text="YES" />
                                                                                        <dx:ListEditItem Value="NO" Text="NO" />
                                                                                    </Items>
                                                                                </dx:ASPxComboBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem FieldName="SOLO_PARENT_YES" Name="SOLO_PARENT_YES" Caption="If YES, please specify:">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <div class="col s12">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="formlayoutPDSQuestion_E26" MaxLength="499">
                                                                                    <ValidationSettings Display="Dynamic" EnableCustomValidation="true" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                    <ClientSideEvents Validation="function(s,e) { validationDependentValue(cboSoloParent, 'NO', s, e); }" />
                                                                                </dx:ASPxTextBox>
                                                                            </div>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutItem FieldName="UP_DATE" ClientVisible="false">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxDateEdit runat="server" ID="formlayoutPDSQuestion_E29"></dx:ASPxDateEdit>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                    </Items>
                                                </dx:ASPxFormLayout>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="&#xf1c5;" ToolTip="Images">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ASPxFormLayout ID="formlayoutUpload" Width="100%" runat="server" ColCount="3" DataSourceID="SqlDataSourcePDSBiometrics">
                                                    <Items>
                                                        <dx:LayoutItem FieldName="PHOTO" Caption="Face">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxBinaryImage runat="server" StoreContentBytesInViewState="True" Width="140" Height="180" ID="formlayoutUpload_E2">
                                                                        <EditingSettings Enabled="true">
                                                                            <ButtonPanelSettings Visibility="OnMouseOver" />
                                                                        </EditingSettings>
                                                                    </dx:ASPxBinaryImage>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="F_R_THUMB" Caption="Right Thumb">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxBinaryImage runat="server" StoreContentBytesInViewState="True" Width="140" Height="180" ID="formlayoutUpload_E3">
                                                                        <EditingSettings Enabled="true">
                                                                            <ButtonPanelSettings Visibility="OnMouseOver" />
                                                                        </EditingSettings>
                                                                    </dx:ASPxBinaryImage>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="SIGNATURE" Caption="Signature">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxBinaryImage runat="server" StoreContentBytesInViewState="True" Width="250" Height="180" ID="formlayoutUpload_E4">
                                                                        <EditingSettings Enabled="true">
                                                                            <ButtonPanelSettings Visibility="OnMouseOver" />
                                                                        </EditingSettings>
                                                                    </dx:ASPxBinaryImage>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                    </Items>

                                                    <SettingsItemCaptions Location="Top" />
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                                </dx:ASPxFormLayout>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                </TabPages>
                            </dx:ASPxPageControl>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxRoundPanel>
            </div>
            <div class="col s12">
                <br />
                <dx:ASPxRoundPanel runat="server" Width="100%" ShowCollapseButton="true" HeaderText="Records" AllowCollapsingByHeaderClick="true" Collapsed="true" ID="rndpnlRecords">
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxPageControl runat="server" ClientInstanceName="pagecontrolRecords" Width="100%" TabPosition="Left">
                                <%--<ClientSideEvents ActiveTabChanged="function(s,e){ SetBtnFocus(s,e); }" />--%>
                                <TabPages>
                                    <dx:TabPage Text="IPCR" ToolTip="IPCR">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <span>Individual Employee's Performance Commitment and Review (IPCR) Form</span>
                                                <dx:ASPxCallbackPanel ID="clbkpnlIPCR" ClientInstanceName="clbkpnlIPCR" OnCallback="clbkpnlIPCR_Callback" runat="server">
                                                    <Images>
                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                    </Images>
                                                    <SettingsLoadingPanel ImagePosition="Top" Text="Uploading..." />
                                                    <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                                                    <PanelCollection>
                                                        <dx:PanelContent>
                                                            <dx:ASPxFormLayout ID="frmlytIPCR" ClientInstanceName="frmlytIPCR" runat="server" Width="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500"></SettingsAdaptivity>
                                                                <Items>
                                                                    <dx:LayoutGroup ShowCaption="False" ColSpan="1" ColCount="3">
                                                                        <SettingsItemCaptions Location="Top" />
                                                                        <Items>
                                                                            <dx:LayoutItem FieldName="FILE_UPLOAD" Caption="File" ColumnSpan="1" HelpText="JPEG or PNG file only. Maximum file size is 25MB">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                                        <dx:ASPxBinaryImage ID="imgupldIPCR" runat="server" Width="100%" ValidationGroup="IPCR">
                                                                                            <EditingSettings Enabled="true" UploadSettings-UploadValidationSettings-MaxFileSize="25194304" UploadSettings-UploadValidationSettings-AllowedFileExtensions=".png, .jpg, .jpeg" />
                                                                                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                            </ValidationSettings>
                                                                                        </dx:ASPxBinaryImage>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="RATING" Caption="Rating" ColumnSpan="1">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                                        <dx:ASPxSpinEdit ID="txtRating" ClientInstanceName="txtRating" runat="server" MinValue="0" MaxLength="5" MaxValue="999.99" Width="100%" Font-Size="X-Large" ValidationGroup="IPCR" DecimalPlaces="2">
                                                                                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                            </ValidationSettings>
                                                                                        </dx:ASPxSpinEdit>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="REMARKS" Caption="Remarks" ColumnSpan="1">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                                        <dx:ASPxMemo runat="server" Height="100" Width="100%" ID="txtRemarksIPCR" MaxLength="500"></dx:ASPxMemo>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                                                            <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxButton runat="server" ID="btnAddICPR" AutoPostBack="false" Text="Add" ValidationGroup="IPCR" CausesValidation="true">
                                                                                            <ClientSideEvents Click="function(s,e){ addIPCR(s,e);}" />
                                                                                        </dx:ASPxButton>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                            <dx:ASPxGridView ID="gridviewIPCR" ClientInstanceName="gridviewIPCR" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="SqlDataSourceWorkIPCR" KeyFieldName="ID" OnRowDeleting="Gridview_RowDeleting" OnRowInserting="gridviewIPCR_RowInserting">
                                                                <SettingsBehavior ConfirmDelete="true" AllowDragDrop="false" AllowSort="false" />
                                                                <SettingsCommandButton>
                                                                    <CancelButton Text=" Cancel">
                                                                        <Styles>
                                                                            <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                        </Styles>
                                                                    </CancelButton>
                                                                    <DeleteButton Text="&#xf00d;">
                                                                        <Styles>
                                                                            <Style CssClass="red-text" Font-Size="Large"></Style>
                                                                        </Styles>
                                                                    </DeleteButton>
                                                                    <EditButton Text="&#xf040;">
                                                                        <Styles>
                                                                            <Style Font-Size="Large"></Style>
                                                                        </Styles>
                                                                    </EditButton>
                                                                    <NewButton Text=" ">
                                                                        <Styles>
                                                                            <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                                        </Styles>
                                                                    </NewButton>
                                                                    <UpdateButton Text=" Save">
                                                                        <Styles>
                                                                            <Style CssClass="fa fa-save pull-right"></Style>
                                                                        </Styles>
                                                                    </UpdateButton>
                                                                </SettingsCommandButton>
                                                                <SettingsEditing UseFormLayout="true"></SettingsEditing>
                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                                <Columns>
                                                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataBinaryImageColumn FieldName="FILE_UPLOAD" Caption="File">
                                                                        <PropertiesBinaryImage ImageHeight="250" ImageWidth="120">
                                                                            <ClientSideEvents Click="viewIPCR" />
                                                                        </PropertiesBinaryImage>
                                                                        <DataItemTemplate>
                                                                            <dx:ASPxImageZoom runat="server" ID="zoom" LargeImageLoadMode="OnPageLoad" ShowHintText="false"
                                                                                ImageContentBytes='<%# Eval("FILE_UPLOAD") %>' LargeImageContentBytes='<%# Eval("FILE_UPLOAD") %>' EnableZoomMode="False">
                                                                                <SettingsAutoGeneratedImages ImageCacheFolder="~/Thumb/" ImageWidth="250" ImageHeight="120" LargeImageWidth="750" LargeImageHeight="900" />
                                                                                <Border BorderStyle="None" />
                                                                            </dx:ASPxImageZoom>
                                                                        </DataItemTemplate>
                                                                    </dx:GridViewDataBinaryImageColumn>
                                                                    <dx:GridViewDataSpinEditColumn FieldName="RATING" Caption="Rating"></dx:GridViewDataSpinEditColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataDateColumn FieldName="UP_DATE" Caption="Updated On">
                                                                        <PropertiesDateEdit DisplayFormatString="dd MMM yyyy"></PropertiesDateEdit>
                                                                    </dx:GridViewDataDateColumn>
                                                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                                    <dx:GridViewCommandColumn Caption=" " ShowDeleteButton="True" Width="3%"></dx:GridViewCommandColumn>
                                                                </Columns>
                                                            </dx:ASPxGridView>
                                                        </dx:PanelContent>
                                                    </PanelCollection>
                                                </dx:ASPxCallbackPanel>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                </TabPages>
                            </dx:ASPxPageControl>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxRoundPanel>
            </div>
            <div class="right">
                <dx:ASPxButton runat="server" Width="100" Text="&#xf0c7; Save" CssClass="btn btn-large fixed-action-btn no-padding" AutoPostBack="false" CausesValidation="false">
                    <ClientSideEvents Click="function(s,e){ saveee(); }" />
                </dx:ASPxButton>
            </div>
        </div>
    </div>

    <script>
        function validationDependentValue(ctrlParent, validValue, s, e) {
            if (ctrlParent.GetValue() == validValue) {
                e.isValid = true;
            } else {
                if (s.GetValue() == null)
                    e.isValid = false;
            }
        }

        function submitted(s, e) {
            loadingpanelSubmit.Hide();
            if (e.result == '1') {
                setTimeout(function () {
                    alert('Record updated successfully.');
                    window.opener.refreshGridEmp();
                    close();
                }, 100);
            }
            else {
                setTimeout(function () {
                    alert(e.result);
                }, 100);
            }
        }

        function saveee() {

            if (!ASPxClientEdit.ValidateEditorsInContainerById('ctl00_contentplaceholder_MasterRoot_Content_ctl00_formlayoutEmpInfo')) {
                return;
            }
            if (!ASPxClientEdit.ValidateEditorsInContainerById('ctl00_contentplaceholder_MasterRoot_Content_ctl01_ctl05_formlayoutPersonal', null, true)) {
                pagecontrolPDS.SetActiveTabIndex(0);
                return;
            }
            //if (!ASPxClientEdit.ValidateEditorsInContainerById('ctl00_contentplaceholder_MasterRoot_Content_ctl01_ctl05_formlayoutPDSQuestion', null, true)) {
            //    pagecontrolPDS.SetActiveTabIndex(9);
            //    return;
            //}
            loadingpanelSubmit.Show();

            if (!cbSubmit.InCallback()) {
                cbSubmit.PerformCallback();
            }
        }

        function UpdateItemsVisibility(s, e, itemName) {
            var val = s.GetValue();
            if (val == 'NO' || val == null) {
                formlayoutPDSQuestion.GetItemByName(itemName).SetVisible(false);
            } else {
                formlayoutPDSQuestion.GetItemByName(itemName).SetVisible(true);
            }
        }

        function citizenshipChanged(s, e, itemName) {
            var val = s.GetValue();
            if (val == 'FILIPINO' || val == null) {
                formlayoutPersonal.GetItemByName(itemName).SetVisible(false);
            } else {
                formlayoutPersonal.GetItemByName(itemName).SetVisible(true);
            }
        }
        function SetBtnFocus(s, e) {
            if (e.tab.index == 1) {
                if (typeof gridviewChildren !== "undefined" && ASPxClientUtils.IsExists(gridviewChildren)) {
                    btnAddChild.Focus();
                }
            }
            else if (e.tab.index == 2) {
                if (typeof gridviewEducational !== "undefined" && ASPxClientUtils.IsExists(gridviewEducational)) {
                    btnAddEduc.Focus();
                }
            }
            else if (e.tab.index == 3) {
                if (typeof gridviewEligibility !== "undefined" && ASPxClientUtils.IsExists(gridviewEligibility)) {
                    btnAddElig.Focus();
                }
            }
            else if (e.tab.index == 4) {
                if (typeof gridviewWorkExp !== "undefined" && ASPxClientUtils.IsExists(gridviewWorkExp)) {
                    btnAddWorkExp.Focus();
                }
            }
            else if (e.tab.index == 5) {
                if (typeof gridviewVolWork !== "undefined" && ASPxClientUtils.IsExists(gridviewVolWork)) {
                    btnAddVolWork.Focus();
                }
            }
            else if (e.tab.index == 6) {
                if (typeof gridviewTraining !== "undefined" && ASPxClientUtils.IsExists(gridviewTraining)) {
                    btnAddTraining.Focus();
                }
            }
            else if (e.tab.index == 7) {
                if (typeof gridviewCharRef !== "undefined" && ASPxClientUtils.IsExists(gridviewCharRef)) {
                    btnAddRef.Focus();
                }
            }
        }

        function addIPCR(s, e) {
            if (ASPxClientEdit.ValidateGroup(null)) {
                clbkpnlIPCR.PerformCallback();
            }
        }

    </script>
    <dx:ASPxLoadingPanel ID="loadingpanelSubmit" runat="server" ClientInstanceName="loadingpanelSubmit" Modal="True" Text="Saving... Please wait." ImagePosition="Top">
        <LoadingDivStyle BackColor="Transparent">
        </LoadingDivStyle>
        <Image Url="../assets/images/rolling.svg"></Image>
    </dx:ASPxLoadingPanel>
    <dx:ASPxCallback ID="cbSubmit" runat="server" ClientInstanceName="cbSubmit" OnCallback="cbSubmit_Callback">
        <ClientSideEvents CallbackComplete="function(s, e) { submitted(s,e); }" />
    </dx:ASPxCallback>


    <asp:SqlDataSource ID="SqlDataSourceEmpInfo" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_EMP_INFO" WHERE ("USER_ID" = :USER_ID)'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceNatureAppointment" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "NATURE_APPOINT" FROM "LK_NATURE_APPOINT" ORDER BY "NATURE_APPOINT"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceEmploymentStatus" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "EMPLOY_STATUS" FROM "LK_EMPLOY_STATUS" ORDER BY "EMPLOY_STATUS"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceDivisionCluster" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "CLUSTER_NAME", "CLUSTER_ABBR" FROM "DIVISION_CLUSTER" ORDER BY "CLUSTER_NAME"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourcePlantilla" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "PLANTILLA" FROM "LK_PLANTILLA" ORDER BY "PLANTILLA"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourcePDSPersonal" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_PDS_PERSONAL" WHERE ("USER_ID" = :USER_ID)'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourcePDSQuestion" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_PDS_QUESTION" WHERE ("USER_ID" = :USER_ID)'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourcePDSBiometrics" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_PDS_BIOMETRICS" WHERE ("USER_ID" = :USER_ID)'>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceProvince" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "PROVCODE", "PROVDESC" FROM "LK_PH_PROVINCE" ORDER BY "PROVDESC"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceResCityMun" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "CITYMUNCODE", "CITYMUNDESC" FROM "LK_PH_CITY_MUN" WHERE ("PROVCODE" = :PROVCODE) ORDER BY "CITYMUNDESC"'>
        <SelectParameters>
            <asp:Parameter Name="PROVCODE" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceResBrgy" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "BRGYCODE", "BRGYDESC" FROM "LK_PH_BRGY" WHERE ("CITYMUNCODE" = :CITYMUNCODE) ORDER BY "BRGYDESC"'>
        <SelectParameters>
            <asp:Parameter Name="CITYMUNCODE" Type="String"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourcePermaCityMun" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "CITYMUNCODE", "CITYMUNDESC" FROM "LK_PH_CITY_MUN" WHERE ("PROVCODE" = :PROVCODE) ORDER BY "CITYMUNDESC"'>
        <SelectParameters>
            <asp:Parameter Name="PROVCODE" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourcePermaBrgy" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "BRGYCODE", "BRGYDESC" FROM "LK_PH_BRGY" WHERE ("CITYMUNCODE" = :CITYMUNCODE) ORDER BY "BRGYDESC"'>
        <SelectParameters>
            <asp:Parameter Name="CITYMUNCODE" Type="String"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceCountries" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ALPHA_3_CODE", "EN_SHORT_NAME" FROM "LK_COUNTRIES" ORDER BY "EN_SHORT_NAME"'></asp:SqlDataSource>


    <asp:SqlDataSource ID="SqlDataSourceCharRef" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "POD_PDS_CHAR_REF" WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("FULLNAME" = :original_FULLNAME) OR ("FULLNAME" IS NULL AND :original_FULLNAME IS NULL)) AND (("ADDRESS" = :original_ADDRESS) OR ("ADDRESS" IS NULL AND :original_ADDRESS IS NULL)) AND (("CONTACT_NO" = :original_CONTACT_NO) OR ("CONTACT_NO" IS NULL AND :original_CONTACT_NO IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "POD_PDS_CHAR_REF" ("USER_ID", "FULLNAME", "ADDRESS", "CONTACT_NO", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_ID, :FULLNAME, :ADDRESS, :CONTACT_NO, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_PDS_CHAR_REF" WHERE ("USER_ID" = :USER_ID)' UpdateCommand='UPDATE "POD_PDS_CHAR_REF" SET "USER_ID" = :USER_ID, "FULLNAME" = :FULLNAME, "ADDRESS" = :ADDRESS, "CONTACT_NO" = :CONTACT_NO, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("FULLNAME" = :original_FULLNAME) OR ("FULLNAME" IS NULL AND :original_FULLNAME IS NULL)) AND (("ADDRESS" = :original_ADDRESS) OR ("ADDRESS" IS NULL AND :original_ADDRESS IS NULL)) AND (("CONTACT_NO" = :original_CONTACT_NO) OR ("CONTACT_NO" IS NULL AND :original_CONTACT_NO IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ADDRESS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ADDRESS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CONTACT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CONTACT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="ADDRESS" Type="String"></asp:Parameter>
            <asp:Parameter Name="CONTACT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="ADDRESS" Type="String"></asp:Parameter>
            <asp:Parameter Name="CONTACT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ADDRESS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ADDRESS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CONTACT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CONTACT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceChildren" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "POD_PDS_CHILDREN" WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("CHILD_NAME" = :original_CHILD_NAME) OR ("CHILD_NAME" IS NULL AND :original_CHILD_NAME IS NULL)) AND (("CHILD_BIRTHDATE" = :original_CHILD_BIRTHDATE) OR ("CHILD_BIRTHDATE" IS NULL AND :original_CHILD_BIRTHDATE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "POD_PDS_CHILDREN" ("USER_ID", "CHILD_NAME", "CHILD_BIRTHDATE", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_ID, :CHILD_NAME, :CHILD_BIRTHDATE, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_PDS_CHILDREN" WHERE ("USER_ID" = :USER_ID)' UpdateCommand='UPDATE "POD_PDS_CHILDREN" SET "USER_ID" = :USER_ID, "CHILD_NAME" = :CHILD_NAME, "CHILD_BIRTHDATE" = :CHILD_BIRTHDATE, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("CHILD_NAME" = :original_CHILD_NAME) OR ("CHILD_NAME" IS NULL AND :original_CHILD_NAME IS NULL)) AND (("CHILD_BIRTHDATE" = :original_CHILD_BIRTHDATE) OR ("CHILD_BIRTHDATE" IS NULL AND :original_CHILD_BIRTHDATE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CHILD_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CHILD_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CHILD_BIRTHDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_CHILD_BIRTHDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="CHILD_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="CHILD_BIRTHDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="CHILD_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="CHILD_BIRTHDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CHILD_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CHILD_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CHILD_BIRTHDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_CHILD_BIRTHDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceEligibility" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "POD_PDS_ELIGIBILITY" WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("CS_NAME" = :original_CS_NAME) OR ("CS_NAME" IS NULL AND :original_CS_NAME IS NULL)) AND (("RATING" = :original_RATING) OR ("RATING" IS NULL AND :original_RATING IS NULL)) AND (("DATE_EXAM" = :original_DATE_EXAM) OR ("DATE_EXAM" IS NULL AND :original_DATE_EXAM IS NULL)) AND (("PLACE_EXAM" = :original_PLACE_EXAM) OR ("PLACE_EXAM" IS NULL AND :original_PLACE_EXAM IS NULL)) AND (("LICENSE_NO" = :original_LICENSE_NO) OR ("LICENSE_NO" IS NULL AND :original_LICENSE_NO IS NULL)) AND (("DATE_LICENSE" = :original_DATE_LICENSE) OR ("DATE_LICENSE" IS NULL AND :original_DATE_LICENSE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "POD_PDS_ELIGIBILITY" ("USER_ID", "CS_NAME", "RATING", "DATE_EXAM", "PLACE_EXAM", "LICENSE_NO", "DATE_LICENSE", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_ID, :CS_NAME, :RATING, :DATE_EXAM, :PLACE_EXAM, :LICENSE_NO, :DATE_LICENSE, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_PDS_ELIGIBILITY" WHERE ("USER_ID" = :USER_ID)' UpdateCommand='UPDATE "POD_PDS_ELIGIBILITY" SET "USER_ID" = :USER_ID, "CS_NAME" = :CS_NAME, "RATING" = :RATING, "DATE_EXAM" = :DATE_EXAM, "PLACE_EXAM" = :PLACE_EXAM, "LICENSE_NO" = :LICENSE_NO, "DATE_LICENSE" = :DATE_LICENSE, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("CS_NAME" = :original_CS_NAME) OR ("CS_NAME" IS NULL AND :original_CS_NAME IS NULL)) AND (("RATING" = :original_RATING) OR ("RATING" IS NULL AND :original_RATING IS NULL)) AND (("DATE_EXAM" = :original_DATE_EXAM) OR ("DATE_EXAM" IS NULL AND :original_DATE_EXAM IS NULL)) AND (("PLACE_EXAM" = :original_PLACE_EXAM) OR ("PLACE_EXAM" IS NULL AND :original_PLACE_EXAM IS NULL)) AND (("LICENSE_NO" = :original_LICENSE_NO) OR ("LICENSE_NO" IS NULL AND :original_LICENSE_NO IS NULL)) AND (("DATE_LICENSE" = :original_DATE_LICENSE) OR ("DATE_LICENSE" IS NULL AND :original_DATE_LICENSE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CS_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CS_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_RATING" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_RATING" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_EXAM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_EXAM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_PLACE_EXAM" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_PLACE_EXAM" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LICENSE_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LICENSE_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_LICENSE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_LICENSE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="CS_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="RATING" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_EXAM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="PLACE_EXAM" Type="String"></asp:Parameter>
            <asp:Parameter Name="LICENSE_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_LICENSE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="CS_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="RATING" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_EXAM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="PLACE_EXAM" Type="String"></asp:Parameter>
            <asp:Parameter Name="LICENSE_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_LICENSE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CS_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CS_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_RATING" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_RATING" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_EXAM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_EXAM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_PLACE_EXAM" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_PLACE_EXAM" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LICENSE_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LICENSE_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_LICENSE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_LICENSE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceMembership" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "POD_PDS_MEMBERSHIP" WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("MEMBERSHIP" = :original_MEMBERSHIP) OR ("MEMBERSHIP" IS NULL AND :original_MEMBERSHIP IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "POD_PDS_MEMBERSHIP" ("USER_ID", "MEMBERSHIP", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_ID, :MEMBERSHIP, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_PDS_MEMBERSHIP" WHERE ("USER_ID" = :USER_ID)' UpdateCommand='UPDATE "POD_PDS_MEMBERSHIP" SET "USER_ID" = :USER_ID, "MEMBERSHIP" = :MEMBERSHIP, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("MEMBERSHIP" = :original_MEMBERSHIP) OR ("MEMBERSHIP" IS NULL AND :original_MEMBERSHIP IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MEMBERSHIP" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MEMBERSHIP" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="MEMBERSHIP" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="MEMBERSHIP" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MEMBERSHIP" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MEMBERSHIP" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceNonAcademic" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "POD_PDS_NON_ACADEMIC" WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("NON_ACADEMIC" = :original_NON_ACADEMIC) OR ("NON_ACADEMIC" IS NULL AND :original_NON_ACADEMIC IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "POD_PDS_NON_ACADEMIC" ("USER_ID", "NON_ACADEMIC", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_ID, :NON_ACADEMIC, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_PDS_NON_ACADEMIC" WHERE ("USER_ID" = :USER_ID)' UpdateCommand='UPDATE "POD_PDS_NON_ACADEMIC" SET "USER_ID" = :USER_ID, "NON_ACADEMIC" = :NON_ACADEMIC, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("NON_ACADEMIC" = :original_NON_ACADEMIC) OR ("NON_ACADEMIC" IS NULL AND :original_NON_ACADEMIC IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_NON_ACADEMIC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_NON_ACADEMIC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="NON_ACADEMIC" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="NON_ACADEMIC" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_NON_ACADEMIC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_NON_ACADEMIC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceSkills" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "POD_PDS_SKILLS" WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("SPECIAL_SKILL" = :original_SPECIAL_SKILL) OR ("SPECIAL_SKILL" IS NULL AND :original_SPECIAL_SKILL IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "POD_PDS_SKILLS" ("USER_ID", "SPECIAL_SKILL", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_ID, :SPECIAL_SKILL, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_PDS_SKILLS" WHERE ("USER_ID" = :USER_ID)' UpdateCommand='UPDATE "POD_PDS_SKILLS" SET "USER_ID" = :USER_ID, "SPECIAL_SKILL" = :SPECIAL_SKILL, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("SPECIAL_SKILL" = :original_SPECIAL_SKILL) OR ("SPECIAL_SKILL" IS NULL AND :original_SPECIAL_SKILL IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SPECIAL_SKILL" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SPECIAL_SKILL" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="SPECIAL_SKILL" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="SPECIAL_SKILL" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SPECIAL_SKILL" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SPECIAL_SKILL" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceStudy" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "POD_PDS_STUDY" WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("SCH_LEVEL" = :original_SCH_LEVEL) OR ("SCH_LEVEL" IS NULL AND :original_SCH_LEVEL IS NULL)) AND (("SCH_NAME" = :original_SCH_NAME) OR ("SCH_NAME" IS NULL AND :original_SCH_NAME IS NULL)) AND (("COURSE" = :original_COURSE) OR ("COURSE" IS NULL AND :original_COURSE IS NULL)) AND (("DATE_END" = :original_DATE_END) OR ("DATE_END" IS NULL AND :original_DATE_END IS NULL)) AND (("DATE_START" = :original_DATE_START) OR ("DATE_START" IS NULL AND :original_DATE_START IS NULL)) AND (("HIGH_LEVEL" = :original_HIGH_LEVEL) OR ("HIGH_LEVEL" IS NULL AND :original_HIGH_LEVEL IS NULL)) AND (("YEAR_GRAD" = :original_YEAR_GRAD) OR ("YEAR_GRAD" IS NULL AND :original_YEAR_GRAD IS NULL)) AND (("HONORS" = :original_HONORS) OR ("HONORS" IS NULL AND :original_HONORS IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "POD_PDS_STUDY" ("USER_ID", "SCH_LEVEL", "SCH_NAME", "COURSE", "DATE_END", "DATE_START", "HIGH_LEVEL", "YEAR_GRAD", "HONORS", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_ID, :SCH_LEVEL, :SCH_NAME, :COURSE, :DATE_END, :DATE_START, :HIGH_LEVEL, :YEAR_GRAD, :HONORS, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_PDS_STUDY" WHERE ("USER_ID" = :USER_ID)' UpdateCommand='UPDATE "POD_PDS_STUDY" SET "USER_ID" = :USER_ID, "SCH_LEVEL" = :SCH_LEVEL, "SCH_NAME" = :SCH_NAME, "COURSE" = :COURSE, "DATE_END" = :DATE_END, "DATE_START" = :DATE_START, "HIGH_LEVEL" = :HIGH_LEVEL, "YEAR_GRAD" = :YEAR_GRAD, "HONORS" = :HONORS, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("SCH_LEVEL" = :original_SCH_LEVEL) OR ("SCH_LEVEL" IS NULL AND :original_SCH_LEVEL IS NULL)) AND (("SCH_NAME" = :original_SCH_NAME) OR ("SCH_NAME" IS NULL AND :original_SCH_NAME IS NULL)) AND (("COURSE" = :original_COURSE) OR ("COURSE" IS NULL AND :original_COURSE IS NULL)) AND (("DATE_END" = :original_DATE_END) OR ("DATE_END" IS NULL AND :original_DATE_END IS NULL)) AND (("DATE_START" = :original_DATE_START) OR ("DATE_START" IS NULL AND :original_DATE_START IS NULL)) AND (("HIGH_LEVEL" = :original_HIGH_LEVEL) OR ("HIGH_LEVEL" IS NULL AND :original_HIGH_LEVEL IS NULL)) AND (("YEAR_GRAD" = :original_YEAR_GRAD) OR ("YEAR_GRAD" IS NULL AND :original_YEAR_GRAD IS NULL)) AND (("HONORS" = :original_HONORS) OR ("HONORS" IS NULL AND :original_HONORS IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SCH_LEVEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SCH_LEVEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SCH_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SCH_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_COURSE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_COURSE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_HIGH_LEVEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_HIGH_LEVEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_YEAR_GRAD" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_YEAR_GRAD" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_HONORS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_HONORS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="SCH_LEVEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="SCH_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="HIGH_LEVEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="YEAR_GRAD" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="HONORS" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="SCH_LEVEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="SCH_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="HIGH_LEVEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="YEAR_GRAD" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="HONORS" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SCH_LEVEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SCH_LEVEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SCH_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SCH_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_COURSE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_COURSE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_HIGH_LEVEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_HIGH_LEVEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_YEAR_GRAD" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_YEAR_GRAD" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_HONORS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_HONORS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceTraining" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "POD_PDS_TRAINING" WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("TITLE" = :original_TITLE) OR ("TITLE" IS NULL AND :original_TITLE IS NULL)) AND (("DATE_START" = :original_DATE_START) OR ("DATE_START" IS NULL AND :original_DATE_START IS NULL)) AND (("DATE_END" = :original_DATE_END) OR ("DATE_END" IS NULL AND :original_DATE_END IS NULL)) AND (("NO_OF_HOUR" = :original_NO_OF_HOUR) OR ("NO_OF_HOUR" IS NULL AND :original_NO_OF_HOUR IS NULL)) AND (("LD_TYPE" = :original_LD_TYPE) OR ("LD_TYPE" IS NULL AND :original_LD_TYPE IS NULL)) AND (("CONDUCTED_BY" = :original_CONDUCTED_BY) OR ("CONDUCTED_BY" IS NULL AND :original_CONDUCTED_BY IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "POD_PDS_TRAINING" ("USER_ID", "TITLE", "DATE_START", "DATE_END", "NO_OF_HOUR", "LD_TYPE", "CONDUCTED_BY", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_ID, :TITLE, :DATE_START, :DATE_END, :NO_OF_HOUR, :LD_TYPE, :CONDUCTED_BY, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_PDS_TRAINING" WHERE ("USER_ID" = :USER_ID)' UpdateCommand='UPDATE "POD_PDS_TRAINING" SET "USER_ID" = :USER_ID, "TITLE" = :TITLE, "DATE_START" = :DATE_START, "DATE_END" = :DATE_END, "NO_OF_HOUR" = :NO_OF_HOUR, "LD_TYPE" = :LD_TYPE, "CONDUCTED_BY" = :CONDUCTED_BY, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("TITLE" = :original_TITLE) OR ("TITLE" IS NULL AND :original_TITLE IS NULL)) AND (("DATE_START" = :original_DATE_START) OR ("DATE_START" IS NULL AND :original_DATE_START IS NULL)) AND (("DATE_END" = :original_DATE_END) OR ("DATE_END" IS NULL AND :original_DATE_END IS NULL)) AND (("NO_OF_HOUR" = :original_NO_OF_HOUR) OR ("NO_OF_HOUR" IS NULL AND :original_NO_OF_HOUR IS NULL)) AND (("LD_TYPE" = :original_LD_TYPE) OR ("LD_TYPE" IS NULL AND :original_LD_TYPE IS NULL)) AND (("CONDUCTED_BY" = :original_CONDUCTED_BY) OR ("CONDUCTED_BY" IS NULL AND :original_CONDUCTED_BY IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_NO_OF_HOUR" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_NO_OF_HOUR" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LD_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LD_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CONDUCTED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CONDUCTED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="NO_OF_HOUR" Type="String"></asp:Parameter>
            <asp:Parameter Name="LD_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="CONDUCTED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="NO_OF_HOUR" Type="String"></asp:Parameter>
            <asp:Parameter Name="LD_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="CONDUCTED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_NO_OF_HOUR" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_NO_OF_HOUR" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LD_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LD_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CONDUCTED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CONDUCTED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceVoluntary" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "POD_PDS_VOL_WORK" WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("ORG_NAME" = :original_ORG_NAME) OR ("ORG_NAME" IS NULL AND :original_ORG_NAME IS NULL)) AND (("DATE_START" = :original_DATE_START) OR ("DATE_START" IS NULL AND :original_DATE_START IS NULL)) AND (("DATE_END" = :original_DATE_END) OR ("DATE_END" IS NULL AND :original_DATE_END IS NULL)) AND (("NO_OF_HOUR" = :original_NO_OF_HOUR) OR ("NO_OF_HOUR" IS NULL AND :original_NO_OF_HOUR IS NULL)) AND (("POS_TITLE" = :original_POS_TITLE) OR ("POS_TITLE" IS NULL AND :original_POS_TITLE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "POD_PDS_VOL_WORK" ("USER_ID", "ORG_NAME", "DATE_START", "DATE_END", "NO_OF_HOUR", "POS_TITLE", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_ID, :ORG_NAME, :DATE_START, :DATE_END, :NO_OF_HOUR, :POS_TITLE, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_PDS_VOL_WORK" WHERE ("USER_ID" = :USER_ID)' UpdateCommand='UPDATE "POD_PDS_VOL_WORK" SET "USER_ID" = :USER_ID, "ORG_NAME" = :ORG_NAME, "DATE_START" = :DATE_START, "DATE_END" = :DATE_END, "NO_OF_HOUR" = :NO_OF_HOUR, "POS_TITLE" = :POS_TITLE, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("ORG_NAME" = :original_ORG_NAME) OR ("ORG_NAME" IS NULL AND :original_ORG_NAME IS NULL)) AND (("DATE_START" = :original_DATE_START) OR ("DATE_START" IS NULL AND :original_DATE_START IS NULL)) AND (("DATE_END" = :original_DATE_END) OR ("DATE_END" IS NULL AND :original_DATE_END IS NULL)) AND (("NO_OF_HOUR" = :original_NO_OF_HOUR) OR ("NO_OF_HOUR" IS NULL AND :original_NO_OF_HOUR IS NULL)) AND (("POS_TITLE" = :original_POS_TITLE) OR ("POS_TITLE" IS NULL AND :original_POS_TITLE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ORG_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ORG_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_NO_OF_HOUR" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_NO_OF_HOUR" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_POS_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_POS_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="ORG_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="NO_OF_HOUR" Type="String"></asp:Parameter>
            <asp:Parameter Name="POS_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="ORG_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="NO_OF_HOUR" Type="String"></asp:Parameter>
            <asp:Parameter Name="POS_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ORG_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ORG_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_NO_OF_HOUR" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_NO_OF_HOUR" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_POS_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_POS_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceWorkExp" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "POD_PDS_WORK_EXP" WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("DATE_START" = :original_DATE_START) OR ("DATE_START" IS NULL AND :original_DATE_START IS NULL)) AND (("DATE_END" = :original_DATE_END) OR ("DATE_END" IS NULL AND :original_DATE_END IS NULL)) AND (("POS_TITLE" = :original_POS_TITLE) OR ("POS_TITLE" IS NULL AND :original_POS_TITLE IS NULL)) AND (("COMP_NAME" = :original_COMP_NAME) OR ("COMP_NAME" IS NULL AND :original_COMP_NAME IS NULL)) AND (("MONTHLY_SALARY" = :original_MONTHLY_SALARY) OR ("MONTHLY_SALARY" IS NULL AND :original_MONTHLY_SALARY IS NULL)) AND (("SALARY_GRADE" = :original_SALARY_GRADE) OR ("SALARY_GRADE" IS NULL AND :original_SALARY_GRADE IS NULL)) AND (("STATUS_APPOINT" = :original_STATUS_APPOINT) OR ("STATUS_APPOINT" IS NULL AND :original_STATUS_APPOINT IS NULL)) AND (("IS_GOVT" = :original_IS_GOVT) OR ("IS_GOVT" IS NULL AND :original_IS_GOVT IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "POD_PDS_WORK_EXP" ("USER_ID", "DATE_START", "DATE_END", "POS_TITLE", "COMP_NAME", "MONTHLY_SALARY", "SALARY_GRADE", "STATUS_APPOINT", "IS_GOVT", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_ID, :DATE_START, :DATE_END, :POS_TITLE, :COMP_NAME, :MONTHLY_SALARY, :SALARY_GRADE, :STATUS_APPOINT, :IS_GOVT, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_PDS_WORK_EXP" WHERE ("USER_ID" = :USER_ID)' UpdateCommand='UPDATE "POD_PDS_WORK_EXP" SET "USER_ID" = :USER_ID, "DATE_START" = :DATE_START, "DATE_END" = :DATE_END, "POS_TITLE" = :POS_TITLE, "COMP_NAME" = :COMP_NAME, "MONTHLY_SALARY" = :MONTHLY_SALARY, "SALARY_GRADE" = :SALARY_GRADE, "STATUS_APPOINT" = :STATUS_APPOINT, "IS_GOVT" = :IS_GOVT, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("DATE_START" = :original_DATE_START) OR ("DATE_START" IS NULL AND :original_DATE_START IS NULL)) AND (("DATE_END" = :original_DATE_END) OR ("DATE_END" IS NULL AND :original_DATE_END IS NULL)) AND (("POS_TITLE" = :original_POS_TITLE) OR ("POS_TITLE" IS NULL AND :original_POS_TITLE IS NULL)) AND (("COMP_NAME" = :original_COMP_NAME) OR ("COMP_NAME" IS NULL AND :original_COMP_NAME IS NULL)) AND (("MONTHLY_SALARY" = :original_MONTHLY_SALARY) OR ("MONTHLY_SALARY" IS NULL AND :original_MONTHLY_SALARY IS NULL)) AND (("SALARY_GRADE" = :original_SALARY_GRADE) OR ("SALARY_GRADE" IS NULL AND :original_SALARY_GRADE IS NULL)) AND (("STATUS_APPOINT" = :original_STATUS_APPOINT) OR ("STATUS_APPOINT" IS NULL AND :original_STATUS_APPOINT IS NULL)) AND (("IS_GOVT" = :original_IS_GOVT) OR ("IS_GOVT" IS NULL AND :original_IS_GOVT IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_POS_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_POS_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_COMP_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_COMP_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MONTHLY_SALARY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MONTHLY_SALARY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SALARY_GRADE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SALARY_GRADE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_STATUS_APPOINT" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_STATUS_APPOINT" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_IS_GOVT" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_IS_GOVT" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="POS_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="COMP_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="MONTHLY_SALARY" Type="String"></asp:Parameter>
            <asp:Parameter Name="SALARY_GRADE" Type="String"></asp:Parameter>
            <asp:Parameter Name="STATUS_APPOINT" Type="String"></asp:Parameter>
            <asp:Parameter Name="IS_GOVT" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="POS_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="COMP_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="MONTHLY_SALARY" Type="String"></asp:Parameter>
            <asp:Parameter Name="SALARY_GRADE" Type="String"></asp:Parameter>
            <asp:Parameter Name="STATUS_APPOINT" Type="String"></asp:Parameter>
            <asp:Parameter Name="IS_GOVT" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_POS_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_POS_TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_COMP_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_COMP_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MONTHLY_SALARY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MONTHLY_SALARY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SALARY_GRADE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SALARY_GRADE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_STATUS_APPOINT" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_STATUS_APPOINT" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_IS_GOVT" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_IS_GOVT" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceWorkIPCR" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "POD_EMP_IPCR" WHERE "ID" = :original_ID' InsertCommand='INSERT INTO "POD_EMP_IPCR" ("USER_ID", "FILE_UPLOAD", "RATING", "REMARKS") VALUES (:USER_ID, :FILE_UPLOAD, :RATING, :REMARKS)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "POD_EMP_IPCR" WHERE ("USER_ID" = :USER_ID) ORDER BY UP_DATE DESC'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="FILE_UPLOAD" Type="Object"></asp:Parameter>
            <asp:Parameter Name="RATING" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter QueryStringField="id" Name="USER_ID" Type="String"></asp:QueryStringParameter>
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
