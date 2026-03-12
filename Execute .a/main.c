#include <stdio.h>
#include "test.h" // 客戶只需要引入標頭檔

int main() {
    int val = 5;
    printf("AAAA: 10 + 20 = %d\n", add(10, 20));
    printf("CCCC: %d CCCC %d\n", val, secret_square(val));
    return 0;
}