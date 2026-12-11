

 <div class="modal-header" >
  <div class="row-fluid">
    <div class="span11"><h2 class="span4"> Broadband</h2>
    <span class="modal-action"><span class="modal-action-refresh" id="Refresh_id"><i class="icon-refresh"></i> refresh data</span></span>        </div>
    <div class="span1"><a href="#" aria-label="Close Button" class="button btn-primary btn-close" data-dismiss="modal"><i class="icon-remove"></i></a></div>
  </div>
</div>
    
  <div class = "modal-body update">
  
    <form class = "form-horizontal" method = "post" action = "modals/broadband-modal.lp">
      <div id="status_info"></div>
    

<fieldset>
  <legend>Physical link status</legend>
  <div class="control-group"><label class="control-label">Status</label><div class="controls"><span class="simple-desc"><div class="light green"></div>Ethernet connected</span></div></div><div class="control-group"><label class="control-label">Speed</label><div class="controls"><span id="Speed" class="span2 simple-desc">2500 Mbps</span></div></div>
</fieldset>


<fieldset>
  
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
    

<script>
$("#status_info").html('');
</script>
