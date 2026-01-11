<?php
function renderTree($node, $level = 0) {
    foreach ($node as $key => $value) {

        if (is_array($value) && !empty($value) && array_keys($value) !== range(0, count($value)-1)) {
            echo str_repeat('....', $level) . h($key) . "<br>";
            renderTree($value, $level + 1);

        } elseif (is_array($value)) {
            echo str_repeat('....', $level) . h($key) . "<br>";
            foreach ($value as $v) {
                echo str_repeat('....', $level + 1) . h($v) . "<br>";
            }
            
        } else {
            echo str_repeat('....', $level) . h($key) . "<br>";
        }
    }
}
?>
<?php renderTree($tree); ?>
