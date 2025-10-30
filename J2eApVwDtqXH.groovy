// Groovy DSL definition for a build task
def buildTask = {
    println "Starting build process..."
    
    // Define task dependencies
    def compileTask = {
        println "Compiling source code..."
        // Simulate compilation process
        sleep(1000)
        println "Compilation completed."
    }
    
    def testTask = {
        println "Running unit tests..."
        // Simulate test execution
        sleep(500)
        println "Tests completed."
    }
    
    def packageTask = {
        println "Packaging application..."
        // Simulate packaging process
        sleep(800)
        println "Packaging completed."
    }
    
    // Execute tasks in sequence
    compileTask()
    testTask()
    packageTask()
    
    println "Build process finished successfully!"
}

// Execute the build task
buildTask()

// Define a more structured build task using a class
class BuildTask {
    String name
    List<String> dependencies = []
    Closure action
    
    BuildTask(String name) {
        this.name = name
    }
    
    def dependsOn(String... deps) {
        dependencies.addAll(deps)
        this
    }
    
    def doLast(Closure action) {
        this.action = action
        this
    }
    
    def execute() {
        println "Executing task: ${name}"
        if (dependencies) {
            println "Dependencies: ${dependencies.join(', ')}"
        }
        if (action) {
            action()
        }
        println "Task ${name} completed."
    }
}

// Example usage of the BuildTask class
def compile = new BuildTask("compile")
compile.doLast {
    println "Compiling Java source files..."
}

def test = new BuildTask("test")
test.dependsOn("compile")
test.doLast {
    println "Running JUnit tests..."
}

def build = new BuildTask("build")
build.dependsOn("compile", "test")
build.doLast {
    println "Building final artifact..."
}

// Execute tasks
compile.execute()
test.execute()
build.execute()