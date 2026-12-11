Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973674;
	b=tinWaIJ4XcxFTQTBR0i/5UEX9vLx0hE1sOCv2dOpZzTcaoeBLZwUOZaWkf8xW+JVH1tN
	 DS9hMGjsfMWHaY4XWcUJyppC1MGDe99UNx0gshvtVdrunxPBtS3QcVamPtWw3CRR/pBmv
	 4Ao0GZytdN4lpTJI/pcJwcJQ5TwpI22fbxdbVpJX2r13qMPBK2PbwP94jZscDfLRcuV26
	 e/4rCQ0oHDOYBHsEglY/a29S1eAYiQoApy9QM4iYkwrxrTiKBuq2Jn4AAs7sorE1OZ/tp
	 pNxrrQWusnAX26jmliT89oa3fVg3SFB29WmJk7Jnbppc9/6QAu/iy3cJRYN55l5/WWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KXrdajvD2KUm3539luGHmGg1TkqnaKZLth3RLsmbqaY=;
	b=mkHoXnIEymgVLk34kxXITiRmj0zgDtWhvqiP4n2Fsa0HRiDVXSCxGFAzoVRArrKSyMcw
	 ymRVfV9pb+3Ifu8cQE55q6khiZBAcW17R0DP81nSz+BrIXSHQ8wPngSfamLp3bdFSCloS
	 PErQd5woWFsq5/QBLJFwKXG3AL/nvQo4BijVRCSzgZR6s+k+CMJYYTADTvJJpbGgX6OFu
	 PLBe9JVazlq57WlDETrOo5RJO5mXym4rPuyZja+JM80E04QWb8bztg04jTaGvwd1NCGqn
	 J4I1JdH2d300C8ppsQyUKFfVeS0oy9lMQrzLUPtLTHCsVpFd5584ufB9ijHhJ26a6uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxkzcT1M;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DD3606A31D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DD3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxkzcT1M
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so270495b3a.0
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 23:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973673; x=1797578473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KXrdajvD2KUm3539luGHmGg1TkqnaKZLth3RLsmbqaY=;
        b=oxkzcT1MNUavmfhzbwoooVagp/sBrAuTejkhzqi0O36+abBPAe34jXNbjV6iynbLRx
         Tox19PNX2OqptgJNACWNU1Tuxl+v9lOKwHiO0oM0Sbq/betky24rLjj90t5rnCokdI+u
         DKYo6hw6/X+LJJtCujtJzINbdAjBriQ0ju9oOYREP8xkcwuvEL+ANP4g3sJDyYnJeKsN
         3DZqdBGMz9l4a8cT/xyCPFRmaBJh9SiaN3ANwzgrpk+cOEl/0oTt9W/5E+42ZLi2D8tb
         cOB8TTIOSaeMvkO4xKoU1NDOx5ssxSUW8cQixbQ4+hLWgN6rgNgUdS+s93jLrFaqZWQa
         +9tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973673; x=1797578473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KXrdajvD2KUm3539luGHmGg1TkqnaKZLth3RLsmbqaY=;
        b=fBFolxX1G+x+lO+5nrstpUbXc+5Tm24tfkX41r9wPjHcFZsiUI5XiNiwJbAY900omZ
         GYdWxcwnoC1j403AVfem8eSazq27z1Uz6WRCCQ+f58mUc5mBqWvJYxUWjQGiVBn0sCDa
         bB/woV2bPTDx/OiIpLGvIl2iY19JGZxhZZqym6q8ZZNLyvjNJtFeA1hXpR98GQx62x0t
         8B/JNOBWfmoMj52veHIMn5w9ksdNviq3aIG2dF6azj7XG0v711Qho/FLkTVHMcU/iNNL
         X+tJakm5VZgKG1PhfRWVNLbxhqGPMuh4U9bDML4C/JMUjFNQWyQ9s1sakMNGwZ1acV6z
         es3g==
X-Forwarded-Encrypted: i=1; AL+hErERTKoh8SVRBQiZ0ENepoOq9O82FwVmPPiyzoueWgxvCXXjXChYz/I9yFVo/o34i598U3KZ//kdYpErlg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF1kLcVfAePx+i59iN5GJflon9W7SBI9ljY6VWqVyV0j7m1LDI3
	XXsDMUTZPSNOTigRxGqcRgjDgcbXLkNjVpVt4cnXY+WySCmkVlXfa7ar
X-Gm-Gg: AZFdTZc1xjfEI2eEvv3Vgj4NmvvewmugQ4CegxWn9D6A2V54vVg9S26HR6GVfq9JiV0
	VShxEYffL2/VF6YqsHPDvtuHgfKegTxrmZ3iXA+d6abVfqlaeSMQuMlr+4olNEhfrUWZcM31+LL
	P3Yt3jVhukWDyfvloJi6EzWFyuBA/oLu8JP89r4uY5M8iliqFkRLJZ9PmnOmB5kTyltgeeEua7w
	s4VBm36o5G2qKWT7/qhwOKzME5afYnmln9MgkfccqDitsZsWmng+8AHKG5CYByiPNQ/gS19u0fo
	E4JE5J2bHzJOGzilsM4QwPz6I61jUdHUFkbfb2i++DY3Kkpkje2qqmCEx1IOhxxW3ioGnIAe2gr
	FLlm79hzSpxlaSVcZ7UcCj0tp17nmNyYk8DwppZD5OFSy7Dp76b3HG5ScBFs+3GR2MsAXqgFMOI
	VaceZqz4LwD6T8snDPC9kpQNnd3Df19txgONbSify5oaCDEMooEgkqDiXzcqkiSzwasY/47DTjA
	3L1FORMFP7dS9u27r6W3KfMnuURo71uFTwumq1RkPEjcf4VqlSvT1vn5+D6SfN0lhFQOO2bEDzE
	U4RuC7o3G0ef74kMpF1DgRwwEQig6lUrfy7SbV5qmcYyl7keAA==
