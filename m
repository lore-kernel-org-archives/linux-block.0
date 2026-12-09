Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835648;
	b=DVBUzIDPbY9JFF4h1UfWlMUjncjpEUDMh+sH0Pak3JkFcwAgBc4YXk3qddzCQW8QniWu
	 82MpsMRxkAKl//P5YKcya37yw1ASKonudznTU4dFujvwjbfCLWUIkr5vXnE3mKGvy7mMp
	 7pVb/nvVuKP2iALLR+92yyX/2nkQP5LaUifjNkvKHce0DsdKPwnNSgwYMSK7ApldTXCHO
	 GGcuAPtn3H7UzjUhfNCViPysvQFjL0YPVH5D7PBVjz0JxXgsA/+ElE8Vf/cvXofwO/ROB
	 C612KXvDft5S5tWSbANaNNi+qe1+QMknqMz+SvOk9EgQocsmNU4+TO79WE/GWyZfAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=liW1MxlFC8yQ7rXFAe6reWejP7MUH7pUuURz806IiVk=;
	b=Zlx/URlPc/ytWTyVkmZcYdUHwX9Hw1uxHIJi4VgBFED/VSjlahMYrvvuwvE/++1SP5rL
	 lg55A/5m1WHTKFUsQ1TnIoeU9KXiHiZ/SRlVV7b4hlicxcXGN6zkzladv92KwjIxMeUhs
	 WsU9z1CKIVxdLOFJrkAJJqWS0pSqj6DBx6TI2PMQboBMYUIaseMLXsX/HYvBGBGSz44PB
	 kja21nOFpHAvd7GRKC121ocUSo/fmaJBgygoi9Cdk2Ueo1tQ9pVWXfvma5+5jYR3arQac
	 Qj+psglzrAbTI57+Vq9a77xJZ5XCMUOXnYKXmluXb6TYMb1OrziTfJ/6pdeKpAx9IAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="CKCG8g/x";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5C0606A698
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 17:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5C0606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CKCG8g/x
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso1329003eec.0
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 09:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835646; x=1797440446; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=liW1MxlFC8yQ7rXFAe6reWejP7MUH7pUuURz806IiVk=;
        b=CKCG8g/xrnQ4aVtuZujmB1G/WcsHXvyaBbWFe7U4BMABJqMBExsfZ+A0KWE/VmBxqj
         jRq0Mnrj9K0hz4CYAPFgK/Euc0I0X1VwmMJHdO3Gj9zniROf07ir3zNDvTaesWZcZ9e2
         rykql7iKGQNysob6LuRj0OV+rgdtdDzMjF7rgqB2XDCWM2DfUQMGT5/TR3b3FVawl8GV
         +XHIUQSNBUYsqguzUV4K9WmYXr4WcXpjcvwFr72t6bj1oZ1K8v9/eiW1GMXm1mrDEfH/
         ePe9dauf7lX9BFZ+BLgD7BQrMOS4GaCGOD8Cw0Yi7bJbRX/OObgNI38KRdaIR05G75ZO
         IkXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835646; x=1797440446;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=liW1MxlFC8yQ7rXFAe6reWejP7MUH7pUuURz806IiVk=;
        b=2mhSYlGfpW3pUn6xu/guWxJ5OG+qI5f7YNwrZEgiWGanW9ZcmDA50M9XaE4dcEbvPK
         BrBCkoFz5koS84ohKwuXnhY7/Qq/kJcICOJh7XQ+quAhIoyYviJqsGh0bw4A/ehbC4Z+
         esKVfhhvqTGdp1BuXczNWvHhXzSHmIgR8HMWJb6jtADu6/mtDyu4Sj9qFwXp8erN5ec7
         yp5fSz6JoL1usZYyX/OPPZX5PFe3yyO1fqzIhk5RYoi4pJ/VzhM8xck7QSCXe0BF5Oab
         mKQcqJcdfOE828ayxuO57nhouuFd+IPin2N6AtsrgqAwMW9if3n9o9JkwEz44h1YLIMC
         IC4w==
