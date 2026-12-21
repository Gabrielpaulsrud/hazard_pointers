#include <stdlib.h>
#include "hp.h"
#include "thread_data.h"
#include "utils/list.h"
#include "lock_free_stack.h"


void* create_impl_specific_thread_data(thread_data_init_args_t args) {
    hp_thread_data_t* hpd = calloc(1, sizeof(*hpd));
    if (!hpd) return NULL;
    node_t** freelist = (node_t**)calloc(1, sizeof(node_t*));
    if (!freelist) return NULL;

    node_t** rlist = (node_t**)calloc(args.max_r, sizeof(node_t*));

    hpd->hps         = args.hps;
    // hpd->free_list   = freelist;
    hpd->idx         = args.idx;
    hpd->rlist       = (void**)rlist;
    hpd->r           = 0;
    hpd->max_r       = args.max_r;
    hpd->K           = args.K;
    hpd->n_threads   = args.n_threads;
    hpd->reclaim     = reclaim;
    hpd->reclaim_ctx = freelist;

    return hpd;
}

void delete_impl_specific_thread_data(void* impl_data) {
    if (!impl_data) return;
    hp_thread_data_t* hpd = (hp_thread_data_t*) impl_data;

    // list_free(hpd->rlist);
    // for (list_node_t* it = hpd->rlist; it; ) {
    //     list_node_t* next = it->next;
    //     free(it->data);          // <-- the retired node_t*
    //     free(it);                 // or list node free
    //     it = next;
    // }
    for(int i = 0; i<hpd->r; i++){
        free(hpd->rlist[i]);
    }
    free(hpd->rlist);
    node_t** free_list = (node_t** )hpd->reclaim_ctx;
    node_t* head = *free_list;
    while(head!=NULL){
        node_t* next = head->next;
        free(head);
        head = next;
    }
    free(hpd);
}
