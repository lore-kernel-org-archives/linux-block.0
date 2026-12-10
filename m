Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887051;
	b=xBeFmuXlPk3ZmDdcR/foexLM977aSb1zcxP8L6J4sgIU1iEUyT8ZHpYBPvIYwmXKxl5q
	 58xVxENtoxpmqQ2J+DUUauohGp+fNrd3XphRsZBaZeBtcgTAvhWOGLAibOXzEDkuwmjNM
	 u+WbMIgtn7NZmnkzunmoiMYTj1rekzTq8ymcjj48IaueL50bC6ZVLM4cJxqHqXxmWnwGa
	 EgHzjb6Ez48ju7TSStZSPa3LFOpu+CdQnB63n6gcsalrFfiCA2rEq6OZJuEYDgBvu0d3M
	 UCY482FTuQ93SSzfhQGcVHOjdhUXpTxdFBMP/aBpDPHFrBR/3B5Qm17L7I27Gt72mtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zbx2F/LZzTqSt7RiLGf9uSiQJ9HgPp5SOKgMCNgKUpg=;
	b=sjAjYf4ZJ9/WqWrWRyHyBf8K6Jiv7s5ZJ8x9ZWAGfQ95MqP6I31ZbUzkxXl1bVgOfDLn
	 TrLE42bIS9J1EKE1e4vea7Uwr1ZZ/1LNIzUaPIpQ8mZ1wnoFyeSVmVIp+f2EP+DGUaRna
	 T8AuFUXMlTxpe4rnECouhRAQPIBEXTZ9re/6JvXcAk6WqrfG/es9/Ubh1LsDFSKS/+UMN
	 br8oYaEOjd9iYartEmpf9CdJ8BdP5UPYkrmSflTQzpieC3PqKbKkmM3UY9Fhxoi61mKWS
	 TM1j+Lmw+o9FMsmEaSbOKCJB804hQjIfqFFdi1kmlJ54iTYG6OyYPaG9NPyhbKlI0Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KnPhYoo7;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DBD606A335
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 07:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DBD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KnPhYoo7
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so130521b3a.2
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 23:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796887050; x=1797491850; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zbx2F/LZzTqSt7RiLGf9uSiQJ9HgPp5SOKgMCNgKUpg=;
        b=KnPhYoo7UmOt0EQvNC+1hf0P5jwkIkcR4BSN74E1wfzhoU7hqy0vWHf/9W6DA5liFg
         Nxx1yTg5GTEWaA1PbHLSnCNZ1I9DOB+J+lyoDCerm4s3mmaaIQplB/QQjAHPIYYMSEsZ
         jgP87EIjdFdGzDllevB1nfxPyyVU71P21VQtc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887050; x=1797491850;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbx2F/LZzTqSt7RiLGf9uSiQJ9HgPp5SOKgMCNgKUpg=;
        b=k2UpPA5I2xLF+pHHhk+18Y+NzZlUqXIBsGLrumDzN3RQvOgjIy1IYSITy18ugkIeLZ
         M8GnCPTO07jPqZYccXrXHWcvHidiitNN4LhwwOWwWDqPRKAyrA4Vjtn6lj/OsUHIgG7P
         z+qRextDV1qahCY4RSXHunsmzLlzjwTmrvQ6GRJb7qydH89xQQ5lbOubdwxb4eEhqKIA
         x+JF2OTUvVISXJI75rBq/5DkxmAOrDyz7TwxyylkgfDUkwJn9tINldejhiEtoWhZbXeZ
         9FeHgQeyes4GvJlTJfbYS9GpDjjrKRpNoT3yQxA6x8vAx337YRUgLamRTHs+rz78RBOr
         2u/w==
X-Forwarded-Encrypted: i=1; AL+hErFB40C4qvZW42YX1QZConHQH2gd6FHY4+c9pxBaIcU03vROhLXQSayZHx2bg/nEwxF+758rDeJLjHrD9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEHlBDLTFsdgM2FlgyAqQ9COo4i33SZEKm99baYhl+tUIB/1oJ5
	JEmOFlBIAV4oDX4Oxy0IghcmyTn4YW6uuQjJ77z9gPTfd9jBJEyByKuCSPJXdea/UA==
