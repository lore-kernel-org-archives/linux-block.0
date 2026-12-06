Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546964;
	b=hCLY2w7cChHiW3A7gnL/68ND1E0+LkZZxkr6ewGJyDyIzYvshqpJ3+Ijt7B0aq/J5VfQ
	 uC9Pd3pbQb+nMKO7JYQRKSFSrBqu+QfhLcCZRHWiBCDyIEBgWV8yLGQc4YTzc0VK63AiZ
	 9fku2GloUhqbfkaxkPdPlWqi94IAUtYM3PARKjsJLz6tdSBUlwbQR/++HT+L4ljFF5g6b
	 Bnf2hs1LXs6KJc6rSEr+85BBn59NNJbariJvLFb/0XgGy2BIapdQAQQ1CFRhNx//Jw+y1
	 HzgyreFtuuZeMmb9s0bU6ZB/b994JSy4TcYhl3stgl0U98fAmT7Oc3ze5V2k6fqrDrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WH1mc0VN3fKAdGrHXuNrgxPheo3vhNTxxZRmRaseDpI=;
	b=OvKLia6CdaoGwh0RoWJ1I61WlsX8Qh5oZET7uM9lYotqoCSxaUmPbBoQDVS6sbnH4PNz
	 xmhy0InmJnhlLUN9z9S74u8PTKvsXdMuDkqeS2QZgX6XuGpTVsNCLDfYZvmhikqZfwKxi
	 3pD6xTLIKuSiPK0U2JBkYAjvTnql6NSzratmbQHGAP+F/e70iQA0VIUa8GE/QxTpXw/R9
	 yjik7nG05oSmHaJiuNTzpkeVFsaD1tNgxzEoebbmvg7xvhnkLSXN60hZskf2C/QdueLRm
	 mKkky21sTRvIjY5U7gV0JCyh+ajvkyAGVWgPHm4gneeruaiShfWbDax7hGlPgw+5Hmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jDlGd5sH;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B9A606A336
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 08:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B9A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jDlGd5sH
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874cf36e63so3495207eec.0
        for <linux-block@vger.kernel.org>; Sun, 06 Dec 2026 00:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546963; x=1797151763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WH1mc0VN3fKAdGrHXuNrgxPheo3vhNTxxZRmRaseDpI=;
        b=jDlGd5sH5l4mGZEPR1dVeWRLc6R19z9KdMGVkNNubpPhjVYlP+UIb7CcNwnYb7DRL7
         nW2mJj9iebKtPmWFaNRuby8jRj35/kxjzxVgWZGBTQrwLzjHTQKfvJ0a29PIGx+AshVn
         L6teIxzw1qoTIH5Tv9q+hS30FVodLZ5SRrpkg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546963; x=1797151763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WH1mc0VN3fKAdGrHXuNrgxPheo3vhNTxxZRmRaseDpI=;
        b=D9z0MpI6ha1r0wD01SRG8RhR2q77RrBlwTeyy38k91juLKMAJeF9emwoUy0AgGrVOR
         u1o6CyMnQYgyj5EsZ1vW+rdAbQws1F/w0U2gH5xFPas51buO+YvFKCyscX7tuKJEAWrv
         q+cqK5/M2DnylXnuH0ZTiX+6S7iBuP/8Epok1nLrVVH5OfSXBMPmSCMmGJtYggrjl1fl
         xmwZeJwq/xZDgs9s3FSm/1RMqr+9+LeqhIkr52fC+fPUh2YwnePDz7M6EexAn9YvZkyK
         RR9zubUFXpcKvDO99RlK1FD0aV1vE21UBVE/ABAOx71JuCH1UsPkxbmUFv+wbo34JjjG
         qkkQ==
X-Forwarded-Encrypted: i=1; AL+hErHC16VIPrZkX57yYAoLH4AaY+FYT1TOblf4pdYdrTPcJF+el+M7gTl+blTr0t98K8xrfrLxVbwLzP8iQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwrN0KONkZKJRs4DymmNjWRGZJ+zq/IJAjZkYfzFpTtiENuyh7
	GfxGQ0eakkb4ynPr+Lc5boTtq2ZrPxCQiKSgaqjOe+wGCJb7Z/AH+8l1uN2Lol6OqA==
