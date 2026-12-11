Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973667;
	b=SVB/NLwhqkxc+Jy2O/nfKc6eVUbN1cjaZG+QvIDXxAlns4KHN0gro4ZA0X46hejIJzFC
	 x2CJdLCown4mlym4zTeAIKD6FhGYOwLwdWSR7LL440YecL+0LHszzMwFITWMQjnFC6W/B
	 XCs/JUsqzKQB5tsX0Ky8ps9VcrSZH7TLCalYhLSl7KZVObNSGjOcG9FZt02ievgEyXM2s
	 WGMedCqJ3GJgbE2LApflGQ36hjCuNwlpAeAIGQC9VQUumFkajLrtul1aIocFwhnR8Payf
	 hE1N8mVfzBfF4vsYPhFXkPAa58A8yipv+h9bMK6dYzN2pH7msFnwjYlxZ2TS8/rxOLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VWUDEg5kT/tlzOSspbdwlVoXEd6c9DKSS5nqbf5C3Mo=;
	b=4Cqaz6yFrEPcS3YDA/QPdFZM6S0fW7uf9CGWmEB9X2CmIdn5tP/G1bN4bV5Dhc1v9lj9
	 Eh33C8BvSL5cIkPZV3ySGBfoYlVwgN8xZCkMCkVrgQntv7QrAg9JESZlUf9RSwPxSpDJe
	 Qt+V9GqcAAQsRe2iPXGKUpcqT/7SzO7XpSjtr1ylzzGt4C+yMxafbcz0nz7bPl5pyO1Lt
	 dxLM40fbCmSelUVo8uQp0Z6aGTk+I9Hf9/VsdCp3zueUrirYkhGV81arkYj56LWN7EMef
	 dbopetr6v0W8y2A/mQjxIwzprlb0kbGMmiPY63hcnRotW1vdyR4tUwA05k6Es2kQdiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db1ikXW4;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D42606A325
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D42606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db1ikXW4
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso317639a91.2
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 23:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973667; x=1797578467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VWUDEg5kT/tlzOSspbdwlVoXEd6c9DKSS5nqbf5C3Mo=;
        b=Db1ikXW4x5AV7RtldLJZ9TVqqnQTNX5Y6oVDUN2kP1/zlfYM7TQQGvo7EAVHKqwFsx
         EY2OQDX9M+fjbBqYO18nvMnDdJC3xhkR/26CbNUwTqZWj4uMEB1Kyrvd0B5ZY5QY7ia2
         iNKjD+AwLDw2OJVz0hznoaetwEgasDp44Djpjgt9EbAaEe17QtLZQGvYsX20Ozhh6tYF
         MR+uCUCblFgEBzEzb7Pwy2Hy5B0lY6NoZ7xtQET+EgpTwoyfA/GBaapTJcj5vyfY+IkI
         DA8lLf3O3LdRydZ+pm5stpR25RClxG1Wg8VzaymNSuwen7bVjjp/nIawxtitquDC0Wlx
         1Aqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973667; x=1797578467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VWUDEg5kT/tlzOSspbdwlVoXEd6c9DKSS5nqbf5C3Mo=;
        b=B37pedR+CRn2wfJV4ymA1DxFfai1quARqQjatOkkC/cieBC8O6lcpClqcNufRcvHZE
         uS5GIDpu8SAmm87fO9cYrXgs6/smJWzf3uJVl5+xMgieCHHW2YO+uCCDKKN1YeIIzoW9
         GGND831t4p2UUQuKTkeUSBqSRnj4sLUWQ8/EVVKGBmFemSpokqk0vC97gISm2QBVqHBU
         MrBz2u5YVoCqn8d1SrNZ4T3Dd0JsiV3h2kVGJ8+I9j4m68V3uMidZPG2DNYKHlqqgoES
         RXjRfPcSh3vGp2ic4AW7C1pxbfZj7YkpqDAM+zvuDWu2npa1kJCD3gQXutMWxjoRYS+h
         wWGQ==
X-Forwarded-Encrypted: i=1; AL+hErG6QrqfJdCIfpAPRrQ9PhMDVtvzG2y3iIatm9X6sWKEB3z34HUXUL7aSe3FGg3v8skF/Sd6p9CV1/05Mw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGsxMX3aw5uI3LhhySq93ol/xnHaj/gaEvjpEvkqB3+GbQSJUh
	wr502TfO/JNlPZGqUZwspE2Oxip7O+hufnmMbnc5ibfF603Hbt0MxMnn