X-Gm-Gg: AZFdTZclOLZJI0MgXbHi3yTZbwG8vqfoucWczIXz0VL3GTLsPp2qhhy92QHrX+O6445
	T8sBwFjgljsAIPr2sgd9a790PzLK4I9gACsqgX82851GmYlwK2a2LqE3iT7+txUmgIyueuQzHdS
	wppqANMSaeJ5OFtzXiTvq+8wtrAIuCVLdvOxSgSBANZz4aUMgOnP/Q3eyXo/kduCXt6whUGMXNw
	ORbQWijG82eiGzOiGyc63LQ6ba1r+lF9U+4JS43kGMdYZ33ItRSLT+VsJlEMEIUy9QAwB2fG8Zj
	r/sQHGr55KYyFTFWtvfvZ32ypSQYOTVvhGD9pFoXMqqgXwqkcnnPJCh9E6TY2aTGwgWlLZXY7Tj
	SE4lsGuBO9apPDfEgSTv16Vn+JV1gq7DqOyQX/6G9DeA3VTAzCfVK3rQYC+LcVpDfaoHqoxWpWb
	KXrKVK+GCJrPhtEb6d1lTE7RwJMXg1NuOvyTqMZNb3r9+KlRiirO1iqFeuIc6I9O/rxOgU2i/4g
	ynwD5D/1SbEG1TB9XxCuKs6LhAyBxgJTD5IQ33nlSyeF/GA8Sw807Mwaz0an09OGovpOH1+HvuM
	GHvf9mmMeTm+tlU0HjgV3f2zlf5zBS8eQ6rjXtFoAFPZNZEJYdmgP256F4K28cu4m6ts6A==
X-Received: by 2002:a17:90b:1c8a:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b86f394e3amr5074767a91.63.1796887049869;
        Wed, 09 Dec 2026 23:17:29 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:663e:40c4:ebf5:bc47])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f92d856sm1288611a91.3.2026.12.09.23.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:17:29 -0800 (PST)
Date: Thu, 10 Dec 2026 16:17:24 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Chris Wiseman <chriswiseman@google.com>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org, Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axpJNUH6zh4WysSw@google.com>
References: <axlgXxHq494C22-B@google.com>
 <20261210015946.3091992-1-nzzhao.sigma@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210015946.3091992-1-nzzhao.sigma@gmail.com>

Hi,

On (26/12/10 09:59), Nanzhe Zhao wrote:
> Hi Sergey,
> 
> Thanks for your quick reply!
> 
> It was not until Barry Song pointed out that emails from my 126 account were
> consistently landing in spam folders that I realized this issue. Switching
> to Gmail as the SMTP server finally did the trick -- glad it made it
> through! :)
> 
> Those 20+ recovered emails were likely from when I was working on
> "mTHP-friendly compression in zsmalloc and zram based on multi-pages",
> which is currently still fighting with feedback from Sashiko...

Yea I've noticed that monster series last night :)

> > Hmm.  I see.
> > So fixed timeout is not that bad.  We probably still can do something
> > with the backoff, just need to think what.
> 
> From my stress test data, it looks like that. In real-world Android
> workloads, we often see mixed scenarios: when memory is under low pressure
> for long stretches, we probably do want the compaction work to stay backed
> off to avoid unnecessary worker wakeups. When memory pressure spikes
> suddenly, 5s might be also too slow to catch up with bursty fragmentation.

I think I'd rather drop backoff right now.  It's pretty difficult
to get it right.  Or to even justify it at this point.  I, instead,
focused on reducing the amount of work compaction does.  I think
it's a reasonable tradeoff and we can revisit backoff later, if
data suggests that we need it.

On all my tests this seems to work ok, but I'm still building the test
infra tho.

One cumulative diff, not a v5 yet.  Please test when you have time,
no rush.

---

