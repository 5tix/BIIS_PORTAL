<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="take-examination.aspx.cs" Inherits="BIIS_PORTAL.exam.take_examination" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        .dxgvTable_MaterialCompact {
            border: none !important;
            box-shadow: none !important;
        }

        .dxgvTable_Material {
            border: none !important;
            box-shadow: none !important;
        }

        @media print {
            .no-print, .no-print * {
                display: none !important;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="container" >

        <dx:ASPxPanel runat="server" ID="title1" ClientInstanceName="title1">
            <PanelCollection>
                <dx:PanelContent>
                    <h4>
                        <%= Examination.EXAM_NAME %> (<%= CourseName %>)  
                    </h4>
                   
                    <%if (Request.QueryString["empName"] != null)
                        { %>
                        
                    <h5>
                        Examinee: <%= Request.QueryString["empName"] %>
                    </h5>

                    

                      <%  } %>

                     <h5>
                         <%= Examination.SCHED_TIME_START.ToString("dd MMMM yyyy hh:mm tt") + " - " + Examination.SCHED_TIME_END.ToString("dd MMMM yyyy hh:mm tt")  %>
                    </h5>
                  
                    <h5><%= Examination.EXAM_DESC %></h5>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxPanel>



        <dx:ASPxPanel runat="server" ID="ASPxPanelExamMain" ></dx:ASPxPanel>


        <dx:ASPxPanel runat="server" ID="panelRight" FixedPosition="WindowRight" Collapsible="true" ScrollBars="None"  FixedPositionOverlap="true" CssClass="no-print">
            <SettingsAdaptivity CollapseAtWindowInnerWidth="600" CollapseAtWindowInnerHeight="600" />
            <PanelCollection>
                <dx:PanelContent>
                  
                    <div id="divTimer" runat="server">
                        
                    <div>
                         <h5 class="center-align"><span style="color: " id="spanTimer2"></span></h5>
                        <h3 class="center-align"><span style="color: #ff3d00" id="spanTimer1"></span></h3>
                    </div>
                  
                        
                    <div class="">
                        <dx:ASPxBinaryImage runat="server" ID="ASPxBinaryImagePhoto" Height="200" Width="200"  ImageSizeMode="ActualSizeOrFit"></dx:ASPxBinaryImage>
                    </div>

                    </div>
  
             
                        <dx:ASPxCallbackPanel runat="server" ID="ASPxCallbackPanelAnswerChanged"  ClientInstanceName="ASPxCallbackPanelAnswerChanged" OnCallback="ASPxCallbackPanelAnswerChanged_Callback">
                            <ClientSideEvents EndCallback="function(s,e) { ASPxCallbackPanelAnswerChanged_EndCallback(s,e); }" />
                        <PanelCollection>
                            <dx:PanelContent>
                                <ul  class="collection with-header section table-of-contents" style="height:300px;overflow-y: scroll">
                                    <li class="collection-header">
                                        
                                        <h5>Questions Legend</h5>
                                    </li>
                                 
                                    <%if (!IsViewing)
                                        { %>



                                    <%for (int i = 0; i < Legends.Count; i++)
                                        {%>
                                    <li class="collection-item ">
                                        <%if (string.IsNullOrEmpty(Legends[i].ANSWERED))
                                            { %>
                                         <a style="font-weight:400"  href='<%= "#qnum" + (i + 1) %>'>#<%= (i + 1) %>   (Unanswered)</a>
                                     

                                        <%}%>
                                        <%else
                                            {%>
                                        <a style="color:#35B86B;font-weight:600""  href='<%= "#qnum" + (i + 1) %>'>#<%= (i + 1) %>   (Answered)</a>

                                        <%} %>
                                    </li>

                                    <%} %>
   
                                    <%}%>
                                    <%else
                                        { %>


                                    <%for (int i = 0; i < Legends.Count; i++)
                                        {%>
                                    <li class="collection-item ">
                                        <%if (Legends[i].POINTS_GAINED < 1)
                                            { %>
                                         <a style="font-weight:400"  href='<%= "#qnum" + (i + 1) %>'>#<%= (i + 1) %>   incorrect</a>
                                     

                                        <%}%>
                                        <%else
                                            {%>
                                        <a style="color:#35B86B;font-weight:600""  href='<%= "#qnum" + (i + 1) %>'>#<%= (i + 1) %>   correct</a>

                                        <%} %>
                                    </li>

                                    <%} %>





                                    <%} %>
                                </ul>
                            </dx:PanelContent>
                        </PanelCollection>
                    </dx:ASPxCallbackPanel>


            

                   
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxPanel>




        <br />
        <br />
        <div class="row">
            <div class="col s4"></div>
            <div class="col s4">
                <dx:ASPxButton runat="server" ID="btnSubmit" Text="Submit" AutoPostBack="false" Width="100%">
                    <ClientSideEvents Click="function(s,e) { SubmitExamination(); }" />
                </dx:ASPxButton>
            </div>
            <div class="col s4"></div>
        </div>
    </div>



    <dx:ASPxCallback ID="ASPxCallbackSubmit" ClientInstanceName="ASPxCallbackSubmit" OnCallback="ASPxCallbackSubmit_Callback" runat="server">
        <ClientSideEvents CallbackComplete="function(s,e) { Submitted(s,e); }" />
    </dx:ASPxCallback>

   




    <script>


        $(document).ready(function () {
            $('.scrollspy').scrollSpy();
        });


        function ASPxCallbackPanelAnswerChanged_EndCallback(s, e) {
            var err = s.cpError;

            if (err != null) {
                alert(err);
            }
        }

        function SubmitExamination() {
            if (confirm('Are you sure you want to submit your examination?'))
                ASPxCallbackSubmit.PerformCallback();
        }

        function Submitted(s, e) {
            alert('Examination Submitted!');
            window.location.replace("view-exam-result.aspx?examId=" + e.result);
        }

        function RefreshLegends() {
            ASPxCallbackPanelAnswerChanged.PerformCallback();
        }

        var countDownDate = new Date().getTime() + <%= TimeRemaining%> ;
        var serverTime = new Date( '<%= DateTime.Now.ToString("yyyy/MM/dd hh:mm:ss tt") %>');

        // Update the count down every 1 second
        var x = setInterval(function () {



            // Get todays date and time
            //var now = new Date().getTime();
            serverTime = new Date(serverTime.getTime() + 1000)
            var now = serverTime;


            // Find the distance between now and the count down date
            var distance = countDownDate - now;

            // Time calculations for days, hours, minutes and seconds
            var days = Math.floor(distance / (1000 * 60 * 60 * 24));
            var hours = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
            var minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
            var seconds = Math.floor((distance % (1000 * 60)) / 1000);
            var display = (days != 0) ? days + "d " : "";
            display += (hours != 0) ? hours + "h " : "";
            display += (minutes != 0) ? minutes + "m " : "";
            display += (seconds != 0) ? seconds + "s " : "";
            document.getElementById('spanTimer1').innerHTML = display;

            document.getElementById('spanTimer2').innerHTML = GetDateFormatted(serverTime);
            // If the count down is finished, write some text
            if (distance < 0) {
                clearInterval(x);
                document.getElementById('spanTimer1').innerHTML = "END";
                ASPxCallbackSubmit.PerformCallback();
            }
        }, 1000);


        function GetDateFormatted(d) {
            return d.getUTCFullYear() + "/" + (d.getMonth() + 1) + "/" + d.getDate() + " " + d.getHours() + ":" + d.getMinutes() + ":" + d.getSeconds();
        }



        $(document).ready(function () {
            $('.scrollspy').scrollSpy(scrollOffset = 300);
        });


    </script>
</asp:Content>
