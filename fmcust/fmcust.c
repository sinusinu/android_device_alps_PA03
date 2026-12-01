/*
 * Copyright (C) 2026 Woohyun Shin (sinu)
 * 
 * SPDX-License-Identifier: Apache-2.0
 */

#include <stdint.h>

struct fm_fake_channel {
    int freq;
    int rssi_th;
    int reserve;
};

struct fm_fake_channel_t {
    int size;
    struct fm_fake_channel *chan;
};

struct CUST_cfg_ds {
    int16_t chip;
    int32_t band;
    int32_t low_band;
    int32_t high_band;
    int32_t seek_space;
    int32_t max_scan_num;
    int32_t seek_lev;
    int32_t scan_sort;
    int32_t short_ana_sup;
    int32_t rssi_th_l2;
    struct fm_fake_channel_t *fake_chan;
};

static struct fm_fake_channel chans[] = {
    { 9600,  -107, -1 },
    { 10400, -107, -1 },
    { 10750, -224, -1 },
};

static struct fm_fake_channel_t fake = { 3, chans };

int CUST_get_cfg(struct CUST_cfg_ds *cfg)
{
    cfg->chip = 0x6627;
    cfg->band = 1;
    cfg->low_band = 875;
    cfg->high_band = 1080;
    cfg->seek_space = 1;
    cfg->max_scan_num = 40;
    cfg->seek_lev = 4;
    cfg->scan_sort = 0;
    cfg->short_ana_sup = 1;
    cfg->rssi_th_l2 = -102;
    cfg->fake_chan = &fake;
    return 0;
}