diff --git a/Documentation/ABI/testing/sysfs-block-zram b/Documentation/ABI/testing/sysfs-block-zram
index 1ea9018a627f..41ad13aecec5 100644
--- a/Documentation/ABI/testing/sysfs-block-zram
+++ b/Documentation/ABI/testing/sysfs-block-zram
@@ -57,6 +57,16 @@ Description:
 		allocator zrm uses. The allocator moves some objects so that
 		it could free fragment space.
 
+What:		/sys/block/zram<id>/compact_threshold
+Date:		December 2026
+Contact:	Sergey Senozhatsky <senozhatsky@chromium.org>
+Description:
+		The compact_threshold file is read-write and specifies the
+		zsmalloc per-class fragmentation percentage threshold for
+		deferred background compaction. Valid values are 0..99, where 0
+		disables deferred compaction. Default is 5. Can be changed at
+		runtime.
+
 What:		/sys/block/zram<id>/io_stat
 Date:		August 2015
 Contact:	Sergey Senozhatsky <sergey.senozhatsky@gmail.com>
diff --git a/Documentation/admin-guide/blockdev/zram.rst b/Documentation/admin-guide/blockdev/zram.rst
index db256c53b127..0c18b7fd144a 100644
--- a/Documentation/admin-guide/blockdev/zram.rst
+++ b/Documentation/admin-guide/blockdev/zram.rst
@@ -254,6 +254,8 @@ compressed_writeback	RW	show and set compressed writeback feature
 comp_algorithm    	RW	show and change the compression algorithm
 algorithm_params	WO	setup compression algorithm parameters
 compact           	WO	trigger memory compaction
+compact_threshold	RW	show and set fragmentation threshold (%) for
+				deferred background compaction
 debug_stat        	RO	this file is used for zram debugging purposes
 backing_dev	  	RW	set up backend storage for zram to write out
 idle		  	WO	mark allocated slot as idle
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 0d585f01e7c2..87398c6bba90 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -1971,6 +1971,37 @@ static ssize_t compact_store(struct device *dev, struct device_attribute *attr,
 	return len;
 }
 
+static ssize_t compact_threshold_show(struct device *dev,
+				      struct device_attribute *attr,
+				      char *buf)
+{
+	struct zram *zram = dev_to_zram(dev);
+	u32 val;
+
+	guard(rwsem_read)(&zram->dev_lock);
+	val = zram->compact_threshold;
+
+	return sysfs_emit(buf, "%u\n", val);
+}
+
+static ssize_t compact_threshold_store(struct device *dev,
+				       struct device_attribute *attr,
+				       const char *buf, size_t len)
+{
+	struct zram *zram = dev_to_zram(dev);
+	u32 val;
+
+	if (kstrtou32(buf, 10, &val) || val >= 100)
+		return -EINVAL;
+
+	guard(rwsem_write)(&zram->dev_lock);
+	if (init_done(zram))
+		zs_set_compact_threshold(zram->mem_pool, val);
+	zram->compact_threshold = val;
+
+	return len;
+}
+
 static ssize_t io_stat_show(struct device *dev, struct device_attribute *attr,
 			    char *buf)
 {
@@ -2046,6 +2077,9 @@ static void zram_meta_free(struct zram *zram, u64 disksize)
 	if (!zram->table)
 		return;
 
+	/* Stop deferred compaction before bulk-freeing all slots */
+	zs_set_compact_threshold(zram->mem_pool, 0);
+
 	/* Free all pages that are still in this zram device */
 	for (index = 0; index < num_pages; index++)
 		slot_free(zram, index);
@@ -2071,6 +2105,7 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 		zram->table = NULL;
 		return false;
 	}
+	zs_set_compact_threshold(zram->mem_pool, zram->compact_threshold);
 
 	if (!huge_class_size)
 		huge_class_size = zs_huge_class_size(zram->mem_pool);
@@ -2907,6 +2942,7 @@ static void zram_reset_device(struct zram *zram)
 	guard(rwsem_write)(&zram->dev_lock);
 
 	zram->limit_pages = 0;
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 
 	set_capacity_and_notify(zram->disk, 0);
 	part_stat_set_all(zram->disk->part0, 0);
