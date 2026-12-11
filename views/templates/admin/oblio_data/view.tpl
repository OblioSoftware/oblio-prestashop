
<div id="oblio_message" data-ajax-url="{$link->getAdminLink('AdminOblioData')|escape:'html':'UTF-8'}&amp;action=ajax&amp;ajax=true"></div>

<div class="panel">
    <div class="panel-heading">Sincronizare manuala</div>
    <p>Sincronizarea manuala iti permite sa sincronizezi stocul imediat.</p>
    <p>Daca folosesti sincronizarea automata folosind Cron Jobs, stocul se actualizeaza automat la fiecare ora.</p>
    <a id="oblio_update_stock" class="btn btn-default" href="">
      <i class="icon-file"></i>
      {$btnName}
    </a>
</div>

<div class="panel">
    <div class="panel-heading">Sincronizare folosind Cron Jobs</div>
    <div class="panel-body">
        <p>Pentru a sincroniza stocul in fiecare ora adaugati comanda urmatoare in Crontab:</p>
        <pre>{$cron_minute} * * * * php "{$smarty.const._PS_ROOT_DIR_|escape:'html':'UTF-8'}/modules/oblio/cron.php"</pre>
    </div>
</div>

<div class="panel">
    <div class="panel-heading">Generare coduri de referinta automate</div>
    <a id="oblio_generate_reference" class="btn btn-default" href="">
      <i class="icon-file"></i>
      Generare coduri de referinta
    </a>
</div>

<div class="panel">
    <div class="panel-heading">Export stoc initial csv</div>
    <a id="oblio_export" class="btn btn-default" href="{$link->getAdminLink('AdminOblioData')|escape:'html':'UTF-8'}&amp;action=ajax&amp;ajax=true&amp;type=export">
      <i class="icon-file"></i>
      Export
    </a>
</div>

<script type="text/javascript">
"use strict";
{literal}
$(document).ready(function() {
    var ajaxLink = $('#oblio_message').attr('data-ajax-url');
    $('#oblio_update_stock').click(function(e) {
        var self = $(this);
        self.find('i').attr('class', 'icon-circle-o-notch icon-spin');
        e.preventDefault();
        $.ajax({
            url: ajaxLink,
            dataType: 'json',
            success: function(data) {
                if (data[1]) {
                    addMessage(data[1], 'danger');
                } else {
                    addMessage(`Au fost importate ${data[0]} produse`, 'success');
                }
                self.find('i').attr('class', 'icon-file');
            }
        });
    });
    
    $('#oblio_generate_reference').click(function(e) {
        var self = $(this);
        self.find('i').attr('class', 'icon-circle-o-notch icon-spin');
        e.preventDefault();
        $.ajax({
            url: ajaxLink + '&type=generate_reference',
            dataType: 'json',
            success: function(data) {
                if (data[1]) {
                    addMessage(data[1], 'danger');
                } else {
                    addMessage('Au fost genarate codurile de referinta lipsa', 'success');
                }
                self.find('i').attr('class', 'icon-file');
            }
        });
    });
    
    function addMessage(message, type) {
        var alert = $('<div class="alert alert-dismissible" role="alert"></div>')
            .addClass('alert-' + type)
            .append('<button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>')
            .append(document.createTextNode(message));
        $('#oblio_message').empty().append(alert);
    }
});
{/literal}
</script>
