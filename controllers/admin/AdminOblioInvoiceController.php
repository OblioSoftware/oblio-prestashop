<?php

class AdminOblioInvoiceController extends ModuleAdminController
{
    /**
     * @var Oblio
     */
    public $module;

    public function init()
    {
        parent::init();
        $this->ajax = true;
    }
    
    public function displayAjax()
    {
        $id_order = (int) Tools::getValue('id_order');
        $order = new Order($id_order);
        $delete = in_array(Tools::getValue('delete-doc'), ['invoice', 'proforma'], true);
        $view = !$delete && (bool) Tools::getValue('redirect');
        if (!$id_order || !$this->module->canAccessInvoiceOrder($order, !$view)) {
            http_response_code(403);
            echo json_encode(['error' => 'Acces interzis.', 'type' => 'error', 'message' => 'Acces interzis.']);
            return;
        }
        $options = [
            'useStock'              => (int) Tools::getValue('useStock'),
            'issuer_name'           => Tools::getValue('oblio_issuer_name', null),
            'issuer_id'             => Tools::getValue('oblio_issuer_id', null),
            'deputy_name'           => Tools::getValue('oblio_deputy_name', null),
            'deputy_identity_card'  => Tools::getValue('oblio_deputy_identity_card', null),
            'deputy_auto'           => Tools::getValue('oblio_deputy_auto', null),
            'seles_agent'           => Tools::getValue('oblio_seles_agent', null),
            'mentions'              => Tools::getValue('oblio_mentions', null),
            'collect'               => Tools::getValue('collect', null),
            'docType'               => Tools::getValue('oblio_doc_type', 'invoice'),
        ];
        if ($delete) {
            $result = $this->module->deleteDoc($order, $options);
        } else {
            $result = $this->module->generateInvoice($order, $options, !$view);
            if ($view) {
                if (isset($result['link'])) {
                    Tools::redirect($result['link']);
                } elseif (!empty($result['error'])) {
                    $this->module->displayErrorApi($result['error']);
                }
                return;
            }
        }
        echo json_encode($result);
    }
    
    public function viewAccess($disable = false)
    {
        return true;
    }
}
