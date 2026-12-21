// #include <glib.h>
#pragma once
#include "utils/list.h"
// #include "lock_free_stack.h"

typedef void (*hp_reclaim_fn)(void* node, void* ctx);

typedef struct hp_thread_data_t{
    _Atomic(void*)* hps;
    void** rlist;
    int idx;
    int r;
    int max_r;
    int K;
    int n_threads;
    hp_reclaim_fn reclaim;
    void* reclaim_ctx;
} hp_thread_data_t;

// typedef struct hp_thread_data_t hp_thread_data_t;

_Atomic(void*)* init_hp(int N, int K);

void retireNode(void* p, hp_thread_data_t* hpd);

// void init_hpd(hp_thread_data_t* hpd, _Atomic(void*)* hps, list_node_t* rlist, int idx, int r, int max_r, int K, int n_threads);
