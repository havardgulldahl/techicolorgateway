


   <div class="modal-header" >
  <div class="row-fluid">
    <div class="span11"><h2 class="span4"> Parental Controls</h2>
            </div>
    <div class="span1"><a href="#" aria-label="Close Button" class="button btn-primary btn-close" data-dismiss="modal"><i class="icon-remove"></i></a></div>
  </div>
</div>
    


<div class="modal-body update">
<ul class="nav nav-tabs">

<li class="active"><a id ="Parental Control" href="#" data-remote="/modals/parental-modal.lp">Parental Control</a></li><li class=""><a id ="Access Control" href="#" data-remote="/modals/tod-modal.lp">Access Control</a></li>

</ul>


  <form class="form-horizontal" method="post" action="modals/parental-modal.lp">
  <div class="siteblock" id = "siteblock">
  <legend>Site Blocking</legend>
  <div class="control-group"><label class="control-label">Enabled</label><div class="controls"><div class="switch"><div class="switcher" textON="ON" textOFF="OFF" valOn="1" valOff="0"></div><input value="0" type="hidden" name="sitesEnabled" id="sitesEnabled"></div></div></div><div id="exporting-msg" class="alert  alert-info">Note:Parental control url filter will block all the webpages related to the given domain name.</div><div class="control-group"><table id="URLfilter" class="table table-striped" data-stateid=""><thead><tr><th scope='col'>MAC Address</th><th scope='col'>Site</th><th scope='col'>Device</th><th scope='col'></th></tr></thead><tbody></tbody></table><center><div class="btn-group"><div id="Add New Site" class="btn btn-table-new"><i class="icon-plus-sign"></i>  Add New Site</div></div></center></div>
   </div>
  
      <div id="smartwifiinfo"  class="alert hide">Your Smart Wi-Fi service is active and managing your existing Wi-Fi and Parental Control settings. You can override your Wi-Fi and Parental settings in the Smart Wi-Fi App.</div>
  
  </form>
</div>

<script type='text/javascript'>
var smartwifivalue = "1";
var smartwifiphasevalue = "nil";
var smartWifiMsg = "Your Smart Wi-Fi service is active and managing your existing Wi-Fi and Parental Control settings. You can override your Wi-Fi and Parental settings in the Smart Wi-Fi App.";
var addOptionId = 'Add New Site'
if($("#device").val() == "all")
   $('#devicesMac').attr('disabled', true);
$("[name ='devicesMac']").change(function () {
  if ((this.value) == "custom") {
    $(this).replaceWith($('<input/>',{'type':'text', 'id':'devicesMac', 'name':'devicesMac'}));
  }
});

function sitesEnabled() {
  if ($("#sitesEnabled").val() == 0) {
    $('#URLfilter').hide();
    $("[id='"+addOptionId+"']").hide();
  } else {
    $('#URLfilter').show();
    $("[id='"+addOptionId+"']").show();
  }
}

$('.switch').change(function(){
  if ($("#sitesEnabled").val() == 0) {
    sitesEnabled();
  }
});

sitesEnabled();

$("[name ='device']").change(function () {
  if($("#device").val() == "all"){
    $('#devicesMac, #leaseMac').attr('disabled', true).attr('readonly');
  }
  else
    $('#devicesMac, #leaseMac').attr('disabled', false).removeAttr('readonly');
});
var textMac = "nil";
if ($("[name ='devicesMac']").hasClass("error")){
 $("[name ='devicesMac']").prepend(new Option(textMac, textMac, true, true));
};

function getSmartWifiStatus(){
$.get("/modals/parental-modal.lp?action=smartwifi",function(data){
  if (data.current_state == "1" && data.current_phase == "2"){
     $("#siteblock").addClass("hide");
     $("#smartwifiinfo").removeClass("hide");
     $("#save-config").prop("disabled",true);
     $('#save-config').prop('title', smartWifiMsg);
  }
  if (data.current_state == "0" || (data.current_state == "1" && data.current_phase == "1")){
     $("#siteblock").removeClass("hide");
     $("#smartwifiinfo").addClass("hide");
  }
});
}


 if (smartwifivalue == "1" && smartwifivalue != "nil" && smartwifiphasevalue == "2" && smartwifiphasevalue != "nil"){
 $("#siteblock").addClass("hide");
 $("#smartwifiinfo").removeClass("hide");
 }
 setInterval(getSmartWifiStatus, 3000);


</script>

     <div class="modal-footer">
      <div id="modal-no-change">
        <div id="close-config" class="btn btn-primary btn-large" data-dismiss="modal">Close</div>
      </div>
      <div id="modal-changes" class="hide">
        <div id="cancel-config" class="btn btn-large" data-dismiss="modal">Cancel</div>
        <div id="save-config" class="btn btn-primary btn-large">Save</div>
      </div>
    </div>
    
