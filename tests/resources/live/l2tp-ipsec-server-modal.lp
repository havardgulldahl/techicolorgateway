

 <div class="modal-header" >
  <div class="row-fluid">
    <div class="span11"><h2 class="span4"> VPN Server</h2>
            </div>
    <div class="span1"><a href="#" aria-label="Close Button" class="button btn-primary btn-close" data-dismiss="modal"><i class="icon-remove"></i></a></div>
  </div>
</div>
    

<div class="modal-body update">
  <form class="form-horizontal" method="post" action="modals/l2tp-ipsec-server-modal.lp">
  

  <fieldset>
  <legend>General</legend>
    <div class="control-group"><label class="control-label">VPN Server state</label><div class="controls"><div class="switch"><div class="switcher" textON="ON" textOFF="OFF" valOn="1" valOff="0"></div><input value="0" type="hidden" name="vpnserver_enable" id="vpnserver_enable"></div></div></div><div class="control-group"><label class="control-label">IPSec pre-shared key</label><div class="controls"><input type="text" name="ipsec_psk" value="TESTPSKTESTPSKTESTPSK" class="edit-input span3" id="ipsec_psk"></div></div><div class="control-group"><label class="control-label">Local IP</label><div class="controls"><input type="text" name="local_ip" value="192.168.1.245" class="edit-input span3" id="local_ip"></div></div><div class="control-group"><label class="control-label">Remote IP Start</label><div class="controls"><input type="text" name="remote_ip_start" value="192.168.1.246" class="edit-input span3" id="remote_ip_start"></div></div><div class="control-group"><label class="control-label">Remote IP End</label><div class="controls"><input type="text" name="remote_ip_end" value="192.168.1.253" class="edit-input span3" id="remote_ip_end"></div></div><div class="control-group"><label class="control-label">Proxy Arp</label><div class="controls"><div class="switch switchOn"><div class="switcher switcherOn" textON="ON" textOFF="OFF" valOn="1" valOff="0"></div><input value="1" type="hidden" name="proxyarp" id="proxyarp"></div></div></div>
  </fieldset>

  <fieldset>
  <legend>Users</legend>
    <div class="control-group"><table id="vpnuser" class="table table-striped" data-stateid=""><thead><tr><th scope='col'>Username</th><th scope='col'>Password</th><th scope='col'></th></tr></thead><tbody></tbody></table><center><div class="btn-group"><div id="Add new user" class="btn btn-table-new"><i class="icon-plus-sign"></i>  Add new user</div></div></center></div>
  </fieldset>
  <fieldset>
  <legend>Clients</legend>
    <div class="control-group"><table id="clientmgr" class="table table-striped" data-stateid=""><thead><tr><th scope='col'>IPAddress</th><th scope='col'>Time</th></tr></thead><tbody></tbody></table></div>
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
    
