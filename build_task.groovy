// Groovy DSL definition for a build task
def buildTask = {
    println "Starting build process..."
    
    // Define a simple build task
    task compile {
        description = "Compiles the source code"
        doLast {
            println "Compiling source files..."
            // Simulate compilation
            println "Compilation completed successfully!"
        }
    }
    
    task test(dependsOn: compile) {
        description = "Runs unit tests"
        doLast {
            println "Running unit tests..."
            // Simulate running tests
            println "All tests passed!"
        }
    }
    
    task packageApp(dependsOn: test) {
        description = "Packages the application"
        doLast {
            println "Packaging the application..."
            // Simulate packaging
            println "Application packaged successfully!"
        }
    }
    
    // Default build task that runs all steps
    task build {
        description = "Complete build process"
        dependsOn packageApp
        doLast {
            println "Build process completed!"
        }
    }
}

// Execute the build task definition
buildTask()

// Example of how to run a specific task
// build