X-Received: by 2002:a05:6a00:b88:b0:8e1:cbec:c9d2 with SMTP id d2e1a72fcca58-8e7c525d596mr1994120b3a.36.1796973672887;
        Thu, 10 Dec 2026 23:21:12 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:12 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to swap_slot_free_notify()
Date: Fri, 11 Dec 2026 15:20:44 +0800
Message-ID: <20261211072047.1868714-3-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Hongfeng Chen <hongfengchen@xiaomi.com>

swap_range_free() already has the freed slots as one contiguous range,
so pass the whole range to swap_slot_free_notify() instead of calling
it for each slot.

zram_slot_free_notify() still clears each slot under its slot lock.
Instead of freeing each handle right away, it collects the handles and
frees them with zs_free_batch(), up to ZS_FREE_BATCH_MAX at a time.

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 drivers/block/zram/zram_drv.c | 58 ++++++++++++++++++++++++++++++++---
 include/linux/blkdev.h        |  3 +-
 mm/swapfile.c                 |  7 +++--
 3 files changed, 59 insertions(+), 9 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6e1d25f51da6..3413ed45fcc4 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2088,7 +2088,8 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 	return true;
 }
 
-static void slot_free(struct zram *zram, unsigned long index)
+static __always_inline struct zs_handle *
+__slot_free(struct zram *zram, unsigned long index)
 {
 	struct zs_handle *handle;
 
@@ -2129,16 +2130,26 @@ static void slot_free(struct zram *zram, unsigned long index)
 
 	handle = &zram->table[index].handle;
 	if (!zs_handle_is_allocated(handle))
-		return;
-
-	zs_free(zram->mem_pool, handle);
+		return NULL;
 
 	zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
 		      get_slot_size(zram, index));
+	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
+	set_slot_size(zram, index, 0);
+	return handle;
 out:
 	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
 	zram->table[index].element = 0;
 	set_slot_size(zram, index, 0);
+	return NULL;
+}
+
+static void slot_free(struct zram *zram, unsigned long index)
+{
+	struct zs_handle *handle = __slot_free(zram, index);
+
+	if (handle)
+		zs_free(zram->mem_pool, handle);
 }
 
 static int read_same_filled_page(struct zram *zram, struct page *page,
@@ -2860,13 +2871,50 @@ static void zram_submit_bio(struct bio *bio)
 	}
 }
 
+static noinline void zram_slot_free_range(struct zram *zram,
+					  unsigned long offset, unsigned int nr)
+{
+	struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
+	unsigned int i, n = 0;
+
+	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
+	for (i = 0; i < nr; i++) {
+		unsigned long index = offset + i;
+		struct zs_handle *handle;
+
+		if (!slot_trylock(zram, index)) {
+			atomic64_inc(&zram->stats.miss_free);
+			continue;
+		}
+
+		handle = __slot_free(zram, index);
+		slot_unlock(zram, index);
+		if (!handle)
+			continue;
+		handles[n++] = handle;
+		if (n == ZS_FREE_BATCH_MAX) {
+			zs_free_batch(zram->mem_pool, handles, n);
+			n = 0;
+		}
+	}
+	if (n == 1)
+		zs_free(zram->mem_pool, handles[0]);
+	else if (n)
+		zs_free_batch(zram->mem_pool, handles, n);
+}
+
 static void zram_slot_free_notify(struct block_device *bdev,
-				unsigned long index)
+				  unsigned long index, unsigned int nr)
 {
 	struct zram *zram;
 
 	zram = bdev->bd_disk->private_data;
 
+	if (nr > 1) {
+		zram_slot_free_range(zram, index, nr);
+		return;
+	}
+
 	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, 1);
 	if (!slot_trylock(zram, index)) {
 		atomic64_inc(&zram->stats.miss_free);
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..6e00ad2f2477 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -1589,7 +1589,8 @@ struct block_device_operations {
 	int (*set_read_only)(struct block_device *bdev, bool ro);
 	void (*free_disk)(struct gendisk *disk);
 	/* this callback is with swap_lock and sometimes page table lock held */
-	void (*swap_slot_free_notify) (struct block_device *, unsigned long);
+	void (*swap_slot_free_notify) (struct block_device *, unsigned long,
+				       unsigned int);
 	int (*report_zones)(struct gendisk *, sector_t sector,
 			    unsigned int nr_zones,
 			    struct blk_report_zones_args *args);
diff --git a/mm/swapfile.c b/mm/swapfile.c
index bad1e45878cc..fae4be6da633 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1386,7 +1386,8 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 			    unsigned int nr_entries)
 {
 	unsigned long end = offset + nr_entries - 1;
-	void (*swap_slot_free_notify)(struct block_device *, unsigned long);
+	void (*swap_slot_free_notify)(struct block_device *, unsigned long,
+				      unsigned int);
 
 	zswap_invalidate(si->type, offset, nr_entries);
 
@@ -1395,10 +1396,10 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 			si->bdev->bd_disk->fops->swap_slot_free_notify;
 	else
 		swap_slot_free_notify = NULL;
+	if (swap_slot_free_notify)
+		swap_slot_free_notify(si->bdev, offset, nr_entries);
 	while (offset <= end) {
 		arch_swap_invalidate_page(si->type, offset);
-		if (swap_slot_free_notify)
-			swap_slot_free_notify(si->bdev, offset);
 		offset++;
 	}
 
-- 
2.55.0

