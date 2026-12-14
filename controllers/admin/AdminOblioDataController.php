<?php

class AdminOblioDataController extends ModuleAdminController
{
    /**
     * @var Oblio
     */
    public $module;

    public function init()
    {
        parent::init();
        $this->bootstrap = true;
        if (Tools::getValue('action')) {
            $this->ajax = true;
            $this->json = true;
        }
    }
    
    public function initContent()
    {
        parent::initContent();
        srand((int) substr(preg_replace('/[a-z]/i', '', md5(_PS_BASE_URL_)), 0, 8));
        $minute = rand(0, 59); // fixed for this domain
        srand(time());
		$this->context->smarty->assign(array(
			'btnName'       => 'Sincronizare',
			'cron_minute'   => $minute,
			'oblio_data_url' => $this->module->getAdminActionLink('AdminOblioData'),
		));
		$this->setTemplate('view.tpl');
    }
    
    public function displayAjax()
    {
        $this->module->handleAdminDataRequest();
    }
}
