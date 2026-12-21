#include <stdlib.h>
#include <stdio.h>
#include "hp.h"
#include "utils/list.h"
#include <stdatomic.h>


_Atomic(void*)* init_hp(int N, int K){
    //N = number of threads
    //K = number of pointers per thread (typically 1 or 2)
    _Atomic(void*) * records = calloc(N*K, sizeof(_Atomic(void*)));
    return records;
}

int in_array(void** arr, int len, void* val){
    for(int i = 0; i < len; i++){
        if (arr[i] == val){
            return 1;
        }
    }
    return 0;
}

void scan(hp_thread_data_t* hpd){
    //Stage 1
    int MAX_HP = hpd->K * hpd->n_threads;
    void* plist[MAX_HP];
    int hp_cnt = 0;

    for (int i = 0; i < MAX_HP; i++) {
        void* hp = atomic_load(&hpd->hps[i]);
        if (hp){
            plist[hp_cnt] = hp;
            hp_cnt++;
        }
    }

    //Stage 2

    // hpd->r = 0;
    int kept = 0;
    for(int i = 0; i<hpd->r; i++){
        if (in_array(plist, hp_cnt, hpd->rlist[i])){
            hpd->rlist[kept] = hpd->rlist[i];
            kept+=1;
        }
        else{
            hpd->reclaim(hpd->rlist[i], hpd->reclaim_ctx);
        }
    }
    hpd->r = kept;

    // hpd->r = 0;
    // list_node_t* tmp_list = hpd->rlist;
    // hpd->rlist = NULL;

    // while (tmp_list != NULL) {
    //     if (in_array(plist, hp_cnt, tmp_list->data)){
    //         list_push(&hpd->rlist, tmp_list->data);
    //         hpd->r += 1;
    //     }
    //     else {
    //         //TODO: For a more fair comparison, use a retire list for the different threads?
    //         // free(tmp_list->data);
    //         hpd->reclaim(tmp_list->data, hpd->reclaim_ctx);
    //     }
    //     list_node_t* next = tmp_list->next;
    //     free(tmp_list);
    //     tmp_list = next;
    // }
}

void retireNode(void* p, hp_thread_data_t* hpd){
    // hpd->rlist = g_slist_prepend(hpd->rlist, p);
    // list_push(&hpd->rlist, p);
    hpd->rlist[hpd->r] = p;
    hpd->r += 1;
    if (hpd->r >= hpd->max_r){
        scan(hpd);
    }
}

// void init_hpd(hp_thread_data_t* hpd, _Atomic(void*)* hps, list_node_t* rlist, int idx, int r, int max_r, int K, int n_threads) {
//     hpd->hps = hps;
//     hpd->rlist = rlist;
//     hpd->idx = idx;
//     hpd->r = r;
//     hpd->max_r = max_r;
//     hpd->K = K;
//     hpd->n_threads = n_threads;
// }

