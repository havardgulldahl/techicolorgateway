 <div class="modal-header" >
  <div class="row-fluid">
    <div class="span11"><h2 class="span4"> Wireless</h2>
            <span class="modal-action">
            <span class="modal-action-advanced hide" id="Hide_Advanced_id"><i class="icon-minus-sign"></i> hide advanced</span>
            <span class="modal-action-advanced" id="Show_Advanced_id"><i class="icon-plus-sign"></i> show advanced</span>
        </span>
                </div>
    <div class="span1"><a href="#" aria-label="Close Button" class="button btn-primary btn-close" data-dismiss="modal"><i class="icon-remove"></i></a></div>
  </div>
</div>
    
<div class="modal-body update">
  <ul class="nav nav-tabs">

<li class=""><a id ="Radio" href="#" data-remote="/modals/wireless-radio-modal-newEM.lp">Radio</a></li><li class="active"><a id ="AP" href="#" data-remote="/modals/wireless-ap-modal-newEM.lp">AP</a></li><li class=""><a id ="WPS" href="#" data-remote="/modals/wireless-wps-modal-newEM.lp">WPS</a></li>

</ul>

  <style>
  .tooltip-inner {
    max-width: 100% !important;
  }
  </style>
  <form class="form-horizontal" method="post" action="&#47;modals&#47;wireless-ap-modal-newEM.lp">
    
      <div class="span2">
        <ul class="nav nav-list">
          <li class="nav-header">NETWORKS</li><li class="active"><a  id = "Wireless_Tab_1" href="#" data-remote="modals/wireless-ap-modal-newEM.lp?type=home">Home</a></li><li class=""><a  id = "Wireless_Tab_2" href="#" data-remote="modals/wireless-ap-modal-newEM.lp?type=guest">Guest</a></li>
        </ul>
      </div>
    <div class = "span6">
    
      <div id="ap_warning" class="alert  alert-warning monitor-default-show">The system is busy. Please wait before applying new changes.</div>
      <div class = "span6" id = "wirelessDivPage">
         <div style="position:relative;top:42px;left:231px;width:20px;" class="control-group"><label class="control-label">Split</label><div class="controls"><div id="split" class="switch float-right"><div class="switcher" textON="ON" textOFF="OFF" valOn="1" valOff="0"></div><input value="0" type="hidden" name="split_ssid" id="split_ssid"></div></div></div>
  <fieldset><legend>2.4 GHz and 5 GHz</legend><div class="control-group apStatecred0"><label class="control-label">State</label><div class="controls"><div class="switch statecred0 switchOn"><div class="switcher switcherOn" textON="ON" textOFF="OFF" valOn="1" valOff="0"></div><input type="hidden" name="ap_enabledcred0" id="ap_enabledcred0" class="monitor-changes" value="1"></div></div></div><div id="tod_rule_warningcred0" class="alert  alert-warning hide">Changing the State of this AP will disable any active TOD rules defined for this AP.</div><div id="disable_warningcred0" class="alert  alert-warning monitor-default-show">Disabling wireless will disable the EasyMesh network</div><div class="control-group"><label class="control-label">SSID</label><div class="controls"><input type="text" name="ssidcred0" value="TestSSID1" class="edit-input  span4" maxlength="32" id="ssidcred0"></div></div><div class="control-group broadcast_ssidcred0"><label class="control-label">Broadcast SSID</label><div class="controls"><div class="switch broadcastcred0 switchOn"><div class="switcher switcherOn" textON="ON" textOFF="OFF" valOn="1" valOff="0"></div><input type="hidden" name="ap_broadcast_ssidcred0" id="ap_broadcast_ssidcred0" class="monitor-changes" value="1"></div></div></div><div class="control-group "><label class="control-label">Security Mode</label><div class="controls"><select id="securitycred0" class="span3 monitor-changes" name="securitycred0"><option value="wpa2-psk" selected="selected">WPA2 PSK</option><option value="wpa2-psk-wpa3-sae" >WPA2 PSK WPA3 SAE</option></select></div></div><div class="control-group monitor-securitycred0 monitor-wpa-psk monitor-wpa2-psk monitor-wpa-wpa2-psk monitor-wpa2-wpa3-psk monitor-wpa3-psk monitor-wpa2-psk-wpa3-sae monitor-wpa3-sae wirelessPwdcred0"><label class="control-label">Wireless Password</label><div class="controls"><input type="password" name="wpa_pskcred0" value="testpassword123" class="edit-input  span4 password_class_input" maxlength="63" id="wpa_pskcred0"></div></div><div class="control-group monitor-securitycred0 monitor-wep monitor-wpa-psk monitor-wpa2-psk monitor-wpa-wpa2-psk wirelessPwdcred0 monitor-wpa3 monitor-wpa3-psk monitor-wpa2-wpa3 monitor-wpa2-wpa3-psk monitor-wpa2-psk-wpa3-sae monitor-wpa3-sae"><label class="control-label">Show Password</label><div class="controls"><label class="hide checkbox"><input type="checkbox" name="showpasscred0" value="_DUMMY_" checked></label><label class="checkbox inline"><input id="showpasscred0" type="checkbox" name="showpasscred0" class="no-save" value="_TRUE_" > </label></div></div></fieldset><fieldset class="acl_listcred0"><legend>Access Control List</legend><div class="control-group"><label class="control-label">ACL mode</label><div class="controls"><select id="aclmodecred0" class="span3 monitor-changes" name="acl_modecred0"><option value="disabled" selected="selected">Disabled</option><option value="unlock" >Blacklist</option><option value="lock" >Whitelist</option></select></div></div><div style="display:none;" class="control-group monitor-acl_modecred0 monitor-lock"><label class="control-label"></label><div class="controls"><span id="Address_list_Whitelistclasscred0" class="span2 simple-desc">MAC Address list is empty</span></div></div><div style="display:none;" class="control-group monitor-acl_modecred0 monitor-lock"><table id="acl_whitelistcred0" class="table table-striped" data-stateid=""><thead><tr><th scope='col'></th><th scope='col'></th></tr></thead><tbody></tbody></table><center><div class="btn-group"><div id="Add new MAC address" class="btn btn-table-new"><i class="icon-plus-sign"></i>  Add new MAC address</div></div></center></div><div style="display:none;" class="control-group monitor-acl_modecred0 monitor-unlock"><label class="control-label"></label><div class="controls"><span id="Address_list_Blacklistclasscred0" class="span2 simple-desc">MAC Address list is empty</span></div></div><div style="display:none;" class="control-group monitor-acl_modecred0 monitor-unlock"><table id="acl_blacklistcred0" class="table table-striped" data-stateid=""><thead><tr><th scope='col'></th><th scope='col'></th></tr></thead><tbody></tbody></table><center><div class="btn-group"><div id="Add new MAC address" class="btn btn-table-new"><i class="icon-plus-sign"></i>  Add new MAC address</div></div></center></div></fieldset>
    <fieldset class="qrcode advanced hide">
      <legend>QR Code</legend>
              <center>
          <div class="btn custom-handler" data-remote="modals/wireless-qrcode-modal.lp?iface=cred0&broadcastiface=cred0&ispremium=false&splitState=0&isCompatibility=nil&band6gOnly=1" data-toggle="modal">
            Generate QRCode
          </div>
        </center>
      
    </fieldset>

      </div>
    </div>
  </form>
  
