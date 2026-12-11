


   <div class="modal-header"  data-autorefresh='2'>
  <div class="row-fluid">
    <div class="span11"><h2 class="span4"> Diagnostics</h2>
            </div>
    <div class="span1"><a href="#" aria-label="Close Button" class="button btn-primary btn-close" data-dismiss="modal"><i class="icon-remove"></i></a></div>
  </div>
</div>
    

<div class = "modal-body update">
  <ul class="nav nav-tabs">

<li class=""><a id ="Connection" href="#" data-remote="/modals/diagnostics-connection-modal.lp">Connection</a></li><li class=""><a id ="Ping & Traceroute" href="#" data-remote="/modals/diagnostics-ping-modal.lp">Ping & Traceroute</a></li><li class="active"><a id ="Network" href="#" data-remote="/modals/diagnostics-network-modal.lp">Network</a></li><li class=""><a id ="Igmpproxy" href="#" data-remote="/modals/diagnostics-igmpproxy-modal.lp">Igmpproxy</a></li>
</ul>

  
  <form class = "form-horizontal" method = "post" action = "modals/diagnostics-network-modal.lp">
  </form>
    <fieldset id = "diagnostics-network-tab">
      <legend>Network Statistics</legend>
      <div class="control-group"><table id="networkstats" class="table table-striped"><thead><tr><th scope='col'>Interface</th><th scope='col'>Ports State</th><th scope='col'>Connected Status</th><th scope='col'>Rx Bytes</th><th scope='col'>Tx Bytes</th><th scope='col'>Rx Packets</th><th scope='col'>Tx Packets</th><th scope='col'>Rx Errors</th><th scope='col'>Tx Errors</th></tr></thead><tbody><tr><td data-title="Interface">Port 1</td><td data-title="Ports State"><div id="1" class="socket yellow socket-form"><ul><li></li><li></li><li></li><li></li><li></li><li></li><li></li><li></li></ul><p>1</p><div class="socket-light off align-right" style="opacity:.5;"></div><div class="socket-light off align-left" style="opacity:.5;"></div><div class="socket-light green align-right"></div><div class="socket-light align-left orange"></div></div></td><td data-title="Connected Status"><p class="socket-legend" id =eth0>Connected<p> <p class="socket-legend">100 Mbps</td><td data-title="Rx Bytes">1.34 GB</td><td data-title="Tx Bytes">35.74 GB</td><td data-title="Rx Packets">11969556</td><td data-title="Tx Packets">29422080</td><td data-title="Rx Errors">0</td><td data-title="Tx Errors">0</td> </tr><tr><td data-title="Interface">Port 2</td><td data-title="Ports State"><div id="2" class="socket yellow socket-form"><ul><li></li><li></li><li></li><li></li><li></li><li></li><li></li><li></li></ul><p>2</p><div class="socket-light off align-right" style="opacity:.5;"></div><div class="socket-light off align-left" style="opacity:.5;"></div><div class="socket-light green align-right"></div><div class="socket-light align-left orange"></div></div></td><td data-title="Connected Status"><p class="socket-legend" id =eth1>Connected<p> <p class="socket-legend">100 Mbps</td><td data-title="Rx Bytes">0</td><td data-title="Tx Bytes">1.14 GB</td><td data-title="Rx Packets">0</td><td data-title="Tx Packets">8337408</td><td data-title="Rx Errors">0</td><td data-title="Tx Errors">0</td> </tr><tr><td data-title="Interface">Port 3</td><td data-title="Ports State"><div id="3" class="socket yellow socket-form"><ul><li></li><li></li><li></li><li></li><li></li><li></li><li></li><li></li></ul><p>3</p><div class="socket-light off align-right" style="opacity:.5;"></div><div class="socket-light off align-left" style="opacity:.5;"></div><div class="socket-light green align-right"></div><div class="socket-light align-left green"></div></div></td><td data-title="Connected Status"><p class="socket-legend" id =eth2>Connected<p> <p class="socket-legend">1000 Mbps</td><td data-title="Rx Bytes">196.90 MB</td><td data-title="Tx Bytes">18.70 GB</td><td data-title="Rx Packets">2004636</td><td data-title="Tx Packets">22166854</td><td data-title="Rx Errors">0</td><td data-title="Tx Errors">0</td> </tr><tr><td data-title="Interface">Port 4</td><td data-title="Ports State"><div id="4" class="socket yellow socket-form"><ul><li></li><li></li><li></li><li></li><li></li><li></li><li></li><li></li></ul><p>4</p><div class="socket-light off align-right" style="opacity:.5;"></div><div class="socket-light off align-left" style="opacity:.5;"></div></div></td><td data-title="Connected Status"> <p class="socket-legend grayLight" id =eth3>Not connected<p></td><td data-title="Rx Bytes">0</td><td data-title="Tx Bytes">0</td><td data-title="Rx Packets">0</td><td data-title="Tx Packets">0</td><td data-title="Rx Errors">0</td><td data-title="Tx Errors">0</td> </tr><tr><td data-title="Interface">Port 5</td><td data-title="Ports State"><div id="5" class="socket red socket-form"><ul><li></li><li></li><li></li><li></li><li></li><li></li><li></li><li></li></ul><p>5</p><div class="socket-light off align-right" style="opacity:.5;"></div><div class="socket-light off align-left" style="opacity:.5;"></div><div class="socket-light green align-right"></div></div></td><td data-title="Connected Status"><p class="socket-legend" id =eth4>Connected<p> <p class="socket-legend">2500 Mbps</td><td data-title="Rx Bytes">600.52 GB</td><td data-title="Tx Bytes">52.47 GB</td><td data-title="Rx Packets">493659940</td><td data-title="Tx Packets">200883274</td><td data-title="Rx Errors">37</td><td data-title="Tx Errors">0</td> </tr><tr><td data-title="Interface">WiFi-2.4GHz</td><td data-title="Ports State"></td><td data-title="Connected Status"><p class="socket-legend" id =wl1>Connected<p> </td><td data-title="Rx Bytes">470.68 MB</td><td data-title="Tx Bytes">3.82 GB</td><td data-title="Rx Packets">2771284</td><td data-title="Tx Packets">10616422</td><td data-title="Rx Errors">0</td><td data-title="Tx Errors">0</td> </tr><tr><td data-title="Interface">WiFi-5GHz</td><td data-title="Ports State"></td><td data-title="Connected Status"><p class="socket-legend" id =wl0>Connected<p> </td><td data-title="Rx Bytes">7.94 GB</td><td data-title="Tx Bytes">109.20 GB</td><td data-title="Rx Packets">42260126</td><td data-title="Tx Packets">92930147</td><td data-title="Rx Errors">0</td><td data-title="Tx Errors">0</td> </tr></tbody></table></div>
      <center>
        <div id="Reset Stats" class="btn" data-name="stats_reset" data-value="RESET"><i class="icon-bolt"></i>  Reset Stats</div>
      </center>
  </fieldset>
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
    
