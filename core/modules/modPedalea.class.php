<?php
/**
 * Módulo Pedalea — cambios propios de Pedalea, S.L. (empresa ficticia del curso MF1214_3).
 * Añade a los terceros el campo «Nº de socio del club».
 */
include_once DOL_DOCUMENT_ROOT.'/core/modules/DolibarrModules.class.php';

class modPedalea extends DolibarrModules
{
	public function __construct($db)
	{
		$this->db = $db;
		$this->numero = 500100;
		$this->rights_class = 'pedalea';
		$this->family = 'crm';
		$this->module_position = '90';
		$this->name = 'Pedalea';
		$this->description = 'Campos propios de Pedalea, S.L.';
		$this->version = '1.0.0'
		$this->const_name = 'MAIN_MODULE_PEDALEA';
		$this->picto = 'generic';
		$this->depends = array('modSociete');
		$this->need_dolibarr_version = array(24, 0);
		$this->phpmin = array(8, 1);
	}

	public function init($options = '')
	{
		include_once DOL_DOCUMENT_ROOT.'/core/class/extrafields.class.php';
		$extrafields = new ExtraFields($this->db);
		$extrafields->addExtraField('pedalea_socio', 'Nº de socio del club', 'varchar', 100, 20, 'societe', 0, 0, '', '', 1, '', '1');
		return $this->_init(array(), $options);
	}

	public function remove($options = '')
	{
		return $this->_remove(array(), $options);
	}
}
