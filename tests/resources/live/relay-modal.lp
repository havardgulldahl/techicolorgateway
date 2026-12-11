

 <div class="modal-header" >
  <div class="row-fluid">
    <div class="span11"><h2 class="span4"> DHCP Relay Setup</h2>
            </div>
    <div class="span1"><a href="#" aria-label="Close Button" class="button btn-primary btn-close" data-dismiss="modal"><i class="icon-remove"></i></a></div>
  </div>
</div>
    
<div class="modal-body update">
  
  <form class="form-horizontal" method="post" action="modals/relay-modal.lp">
  <fieldset>
    <legend>DHCP Relay</legend>
      <div class="control-group"><label class="control-label">Status</label><div class="controls"><div class="switch"><div class="switcher" textON="ON" textOFF="OFF" valOn="1" valOff="0"></div><input value="0" type="hidden" name="uciRelayStatus" id="uciRelayStatus"></div></div></div><div class="control-group"><label class="control-label">Server IP</label><div class="controls"><input type="text" name="uciRelayServerIp" value="" class="edit-input span3" id="uciRelayServerIp"></div></div><div class="control-group"><label class="control-label">Local IP</label><div class="controls"><input type="text" name="uciRelayLocalIp" value="" class="edit-input span3" id="uciRelayLocalIp"></div></div><div class="control-group"><label class="control-label">Interface</label><div class="controls"><select id="uciRelayInterface" class="span3" name="uciRelayInterface"><option value="6rd" >6rd</option><option value="wan" >wan</option><option value="iptv" >iptv</option><option value="mgmt" >mgmt</option><option value="voip" >voip</option><option value="wwan" >wwan</option><option value="eth_dk" >eth_dk</option></select></div></div><div class="alert  alert-range">When changing any parameters in this section you will need to reboot the Router to make the changes take effect. Reboot option is present in System Information Modal.</div>

  </fieldset>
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
    
