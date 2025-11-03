// Groovy DSL definition for a build task
class BuildTask {
    def name
    def actions = []
    def dependencies = []

    BuildTask(String name) {
        this.name = name
    }

    def dependsOn(String... tasks) {
        dependencies.addAll(tasks)
        return this
    }

    def doLast(Closure action) {
        actions << action
        return this
    }

    def execute() {
        println "Executing task: ${name}"
        dependencies.each { dep ->
            println "Checking dependency: ${dep}"
        }
        actions.each { action ->
            action()
        }
        println "Task ${name} completed."
    }
}

// Define build tasks using DSL approach
def compileTask = new BuildTask("compile")
compileTask.doLast {
    println "Compiling source code..."
    println "Compilation successful!"
}

def testTask = new BuildTask("test")
testTask.dependsOn("compile")
testTask.doLast {
    println "Running tests..."
    println "All tests passed!"
}

def packageTask = new BuildTask("package")
packageTask.dependsOn("test")
packageTask.doLast {
    println "Packaging application..."
    println "Application packaged successfully!"
}

def buildTask = new BuildTask("build")
buildTask.dependsOn("package")
buildTask.doLast {
    println "Build process finished!"
}

// Execute the build tasks in order
compileTask.execute()
testTask.execute()
packageTask.execute()
buildTask.execute()