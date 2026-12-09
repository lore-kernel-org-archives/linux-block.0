Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798782;
	b=F0fpm0Rh1cvDSVPStahUuzy3exEdiazNIkaaBIbWlNDt4XchGIZcS/j5TALlvaWatMXX
	 ogLCntsijIhUBJed1xbE3XyV0J2aE6Gq1xot98jeRWnPiwGL8WIGJnMDR7fc6XOQ0k18j
	 NFj3M455kHE1c/kjpZpDdvXm1ii8oD2MNYeRmG6W9A1JSXGWyhtfLUYGcAnMQgt6QpbLX
	 JKJkI2zcEN84ppv6ZSE/EmpIJbDRNCNgdYufHgSWa3JsplLUqY5thQjaZXRNGjiO3Oi5S
	 vW6KNhIv9sAc/JuaTVJDPdtCRxy2WFzVuniRmCJTBu1tvYZOFETdYBv/jgmv7NhchaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tXO3Qj5K+cdIKdqmqHEag8kTujLVP1faYkLeB24L6sM=;
	b=ZJyDcSGmRO48+H4k758Q2Mz82SpCZzvpf1QzvH3IuCsKu+gC3OX5DzxD1IN8+8XLwkUY
	 NmZk2wLssiG6iucMWmzp84rc4uOvLhyVaaRSg7aZioGhsj0UnUclc+oPFve0TfyeJahs9
	 f60l5cLGYAKlXnM/EJ6khdoeuBbFjHoCD89HR6ar2IteTgWmk+Ddi5N+bEEolS5RCueVC
	 0oC2r/66JFARYCO692WgjuoyPf8W6PCQzSR5+/u5SDEpWeg/h+wLvikNdfpY0f2IdMl8u
	 ovRuVXYE7TBQ39dtzFSNE5Is49/OEiTOYLFxd+nko7rC1phc6Rvr9j8RuPxrvthEonQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d7cc5scy;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24876606A32F
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 06:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24876606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d7cc5scy
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f01f296937so5541745ad.3
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 22:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798781; x=1797403581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tXO3Qj5K+cdIKdqmqHEag8kTujLVP1faYkLeB24L6sM=;
        b=d7cc5scyMyQGatyGgdbEHdrf3pGHm0nHnxUQ7pRZaO4uvZgGOHu+Veiwn2GqqNBAqI
         HAjPWOM1pG7Ehz/5Ug18SV+9E4Ihiutpr+FBnEMVAYjfZVOxtPtctov4/rtjG6rO/ThH
         Jn79UH8ajKF9Z2oXapKupwIDOYzmsivRQ7pss=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798781; x=1797403581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tXO3Qj5K+cdIKdqmqHEag8kTujLVP1faYkLeB24L6sM=;
        b=apZn24bYnSGLuU3+6+KYWs5LTpjdvm1ot82qL7ZeublKJqVC9NvjYH/q8er8MHu994
         gJckJt4oGVGzIrQc4nMCxXw1mJSCrf9s7I7n1dDweN2fMayHUYQVunxlGT7stMHs76s6
         1sl5YciMUEZO/9DTUSVY6lb1tXYhgrlODgu1U/Ek74UNKkpUzHjRHfgM0WUJY+KSPviX
         +jne8O8+P1+N3+6b3rl1dq1iakjXyw/pQ4/6gGCbaYv58JrOsHKoPw41g18SXsmr2cZ3
         0ic9hBC15LI7OoibDuoqVwBN9IJbcbAr5v+ZBM/Dj0b3sRkGtik4gg9XBp+9v7nBdcPV
         S5Uw==
X-Forwarded-Encrypted: i=1; AL+hErECGtUHMBL5C8sKW69llIllxNXGVibxuOkrAcFjDmumfh6wRi+zE1UmS57FrC7GEcsQc6t4thZOIh1Rjw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/eL/a+3marMjCBfPY/fQnwgn0+IDFpyRrkidpcEIsoG1OkgUHA
	xcFxDEmBJKFUKmq9hI9Fg8HnnuHQuKEtQ83jXH8fL16uzKXr/aNPv257oSCPULn8Yg==