X-Forwarded-Encrypted: i=1; AL+hErF2jX5C8U0CQfXIil1izVydb619MDn6DWaRfMrWZ4GgDJHCcQdP/PfCSAzoJu1KxvodjZVIMahYuHyL6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFoGPssCatQOWvMrXDJ26k/yoBXx3vCXmTX0v1eF1XzmpZhavsf
	LoPTQSPMcxCYDR4uGxsr93fHwp1RxphylxCQ+mcv/hbA2jUq4lnwLWkpNQqFY9Hv/vv60KvPb1I
	Ad6foI9Ne75t7jxZDoTaDTw==
X-Received: from dyctg10.prod.google.com ([2002:a05:693c:3b0a:b0:381:610e:404b])
 (user=nilayvaish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:4089:b0:386:a01f:a31e with SMTP id 5a478bee46e88-389bc5ab30bmr3242777eec.29.1796835645288;
 Wed, 09 Dec 2026 09:00:45 -0800 (PST)
Date: Wed,  9 Dec 2026 08:59:07 -0800
In-Reply-To: <20261209165908.2656293-1-nilayvaish@google.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209165908.2656293-1-nilayvaish@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209165908.2656293-2-nilayvaish@google.com>
Subject: [PATCH v3 1/2] null_blk: convert the page stores to XArray
From: Nilay Vaish <nilayvaish@google.com>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@infradead.org>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Nilay Vaish <nilayvaish@google.com>
Content-Type: text/plain; charset="UTF-8"

The memory-backed store and its cache keep their pages in two radix
trees. Convert both to XArray, the interface that replaced the radix
tree API.

A page is inserted under nullb->lock, where the store cannot sleep. The
radix tree code preloaded nodes before taking the lock. With the XArray,
reserve the slot with xa_reserve() before taking the lock instead.

A reserved slot makes xa_empty() return false although no page is
stored. The slot is reserved without nullb->lock held, so a flush can
see the cache in that state. Remove the WARN_ON(!empty) after flushing:
the loop before it only ends once curr_cache is zero.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Nilay Vaish <nilayvaish@google.com>
---

Notes:
    These patches were written with the help of an AI coding assistant (Gemini).

 drivers/block/null_blk/main.c     | 113 ++++++++++++++----------------
 drivers/block/null_blk/null_blk.h |   4 +-
 2 files changed, 53 insertions(+), 64 deletions(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ec0d7ba4d938..ad7c920cd29f 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -797,8 +797,8 @@ static struct nullb_device *null_alloc_dev(void)
 	dev->init_hctx_fault_config.attr = null_init_hctx_attr;
 #endif
 
-	INIT_RADIX_TREE(&dev->data, GFP_ATOMIC);
-	INIT_RADIX_TREE(&dev->cache, GFP_ATOMIC);
+	xa_init(&dev->data);
+	xa_init(&dev->cache);
 	if (badblocks_init(&dev->badblocks, 0)) {
 		kfree(dev);
 		return NULL;
@@ -911,18 +911,18 @@ static void null_free_sector(struct nullb *nullb, sector_t sector,
 	unsigned int sector_bit;
 	u64 idx;
 	struct nullb_page *t_page, *ret;
-	struct radix_tree_root *root;
+	struct xarray *xa;
 
-	root = is_cache ? &nullb->dev->cache : &nullb->dev->data;
+	xa = is_cache ? &nullb->dev->cache : &nullb->dev->data;
 	idx = sector >> PAGE_SECTORS_SHIFT;
 	sector_bit = (sector & SECTOR_MASK);
 
-	t_page = radix_tree_lookup(root, idx);
+	t_page = xa_load(xa, idx);
 	if (t_page) {
 		__clear_bit(sector_bit, t_page->bitmap);
 
 		if (null_page_empty(t_page)) {
-			ret = radix_tree_delete_item(root, idx, t_page);
+			ret = xa_erase(xa, idx);
 			WARN_ON(ret != t_page);
 			null_free_page(ret);
 			if (is_cache)
@@ -931,47 +931,15 @@ static void null_free_sector(struct nullb *nullb, sector_t sector,
 	}
 }
 
-static struct nullb_page *null_radix_tree_insert(struct nullb *nullb, u64 idx,
-	struct nullb_page *t_page, bool is_cache)
-{
-	struct radix_tree_root *root;
-
-	root = is_cache ? &nullb->dev->cache : &nullb->dev->data;
-
-	if (radix_tree_insert(root, idx, t_page)) {
-		null_free_page(t_page);
-		t_page = radix_tree_lookup(root, idx);
-		WARN_ON(!t_page || t_page->page->private != idx);
-	} else if (is_cache)
-		nullb->dev->curr_cache += PAGE_SIZE;
-
-	return t_page;
-}
-
 static void null_free_device_storage(struct nullb_device *dev, bool is_cache)
 {
-	unsigned long pos = 0;
-	int nr_pages;
-	struct nullb_page *ret, *t_pages[FREE_BATCH];
-	struct radix_tree_root *root;
-
-	root = is_cache ? &dev->cache : &dev->data;
-
-	do {
-		int i;
-
-		nr_pages = radix_tree_gang_lookup(root,
-				(void **)t_pages, pos, FREE_BATCH);
-
-		for (i = 0; i < nr_pages; i++) {
-			pos = t_pages[i]->page->private;
-			ret = radix_tree_delete_item(root, pos, t_pages[i]);
-			WARN_ON(ret != t_pages[i]);
-			null_free_page(ret);
-		}
+	struct xarray *xa = is_cache ? &dev->cache : &dev->data;
+	struct nullb_page *t_page;
+	unsigned long idx;
 
-		pos++;
-	} while (nr_pages == FREE_BATCH);
+	xa_for_each(xa, idx, t_page)
+		null_free_page(t_page);
+	xa_destroy(xa);
 
 	if (is_cache)
 		dev->curr_cache = 0;
@@ -983,13 +951,13 @@ static struct nullb_page *__null_lookup_page(struct nullb *nullb,
 	unsigned int sector_bit;
 	u64 idx;
 	struct nullb_page *t_page;
-	struct radix_tree_root *root;
+	struct xarray *xa;
 
 	idx = sector >> PAGE_SECTORS_SHIFT;
 	sector_bit = (sector & SECTOR_MASK);
 
-	root = is_cache ? &nullb->dev->cache : &nullb->dev->data;
-	t_page = radix_tree_lookup(root, idx);
+	xa = is_cache ? &nullb->dev->cache : &nullb->dev->data;
+	t_page = xa_load(xa, idx);
 	WARN_ON(t_page && t_page->page->private != idx);
 
 	if (t_page && (for_write || test_bit(sector_bit, t_page->bitmap)))
@@ -1015,8 +983,10 @@ static struct nullb_page *null_insert_page(struct nullb *nullb,
 	__releases(&nullb->lock)
 	__acquires(&nullb->lock)
 {
-	u64 idx;
-	struct nullb_page *t_page;
+	struct nullb_device *dev = nullb->dev;
+	struct xarray *xa = ignore_cache ? &dev->data : &dev->cache;
+	u64 idx = sector >> PAGE_SECTORS_SHIFT;
+	struct nullb_page *t_page, *cur;
 
 	t_page = null_lookup_page(nullb, sector, true, ignore_cache);
 	if (t_page)
@@ -1028,14 +998,25 @@ static struct nullb_page *null_insert_page(struct nullb *nullb,
 	if (!t_page)
 		goto out_lock;
 
-	if (radix_tree_preload(GFP_NOIO))
+	/* Reserve the slot so that the store below does not have to allocate. */
+	if (xa_reserve(xa, idx, GFP_NOIO))
 		goto out_freepage;
 
 	spin_lock_irq(&nullb->lock);
-	idx = sector >> PAGE_SECTORS_SHIFT;
 	t_page->page->private = idx;
-	t_page = null_radix_tree_insert(nullb, idx, t_page, !ignore_cache);
-	radix_tree_preload_end();
+	cur = xa_load(xa, idx);
+	if (cur) {
+		/* Somebody else inserted a page while the lock was dropped. */
+		null_free_page(t_page);
+		WARN_ON(cur->page->private != idx);
+		return cur;
+	}
+	if (xa_is_err(xa_store(xa, idx, t_page, GFP_ATOMIC))) {
+		null_free_page(t_page);
+		return NULL;
+	}
+	if (!ignore_cache)
+		dev->curr_cache += PAGE_SIZE;
 
 	return t_page;
 out_freepage:
@@ -1050,7 +1031,7 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page)
 	int i;
 	unsigned int offset;
 	u64 idx;
-	struct nullb_page *t_page, *ret;
+	struct nullb_page *t_page;
 	void *dst, *src;
 
 	idx = c_page->page->private;
@@ -1061,8 +1042,7 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page)
 	if (test_bit(NULLB_PAGE_FREE, c_page->bitmap)) {
 		null_free_page(c_page);
 		if (t_page && null_page_empty(t_page)) {
-			ret = radix_tree_delete_item(&nullb->dev->data,
-				idx, t_page);
+			xa_erase(&nullb->dev->data, idx);
 			null_free_page(t_page);
 		}
 		return 0;
@@ -1087,8 +1067,8 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page)
 	kunmap_local(dst);
 	kunmap_local(src);
 
-	ret = radix_tree_delete_item(&nullb->dev->cache, idx, c_page);
-	null_free_page(ret);
+	xa_erase(&nullb->dev->cache, idx);
+	null_free_page(c_page);
 	nullb->dev->curr_cache -= PAGE_SIZE;
 
 	return 0;
@@ -1096,8 +1076,9 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page)
 
 static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 {
+	XA_STATE(xas, &nullb->dev->cache, 0);
 	int i, err, nr_pages;
-	struct nullb_page *c_pages[FREE_BATCH];
+	struct nullb_page *c_pages[FREE_BATCH], *c_page;
 	unsigned long flushed = 0, one_round;
 
 again:
@@ -1105,8 +1086,17 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 	     nullb->dev->curr_cache + n || nullb->dev->curr_cache == 0)
 		return 0;
 
-	nr_pages = radix_tree_gang_lookup(&nullb->dev->cache,
-			(void **)c_pages, nullb->cache_flush_pos, FREE_BATCH);
+	nr_pages = 0;
+	xas_set(&xas, nullb->cache_flush_pos);
+	rcu_read_lock();
+	xas_for_each(&xas, c_page, ULONG_MAX) {
+		if (xas_retry(&xas, c_page))
+			continue;
+		c_pages[nr_pages++] = c_page;
+		if (nr_pages == FREE_BATCH)
+			break;
+	}
+	rcu_read_unlock();
 	/*
 	 * nullb_flush_cache_page could unlock before using the c_pages. To
 	 * avoid race, we don't allow page free
@@ -1242,7 +1232,6 @@ static blk_status_t null_handle_flush(struct nullb *nullb)
 			break;
 	}
 
-	WARN_ON(!radix_tree_empty(&nullb->dev->cache));
 	spin_unlock_irq(&nullb->lock);
 	return errno_to_blk_status(err);
 }
diff --git a/drivers/block/null_blk/null_blk.h b/drivers/block/null_blk/null_blk.h
index 6c4c4bbe7dad..8ae2b9128e64 100644
--- a/drivers/block/null_blk/null_blk.h
+++ b/drivers/block/null_blk/null_blk.h
@@ -58,8 +58,8 @@ struct nullb_device {
 	struct fault_config requeue_config;
 	struct fault_config init_hctx_fault_config;
 #endif
-	struct radix_tree_root data; /* data stored in the disk */
-	struct radix_tree_root cache; /* disk cache data */
+	struct xarray data; /* data stored in the disk */
+	struct xarray cache; /* disk cache data */
 	unsigned long flags; /* device flags */
 	unsigned int curr_cache;
 	struct badblocks badblocks;
-- 
2.56.1.987.g2ec0ab4260-goog