@@ -3050,6 +3086,7 @@ static DEVICE_ATTR_RO(io_stat);
 static DEVICE_ATTR_RO(mm_stat);
 static DEVICE_ATTR_RO(debug_stat);
 static DEVICE_ATTR_WO(compact);
+static DEVICE_ATTR_RW(compact_threshold);
 static DEVICE_ATTR_RW(disksize);
 static DEVICE_ATTR_RO(initstate);
 static DEVICE_ATTR_WO(reset);
@@ -3077,6 +3114,7 @@ static struct attribute *zram_disk_attrs[] = {
 	&dev_attr_initstate.attr,
 	&dev_attr_reset.attr,
 	&dev_attr_compact.attr,
+	&dev_attr_compact_threshold.attr,
 	&dev_attr_mem_limit.attr,
 	&dev_attr_mem_used_max.attr,
 	&dev_attr_idle.attr,
@@ -3155,6 +3193,7 @@ static int zram_add(void)
 	device_id = ret;
 
 	init_rwsem(&zram->dev_lock);
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 #ifdef CONFIG_ZRAM_WRITEBACK
 	zram->wb_batch_size = 32;
 	zram->compressed_wb = false;
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index bcf4280940a9..3abb1fb1cad8 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -144,6 +144,7 @@ struct zram {
 	 * the number of pages zram can consume for storing compressed data
 	 */
 	unsigned long limit_pages;
+	u32 compact_threshold;
 
 	struct zram_stats stats;
 	struct zram_pcpu_stats __percpu *pcpu_stats;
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
index a1b6161fd237..cc7af3cf1769 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -32,7 +32,7 @@
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
 #include <linux/sprintf.h>
-#include <linux/shrinker.h>
+#include <linux/jiffies.h>
 #include <linux/types.h>
 #include <linux/debugfs.h>
 #include <linux/zsmalloc.h>
@@ -42,6 +42,7 @@
 #include "zpdesc.h"
 
 #define ZSPAGE_MAGIC	0x58
+#define ZS_COMPACT_DELAY	(5 * HZ)
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -264,21 +265,18 @@ struct link_free {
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
 #endif
+	unsigned int compact_threshold;
+	struct delayed_work compact_work;
 	/* protect zspage migration/compaction */
 	rwlock_t lock;
 	atomic_t compaction_in_progress;
@@ -432,6 +430,9 @@ static void init_deferred_free(struct zs_pool *pool) {}
 static void SetZsPageMovable(struct zs_pool *pool, struct zspage *zspage) {}
 #endif
 
+static void maybe_schedule_compact(struct zs_pool *pool,
+				   struct size_class *class);
+
 static struct zspage *cache_alloc_zspage(gfp_t gfp)
 {
 	gfp = gfp & ~(__GFP_HIGHMEM | __GFP_MOVABLE);
@@ -541,18 +542,27 @@ static struct size_class *lookup_size_class(struct zs_pool *pool, size_t size)
 static inline void class_stat_add(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] += cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] + cnt);
 }
 
 static inline void class_stat_sub(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] -= cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] - cnt);
 }
 
 static inline unsigned long class_stat_read(struct size_class *class, int type)
 {
-	return class->stats.objs[type];
+	return READ_ONCE(class->stats.objs[type]);
+}
+
+static inline bool zs_class_can_compact(struct size_class *class)
+{
+	unsigned long obj_allocated = class_stat_read(class, ZS_OBJS_ALLOCATED);
+	unsigned long obj_used = class_stat_read(class, ZS_OBJS_INUSE);
+
+	return obj_allocated > obj_used &&
+	       obj_allocated - obj_used >= class->objs_per_zspage;
 }
 
 static void __init zs_stat_init(void)
@@ -1489,6 +1499,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 		__free_zspage_lockless(zspage_to_free);
 		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
 	}
