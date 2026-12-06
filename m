Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546958;
	b=q1oT9NYMngQbMcltI198aHvbgHIUkB5NDdMcQroNEINK4fFZUP5WsYWYyTPk/lnh/oE6
	 7+jSKr5DYwG4KvJ7rNZD+L1cBq0Il+1ESg3eO//srs7bDmsTWYOemQheKwQFy7AbQLFOO
	 Tnw/Bs3+0ZrT0vi208XJLa9owMM3M1IN5Gd4lgfAiKqHAwuZw3G0CGGFSVXv2QgSMEMej
	 +ktBVTyfDO8h04HHYw3MggOkk1tY/A8dstHJftNytdoG+AP0545uP/KiClDGOqqYPWRXY
	 M+AinlbYhXNydEyDCZivavqr+g3Ir/VypJQP2QTdRKB1g8S7FESZEmRLHezUFTnVm3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
	b=EosesZ+S9LGFzdMvAqqcb6ES7Kqb1O/SgNtSJSnQqVCx48Ts/ka0/BVclSqxqD6bhsH4
	 +4J8UXFF6mh6OtyCnRurPYYB/DIyXWnavNtXp2pXaGqYbUua+/lzsRJI6lWi3XCMhfS2i
	 MEohxEI4TvJP/h3XzyYPJRSyf9anhKAvNeYqbsHFgNb9YODMmgCPLsVQMHXLlICt0RABY
	 sXOpQgxOCLJrKJ5NvmzQ6Kk3fuN3WXUwsdF4/RoO/ibCk3TzeFj7T94Ox4kFiTqWqMkYA
	 9BKRV3CLUXNAZQcIUqCBgmSu21gbMyHldHoGKIYaZD1AZwpWfe46HRVfcB2DehCVqSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GiXukmvZ;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D478E606A32F
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 08:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D478E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GiXukmvZ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c71feeeaso3017936eec.0
        for <linux-block@vger.kernel.org>; Sun, 06 Dec 2026 00:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546957; x=1797151757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=GiXukmvZUuPzCLNVn7qntjdFp2NOckq6V9XF8ivyOWLkCYKjfqRrFS6Sb/zRmlBaX7
         qdrHNPILOfZROkwNM3ki4nuVN1lpBhZ4EN5iWhmKcKShAVN/EWqn3hBc6d5zb1NMIVZE
         qaDxmf6/itGNJjnYJxArpry5gneaXP4Yfy90s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546957; x=1797151757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=1OzpcpwRKihsQSF63m73s3TcLFvD5ywBScCC2XOqrRdYMw1rD4HVSfUZ6diIVgr1UF
         5OPi5+ht62lrHzPjphKaHggETcH6mwlc7nETwFzrYD8aCEnXs2340iZzu5yHu0y1jL3F
         m4Ojw/q5U+sJK5/Fg6icuxwI+TjX1GePW6YjWWZPGniPqkBZm9IE/utOhWl4UtOV4STl
         FW2MiKYpSwDzZ2XUwvijNHRhgmuvsC08ndAhMHcTGlzY/v15Itf+bC3BLzODtE0J1MXY
         OFGPXQk+NSwiPMu/PgjwaBTU8xJrVKtiyZCUBCniEsDsIy1apSEy4CGeA4iGqI1Rgurr
         dG6w==
X-Forwarded-Encrypted: i=1; AL+hErGmGnVZR125jtVi0pdfVppkniHBR/NCtmw2QsRNLcSWAyiR87yidP54KHT37YpUG78BFOdtolWU4Bsp7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHc1WSEi8PUTH4Tt43M37uS3nvPLAelXnT9Q3q+/ghaiC+W2V6o
	MNXcOZH6qu21Jq9dcvHam0TsU/Vy7mywgUbpyLFlc476rI9ow0H0qgYQ1m97xfCHYw==
