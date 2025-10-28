#include <stdio.h>

// Declare the assembly function
extern long add_numbers(long a, long b);

int main() {
    long result = add_numbers(10, 20);
    printf("10 + 20 = %ld\n", result);
    
    result = add_numbers(-5, 15);
    printf("-5 + 15 = %ld\n", result);
    
    result = add_numbers(100, -25);
    printf("100 + (-25) = %ld\n", result);
    
    return 0;
}