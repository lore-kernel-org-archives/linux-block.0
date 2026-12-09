Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798775;
	b=zYTgDepXo7ENI1Ggp5seCqsKgudo47pOhSYxparcCFCYHnJuUupK9MIL0JaMS3Fx23yj
	 TtkZVV5359fb44xZE1/JXD3Dvs0xgka5nu3502JqwJNGNCcdo6SjEKgDm7HwceAw7qE7D
	 VJV0qo44RPV92rCAm6dxlv6MmQkdPQGzuIxsfqlz/MtvlPGQ+DNi19RBsul2+Z3bvNgUm
	 jVAQK1db9UrI1xAKnkpYGRUiuYOfEluZ1gwR1r499GaRmt1ndCr6y6PBJhiJLoGUvapiY
	 hAxplVFKu0peWZkGuoctLTOBFLhTsv/ugZRQGgeZz5iLyy6KiGVlhlkaUgBHP7dB2wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
	b=Qph6eMriKNPQ69GeiOXpg8dm6L0871SVsekMWEptQKQsYYWSl66eOeQMG3jzTOPNR8v+
	 Bv11GfEyAMWq+JY461qEOSXOf3YtZ77SOClbAtaH4NrH/mQ4rgASmfXTvatfGVLjqG1JE
	 UvVQLg8bDPp3tHd1bXZL5a4rtB7z/+q4PeHtwyGyc8lnRWNzIwElAXFh0+Zd3T/5Q2Blu
	 xhcZd2HAAv9wFOkZNV1X1rfVVy5Td/I2E6c4VfXg+teC2zOBRcBBPNOQrmslGDTZm9oNq
	 XiWhWzbrXWDVUeEgAdmiSdqzqDqjL1c0s/XARpuP0ZGP/dVlgciqh5Y2/YuGwydY3Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QM2M70t4;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A61606A31D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 06:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QM2M70t4
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02ee04378so5472105ad.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 22:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798775; x=1797403575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=QM2M70t4KXk+tQ8Ooqrvv42PZsHBJ0hXCPDae7r9dBaGU0+gMsRjI1+wJLBDQ5I7TB
         Q89uuJt4KnmmKxo5tSnZ82Ein3u1bNqPQvqje8JxZRpM9nrjkhRNIggkSHa2uA5tBalp
         Y9kmRmBBTy0kjHoKEU9wkbzdx9BYTHWP+n0iA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798775; x=1797403575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=02UISF78CFjJTo9pvml/OQfY95Vwb9PLqh3fn/on3a4DXGfGngTc8K+3qlXZ1qt582
         Pw+3aWlvh/r2gkdoBCCKRUT5VCZHikGfkkBaCB7Lca03bsJDgSuQ+8zwZzGnI8mAVzLh
         vh3jDLOPU2jL6mkn2583PWouweFy2W6uvNBdsZdw5DvaiA+4NLtq8Uoi5WC9b40JK7Qo
         1gosUez+SDxA0frYBb5IoAaCxKpkdeUjB96FUqXzPQvaEHpCMNw4RHyxAuBEP0B7Bnxs
         U+sWGDs3cxZzPCCsnLJDEMwmBlTRzTUbuP6KItPpkBIh44qK4Gen+pehJmaqy9prYyBf
         dsZA==
X-Forwarded-Encrypted: i=1; AL+hErEOn+Sw/pIVIDeU4USyvxTzc3rg/U380ZyFLARRGGZsEwb6KnYxrXirLF9yLkXj6EyTY2j/D/VM7YY9NQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/4iB+pcWZ4qpGgaYLsjoFd+8yw+4HWfz/3N6tExp0M4Uep1o9M
	jalef9obXNVL3zkPxvuRSYhLkiJQMM64BCC2IkNmjyTt2fsOuF0PTcUVzLB4abPN4Q==
X-Gm-Gg: AZFdTZdZJqZaivs5+qvHVU/8JZ0TMgUNglnMy2nptTqF4BsmZVcWRHb2A+DxQD0qaFA
	kNcnduw0efSed7WQYIK4VpyYXHg4b2hP5/5uQ/1BN2OVr4lePKJDiAzbOD5yDqydwzZJWmRCRrT
	r/cJEpLgoMFqb60RDteg0PwUdqGqZsZMd2xZLdUJ/u4NbzWP5asAg5k81IiXhhhTDH+gnVGz+2g
	ItZPveenDBrVqitHF+8QC7/UpYW3ABjD47rocUNEbhr8khAKMwCW4jd0mO7LuO2I+RHltJ1JYgy
	tmoUVil2ZesBtzyLkatVuKK6hFlr/dtUg32m55R73YLcvRpWJcaNi9RncRtIMggbR4vX1saZD9m
	KN2n/oo7InztGNbsKtyYeZCi14b6xsk8rfMCxNs2qdWUxpbCscbiVMXFIYUvROoVU0OHZG18IoS
	z7wwubEXU3GU8uhqDWkZY/plvb3aFiz6G95XE5rcAyQ7C621PVTNCD6LNhM6/YdzuRohLhHGXhs
	wG4A33yX9gflz/pejzmKq4NXeNcouYwJ0QBDdQecVDNV/Yn2yp+uiveuHfJYTkQwLQvbuGdLCJd
	FVeY9HB1IUmbzF0IoQGjEthV42eaWzqD/pHVgQmlKYxVuJoxqB0I43N2/qifspOenhr3rKXgjHX
	FvaT3McnbablIQ+NC
X-Received: by 2002:a17:903:4690:b0:2f0:3123:8995 with SMTP id d9443c01a7336-2f42c418ae3mr19466825ad.22.1796798774840;
        Tue, 08 Dec 2026 22:46:14 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:14 -0800 (PST)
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
Subject: [RFC PATCH v4 1/5] mm/zsmalloc: remove shrinker
Date: Wed,  9 Dec 2026 15:45:38 +0900
Message-ID: <20261209064551.1637354-2-senozhatsky@chromium.org>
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