X-Gm-Gg: AZFdTZehbZmgjOBsrS4HoHEeVMGICm5x1+ZKsy0sZSafg5i4VGShyJ7nJyB4HZ+xy8W
	sPMRRzUG4F0xiLxFdMOXeyoERMud0Bar7YvJYEClchFwgZRpGuO5PL6kMA+1WoMZaR3++/5d7KD
	IXn8WzzxOjUxVRVMH4Q1jQ9Da4YkZ6XCp0sZ/Q/UkvSBt+ynBChE0379TmS6+IzbBInl+lmK1m3
	ZLUeLxWIw3bZJlEkcmwDdKiBZ3k4cvoOEwroRawS7NdukE1VPTeljkGay+96DV5lIm0SNeZP26V
	jCJ7Bmqw09176991j/a57cvHTuMJ479jx8V0KLpH/H3tto4UPERnv41caRKl6JaNRitwjXuEIQ/
	4EswuXvGftWuD0+2vMVn5AG5RLLFosbkLjk//jSwshMPJdkixT2WYIalQ1mBgkEv9U49HSHI835
	cxQnOuM+pqsPhSK/E1YllhczG3oIquUz8f5uMCpdeVHJ7KfRpbtdKVrLhLPpULgWjIEPGUacj2a
	5o3V7omCmxHRu+ltTqg3z7Qg+clK6NgKbwyfzQXUKhr1PjsTC3ZVzLZeTazs0R8gbuQTWIkdTJA
	iL/YrErQmc84LffSt0MvZ0soLRVhEw1VjAPVZw0vegQw8FzM38ED6mGRPgMxfdGVu8l54D8Ht5o
	4E7lb+d44nfn+LPGMOmo=
X-Received: by 2002:a05:693c:8857:b0:386:aaac:7017 with SMTP id 5a478bee46e88-387521d5939mr7289780eec.26.1796546956507;
        Sun, 06 Dec 2026 00:49:16 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:16 -0800 (PST)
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
	Chris Wiseman <chriswiseman@google.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v2 1/5] mm/zsmalloc: remove shrinker
Date: Sun,  6 Dec 2026 17:48:50 +0900
Message-ID: <20261206084905.2849666-2-senozhatsky@chromium.org>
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

From: Chris Wiseman <chriswiseman@google.com>

zsmalloc registers a shrinker to run automatic pool compaction under
memory pressure.  Because zs_shrinker_scan() calls zs_compact(), it
ignores sc->nr_to_scan and compacts every size class, taking
write_lock(&pool->lock) and per-class locks (dropping them only when a
destination zspage fills or pool->lock is contended).  During active
memory pressure, swap-out allocates concurrently from the same size
classes, so physical pages freed by mid-swap compaction are immediately
reallocated.  Incoming swap-out refills free slots on its own, while
shrinker compaction contends with page faults and swap-out.

In the RFC discussion, Xueyuan Chen reported compaction stalls up to
269.68 ms (p95 38.86 ms) on a 12 GB Android device.  Testing on ARM64
QEMU shows that removing the shrinker eliminates mid-swap compaction
churn without increasing active pool memory usage for either zram or
zswap, and cuts zswap page-fault latency under active swap-out:

ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-out):

                                       Before      After
  Pages compacted mid-swap              2,218          0
  zram mem_used_total (mid-swap)     121.0 MB   120.9 MB
  zram mem_used_total (post-compact) 111.2 MB   110.9 MB

ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):

                                       Before      After
  Active swap-out pool size           95.9 MB    95.1 MB
  Active swap-out p50 fault          3,262 us   2,414 us (-26%)
  After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)

For zram, userspace can still trigger compaction explicitly via
/sys/block/zram<id>/compact (zs_compact()), and mm_stat's
pages_compacted now reflects manual compaction only.  For zswap, the
shrinker only reduced pool size after new swap-outs stopped; as
discussed on the RFC thread, reclaim-time compaction hurts active fault
latency without reducing active pool size, and any proactive compaction
interface for zswap can be evaluated separately.

Remove the zsmalloc shrinker callbacks, registration, and header
include.  Because zs_register_shrinker() was the only remaining reader
of pool->name (zs_pool_stat_create() passes the name parameter directly
to debugfs), also remove pool->name and its kstrdup()/kfree()
allocation.

On arm64 defconfig (4K pages, Clang), this shrinks struct zs_pool from
2128 bytes (34 cachelines) to 2112 bytes (33 cachelines) via pahole and
reduces mm/zsmalloc.o object size (scripts/bloat-o-meter):

  arm64 defconfig (Clang):   30684 -> 30127 bytes (-557 bytes, -1.82%)
  x86_64 minimal (GCC):      12584 -> 12169 bytes (-415 bytes, -3.30%)