+
+	/* Created a hole in a partial zspage, check if compaction is needed */
+	if (fullness != ZS_INUSE_RATIO_0)
+		maybe_schedule_compact(pool, class);
 }
 EXPORT_SYMBOL_GPL(zs_free);
 
@@ -2005,11 +2019,41 @@ static unsigned long zs_can_compact(struct size_class *class)
 		return 0;
 
 	obj_wasted = obj_allocated - obj_used;
+	if (obj_wasted < class->objs_per_zspage)
+		return 0;
+
 	obj_wasted /= class->objs_per_zspage;
 
 	return obj_wasted * class->pages_per_zspage;
 }
 
+/*
+ * Return true if the class's reclaimable objects (whole zspages) meet
+ * at least @threshold percent of its allocated objects.  Since every
+ * zspage in a class has the same pages_per_zspage, this equals the
+ * class's reclaimable-to-allocated page ratio.
+ */
+static bool zs_class_should_compact(struct size_class *class,
+				    unsigned int threshold)
+{
+	unsigned long obj_allocated = class_stat_read(class, ZS_OBJS_ALLOCATED);
+	unsigned long obj_used = class_stat_read(class, ZS_OBJS_INUSE);
+	unsigned long obj_wasted;
+	unsigned long objs_freeable;
+
+	if (obj_allocated <= obj_used)
+		return false;
+
+	obj_wasted = obj_allocated - obj_used;
+	if (obj_wasted < class->objs_per_zspage)
+		return false;
+
+	objs_freeable = (obj_wasted / class->objs_per_zspage) *
+			class->objs_per_zspage;
+
+	return (u64)objs_freeable * 100 >= (u64)obj_allocated * threshold;
+}
+
 static unsigned long __zs_compact(struct zs_pool *pool,
 				  struct size_class *class)
 {
@@ -2017,6 +2061,14 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	struct zspage *dst_zspage = NULL;
 	unsigned long pages_freed = 0;
 
+	/*
+	 * Fast lockless check to avoid taking pool->lock and class->lock
+	 * for classes that have no compactable pages.  The exact counts
+	 * are re-checked under locks below.
+	 */
+	if (!zs_class_can_compact(class))
+		return 0;
+
 	/*
 	 * Protect against races between zpage migration and zs_free() /
 	 * zs_rebind_handle() (only when ZS_OBJ_CLASS_BITS does not apply),
@@ -2024,7 +2076,7 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	 */
 	write_lock(&pool->lock);
 	spin_lock(&class->lock);
-	while (zs_can_compact(class)) {
+	while (zs_class_can_compact(class)) {
 		int fg;
 
 		if (!dst_zspage) {
@@ -2075,7 +2127,8 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	return pages_freed;
 }
 
-unsigned long zs_compact(struct zs_pool *pool)
+static unsigned long __zs_compact_pool(struct zs_pool *pool,
+				       unsigned int threshold)
 {
 	int i;
 	struct size_class *class;
@@ -2094,6 +2147,8 @@ unsigned long zs_compact(struct zs_pool *pool)
 		class = pool->size_class[i];
 		if (class->index != i)
 			continue;
+		if (threshold && !zs_class_should_compact(class, threshold))
+			continue;
 		pages_freed += __zs_compact(pool, class);
 	}
 	atomic_long_add(pages_freed, &pool->stats.pages_compacted);
@@ -2101,6 +2156,11 @@ unsigned long zs_compact(struct zs_pool *pool)
 
 	return pages_freed;
 }
+
+unsigned long zs_compact(struct zs_pool *pool)
+{
+	return __zs_compact_pool(pool, 0);
+}
 EXPORT_SYMBOL_GPL(zs_compact);
 
 void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
@@ -2109,61 +2169,69 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
 }
 EXPORT_SYMBOL_GPL(zs_pool_stats);
 
-static unsigned long zs_shrinker_scan(struct shrinker *shrinker,
-		struct shrink_control *sc)
+static void async_compact_pool(struct work_struct *work)
 {
-	unsigned long pages_freed;
-	struct zs_pool *pool = shrinker->private_data;
+	struct zs_pool *pool = container_of(work, struct zs_pool,
+					    compact_work.work);
+	unsigned int threshold = READ_ONCE(pool->compact_threshold);
 
-	/*
-	 * Compact classes and calculate compaction delta.
-	 * Can run concurrently with a manually triggered
-	 * (by user) compaction.
-	 */
-	pages_freed = zs_compact(pool);
+	if (!threshold || atomic_read(&pool->compaction_in_progress))
+		return;
 
-	return pages_freed ? pages_freed : SHRINK_STOP;
+	__zs_compact_pool(pool, threshold);
 }
 
-static unsigned long zs_shrinker_count(struct shrinker *shrinker,
-		struct shrink_control *sc)
+static void maybe_schedule_compact(struct zs_pool *pool,
+				   struct size_class *class)
 {
-	int i;
-	struct size_class *class;
-	unsigned long pages_to_free = 0;
-	struct zs_pool *pool = shrinker->private_data;
+	unsigned int threshold = READ_ONCE(pool->compact_threshold);
+	unsigned long obj_allocated, obj_used, obj_wasted;
 
-	for (i = ZS_SIZE_CLASSES - 1; i >= 0; i--) {
-		class = pool->size_class[i];
-		if (class->index != i)
-			continue;
+	if (!threshold)
+		return;
+	if (delayed_work_pending(&pool->compact_work))
+		return;
 
-		pages_to_free += zs_can_compact(class);
-	}
+	obj_allocated = class_stat_read(class, ZS_OBJS_ALLOCATED);
+	obj_used = class_stat_read(class, ZS_OBJS_INUSE);
+	if (obj_allocated <= obj_used)
+		return;
 
-	return pages_to_free;
+	obj_wasted = obj_allocated - obj_used;
+	if (obj_wasted < class->objs_per_zspage ||
+	    (u64)obj_wasted * 100 < (u64)obj_allocated * threshold)
+		return;
+
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
+			   ZS_COMPACT_DELAY);
 }
 