X-Gm-Gg: AZFdTZcU1KtR2YtSt18lLLPTrkb+S8vJ6TB7OxdcUdmHKRZbLCEpLH8LpCJoFMtD3/K
	PhBWMRjqV99qEsRXt8I/Rf1Ei2ISsjx10edSCUfjbTx1Tso+e5ZVqoQlFWpwi01Gfmtyi1Fj9GN
	bKDeqGJcrLfy8C3mViMQo8qoZ7iC2j+4GmW5I4ywT6dZXyx9RWjTXot4XTBDt5MKx3URHRnl3LJ
	0k8gx5G//KRBDbhTduHIoddWPHKVFzYybBOv0432Y4pN7ZEXA0fb6ROaZQlYBwy5Nh/WNc6oyee
	eUPA05Xy2ei7VAoh4RIBd1L4ZZzRbpKD8dc6XTB1P/9DNLPz2/4VtJ5eHTuVZhn3BoVBEpT3/L4
	h1WxHi4p0GOHt/bNeg/fE0OErKZ7bcxSQjIGVHYF5+IgSw6xK5SXcn1T+7+vj/vLJEAVXJsx+nE
	2cJ1yUc7CtpKocupJUACP+xpL2O6RQZgpXOSgrxu3ijHtELLjccFOU4ps1WqaMMGkt7iJcaEf9M
	g9R2CxzNJh0G2DfrrANBMtaS3L2utyS85fxxx3rZ9L6d/SEHsekFd5p+6S3kavgTK14wKl+Fw/W
	eswp5l5hSxLEAneeAOPy3+ABK8Cm+xPFWI3jOEZmVlgB6Ex8D7NOI9D1ZV0llC2iz0QW2NGO4sa
	CdVtyDW+k/bZWWcSyqA==
X-Received: by 2002:a05:7301:4309:b0:387:4952:474c with SMTP id 5a478bee46e88-38752142299mr7340426eec.21.1796546962589;
        Sun, 06 Dec 2026 00:49:22 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:22 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v2 3/5] zsmalloc: add deferred threshold compaction
Date: Sun,  6 Dec 2026 17:48:52 +0900
Message-ID: <20261206084905.2849666-4-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261206084905.2849666-1-senozhatsky@chromium.org>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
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

Removing the shrinker stops mid-swap compaction stalls, but workloads
that free objects (app exit, large swap-ins) can leave fragmented pools
behind [1] if userspace does not trigger compaction, or when swap-out is
proactive and never hits global memory pressure.

Add a per-pool delayed work queued on system_dfl_long_wq with a 5s
delay.  The idea behind a 5s timeout is to space out zs_free() bursts
(which are common) and compaction.  This, basically, replaces shrinker
compaction, that triggers only under memory pressure and potentially
overlaps compaction with heavy swap-out IO, with a proactive compaction
that keeps pool fragmentation below requested margin (even on a system
that is not under memory pressure).

Pools default to ZS_DEFAULT_COMPACT_THRESHOLD (5%); callers can adjust
or disable deferred compaction via zs_set_compact_threshold().

x86_64 QEMU/KVM (LZ4 zram):

Proactive swap (memory.reclaim, 16 x 20 MiB apps, kill half each round,
4 rounds, 12s settle):
                                    shrinker  removed  deferred (5%)
  Post-settle overhead avg (MiB)        72.2     72.2            3.0
  Post-settle overhead avg (%)        48.86%   48.86%          3.79%
  Total pages_compacted                    0        0         17,886

Without global memory pressure the shrinker never runs and 72 MiB of
holes stay allocated, while deferred compaction frees 17,886 pages once
after the delay and keeps overhead at ~3 MiB (3.8%).

Active swap churn (4 vCPUs, 512M RAM, 4 x 140 MiB, 16s, 3 runs median):
                                    shrinker  removed  deferred (5%)
  Mid-swap mem_used (MiB)              136.1    140.9          140.5
  Total pages_compacted              220,864        0              0
  Access p99 latency (us)              13.89    13.93          13.81

Under active swap churn incoming swap-outs refill holes on their own,
so deferred compaction compacts 0 pages mid-swap, whereas the shrinker
compacted ~221k pages for a ~4 MiB difference.

Parallel munmap (8 vCPUs, 8 x 64 MiB swapped out, 10 rounds):
  shrinker removed:           median 8.84 ms (mean 9.09 +/- 1.62 ms)
  deferred (threshold=0):     median 8.59 ms (mean 9.03 +/- 2.13 ms)
  deferred (threshold=5):     median 9.16 ms (mean 9.70 +/- 2.12 ms)

All three are within noise, with no measurable zs_free() regression
from fast zs_class_can_compact() check.

Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [1]
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 include/linux/zsmalloc.h |  3 ++
 mm/zsmalloc.c            | 97 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 100 insertions(+)

diff --git a/include/linux/zsmalloc.h b/include/linux/zsmalloc.h
index 3232bc9c33b2..a90079bb00ad 100644
--- a/include/linux/zsmalloc.h
+++ b/include/linux/zsmalloc.h
@@ -12,6 +12,8 @@
 #include <linux/compiler.h>
 #include <linux/types.h>
 
+#define ZS_DEFAULT_COMPACT_THRESHOLD	5
+
 struct zs_pool_stats {
 	/* How many pages were migrated (freed) */
 	atomic_long_t pages_compacted;
@@ -54,6 +56,7 @@ size_t zs_huge_class_size(struct zs_pool *pool);
 
 unsigned long zs_get_total_pages(struct zs_pool *pool);
 unsigned long zs_compact(struct zs_pool *pool);
+int zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold);
 
 unsigned int zs_lookup_class_index(struct zs_pool *pool, unsigned int size);
 
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 6e4caf264330..f5a0f9cd4393 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -32,6 +32,7 @@
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
 #include <linux/sprintf.h>
