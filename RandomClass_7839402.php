<?php

class MagicClass {
    private $properties = [];
    
    // Magic method to set property value
    public function __set($name, $value) {
        echo "Setting property '$name' to '$value'\n";
        $this->properties[$name] = $value;
    }
    
    // Magic method to get property value
    public function __get($name) {
        echo "Getting property '$name'\n";
        if (isset($this->properties[$name])) {
            return $this->properties[$name];
        }
        return null;
    }
    
    // Magic method to check if property exists
    public function __isset($name) {
        echo "Checking if property '$name' is set\n";
        return isset($this->properties[$name]);
    }
    
    // Magic method to unset property
    public function __unset($name) {
        echo "Unsetting property '$name'\n";
        unset($this->properties[$name]);
    }
    
    // Magic method called when object is treated as string
    public function __toString() {
        return "MagicClass instance with properties: " . print_r($this->properties, true);
    }
    
    // Magic method called when object is invoked as function
    public function __invoke($param) {
        echo "Object invoked with parameter: $param\n";
        return "Invoked with: $param";
    }
    
    // Magic method called when method doesn't exist
    public function __call($name, $arguments) {
        echo "Calling method '$name' with arguments: " . implode(', ', $arguments) . "\n";
        return "Method $name does not exist";
    }
    
    // Static magic method called for static method calls to inaccessible methods
    public static function __callStatic($name, $arguments) {
        echo "Calling static method '$name' with arguments: " . implode(', ', $arguments) . "\n";
        return "Static method $name does not exist";
    }
}

// Example usage:
$obj = new MagicClass();

// Using magic __set
$obj->name = "John";
$obj->age = 30;

// Using magic __get
echo $obj->name . "\n";
echo $obj->age . "\n";

// Using magic __isset
var_dump(isset($obj->name));

// Using magic __unset
unset($obj->age);
var_dump(isset($obj->age));

// Using magic __toString
echo $obj . "\n";

// Using magic __invoke (if the class is defined as callable)
// Note: This requires PHP 5.3+
$callableObj = $obj;
// $callableObj("test"); // This would call __invoke

// Using magic __call
$obj->someUndefinedMethod("arg1", "arg2");

// Using magic __callStatic
MagicClass::someUndefinedStaticMethod("arg1", "arg2");
?>