Link: https://lore.kernel.org/cover.1786003779.git.xueyuan.chen@vivo.com
Suggested-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Suggested-by: Yosry Ahmed <yosry@kernel.org>
Signed-off-by: Chris Wiseman <chriswiseman@google.com>
Reviewed-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
Acked-by: Yosry Ahmed <yosry@kernel.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 mm/zsmalloc.c | 76 ---------------------------------------------------
 1 file changed, 76 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index a1b6161fd237..e4a359fcfaa8 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -32,7 +32,6 @@
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
 #include <linux/sprintf.h>
-#include <linux/shrinker.h>
 #include <linux/types.h>
 #include <linux/debugfs.h>
 #include <linux/zsmalloc.h>
@@ -264,17 +263,12 @@ struct link_free {
 static struct kmem_cache *zspage_cachep;
 
 struct zs_pool {
-	const char *name;
-
 	struct size_class *size_class[ZS_SIZE_CLASSES];
 
 	atomic_long_t pages_allocated;
 
 	struct zs_pool_stats stats;
 
-	/* Compact classes */
-	struct shrinker *shrinker;
-
 	struct dentry *stat_dentry;
 #ifdef CONFIG_COMPACTION
 	struct work_struct free_work;
@@ -2109,62 +2103,6 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
 }
 EXPORT_SYMBOL_GPL(zs_pool_stats);
 
-static unsigned long zs_shrinker_scan(struct shrinker *shrinker,
-		struct shrink_control *sc)
-{
-	unsigned long pages_freed;
-	struct zs_pool *pool = shrinker->private_data;
-
-	/*
-	 * Compact classes and calculate compaction delta.
-	 * Can run concurrently with a manually triggered
-	 * (by user) compaction.
-	 */
-	pages_freed = zs_compact(pool);
-
-	return pages_freed ? pages_freed : SHRINK_STOP;
-}
-
-static unsigned long zs_shrinker_count(struct shrinker *shrinker,
-		struct shrink_control *sc)
-{
-	int i;
-	struct size_class *class;
-	unsigned long pages_to_free = 0;
-	struct zs_pool *pool = shrinker->private_data;
-
-	for (i = ZS_SIZE_CLASSES - 1; i >= 0; i--) {
-		class = pool->size_class[i];
-		if (class->index != i)
-			continue;
-
-		pages_to_free += zs_can_compact(class);
-	}
-
-	return pages_to_free;
-}
-
-static void zs_unregister_shrinker(struct zs_pool *pool)
-{
-	shrinker_free(pool->shrinker);
-}
-
-static int zs_register_shrinker(struct zs_pool *pool)
-{
-	pool->shrinker = shrinker_alloc(0, "mm-zspool:%s", pool->name);
-	if (!pool->shrinker)
-		return -ENOMEM;
-
-	pool->shrinker->scan_objects = zs_shrinker_scan;
-	pool->shrinker->count_objects = zs_shrinker_count;
-	pool->shrinker->batch = 0;
-	pool->shrinker->private_data = pool;
-
-	shrinker_register(pool->shrinker);
-
-	return 0;
-}
-
 static int calculate_zspage_chain_size(int class_size)
 {
 	int i, min_waste = INT_MAX;
@@ -2210,10 +2148,6 @@ struct zs_pool *zs_create_pool(const char *name)
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
-	pool->name = kstrdup(name, GFP_KERNEL);
-	if (!pool->name)
-		goto err;
-
 	/*
 	 * Iterate reversely, because, size of size_class that we want to use
 	 * for merging should be larger or equal to current size.
@@ -2291,14 +2225,6 @@ struct zs_pool *zs_create_pool(const char *name)
 	/* debug only, don't abort if it fails */
 	zs_pool_stat_create(pool, name);
 
-	/*
-	 * Not critical since shrinker is only used to trigger internal
-	 * defragmentation of the pool which is pretty optional thing.  If
-	 * registration fails we still can use the pool normally and user can
-	 * trigger compaction manually. Thus, ignore return code.
-	 */
-	zs_register_shrinker(pool);
-
 	return pool;
 
 err:
@@ -2311,7 +2237,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
-	zs_unregister_shrinker(pool);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
@@ -2335,7 +2260,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 		kfree(class);
 	}
 
-	kfree(pool->name);
 	kfree(pool);
 }
 EXPORT_SYMBOL_GPL(zs_destroy_pool);
-- 
2.56.1.987.g2ec0ab4260-goog