-static void zs_unregister_shrinker(struct zs_pool *pool)
+static void init_deferred_compact(struct zs_pool *pool)
 {
-	shrinker_free(pool->shrinker);
+	INIT_DELAYED_WORK(&pool->compact_work, async_compact_pool);
+	pool->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 }
 
-static int zs_register_shrinker(struct zs_pool *pool)
+/**
+ * zs_set_compact_threshold - Set deferred compaction threshold for a pool.
+ * @pool: pool to configure
+ * @threshold: per-class fragmentation percentage (1..99), or 0 to disable
+ *
+ * Deferred compaction compacts size classes whose reclaimable pages reach
+ * @threshold percent of the class's allocated pages. Setting @threshold to
+ * 0 disables deferred compaction. Any pending compaction work is cancelled.
+ *
+ * Context: Process context. May sleep.
+ */
+void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
 {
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
+	if (WARN_ON_ONCE(threshold >= 100))
+		return;
 
-	return 0;
+	WRITE_ONCE(pool->compact_threshold, threshold);
+	cancel_delayed_work_sync(&pool->compact_work);
 }
+EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
 
 static int calculate_zspage_chain_size(int class_size)
 {
@@ -2207,13 +2275,10 @@ struct zs_pool *zs_create_pool(const char *name)
 		return NULL;
 
 	init_deferred_free(pool);
+	init_deferred_compact(pool);
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
-	pool->name = kstrdup(name, GFP_KERNEL);
-	if (!pool->name)
-		goto err;
-
 	/*
 	 * Iterate reversely, because, size of size_class that we want to use
 	 * for merging should be larger or equal to current size.
@@ -2291,14 +2356,6 @@ struct zs_pool *zs_create_pool(const char *name)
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
@@ -2311,7 +2368,7 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
-	zs_unregister_shrinker(pool);
+	cancel_delayed_work_sync(&pool->compact_work);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
@@ -2335,7 +2392,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 		kfree(class);
 	}
 
-	kfree(pool->name);
 	kfree(pool);
 }
 EXPORT_SYMBOL_GPL(zs_destroy_pool);
