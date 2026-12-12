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
  <form class="form-horizontal" method="post" action="&#47;modals&#47;wireless-ap-modal-newEM.lp?type=guest">
    
      <div class="span2">
        <ul class="nav nav-list">
          <li class="nav-header">NETWORKS</li><li class=""><a  id = "Wireless_Tab_1" href="#" data-remote="modals/wireless-ap-modal-newEM.lp?type=home">Home</a></li><li class="active"><a  id = "Wireless_Tab_2" href="#" data-remote="modals/wireless-ap-modal-newEM.lp?type=guest">Guest</a></li>
        </ul>
      </div>
    <div class = "span6">
    
      <div id="ap_warning" class="alert  alert-warning monitor-default-show">The system is busy. Please wait before applying new changes.</div>
      <div class = "span6" id = "wirelessDivPage">
         
  <fieldset><legend>2.4 GHz and 5 GHz</legend><div class="control-group apStatecred3"><label class="control-label">State</label><div class="controls"><div class="switch statecred3 switchOn"><div class="switcher switcherOn" textON="ON" textOFF="OFF" valOn="1" valOff="0"></div><input type="hidden" name="ap_enabledcred3" id="ap_enabledcred3" class="monitor-changes" value="1"></div></div></div><div id="tod_rule_warningcred3" class="alert  alert-warning hide">Changing the State of this AP will disable any active TOD rules defined for this AP.</div><div class="control-group"><label class="control-label">SSID</label><div class="controls"><input type="text" name="ssidcred3" value="TestGuest" class="edit-input  span4" maxlength="32" id="ssidcred3"></div></div><div class="control-group broadcast_ssidcred3"><label class="control-label">Broadcast SSID</label><div class="controls"><div class="switch broadcastcred3 switchOn"><div class="switcher switcherOn" textON="ON" textOFF="OFF" valOn="1" valOff="0"></div><input type="hidden" name="ap_broadcast_ssidcred3" id="ap_broadcast_ssidcred3" class="monitor-changes" value="1"></div></div></div><div class="control-group "><label class="control-label">Security Mode</label><div class="controls"><select id="securitycred3" class="span3 monitor-changes" name="securitycred3"><option value="wpa2-psk" selected="selected">WPA2 PSK</option><option value="wpa2-psk-wpa3-sae" >WPA2 PSK WPA3 SAE</option></select></div></div><div class="control-group monitor-securitycred3 monitor-wpa-psk monitor-wpa2-psk monitor-wpa-wpa2-psk monitor-wpa2-wpa3-psk monitor-wpa3-psk monitor-wpa2-psk-wpa3-sae monitor-wpa3-sae wirelessPwdcred3"><label class="control-label">Wireless Password</label><div class="controls"><input type="password" name="wpa_pskcred3" value="guestpassword123" class="edit-input  span4 password_class_input" maxlength="63" id="wpa_pskcred3"></div></div><div class="control-group monitor-securitycred3 monitor-wep monitor-wpa-psk monitor-wpa2-psk monitor-wpa-wpa2-psk wirelessPwdcred3 monitor-wpa3 monitor-wpa3-psk monitor-wpa2-wpa3 monitor-wpa2-wpa3-psk monitor-wpa2-psk-wpa3-sae monitor-wpa3-sae"><label class="control-label">Show Password</label><div class="controls"><label class="hide checkbox"><input type="checkbox" name="showpasscred3" value="_DUMMY_" checked></label><label class="checkbox inline"><input id="showpasscred3" type="checkbox" name="showpasscred3" class="no-save" value="_TRUE_" > </label></div></div></fieldset><fieldset class="acl_listcred3"><legend>Access Control List</legend><div class="control-group"><label class="control-label">ACL mode</label><div class="controls"><select id="aclmodecred3" class="span3 monitor-changes" name="acl_modecred3"><option value="disabled" selected="selected">Disabled</option><option value="unlock" >Blacklist</option><option value="lock" >Whitelist</option></select></div></div><div style="display:none;" class="control-group monitor-acl_modecred3 monitor-lock"><label class="control-label"></label><div class="controls"><span id="Address_list_Whitelistclasscred3" class="span2 simple-desc">MAC Address list is empty</span></div></div><div style="display:none;" class="control-group monitor-acl_modecred3 monitor-lock"><table id="acl_whitelistcred3" class="table table-striped" data-stateid=""><thead><tr><th scope='col'></th><th scope='col'></th></tr></thead><tbody></tbody></table><center><div class="btn-group"><div id="Add new MAC address" class="btn btn-table-new"><i class="icon-plus-sign"></i>  Add new MAC address</div></div></center></div><div style="display:none;" class="control-group monitor-acl_modecred3 monitor-unlock"><label class="control-label"></label><div class="controls"><span id="Address_list_Blacklistclasscred3" class="span2 simple-desc">MAC Address list is empty</span></div></div><div style="display:none;" class="control-group monitor-acl_modecred3 monitor-unlock"><table id="acl_blacklistcred3" class="table table-striped" data-stateid=""><thead><tr><th scope='col'></th><th scope='col'></th></tr></thead><tbody></tbody></table><center><div class="btn-group"><div id="Add new MAC address" class="btn btn-table-new"><i class="icon-plus-sign"></i>  Add new MAC address</div></div></center></div></fieldset>
    <fieldset class="qrcode advanced hide">
      <legend>QR Code</legend>
              <center>
          <div class="btn custom-handler" data-remote="modals/wireless-qrcode-modal.lp?iface=cred3&broadcastiface=cred3&ispremium=false&splitState=0&isCompatibility=nil&band6gOnly=1" data-toggle="modal">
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
  var gettype = "guest";
  var curap = "cred3";
  var acl_mode = {"ap_broadcast_ssidcred4":"1","ssidcred4":"TestGuest","ssidcred3":"TestGuest","securitycred4":"wpa2-psk","securitycred3":"wpa2-psk","pmfcred4":"enabled","wpa_pskcred3":"guestpassword123","ap_broadcast_ssidcred3":"1","ap_enabledcred3":"1","oper_statecred3":"1","wpa_pskcred4":"guestpassword123","ap_enabledcred4":"1","pmfcred3":"enabled","acl_modecred4":"disabled","acl_modecred3":"disabled","oper_statecred4":"1"};
  var current_acl_mode = {"cred3":"disabled"};
  var meshbroker_enabled = 1;
  var agentAlone = false;
  var curradio = "radio1";
  var curapList = "cred3";
  var premiumMergeFrom = "nil";
  var mainMergeFrom = "wl1";
  var radioCount = "2";
  var split_ssid = "0";
  var band6gOnly = "1";
  var helpmsg = [];
  var ap_list = ["cred3"];
  var aplists = ["cred3","cred4"];
  var wlFreq = {"cred3":"2g","cred4":"5g"};
  var activeAP = [];
  var compatibilityMode = null;
  var mergeEnable = true;
  var showWPA3NoneSecurity = false;
  var showWirelessPassword = true;
  var passwordStrength = false;
</script>
<script src="/js/wireless-ap-modal-newEM.js"></script>