X-Gm-Gg: AZFdTZdlqGmZ/0h6vCAD+Eo5BPhSbPFygsQwwHm9Q1/DbT3Mt576MheuUIvwP/gD6xs
	UuLBpmJRuTDiMvdjHbOElZ3HDgiHp+g7oOwLmxGN+zyMJDP6yKVR8hWhxx2WIvaA3BXcBph0YfV
	tKFu2atUAVbMpcXY8doxNJi7vxSmalYzIOikEyGB97Q+q0FMfjuqUFz3G/aqZEMvt1iAs4Os1mt
	DXgXcWcnpm11XdgQ13BqVmZbA54tcRECAkdLYFQPEl9sZzMp2UU0ewBMB/s0u8tHuD9MEse8HAl
	5m5hVuD0LGmXy5WFpLPMKzDYlCtR/bU527CdpKoGlNwClZwp0+wDmzpWPkqlFir88Z+VbJr1LHn
	OyTAeGspY95TuvGebNfIf12lXWmNKQH3Gq3pHQ6lR9uP02Tv32YBXTC/GxD97yF5AUpr3Zl4wqI
	LAKEyFQ7OthBWT6IpeIDT3T0wT3whgLgTYaGvVKcarctcVOsHePAQYk33jIfKTQVZkI1aAoziPe
	aq2GBdd1bSboF9RHd5c1qYgzmdG3ShnnMMqzW4LHtmZ9u4FkHxCE6rZBQCVmf+FsFGclEJrguVZ
	G+ZFep0DINpSNWd2sbmO2IkRbg6GTNRBZXTkGuWT/i/5uTFIqQ==
X-Received: by 2002:a17:90b:1805:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b8ba1c66b0mr1517934a91.1.1796973666371;
        Thu, 10 Dec 2026 23:21:06 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:05 -0800 (PST)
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
Subject: [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
Date: Fri, 11 Dec 2026 15:20:43 +0800
Message-ID: <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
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

When munmap() unmaps the swapped-out pages, their swap slots are freed
as contiguous ranges:

  zap_nonpresent_ptes()                /* contiguous swap PTEs */
    swap_put_entries_direct()          /* contiguous slots */
      swap_put_entries_cluster()       /* contiguous slots, one cluster */
        __swap_cluster_free_entries()  /* contiguous freeable slots */
          swap_range_free()            /* (offset, nr) */

swap_range_free() then notifies zram one slot at a time, and zram
calls zs_free() for each slot.  Each zs_free() that empties a zspage
frees it and updates pool->pages_allocated on its own.

Add zs_free_batch() to free up to ZS_FREE_BATCH_MAX (64) handles in one
call.  Empty zspages are freed together after the last class lock is
dropped, with one pool->pages_allocated update.

Move freeing one object into __zs_free_one(), shared by zs_free() and
zs_free_batch().

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 include/linux/zsmalloc.h |  4 ++
 mm/zsmalloc.c            | 96 ++++++++++++++++++++++++++++++++++------
 2 files changed, 87 insertions(+), 13 deletions(-)

diff --git a/include/linux/zsmalloc.h b/include/linux/zsmalloc.h
index 8971eef333ba..6441f4b7dd9d 100644
--- a/include/linux/zsmalloc.h
+++ b/include/linux/zsmalloc.h
@@ -55,6 +55,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle);
 void zs_rebind_handle(struct zs_pool *pool, struct zs_handle *dst,
 		      struct zs_handle *src);
 
+#define ZS_FREE_BATCH_MAX	64
+void zs_free_batch(struct zs_pool *pool, struct zs_handle **handles,
+		  unsigned int nr);
+
 size_t zs_huge_class_size(struct zs_pool *pool);
 
 unsigned long zs_get_total_pages(struct zs_pool *pool);
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index f263bd2b8d46..d85bc8fc0ffe 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -44,6 +44,7 @@
 #include <linux/zsmalloc.h>
 #include <linux/fs.h>
 #include <linux/folio_batch.h>
+#include <linux/prefetch.h>
 #include <linux/workqueue.h>
 #include "zpdesc.h"
 
@@ -1460,16 +1461,13 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 }
 #endif
 