X-Gm-Gg: AZFdTZfACWQG4mal1/f0ZFDZuj4eS0MuLNkOw0/Mwez6x04UTIIYDGpqLXFuHKFeVCP
	8MsdOQzjz7oJAPGuZnjznjFzPUiPZCEA2plza6Fi8FD/mdS3FQf70sOcl/8695rsaJmK8INy+vO
	SvN3MBxnv3Sw5sxZ9cGnbco09f6wB38c0SIxBrMjx9rUzbYPWrEZ7eeAraNi6+QN+6goj4uEnO2
	gnEQ6n0eROo3mkV2dvbn7YSgO6esgjDdwKLpObFJcsOHrmb/2IkQGvTaZjigyTNxhpDsltjlRJZ
	29moIphZuN5zQSgGGCVCn1YN2xMdxLynOlFaCurG05ZrAlkiZEu/q9Pprx09zK4RMl1GffhJsyG
	A5qBeBvwVA3xDuOw6jSItOx6kMEhwhSV8/BrworR6wkFiTmGEFf3KfXhhWWglbwDnCrv4bcZX2s
	4SrmlEFyJ3wfpLuYL61qXCR56tdS2gfmhdz9R9hnRnBQp+pvzdKktMow0h40uOgQ1JEiG+kEk2L
	TG8oVVww/+567OpJ+i9T8/XdQwf2EaAPdigccn0Z3dvlYrtF+gbnFB57qC252VyQe/XcTGRBDzH
	5dfeex3b5O8f2oX4IDtW7Ot4ouyVCDKJAIiOYPsO+RTjyBdgtBWNm51Zc87nL1Te2nGLwHdW/ip
	useJuWn+VxWCUKXbm
X-Received: by 2002:a17:902:ce10:b0:2f0:41c7:9a3c with SMTP id d9443c01a7336-2f42c34a734mr20410975ad.8.1796798781562;
        Tue, 08 Dec 2026 22:46:21 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:21 -0800 (PST)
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
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v4 3/5] zsmalloc: add deferred threshold compaction
Date: Wed,  9 Dec 2026 15:45:40 +0900
Message-ID: <20261209064551.1637354-4-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209064551.1637354-1-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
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
delay.  The 5s delay, counted from the first zs_free() that leaves a
compactable hole, lets short zs_free() bursts (which are common) finish
before compaction starts.  This replaces shrinker compaction, that
triggers only under memory pressure and potentially overlaps compaction
with heavy swap-out IO, with a proactive compaction that keeps pool
fragmentation below requested margin (even on a system that is not under
memory pressure).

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
 mm/zsmalloc.c            | 93 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 96 insertions(+)

diff --git a/include/linux/zsmalloc.h b/include/linux/zsmalloc.h
index 3232bc9c33b2..7c689135cdc5 100644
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
+void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold);
 
 unsigned int zs_lookup_class_index(struct zs_pool *pool, unsigned int size);
 
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 6e4caf264330..e9ab8438835f 100644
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
 
@@ -2123,6 +2134,86 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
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
+	if (!threshold)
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
+ * compaction. Any pending compaction work is cancelled.
+ *
+ * Context: Process context. May sleep.
+ */
+void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
+{
+	if (WARN_ON_ONCE(threshold >= 100))
+		return;
+
+	WRITE_ONCE(pool->compact_threshold, threshold);
+	cancel_delayed_work_sync(&pool->compact_work);
+}
+EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
+
 static int calculate_zspage_chain_size(int class_size)
 {
 	int i, min_waste = INT_MAX;
@@ -2165,6 +2256,7 @@ struct zs_pool *zs_create_pool(const char *name)
 		return NULL;
 
 	init_deferred_free(pool);
+	init_deferred_compact(pool);
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
@@ -2257,6 +2349,7 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
+	cancel_delayed_work_sync(&pool->compact_work);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
-- 
2.56.1.987.g2ec0ab4260-goog

