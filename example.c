/* C learning playground
   Compile and run: cc -Wall -Wextra -std=c17 example.c -o example && ./example */
#include <stdio.h>

int add(int left, int right) {
    return left + right;
}

int main(void) {
    printf("--- Variables and loops ---\n");
    const char *name = "Ada";
    int score = 87;
    printf("%s scored %d\n", name, score);

    int numbers[] = {1, 2, 3, 4, 5};
    size_t length = sizeof(numbers) / sizeof(numbers[0]);
    for (size_t index = 0; index < length; index++) {
        printf("number: %d\n", numbers[index]);
    }

    printf("sum: %d\n", add(7, 5));
    printf("--- Pointers ---\n");
    int value = 42;
    int *pointer = &value;
    printf("value: %d, address: %p, through pointer: %d\n", value, (void *)pointer, *pointer);
    return 0;
}

/* Exercises: write a string length function, allocate an array with malloc,
   and create a struct representing a Todo item. */
