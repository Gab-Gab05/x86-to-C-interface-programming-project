#include <stdio.h>
#include <stdlib.h>
#include <time.h>

extern void compute_acceleration(double *input, int *output, int n);

int main()
{
    int n;
    printf("Enter number of cars: ");
    scanf("%d", &n);

    double *input = (double *)malloc(sizeof(double) * n * 3);
    int *output = (int *)malloc(sizeof(int) * n);

    printf("Enter data (Vi, Vf, Time) in KM/H and seconds:\n");
    for (int i = 0; i < n; i++)
    {
        scanf("%lf,%lf,%lf", &input[i * 3], &input[i * 3 + 1], &input[i * 3 + 2]);
    }

    clock_t start = clock();
    // Run 30 times and average time
    for (int i = 0; i < 30; i++)
    {
        compute_acceleration(input, output, n);
    }
    clock_t end = clock();

    printf("Acceleration (m/s^2) integer values:\n");
    for (int i = 0; i < n; i++)
    {
        printf("%d\n", output[i]);
    }

    double time_taken = ((double)(end - start)) / CLOCKS_PER_SEC / 30;
    printf("Average execution time per call: %f seconds\n", time_taken);

    free(input);
    free(output);
    return 0;
}