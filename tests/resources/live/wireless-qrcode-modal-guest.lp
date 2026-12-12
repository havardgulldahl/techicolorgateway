

 <div class="modal-header" >
  <div class="row-fluid">
    <div class="span11"><h2 class="span4"> Wi-Fi QR Code</h2>
            </div>
    <div class="span1"><a href="#" aria-label="Close Button" class="button btn-primary btn-close" data-dismiss="modal"><i class="icon-remove"></i></a></div>
  </div>
</div>
    

<div class="modal-body update">
  <form class="form-horizontal" method="post" action="modals/wireless-qrcode-modal.lp">
   <fieldset>
        <center>
            <div id="qrcode"></div>
        <center>
    </fieldset>
  </form>
</div>

<div class="modal-footer">
  <div id="btn-close" class="btn btn-primary btn-large">Close</div>
  <div id="btn-to-print" class="btn btn-primary btn-large">Print</div>
</div>

<script src="/js/qrcode-min.js"></script>
<script>
  var wlanconfstr = "WIFI:T:WPA;S:TestGuest;P:guestpassword123;H:false;;";
  var getiface = "cred3";
  var ssid = "TestGuest";
  var password = "guestpassword123";
  var freq = "2.4GHz";
  var currentType = "guest";
  var split_ssid = "0";
  var home_compatibility = "nil";
  var band6gOnly = "1";
  var radioCount = "2";
  var isPremium = "false";
</script>
<script src="/js/wireless-qrcode-modal-min.js"></script>
