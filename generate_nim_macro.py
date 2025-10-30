import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .nim extension"""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"generated_{random_string}.nim"

def generate_nim_macro_code():
    """Generate Nim code with a macro that produces repetitive code"""
    macro_code = '''# Generated Nim code with macro that produces repetitive statements

import macros

# Define a macro that generates repetitive code
macro generateRepetitiveCode(count: static[int]): untyped =
  result = newNimNode(nnkStmtList)
  for i in 1..count:
    let stmt = newCall("echo", newStrLitNode("Generated statement " & $i))
    result.add(stmt)

# Example usage of the macro
proc example =
  echo "Starting repetitive code generation:"
  generateRepetitiveCode(10)  # This will generate 10 echo statements
  echo "Repetitive code execution completed."

example()
'''
    return macro_code

def main():
    # Generate the random filename
    random_filename = generate_random_filename()
    
    # Generate the Nim macro code
    nim_code = generate_nim_macro_code()
    
    # Write the code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(nim_code)
    
    print(f"Nim macro code generated and saved to: {random_filename}")
    print("\nGenerated code preview:")
    print("="*50)
    print(nim_code)
    print("="*50)

if __name__ == "__main__":
    main()