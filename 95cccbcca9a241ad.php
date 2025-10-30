<?php

class TestClass
{
    private $properties = [];

    // Magic method to set property value
    public function __set($name, $value)
    {
        echo "Setting property '$name' to '$value'\n";
        $this->properties[$name] = $value;
    }

    // Magic method to get property value
    public function __get($name)
    {
        echo "Getting property '$name'\n";
        if (isset($this->properties[$name])) {
            return $this->properties[$name];
        }
        return null;
    }

    // Magic method to check if property exists
    public function __isset($name)
    {
        echo "Checking if property '$name' is set\n";
        return isset($this->properties[$name]);
    }

    // Magic method to unset property
    public function __unset($name)
    {
        echo "Unsetting property '$name'\n";
        unset($this->properties[$name]);
    }

    // Magic method called when object is created
    public function __construct()
    {
        echo "TestClass object created\n";
    }

    // Magic method called when object is converted to string
    public function __toString()
    {
        return "TestClass object with properties: " . json_encode($this->properties);
    }

    // Magic method called when object is destroyed
    public function __destruct()
    {
        echo "TestClass object destroyed\n";
    }

    // Magic method to call undefined methods
    public function __call($name, $arguments)
    {
        echo "Calling undefined method '$name' with arguments: " . json_encode($arguments) . "\n";
    }

    // Magic method for static calls to undefined methods
    public static function __callStatic($name, $arguments)
    {
        echo "Calling static undefined method '$name' with arguments: " . json_encode($arguments) . "\n";
    }

    // Magic method called during serialization
    public function __sleep()
    {
        echo "Object is being serialized\n";
        return array_keys($this->properties);
    }

    // Magic method called after unserialization
    public function __wakeup()
    {
        echo "Object has been unserialized\n";
    }

    // Magic method to determine if method is callable
    public function __callIsset($name)
    {
        return method_exists($this, $name);
    }
}

// Example usage:
$obj = new TestClass();
$obj->dynamicProperty = "Hello World";
echo $obj->dynamicProperty . "\n";
var_dump(isset($obj->dynamicProperty));
unset($obj->dynamicProperty);
var_dump(isset($obj->dynamicProperty));
$obj->undefinedMethod("arg1", "arg2");
echo $obj . "\n";