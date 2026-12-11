{if $oblio["`$oblioDocType`_series"] && $oblio["`$oblioDocType`_number"]}
    <a id="oblio_{$oblioDocType}_button_view" class="btn btn-default btn-outline-secondary" href="{$oblio_invoice_url|escape:'html':'UTF-8'}&amp;oblio_doc_type={$oblioDocType}&amp;id_order={$id_order}&amp;redirect=1&amp;ajax=true" target="_blank">
      <i class="icon-file"></i>
      <span>Vezi {$oblioDocName} {$oblio["`$oblioDocType`_series"]|escape:'html':'UTF-8'} {$oblio["`$oblioDocType`_number"]|escape:'html':'UTF-8'}</span>
    </a>
{else}
    <a id="oblio_{$oblioDocType}_button" class="btn btn-default btn-outline-secondary oblio-generate-{$oblioDocType}" href="{$oblio_invoice_url|escape:'html':'UTF-8'}&amp;oblio_doc_type={$oblioDocType}&amp;id_order={$id_order}&amp;useStock={if $oblio.has_stock_active && $oblioDocType!='proforma'}1{else}0{/if}" target="_blank">
      <i class="icon-file"></i>
      <span>Emite {$oblioDocName} cu Oblio</span>
    </a>
    {if $oblio.has_stock_active && $oblioDocType!='proforma'}
    <a id="oblio_{$oblioDocType}_button_no_stock" class="btn btn-default btn-outline-secondary oblio-generate-{$oblioDocType}" href="{$oblio_invoice_url|escape:'html':'UTF-8'}&amp;oblio_doc_type={$oblioDocType}&amp;id_order={$id_order}" target="_blank">
      <i class="icon-file"></i>
      <span>Emite {$oblioDocName} cu Oblio fara descarcare</span>
    </a>
    {/if}
{/if}
<a class="btn btn-danger oblio-delete-{$oblioDocType}-btn hidden" href="{$oblio_invoice_url|escape:'html':'UTF-8'}&amp;id_order={$id_order}&amp;delete-doc={$oblioDocType}">
    <i class="icon-minus-sign"></i> Sterge {$oblioDocName}
</a>

{literal}
<style type="text/css">
body.page-is-loading * {cursor:wait!important;}
.oblio-form-horizontal {margin:15px 0 0;}
.hidden {display:none;}
</style>
<script type="text/javascript">
"use strict";
(function($) {
    $(document).ready(function() {
        var buttons = $('.oblio-generate-{/literal}{$oblioDocType}{literal}'),
            message = $('.oblio-response'),
            deleteButton = $('.oblio-delete-{/literal}{$oblioDocType}{literal}-btn');

        function showMessage(text, type) {
            var alert = $('<div class="alert alert-dismissible" role="alert"></div>')
                .addClass('alert-' + type)
                .append('<button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>')
                .append(document.createTextNode(text));
            message.empty().append(alert);
        }

        function showRequestError(xhr) {
            showMessage(xhr.status === 403 ? 'Acces interzis.' : 'Operatiunea Oblio nu a putut fi finalizata.', 'danger');
        }

        buttons.click(function(e) {
            var self = $(this), postData = {};
            if (self.hasClass('disabled')) {
                return false;
            }
            if (!self.hasClass('oblio-generate-{/literal}{$oblioDocType}{literal}')) {
                return true;
            }
            
            e.preventDefault();
            self.addClass('disabled');
            $(document.body).addClass('page-is-loading');
            
            $('.oblio-option').each(function() {
                var th = $(this);
                postData[th.attr('name')] = th.val();
            });
            
            jQuery.ajax({
                method: 'POST',
                dataType: 'json',
                url: self.attr('href') + '&ajax=true',
                data: postData,
                error: showRequestError,
                complete: function() {
                    self.removeClass('disabled');
                    $(document.body).removeClass('page-is-loading');
                },
                success: function(response) {
                    if ('link' in response) {
                        buttons
                            .not(self)
                            .hide()
                        self
                            .attr('href', response.link)
                            .removeClass('oblio-generate-{/literal}{$oblioDocType}{literal}')
                            .text(`Vezi {/literal}{$oblioDocType}{literal} ${response.seriesName} ${response.number}`);
                        showMessage('{/literal}{$oblioDocName|ucfirst}{literal} a fost emisa', 'success');
                        
                        $('.oblio-options-btn, .oblio-form-horizontal').addClass('hidden');
                        deleteButton.removeClass('hidden');
                    } else if ('error' in response) {
                        showMessage(response.error, 'danger');
                    } else {
                        message.empty();
                    }
                }
            });
        });
        
        deleteButton.click(function(e) {
            var self = $(this);
            if (self.hasClass('disabled')) {
                return false;
            }
            e.preventDefault();
            self.addClass('disabled');
            jQuery.ajax({
                method: 'POST',
                dataType: 'json',
                url: self.attr('href') + '&ajax=true',
                data: {},
                error: showRequestError,
                complete: function() {
                    self.removeClass('disabled');
                },
                success: function(response) {
                    if (response.type == 'success') {
                        location.reload();
                    } else {
                        showMessage(response.message, 'danger');
                    }
                }
            });
        });
        
        {/literal}
        {if $oblio["`$oblioDocType`_is_last"]}
        deleteButton.removeClass('hidden');
        {/if}
        {literal}
    });
})(jQuery);
</script>
{/literal}
