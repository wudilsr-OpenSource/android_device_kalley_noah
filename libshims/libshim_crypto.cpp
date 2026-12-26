#include <cstddef>
#include <cstdint>

struct lhash_st;
typedef struct lhash_st _LHASH;
typedef int (*lhash_cmp_func)(const void *, const void *);
typedef uint32_t (*lhash_hash_func)(const void *);
typedef int (*lhash_cmp_func_helper)(lhash_cmp_func, const void *, const void *);
typedef uint32_t (*lhash_hash_func_helper)(lhash_hash_func, const void *);

extern "C" {
_LHASH *OPENSSL_lh_new(lhash_hash_func, lhash_cmp_func);
void OPENSSL_lh_free(_LHASH *);
size_t OPENSSL_lh_num_items(const _LHASH *);
void *OPENSSL_lh_retrieve(const _LHASH *, const void *, lhash_hash_func_helper, lhash_cmp_func_helper);
void *OPENSSL_lh_retrieve_key(const _LHASH *, const void *, uint32_t, int (*)(const void *, const void *));
int OPENSSL_lh_insert(_LHASH *, void **, void *, lhash_hash_func_helper, lhash_cmp_func_helper);
void *OPENSSL_lh_delete(_LHASH *, const void *, lhash_hash_func_helper, lhash_cmp_func_helper);
void OPENSSL_lh_doall_arg(_LHASH *, void (*)(void *, void *), void *);

const void *EVP_hpke_aes_128_gcm(void);
const void *EVP_hpke_aes_256_gcm(void);
const void *EVP_hpke_chacha20_poly1305(void);
const void *EVP_HPKE_AEAD_aead(const void *);
}

#define SHIM_EXPORT __attribute__((visibility("default")))

extern "C" {

SHIM_EXPORT _LHASH *lh_new(lhash_hash_func hash, lhash_cmp_func comp) {
    return OPENSSL_lh_new(hash, comp);
}

SHIM_EXPORT void lh_free(_LHASH *lh) {
    OPENSSL_lh_free(lh);
}

SHIM_EXPORT size_t lh_num_items(const _LHASH *lh) {
    return OPENSSL_lh_num_items(lh);
}

SHIM_EXPORT void *lh_retrieve(const _LHASH *lh, const void *data,
        lhash_hash_func_helper call_hash_func, lhash_cmp_func_helper call_cmp_func) {
    return OPENSSL_lh_retrieve(lh, data, call_hash_func, call_cmp_func);
}

SHIM_EXPORT void *lh_retrieve_key(const _LHASH *lh, const void *key, uint32_t key_hash,
        int (*cmp_key)(const void *, const void *)) {
    return OPENSSL_lh_retrieve_key(lh, key, key_hash, cmp_key);
}

SHIM_EXPORT int lh_insert(_LHASH *lh, void **old_data, void *data,
        lhash_hash_func_helper call_hash_func, lhash_cmp_func_helper call_cmp_func) {
    return OPENSSL_lh_insert(lh, old_data, data, call_hash_func, call_cmp_func);
}

SHIM_EXPORT void *lh_delete(_LHASH *lh, const void *data,
        lhash_hash_func_helper call_hash_func, lhash_cmp_func_helper call_cmp_func) {
    return OPENSSL_lh_delete(lh, data, call_hash_func, call_cmp_func);
}

SHIM_EXPORT void lh_doall_arg(_LHASH *lh, void (*func)(void *, void *), void *arg) {
    OPENSSL_lh_doall_arg(lh, func, arg);
}

SHIM_EXPORT const void *EVP_HPKE_get_aead(uint16_t aead_id) {
    switch (aead_id) {
        case 0x0001:
            return EVP_HPKE_AEAD_aead(EVP_hpke_aes_128_gcm());
        case 0x0002:
            return EVP_HPKE_AEAD_aead(EVP_hpke_aes_256_gcm());
        case 0x0003:
            return EVP_HPKE_AEAD_aead(EVP_hpke_chacha20_poly1305());
        default:
            return nullptr;
    }
}

}
