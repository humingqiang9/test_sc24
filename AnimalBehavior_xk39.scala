/**
 * A Scala trait with both abstract and concrete methods
 */
trait AnimalBehavior {
  // Abstract methods (no implementation)
  def makeSound(): String
  def move(): String
  
  // Concrete method (with implementation)
  def sleep(): String = {
    "The animal is sleeping peacefully"
  }
  
  // Another concrete method that uses abstract methods
  def dailyRoutine(): String = {
    s"Daily routine: ${makeSound()}, then ${move()}, finally ${sleep()}"
  }
}

// Example implementation of the trait
class Dog extends AnimalBehavior {
  def makeSound(): String = "Woof!"
  def move(): String = "Running on four legs"
}

// Example usage
object TraitExample extends App {
  val dog = new Dog
  println(dog.makeSound())
  println(dog.move())
  println(dog.sleep())
  println(dog.dailyRoutine())
}