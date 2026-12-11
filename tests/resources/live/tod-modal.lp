


   <div class="modal-header" >
  <div class="row-fluid">
    <div class="span11"><h2 class="span4"> Time of Day</h2>
            </div>
    <div class="span1"><a href="#" aria-label="Close Button" class="button btn-primary btn-close" data-dismiss="modal"><i class="icon-remove"></i></a></div>
  </div>
</div>
    



<div class="modal-body update">

<ul class="nav nav-tabs">

<li class=""><a id ="Parental Control" href="#" data-remote="/modals/parental-modal.lp">Parental Control</a></li><li class="active"><a id ="Access Control" href="#" data-remote="/modals/tod-modal.lp">Access Control</a></li>

</ul>


  <form class="form-horizontal" method="post" action="/modals/tod-modal.lp">
    <legend>Time of day access control</legend>
    <div class="control-group"><table id="tod" class="table table-striped" data-stateid=""><thead><tr><th scope='col'>Status</th><th scope='col'>Hostname</th><th scope='col'>Start Time</th><th scope='col'>Stop Time</th><th scope='col'>Mode</th><th scope='col'>Day of week</th><th scope='col'></th><th scope='col'></th></tr></thead><tbody></tbody></table><center><div class="btn-group"><div id="Add New Rule" class="btn btn-table-new"><i class="icon-plus-sign"></i>  Add New Rule</div></div></center></div>
    
  </form>
</div>

<script type="text/javascript">
  var setText = "Set";
  var cancelText = "Cancel";
</script>
<script src="/js/tod-modal-min.js"></script>
     <div class="modal-footer">
      <div id="modal-no-change">
        <div id="close-config" class="btn btn-primary btn-large" data-dismiss="modal">Close</div>
      </div>
      <div id="modal-changes" class="hide">
        <div id="cancel-config" class="btn btn-large" data-dismiss="modal">Cancel</div>
        <div id="save-config" class="btn btn-primary btn-large">Save</div>
      </div>
    </div>
    
