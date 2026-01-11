<?php
App::uses('AppController', 'Controller');
App::uses('UtmTreeBuilder', 'Service');

class StatisticsController extends AppController {
    
    public $components = ['Paginator'];

    public function utmList() {

        $this->loadModel('UtmData');
    
        $this->Paginator->settings = [
            'fields' => ['DISTINCT UtmData.source'],
            'limit' => 20
        ];
    
        $sources = $this->Paginator->paginate('UtmData');
        $sourceList = Hash::extract($sources, '{n}.UtmData.source');
    
        $rows = $this->UtmData->find('all', [
            'conditions' => ['source' => $sourceList],
            'order' => ['source','medium','campaign','content','term']
        ]);
    
        $builder = new UtmTreeBuilder();
        $tree = $builder->build($rows);
    
        $this->set(compact('tree'));
    }
    
}