-void zs_free(struct zs_pool *pool, struct zs_handle *handle)
+static __always_inline struct zspage *
+__zs_free_one(struct zs_pool *pool, struct zs_handle *handle,
+	      struct size_class **classp)
 {
-	struct zspage *zspage;
-	unsigned long obj;
+	struct zspage *zspage, *empty = NULL;
 	struct size_class *class;
-	int fullness;
-	struct zspage *zspage_to_free = NULL;
-
-	if (!zs_handle_is_allocated(handle))
-		return;
+	unsigned long obj;
 
 	obj_class_get_and_lock(pool, handle, &obj, &zspage, &class);
 
@@ -1477,22 +1475,33 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 	obj_free(class->size, obj);
 	record_obj(handle, 0);
 
-	fullness = fix_fullness_group(class, zspage);
-	if (fullness == ZS_INUSE_RATIO_0) {
+	if (unlikely(fix_fullness_group(class, zspage) == ZS_INUSE_RATIO_0)) {
 		if (trylock_zspage(zspage)) {
 			remove_zspage(class, zspage);
 			class_stat_sub(class, ZS_OBJS_ALLOCATED,
 				       class->objs_per_zspage);
-			zspage_to_free = zspage;
+			empty = zspage;
 		} else {
 			kick_deferred_free(pool);
 		}
 	}
 
 	spin_unlock(&class->lock);
+	*classp = class;
+	return empty;
+}
+
+void zs_free(struct zs_pool *pool, struct zs_handle *handle)
+{
+	struct size_class *class;
+	struct zspage *empty;
+
+	if (!zs_handle_is_allocated(handle))
+		return;
 
-	if (zspage_to_free) {
-		__free_zspage_lockless(zspage_to_free);
+	empty = __zs_free_one(pool, handle, &class);
+	if (empty) {
+		__free_zspage_lockless(empty);
 		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
 	}
 }
@@ -1545,6 +1554,67 @@ void zs_rebind_handle(struct zs_pool *pool, struct zs_handle *dst,
 }
 EXPORT_SYMBOL_GPL(zs_rebind_handle);
 
+static void __free_zspages_lockless(struct zspage *first)
+{
+	struct zspage *zspage, *next_zspage = first;
+
+	do {
+		zspage = next_zspage;
+		next_zspage = list_next_entry(zspage, list);
+		__free_zspage_lockless(zspage);
+	} while (next_zspage != first);
+}
+
+#if ZS_OBJ_CLASS_BITS > 0
+static __always_inline void zs_prefetch_obj(struct zs_pool *pool,
+					    const struct zs_handle *handle)
+{
+	unsigned long obj = handle_to_obj(handle);
+	struct size_class *class = pool->size_class[obj_to_class_idx(obj)];
+	struct zpdesc *zpdesc;
+	unsigned int idx;
+
+	obj_to_location(obj, &zpdesc, &idx);
+	prefetch(zpdesc);
+	prefetchw(page_address(zpdesc_page(zpdesc)) +
+		  offset_in_page(class->size * idx));
+}
+#else
+static inline void zs_prefetch_obj(struct zs_pool *pool,
+				   const struct zs_handle *handle) { }
+#endif
+
+void zs_free_batch(struct zs_pool *pool, struct zs_handle **handles,
+		   unsigned int nr)
+{
+	struct zspage *empty = NULL, *zspage;
+	unsigned long freed_pages = 0;
+	struct size_class *class;
+	unsigned int i;
+
+	VM_BUG_ON(!nr || nr > ZS_FREE_BATCH_MAX);
+
+	zs_prefetch_obj(pool, handles[0]);
+	for (i = 0; i < nr; i++) {
+		if (i + 1 < nr)
+			zs_prefetch_obj(pool, handles[i + 1]);
+		zspage = __zs_free_one(pool, handles[i], &class);
+		if (!zspage)
+			continue;
+		if (empty)
+			list_add_tail(&zspage->list, &empty->list);
+		else
+			empty = zspage;
+		freed_pages += class->pages_per_zspage;
+	}
+
+	if (empty)
+		__free_zspages_lockless(empty);
+	if (freed_pages)
+		atomic_long_sub(freed_pages, &pool->pages_allocated);
+}
+EXPORT_SYMBOL_GPL(zs_free_batch);
+
 static void zs_object_copy(struct size_class *class, unsigned long dst,
 				unsigned long src)
 {
-- 
2.55.0