+#include <linux/jiffies.h>
 #include <linux/types.h>
 #include <linux/debugfs.h>
 #include <linux/zsmalloc.h>
@@ -41,6 +42,7 @@
 #include "zpdesc.h"
 
 #define ZSPAGE_MAGIC	0x58
+#define ZS_COMPACT_DELAY	(5 * HZ)
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -273,6 +275,8 @@ struct zs_pool {
 #ifdef CONFIG_COMPACTION
 	struct work_struct free_work;
 #endif
+	unsigned int compact_threshold;
+	struct delayed_work compact_work;
 	/* protect zspage migration/compaction */
 	rwlock_t lock;
 	atomic_t compaction_in_progress;
@@ -426,6 +430,9 @@ static void init_deferred_free(struct zs_pool *pool) {}
 static void SetZsPageMovable(struct zs_pool *pool, struct zspage *zspage) {}
 #endif
 
+static void maybe_schedule_compact(struct zs_pool *pool,
+				   struct size_class *class);
+
 static struct zspage *cache_alloc_zspage(gfp_t gfp)
 {
 	gfp = gfp & ~(__GFP_HIGHMEM | __GFP_MOVABLE);
@@ -1492,6 +1499,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 		__free_zspage_lockless(zspage_to_free);
 		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
 	}
+
+	/* Created a hole in a partial zspage, check if compaction is needed */
+	if (fullness != ZS_INUSE_RATIO_0)
+		maybe_schedule_compact(pool, class);
 }
 EXPORT_SYMBOL_GPL(zs_free);
 
@@ -2123,6 +2134,90 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
 }
 EXPORT_SYMBOL_GPL(zs_pool_stats);
 
+static unsigned long zs_pool_can_compact(struct zs_pool *pool)
+{
+	int i;
+	struct size_class *class;
+	unsigned long pages_to_free = 0;
+
+	for (i = ZS_SIZE_CLASSES - 1; i >= 0; i--) {
+		class = pool->size_class[i];
+		if (class->index != i)
+			continue;
+
+		pages_to_free += zs_can_compact(class);
+	}
+
+	return pages_to_free;
+}
+
+static void async_compact_pool(struct work_struct *work)
+{
+	struct zs_pool *pool = container_of(work, struct zs_pool,
+					    compact_work.work);
+	unsigned int threshold = READ_ONCE(pool->compact_threshold);
+	unsigned long total_pages;
+	unsigned long pages_to_free;
+
+	if (!threshold || atomic_read(&pool->compaction_in_progress))
+		return;
+
+	total_pages = zs_get_total_pages(pool);
+	if (!total_pages)
+		return;
+
+	pages_to_free = zs_pool_can_compact(pool);
+	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
+		return;
+
+	zs_compact(pool);
+}
+
+static void maybe_schedule_compact(struct zs_pool *pool,
+				   struct size_class *class)
+{
+	if (!READ_ONCE(pool->compact_threshold))
+		return;
+	if (delayed_work_pending(&pool->compact_work))
+		return;
+	if (!zs_class_can_compact(class))
+		return;
+
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
+			   ZS_COMPACT_DELAY);
+}
+
+static void init_deferred_compact(struct zs_pool *pool)
+{
+	INIT_DELAYED_WORK(&pool->compact_work, async_compact_pool);
+	pool->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
+}
+
+/**
+ * zs_set_compact_threshold - Set deferred compaction threshold for a pool.
+ * @pool: pool to configure
+ * @threshold: fragmentation percentage (1..99), or 0 to disable
+ *
+ * Deferred compaction runs when reclaimable pages reach @threshold percent
+ * of the pool's allocated pages. Setting @threshold to 0 disables deferred
+ * compaction and cancels any pending work.
+ *
+ * Context: Process context. May sleep when @threshold is 0.
+ *
+ * Return: 0 on success, or -EINVAL if @threshold >= 100.
+ */
+int zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
+{
+	if (WARN_ON_ONCE(threshold >= 100))
+		return -EINVAL;
+
+	WRITE_ONCE(pool->compact_threshold, threshold);
+	if (!threshold)
+		cancel_delayed_work_sync(&pool->compact_work);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
+
 static int calculate_zspage_chain_size(int class_size)
 {
 	int i, min_waste = INT_MAX;
@@ -2165,6 +2260,7 @@ struct zs_pool *zs_create_pool(const char *name)
 		return NULL;
 
 	init_deferred_free(pool);
+	init_deferred_compact(pool);
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
@@ -2257,6 +2353,7 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
+	cancel_delayed_work_sync(&pool->compact_work);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
-- 
2.56.1.987.g2ec0ab4260-goog

