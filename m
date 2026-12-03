Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292863;
	b=UjuYFk4rCPq2og8y/Ht55HGXFJj5phI/nUtvMzpVOgjySyJVDBBrrsUYkB18sGXixAMR
	 Hs66AzJuWDhzuncfX6qpuF85ZdBrGXeUzOauQFTebns48GkVjFBtqyXoQQy7Rir9rjaWN
	 gWNa7uMsyMymhbJhXcPXNOLO3Nx5q4FSnsTR4Kjk7OD+HpkxeVCrvVGeHrWMyiOhSXJgk
	 yIor1P8AC9oT5oPOCkdJTxDAk4pqzYAqarscBaRz17Ffhj0/8qLLHrdxi/r5gAR44VJCv
	 eGSzsly6U8y3wUT5BW7YNly2Gl4Eki8uU9eE0jD+yJHTd1YRzXJa/vQRQxoe2E0AQGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
	b=UtkOXQ3Ob0c5cPb9cX3Z/uCHuwfSAYFd2f2MEy5tZxTNQ2pMQkTD0PFCdkCqyIbSrzvi
	 uXBM99R+gVkzX6IJlJAAWH8C6+8LKAfgIGMpFRLmbOrfM/EcXNd6avo3KFF4s6QGFiXKN
	 AU7D7yY45NyNJNom7ERZSz/SAvgCNTa2SFyqYmlnZUdtuWCxRcq+fcB3cakiKxmIb3Hds
	 oL+li6zAlffOni9SIFbWKWo8LPTcVlPEfsq/Se+sJ9Lh3hkuvxUNCsge1hC3Z7uMFP6yO
	 B8P7H9saJQeWo3b6sIoiV1oA0YSe8AaL8YEk7quvmy5IL6bO3xubXescAyJcaCJAfsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LwkOmfad;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B75606A335
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 10:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B75606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LwkOmfad
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso19709143eec.1
        for <linux-block@vger.kernel.org>; Thu, 03 Dec 2026 02:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796292862; x=1796897662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=LwkOmfad0zFGl129WxTLvajAs9T/rq4nnhHqwQgL7DJ6DlfBV2Bt7cJizrxy81zssW
         SPTFoGJsjeGgp4J5KY2oM2pbo3ohYVLPO4e+JKkKx+U6imXFMbrls0n+90/eppUcC8NW
         IvpXBEC3rgQsk3AKTjC04fHFC7qxssiHzEX0s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292862; x=1796897662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=KETCI0+/CqLg7C8XdV7zkeLfnvuJCxUvHRNbabXClQwQ/mpb+DaNt9y4SoFWB3+I7/
         AmDvumFED4FUcO+QQ41/dI3C1v3bBoKn3HjlxUtcnIoqv8eyuKgcSLKoWmcC6xG1vmVx
         sFVfFeRyeEuIvmoNjrtsn86/eiKghRYyVJxQB+h4Le6z6nzAF1cqsDXAcI2mnoIFQGZj
         sKKVeBL0QQwTz2nItSwtTRWbACMG4YKXFU1Mlql4R75i1Qmcoo05gLm290ZaPI2fXtyP
         fZ4j73xF5kgMdIOvMrhzVJsHJIrRA/PcfyHYUMi2CKZa7iv+SK07r2YSvhcDqiNo9y1q
         r5tw==
X-Forwarded-Encrypted: i=1; AL+hErGqFV0AZK75/atoFTFuc8hQ6fm+rJ8AN22o+5+JAxvFA4fo54VRUxZ4yiuxkNYCapkJ95aFhy1Iwyq8vQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9DDbNuT5Oq+N44CRWfmNmJC8z9urpBCrUYdxhNGZgV9qEUd3FA
	ehOvI3R35yuKfcZaWzXzFb0Y0EsGhHwWWZCi5RoSguJoqX3HXm/O0Dc9AvCqFJMVhw==
X-Gm-Gg: AZFdTZcisqdBnPfuIJqDwYKR3GcU50RlOnZk9SGFPljNwuJ2whA4lDbh0U3k/EGvNMq
	u93WVb6pWP//64Nq9e935TufAUkQF3ygWjkoKU8pkc3pqGpLbj7olsUHitond7pPrIOt4YJSxbG
	mIYLtCUKh3metPpdyjIyCIbTy8vckc+A3mztrNgB25cNfYuOyCUuqIujyJbvZyD+L5kGzqV+rEo
	55DjDOP5zeeANK4bCZfJyh+DmRJe2jW/hD07FVcmIZZf6AnBvQT7L2d073+ak8Knin5M0HcG8PM
	EMwc+QnA4a2sQPbPbOByyL+LEXp5aLfhpYbNnqsN2PkBk+ijNSa6Zm1UZHFRAvKQnMi/yPtJS6i
	0qbuTm0GxTZ+d/J1jR15xIfAp6PZ8V9Oxfmy5sWox4+qNbEnrKVqZHUesxlruHXdLNrblWOvIlP
	TzXx9I8oW2RoW0LxMh0Eo2kn5CTYTE9mnPa78DdGnuHpCbr5K5/44ybCmqYApuD4EE89E7miD9n
	9kdBCrDSUBZXRPm+jQD4tacHGWm4Ui6FZKf+qL5DU89yd5bf02YeqA9vNTQ8Nvtn5SO3G1VoOp1
	/nl2bhxE6fpQun8d4rpxWF7TKvjW/3a+E1qbAdXelSOhyNMCLIOTU7J3uFoESuPHbu68FsdTqPP
	Ka105NrhvRNkpdU5ROg==
X-Received: by 2002:a05:7300:d509:b0:385:ac93:91f4 with SMTP id 5a478bee46e88-385ac939fc3mr54662806eec.26.1796292861685;
        Thu, 03 Dec 2026 02:14:21 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm142897056eec.21.2026.12.03.02.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:14:21 -0800 (PST)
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
Subject: [RFC PATCH 1/4] mm/zsmalloc: remove shrinker
Date: Thu,  3 Dec 2026 19:13:34 +0900
Message-ID: <20261203101411.3609533-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261203101411.3609533-1-senozhatsky@chromium.org>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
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

