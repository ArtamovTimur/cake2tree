<?php
class UtmTreeBuilder {

    protected $levels = array('source', 'medium', 'campaign', 'content');

    public function build(array $rows) {
        $tree = array();

        foreach ($rows as $row) {
            $tree = $this->insert($tree, $row['UtmData'], 0);
        }

        return $tree;
    }

    protected function insert($tree, $data, $level) {
        if ($level >= count($this->levels)) {
            $term = isset($data['term']) && $data['term'] !== null ? $data['term'] : 'NULL';
            $tree[] = $term;
            return $tree;
        }
        
        $key = isset($data[$this->levels[$level]]) && $data[$this->levels[$level]] !== null
               ? $data[$this->levels[$level]] : 'NULL';

        if (!isset($tree[$key])) {
            $tree[$key] = array();
        }

        $tree[$key] = $this->insert($tree[$key], $data, $level + 1);

        return $tree;
    }
}
