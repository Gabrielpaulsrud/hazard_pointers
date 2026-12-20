#include <stdlib.h>
#include <stdio.h>
#include <pthread.h>
#include <stdatomic.h>
#include <time.h>
#include <string.h>
#include <errno.h>
#ifdef STACK_HP
#include "hp.h"
#endif
#include "lock_free_stack.h"
// #include "tagged.h"
#include "thread_data.h"
#include <locale.h>


// #define TEST

#define CYCLE_OPS 4096
#define CYCLES 1000
#define PUSH 0
#define POP  1
#define SEED 0

static const int n_work_threads = 100;
static const int K = 1; //Max number of hazard pointers used by a thread
static const int MAX_NODES_IN_RETIRE = K * n_work_threads;

typedef struct {
    lf_stack_t* stack;
    int id;
    _Atomic unsigned long* pop_sum;
    void* impl_data;
    uint8_t ops[CYCLE_OPS]; 
} thread_arg_t;

static double monotonic_seconds(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec + (double)ts.tv_nsec / 1e9;
}

void* work_task(void* arg){
    thread_arg_t* args = (thread_arg_t*)arg;
    lf_stack_t* stack = args->stack;
    _Atomic unsigned long* sum = args->pop_sum;
    for (int i = 0; i < CYCLES; i++) {
        int push_n = 0;
        for (int j = 0; j < CYCLE_OPS; j++){
            if (args->ops[j] == PUSH){
                push_n +=1;
                push(stack, push_n, args->impl_data);
            }
            else if (args->ops[j] == POP){
                int n = pop(stack, args->impl_data);
                #ifdef TEST
                    atomic_fetch_add(sum, n);
                    // printf("%d", n);
                #endif
            }
            else {
                fprintf(stderr, "Unknown OP type: %d\n", args->ops[j]);
                exit(1);
            }
        }
    }
    return NULL;
}

void populate_op_list(uint8_t ops[], unsigned int seed){
    for (int i = 0; i < CYCLE_OPS/2; i++){
        ops[i] = PUSH;
    }
    for (int j = CYCLE_OPS/2; j < CYCLE_OPS; j++){
        ops[j] = POP;
    }

    for (int i = 0; i < CYCLE_OPS - 1; i++) {
        int j = i + rand_r(&seed) % (CYCLE_OPS - i);   // random index in i..CYCLE_OPS-1
        uint8_t tmp = ops[i];
        ops[i] = ops[j];
        ops[j] = tmp;
}
}

int main(void){
    lf_stack_t* stack = init_stack();

    pthread_t work_threads[n_work_threads];
    thread_arg_t thread_args[n_work_threads];

    _Atomic unsigned long pop_sum = 0;
    _Atomic(void*)* hp_record = NULL;
#ifdef STACK_HP
    hp_record = init_hp(n_work_threads, K);
#endif
    
    // Set thread args
    for (int i = 0; i < n_work_threads; i++){
        thread_args[i].stack = stack;
        thread_args[i].pop_sum = &pop_sum;
        populate_op_list(thread_args[i].ops, SEED+i);

        thread_data_init_args_t init = {
            .hps = hp_record,
            .rlist = NULL,
            .idx = i,
            .r = 0,
            .max_r = MAX_NODES_IN_RETIRE,
            .K = K,
            .n_threads = n_work_threads
        };

        thread_args[i].impl_data = create_impl_specific_thread_data(init);
    }

    double start_time = monotonic_seconds();

    setlocale(LC_NUMERIC, "");

    for (int i = 0; i < n_work_threads; i++) {
        int ret = pthread_create(&work_threads[i], NULL, work_task, &thread_args[i]);
        if (ret != 0) {
            fprintf(stderr, "pthread_create(push %d) failed: %s\n",
                    i, strerror(ret));
            exit(1);
        }
    }
    
    for (int i = 0; i < n_work_threads; i++) {
        int ret = pthread_join(work_threads[i], NULL);
        if (ret != 0) {
            fprintf(stderr, "pthread_join(thread %d) failed: %s\n",
                    i, strerror(ret));
            exit(1);
        }
        // free(thread_args[i].impl_data);
    }

    for (int i = 0; i < n_work_threads; i++) {
        delete_impl_specific_thread_data(thread_args[i].impl_data);
    }

    
#ifdef STACK_HP
    free(hp_record);
#endif
#ifdef TEST
    unsigned long remainder = sum(stack);
    unsigned long expected_sum = 0;
    for (int t = 0; t < n_work_threads; t++) {
        unsigned long p = 0;
        for (int j = 0; j < CYCLE_OPS; j++)
            if (thread_args[t].ops[j] == PUSH) p++;
        expected_sum += CYCLES * (p * (p + 1) / 2);
    }

    if (expected_sum != pop_sum + remainder) {
        printf("INVARIANT FAILED\n");
        printf("pop sum   %'lu\nstack sum %'lu\nexpected  %'lu\n", pop_sum, remainder, expected_sum);
    }
    else {
        printf("PASSED\nTotal sum of pushes %'lu\n", pop_sum+remainder);
        printf("Popped: %'lu\nLeft in stack: %'lu\n", pop_sum, remainder);
    }
#endif
    double end_time = monotonic_seconds();
    printf("Runtime: %.6f seconds\n", end_time - start_time);

    printf("Total number of pushes + pops %'llu\n", (unsigned long long)n_work_threads*CYCLES*CYCLE_OPS);
    delete_stack(stack);

    return 0;
}