</div>
     <div class="modal-footer">
      <div id="modal-no-change">
        <div id="close-config" class="btn btn-primary btn-large" data-dismiss="modal">Close</div>
      </div>
      <div id="modal-changes" class="hide">
        <div id="cancel-config" class="btn btn-large" data-dismiss="modal">Cancel</div>
        <div id="save-config" class="btn btn-primary btn-large">Save</div>
      </div>
    </div>
    
<script>
  var gettype = "home";
  var curap = "cred0";
  var acl_mode = {"ap_broadcast_ssidcred0":"1","pmfcred0":"enabled","ap_broadcast_ssidcred1":"1","acl_modecred1":"disabled","wpa_pskcred1":"testpassword123","oper_statecred1":"1","ssidcred0":"TestSSID1","acl_modecred0":"disabled","ssidcred1":"TestSSID1","oper_statecred0":"1","securitycred0":"wpa2-psk","wpa_pskcred0":"testpassword123","ap_enabledcred0":"1","ap_enabledcred1":"1","securitycred1":"wpa2-psk","pmfcred1":"enabled"};
  var current_acl_mode = {"cred0":"disabled"};
  var meshbroker_enabled = 1;
  var agentAlone = false;
  var curradio = "radio1";
  var curapList = "cred0";
  var premiumMergeFrom = "nil";
  var mainMergeFrom = "cred1";
  var radioCount = "2";
  var split_ssid = "0";
  var band6gOnly = "1";
  var helpmsg = [];
  var ap_list = ["cred0"];
  var aplists = ["cred0","cred1"];
  var wlFreq = {"cred0":"2g","cred1":"5g"};
  var activeAP = [];
  var compatibilityMode = null;
  var mergeEnable = true;
  var showWPA3NoneSecurity = false;
  var showWirelessPassword = true;
  var passwordStrength = false;
</script>
<script src="/js/wireless-ap-modal-newEM.js"></script>
