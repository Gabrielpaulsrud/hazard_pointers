#include <stdlib.h>
#include <stdio.h>

int main() {
    int my_array[100];

    srand(0);

    for(int i = 0; i < 100; i++) {
        my_array[i] = rand();
        printf("%d", my_array[i]);
    }
    return 0;
}
