

 <div class="modal-header" >
  <div class="row-fluid">
    <div class="span11"><h2 class="span4"> Bridge ETH port 4</h2>
            </div>
    <div class="span1"><a href="#" aria-label="Close Button" class="button btn-primary btn-close" data-dismiss="modal"><i class="icon-remove"></i></a></div>
  </div>
</div>
    

<div class="modal-body update">
  <form class="form-horizontal" method="post" action="modals/dmz-modal.lp">
    

    <fieldset>
      <legend>Bridge on ETH port 4</legend>

  <text style="margin-left: 110px;">
    A bridge is an external interface to the internet, providing a public IP address to a File Server or other customer equipment<br>
  </text>
  <text style="margin-left: 110px;">
    Since this equipment is exposed to the internet, there are security risks taken when this function is enabled.<br><br>
  </text>


      <div class="control-group"><label class="control-label">Enabled</label><div class="controls"><div id="switch-dmz" class="switch"><div id="switcher-dmz" class="switcher" textON="ON" textOFF="OFF" valOn="1" valOff="0"></div><input value="0" type="hidden" name="DMZ_enabled" id="input-dmz"></div></div></div><div id="rebooting-msg" class="alert  alert-warning hide">Restarting, please wait...</div><input type="text" name="DMZ_flag" value="0" class="edit-input span3 hide" id="dmz-flag"><div class="loading-wrapper hide"><img src="/img/spinner.gif" /></div>

      <text style="margin-left: 110px;">
        When the bridge is initiated the MediaAccess Gateway will re-start<br>
      </text>

</fieldset>
  </form>
</div>
<div class="modal-footer">
  <div id="modal-no-change">
    <div id="close-config" class="btn btn-primary btn-large" data-dismiss="modal">Close</div>
  </div>
  <div id="modal-changes" class="hide">
    <div id="cancel-config" class="btn btn-large" data-dismiss="modal">Cancel</div>
    <div id="save-dmz-config" class="btn btn-primary btn-large">Save</div>
  </div>
</div>


<script src="/js/dmz-modal-min.js"></script>
