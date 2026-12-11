

<form class = "form-horizontal" method = "post" action = "modals/internet-modal.lp">
 <div class="modal-header" >
  <div class="row-fluid">
    <div class="span11"><h2 class="span4"> Internet Access</h2>
    <span class="modal-action"><span class="modal-action-refresh" id="Refresh_id"><i class="icon-refresh"></i> refresh data</span></span>        <span class="modal-action">
            <span class="modal-action-advanced hide" id="Hide_Advanced_id"><i class="icon-minus-sign"></i> hide advanced</span>
            <span class="modal-action-advanced" id="Show_Advanced_id"><i class="icon-plus-sign"></i> show advanced</span>
        </span>
                </div>
    <div class="span1"><a href="#" aria-label="Close Button" class="button btn-primary btn-close" data-dismiss="modal"><i class="icon-remove"></i></a></div>
  </div>
</div>
    
<div class="modal-body update">
<ul class="nav nav-tabs"><li class="active"><a id="IPv4 Configuration" href="#" data-remote="modals&#47;internet-modal.lp">IPv4 Configuration</a></li><li ><a id="IPv6 Configuration" href="#" data-remote="modals&#47;internet-ex-modal.lp">IPv6 Configuration</a></li></ul><ul class="nav nav-tabs"><li class="active"><a id="Configuration" href="#" data-remote="modals&#47;internet-dhcp-routed.lp">Configuration</a></li></ul>
<form class = "form-horizontal" method = "post" action = "modals/internet-dhcp-routed.lp">
<fieldset>
<legend>DHCP connection</legend>
</fieldset>
<fieldset>
<legend>Status</legend>
   <div class="control-group"><label class="control-label">Status</label><div id="wan_status" class="controls" data-ajaxrefresh="5"><span class="simple-desc"><div id="DHCP_Status_LED" class="light green"></div>Connected</span></div></div>
</fieldset>
<fieldset>
<legend>Configuration</legend>
<div class="control-group"><label class="control-label">IPv4 address</label><div class="controls"><span id="ipaddr" class="span2 simple-desc" data-ajaxrefresh="5">203.0.113.150</span></div></div><div class="control-group"><label class="control-label">Gateway</label><div class="controls"><span id="nexthop" class="span2 simple-desc" data-ajaxrefresh="5">203.0.113.149</span></div></div><div class="control-group"><label class="control-label">DNS Servers</label><div class="controls"><span id="dns" class="span2 simple-desc" data-ajaxrefresh="5">198.51.100.184,198.51.100.185</span></div></div><div class="control-group"><label class="control-label">IPv6 address</label><div class="controls"><span id="ip6addr" class="span2 simple-desc" data-ajaxrefresh="5">2001:db8:0:1::1</span></div></div><div class="control-group"><label class="control-label">IPv6 GUA</label><div class="controls"><span id="ipv6gua" class="span2 simple-desc" data-ajaxrefresh="5">2001:db8:0:1::1&#47;128</span></div></div><div class="control-group"><label class="control-label">IPv6 Prefix</label><div class="controls"><span id="ip6prefix" class="span2 simple-desc" data-ajaxrefresh="5">2001:db8:0:1::2&#47;64</span></div></div><div class="control-group"><label class="control-label">IPv6 DNS</label><div class="controls"><span id="dnsv6" class="span2 simple-desc" data-ajaxrefresh="5">2001:db8:0:1::3,2001:db8:0:1::4</span></div></div><div class="control-group"><label class="control-label">Lease obtained</label><div class="controls"><span id="leaseobtained" class="span2 simple-desc" data-ajaxrefresh="5">2026-12-12 00:35:35</span></div></div><div class="control-group"><label class="control-label">Lease expires</label><div class="controls"><span id="leaseexpires" class="span2 simple-desc" data-ajaxrefresh="5">2026-12-12 00:55:35</span></div></div><div class="control-group advanced hide"><label class="control-label">Release and Renew</label><div class="controls"><div id="btn-dhcp-release-renew" class="btn custom-handler"><i class="icon-refresh"></i>  Release and Renew</div></div></div>
</fieldset>
<fieldset class = "advanced hide">
  <legend>DHCP statistics</legend>
  <div class="control-group"><label class="control-label">Discard Packets</label><div class="controls"><span id="Discard Packets" class="span2 simple-desc"><i class="icon-upload icon-large gray"></i> 0 Pkd <i class="icon-download icon-large gray"></i> 0 Pkd</span></div></div><div class="control-group"><label class="control-label">Broadcast Packets</label><div class="controls"><span id="Broadcast Packets" class="span2 simple-desc"><i class="icon-upload icon-large gray"></i> 14542 Pkd <i class="icon-download icon-large gray"></i> 0 Pkd</span></div></div><div class="control-group"><label class="control-label">Multicast Packets</label><div class="controls"><span id="Multicast Packets" class="span2 simple-desc"><i class="icon-upload icon-large gray"></i> 888 Pkd <i class="icon-download icon-large gray"></i> 1517 Pkd</span></div></div><div class="control-group"><label class="control-label">Unicast Packets</label><div class="controls"><span id="Unicast Packets" class="span2 simple-desc"><i class="icon-upload icon-large gray"></i> 82697591 Pkd <i class="icon-download icon-large gray"></i> 214049564 Pkd</span></div></div><div class="control-group"><label class="control-label">Packets</label><div class="controls"><span id="Packets" class="span2 simple-desc"><i class="icon-upload icon-large gray"></i> 82713021 Pkd <i class="icon-download icon-large gray"></i> 214051081 Pkd</span></div></div><div class="control-group"><label class="control-label">Errors</label><div class="controls"><span id="Errors" class="span2 simple-desc"><i class="icon-upload icon-large gray"></i> 0 Pkd <i class="icon-download icon-large gray"></i> 0 Pkd</span></div></div><div class="control-group"><label class="control-label">Bytes</label><div class="controls"><span id="Bytes" class="span2 simple-desc"><i class="icon-upload icon-large gray"></i> 22378732894 Bytes <i class="icon-download icon-large gray"></i> 271342014515 Bytes</span></div></div><div class="control-group"><label class="control-label">Unknown Proto Packets</label><div class="controls"><span id="Unknown Proto Packets" class="span2 simple-desc"><i class="icon-download icon-large gray"></i> 0 Pkd</span></div></div>
</fieldset>
</form>
</div>
<script>
var primary = "nil";
var secondary = "nil";
var dnsEntries = null;
</script>
<script src="/js/internet-routed-settings-min.js"></script>
<script src="/js/internet-dns-min.js"></script>
     <div class="modal-footer">
      <div id="modal-no-change">
        <div id="close-config" class="btn btn-primary btn-large" data-dismiss="modal">Close</div>
      </div>
      <div id="modal-changes" class="hide">
        <div id="cancel-config" class="btn btn-large" data-dismiss="modal">Cancel</div>
        <div id="save-config" class="btn btn-primary btn-large">Save</div>
      </div>
    </div>
    

</form>

