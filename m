Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903984;
	b=s6X1DnuqJF9Y1kh9m5i9eqqmbm0x+5txamVpW4oVflOF0xCqswwzXeDbkSPyxFK8Hij9
	 f6UZy4OGEYb+lIubUAoyIsyjpCSH2NUrAiDsnQ8P1C/ycbsft9iIynZFHHPvWmLoBr4wD
	 jIzJrxRtrv2KBK874GCNplpC848/Hi03S3MwduIgeb921SqHtiuU6w6dATT0Ir4cZh0dI
	 Y+GuwaXmw+Oz/1t4ye6+Zqkz/qGWipnwaXfxQcllH2VW0Pn0DzcNKztNZFxlsMkQO+KnO
	 DoR0fJ+UYSfRrCnL5sjss5WbpJ3TlwAPDjaWodtTySzY3DArflzBl+8N/Z+oLPQ1HlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903984;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=G7nKdBjeB4ZpP6O0ZDWJ6Z2gCgNLyweeCVVPIecAxUY=;
	b=AZNJxctc1uOzEINgO+odaxxF4v3UXiqiV1GUQvfRV1TKNS43nyHvADfRUtq2E/++CWDe
	 67bl/cnaHtq6i9+5x+xWsdsy0PUo1zl7bUafIPa3FppdBUjvDs1cCnWun76NzDiTO3xe/
	 Kf/oJiO+aYPpUF7c1DJ46KAEqQgsShG2zg4Muqcy67D7KgZ/8k4LxciIEzMcRiRKTwhom
	 XghLeRw0P9PgOQPr6WAGl5hpV9/NhDrW1qsZ6KrfhGgrWuCVNjrNfQFy8FucDDYBDLfeg
	 jBdeTlVoLkLEQXeBgHtEcozySexbm9vWssL7AoDFWv3PcFGdXlMSQyFZSnRPVojj7eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lf/xSxcJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524D0606A330
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 11:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lf/xSxcJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 280731F0092B;
	Thu, 10 Dec 2026 11:59:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903984;
	bh=G7nKdBjeB4ZpP6O0ZDWJ6Z2gCgNLyweeCVVPIecAxUY=;
	h=From:Date:Subject:To:Cc;
	b=Lf/xSxcJcdR/O9fv5WyTCmQl68MtpaDa01D/sDtsoPRJKWi+gKtZdHo4pbH979s8Q
	 kOGgogjWKbbxw52qo1YE2ZUwx7R+5xcDOEbJiORFpbs4iXGt3DHl3LB/2/2fUW3jJa
	 pEPVgPnp2sXE5haa1vYozG4jJxSVgstaveS/CS7/z9KJUJHgZdAlOe13/MwsRXdN8/
	 R6O8DUNdTbxuU6iB3gvZ6BUma8YiI+Bct22ppv7GQ9irs5qw6m+tAQokG+0fjcSTd0
	 4eeSH8lJq+3oGfhX29TiVnEAc/mCWvp1fSz5M+2WONnT5kx/y9PIhM+jlxK20zBMV4
	 n3NG8jpGwverw==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Thu, 10 Dec 2026 12:59:30 +0100
Subject: [PATCH] null_blk: use xarray instead of radix tree for the memory
 backing
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-null_blk-xarray-v1-1-5fe7f743b43c@kernel.org>
X-B4-Tracking: v=1; b=H4sIACGUGmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MD3bzSnJz4pJxs3YrEoqLESl0DExOLJMPUFFMDM1MloK6CotS0zAq
 widGxEH5xaVJWanIJyBil2loAiY+8h3MAAAA=
X-Change-ID: 20261210-null_blk-xarray-0448b1ed5065
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Andreas Hindborg <a.hindborg@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10568;
 i=a.hindborg@kernel.org; h=from:subject:message-id;
 bh=9GZ/JrzvzF2ll4wYJH+xf3JsXOp0S2C57C0pHYuNLgY=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrGpQmc7yTrI3bRg0rownZC9tAMnouwL3oiKsG+
 TMWkg8q7D6JAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxqUJgAKCRD6UCkIqsW9
 0IPXEAC1b9V4KcTK8lCTWn/6plXi9zXXGpLgiUBPQMbRHA7Hf7fRpndkpmofHBwhxq3V4MTA2j4
 Y82aE/3sgOcr8mfGIW5tbCEi17qAN/4OPxEUb6XEQhzslfNknVbIqlCjiFGbcOH8fbQSN1EWJ2X
 IH4svwCNVAxuf6nYgH1y8XIdIDK2OBsjQ//fj05uPaejJZ7tK2tb0NLMVCubg8nippjJhS4qPka
 19CF+3BhiM0aiTaJMdj79ol3rm4HBGFMALj98Mx1PmcamSuCRN9e3qNLPfgXHApjTEAYvK9Tvsc
 za1y1PgsAsrIv9cjmg2FZJMkjsYWxpTEUkHxkdASolaPFT1DKcxXJwXHp8yfRUAaILqjne2Wfx9
 BSAlVnbQYfl5vVyi28CMmlYgEkH+l22j5KeBGd7ijHif0MSAfZaik0QFO6XmVcUKZiHaXP6xKh1
 aHsl6SIkYie0OcNL7dD29+FD8B4srMIvw1AosAcJ3NAhDTukWit5vNEiKgfTWOuTT0P8zlSJoB1
 xiUI4vfXyCK96GLhF74usQS3Bgu3sARaAfxbLNc39nCSkcwBPNJSzsWLSbgdVFRoogVkuqvxGuF
 4ZkucG5gLcM0QG2T5YK6lIdOKPv5grNcQT2gGF4SzQoyRf8FUA8n9NFmd9AkBW2aIeKv1eGD7MM
 R+QTFAPXDP0F0qQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

A memory backed null_blk device keeps its pages in two radix trees, one
for the data and one for the write cache. The radix tree API is only
kept for code that has not been converted to the xarray yet. Convert
null_blk to the xarray.

nullb->lock serializes all access to the two arrays. But the xarray does
not allow using another lock in place of its own. The xa_lock must be held
while an array is modified [1]. So storing and erasing a page takes the
xa_lock, nested inside nullb->lock. Looking up a page with xa_load() only
takes the RCU read lock.

There is no xarray equivalent of radix_tree_preload(). Instead, use the
xarray reservation API. Reserve the index of a new page with xa_reserve(),
before taking nullb->lock, so that storing the page with nullb->lock held
does not have to allocate memory. The store only allocates if a page was
erased from the index in the meantime. If that allocation fails, drop
nullb->lock, reserve the index again and retry.

An array that only holds a reserved entry is not empty for xa_empty(), and
as a writer holds a reservation while it waits for nullb->lock, xa_empty()
will return false during this time. Therefore, use xa_find() to check that
no page is left in the cache after a flush.

Use xa_extract() in place of radix_tree_gang_lookup() to collect the
pages to flush, and xa_for_each() followed by xa_destroy() to free the
pages of a device.

[1] Documentation/core-api/xarray.rst, section "Locking"

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 drivers/block/null_blk/main.c     | 120 ++++++++++++++++++++++----------------
 drivers/block/null_blk/null_blk.h |   5 +-
 2 files changed, 73 insertions(+), 52 deletions(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ec0d7ba4d938..8a6aebc82690 100644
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
+	struct xarray *pages;
 
-	root = is_cache ? &nullb->dev->cache : &nullb->dev->data;
+	pages = is_cache ? &nullb->dev->cache : &nullb->dev->data;
 	idx = sector >> PAGE_SECTORS_SHIFT;
 	sector_bit = (sector & SECTOR_MASK);
 
-	t_page = radix_tree_lookup(root, idx);
+	t_page = xa_load(pages, idx);
 	if (t_page) {
 		__clear_bit(sector_bit, t_page->bitmap);
 
 		if (null_page_empty(t_page)) {
-			ret = radix_tree_delete_item(root, idx, t_page);
+			ret = xa_erase(pages, idx);
 			WARN_ON(ret != t_page);
 			null_free_page(ret);
 			if (is_cache)
@@ -931,18 +931,36 @@ static void null_free_sector(struct nullb *nullb, sector_t sector,
 	}
 }
 
-static struct nullb_page *null_radix_tree_insert(struct nullb *nullb, u64 idx,
-	struct nullb_page *t_page, bool is_cache)
+/*
+ * Store a page at an index that the caller reserved with xa_reserve(). Returns
+ * the page that is stored at the index afterwards. That is another page if one
+ * was stored while the caller did not hold nullb->lock. Returns NULL if the
+ * page can not be stored without sleeping. The caller keeps the page then.
+ */
+static struct nullb_page *null_store_page(struct nullb *nullb, u64 idx,
+					  struct nullb_page *t_page,
+					  bool is_cache)
 {
-	struct radix_tree_root *root;
+	struct nullb_page *stored_page;
+	struct xarray *pages;
 
-	root = is_cache ? &nullb->dev->cache : &nullb->dev->data;
+	pages = is_cache ? &nullb->dev->cache : &nullb->dev->data;
 
-	if (radix_tree_insert(root, idx, t_page)) {
+	stored_page = xa_load(pages, idx);
+	if (stored_page) {
 		null_free_page(t_page);
-		t_page = radix_tree_lookup(root, idx);
-		WARN_ON(!t_page || t_page->page->private != idx);
-	} else if (is_cache)
+		WARN_ON(stored_page->page->private != idx);
+		return stored_page;
+	}
+
+	/*
+	 * This only allocates memory if a page was erased from the index after
+	 * the index was reserved. Do not sleep for it, the caller retries.
+	 */
+	if (xa_err(xa_store(pages, idx, t_page, GFP_NOWAIT)))
+		return NULL;
+
+	if (is_cache)
 		nullb->dev->curr_cache += PAGE_SIZE;
 
 	return t_page;
@@ -950,28 +968,15 @@ static struct nullb_page *null_radix_tree_insert(struct nullb *nullb, u64 idx,
 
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
+	unsigned long idx;
+	struct nullb_page *t_page;
+	struct xarray *pages;
 
-		for (i = 0; i < nr_pages; i++) {
-			pos = t_pages[i]->page->private;
-			ret = radix_tree_delete_item(root, pos, t_pages[i]);
-			WARN_ON(ret != t_pages[i]);
-			null_free_page(ret);
-		}
+	pages = is_cache ? &dev->cache : &dev->data;
 
-		pos++;
-	} while (nr_pages == FREE_BATCH);
+	xa_for_each(pages, idx, t_page)
+		null_free_page(t_page);
+	xa_destroy(pages);
 
 	if (is_cache)
 		dev->curr_cache = 0;
@@ -983,13 +988,13 @@ static struct nullb_page *__null_lookup_page(struct nullb *nullb,
 	unsigned int sector_bit;
 	u64 idx;
 	struct nullb_page *t_page;
-	struct radix_tree_root *root;
+	struct xarray *pages;
 
 	idx = sector >> PAGE_SECTORS_SHIFT;
 	sector_bit = (sector & SECTOR_MASK);
 
-	root = is_cache ? &nullb->dev->cache : &nullb->dev->data;
-	t_page = radix_tree_lookup(root, idx);
+	pages = is_cache ? &nullb->dev->cache : &nullb->dev->data;
+	t_page = xa_load(pages, idx);
 	WARN_ON(t_page && t_page->page->private != idx);
 
 	if (t_page && (for_write || test_bit(sector_bit, t_page->bitmap)))
@@ -1015,8 +1020,9 @@ static struct nullb_page *null_insert_page(struct nullb *nullb,
 	__releases(&nullb->lock)
 	__acquires(&nullb->lock)
 {
-	u64 idx;
-	struct nullb_page *t_page;
+	u64 idx = sector >> PAGE_SECTORS_SHIFT;
+	struct nullb_page *t_page, *stored_page;
+	struct xarray *pages;
 
 	t_page = null_lookup_page(nullb, sector, true, ignore_cache);
 	if (t_page)
@@ -1028,16 +1034,25 @@ static struct nullb_page *null_insert_page(struct nullb *nullb,
 	if (!t_page)
 		goto out_lock;
 
-	if (radix_tree_preload(GFP_NOIO))
+	pages = ignore_cache ? &nullb->dev->data : &nullb->dev->cache;
+retry:
+	/*
+	 * Reserve the index while sleeping is allowed, so that storing the
+	 * page with nullb->lock held does not have to allocate memory.
+	 */
+	if (xa_reserve(pages, idx, GFP_NOIO))
 		goto out_freepage;
 
 	spin_lock_irq(&nullb->lock);
-	idx = sector >> PAGE_SECTORS_SHIFT;
 	t_page->page->private = idx;
-	t_page = null_radix_tree_insert(nullb, idx, t_page, !ignore_cache);
-	radix_tree_preload_end();
+	stored_page = null_store_page(nullb, idx, t_page, !ignore_cache);
+	if (!stored_page) {
+		/* The reservation is gone. Reserve the index again. */
+		spin_unlock_irq(&nullb->lock);
+		goto retry;
+	}
 
-	return t_page;
+	return stored_page;
 out_freepage:
 	null_free_page(t_page);
 out_lock:
@@ -1061,8 +1076,7 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page)
 	if (test_bit(NULLB_PAGE_FREE, c_page->bitmap)) {
 		null_free_page(c_page);
 		if (t_page && null_page_empty(t_page)) {
-			ret = radix_tree_delete_item(&nullb->dev->data,
-				idx, t_page);
+			ret = xa_erase(&nullb->dev->data, idx);
 			null_free_page(t_page);
 		}
 		return 0;
@@ -1087,7 +1101,7 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page)
 	kunmap_local(dst);
 	kunmap_local(src);
 
-	ret = radix_tree_delete_item(&nullb->dev->cache, idx, c_page);
+	ret = xa_erase(&nullb->dev->cache, idx);
 	null_free_page(ret);
 	nullb->dev->curr_cache -= PAGE_SIZE;
 
@@ -1105,8 +1119,9 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 	     nullb->dev->curr_cache + n || nullb->dev->curr_cache == 0)
 		return 0;
 
-	nr_pages = radix_tree_gang_lookup(&nullb->dev->cache,
-			(void **)c_pages, nullb->cache_flush_pos, FREE_BATCH);
+	nr_pages = xa_extract(&nullb->dev->cache, (void **)c_pages,
+			      nullb->cache_flush_pos, ULONG_MAX, FREE_BATCH,
+			      XA_PRESENT);
 	/*
 	 * nullb_flush_cache_page could unlock before using the c_pages. To
 	 * avoid race, we don't allow page free
@@ -1229,6 +1244,7 @@ blk_status_t null_handle_discard(struct nullb_device *dev,
 
 static blk_status_t null_handle_flush(struct nullb *nullb)
 {
+	unsigned long first_idx = 0;
 	int err;
 
 	if (!null_cache_active(nullb))
@@ -1242,7 +1258,11 @@ static blk_status_t null_handle_flush(struct nullb *nullb)
 			break;
 	}
 
-	WARN_ON(!radix_tree_empty(&nullb->dev->cache));
+	/*
+	 * xa_empty() can not be used here. An index that null_insert_page()
+	 * reserved for a page it has not stored yet counts as an entry.
+	 */
+	WARN_ON(xa_find(&nullb->dev->cache, &first_idx, ULONG_MAX, XA_PRESENT));
 	spin_unlock_irq(&nullb->lock);
 	return errno_to_blk_status(err);
 }
diff --git a/drivers/block/null_blk/null_blk.h b/drivers/block/null_blk/null_blk.h
index 6c4c4bbe7dad..78a61a1f54cd 100644
--- a/drivers/block/null_blk/null_blk.h
+++ b/drivers/block/null_blk/null_blk.h
@@ -14,6 +14,7 @@
 #include <linux/fault-inject.h>
 #include <linux/spinlock.h>
 #include <linux/mutex.h>
+#include <linux/xarray.h>
 
 struct nullb_cmd {
 	blk_status_t error;
@@ -58,8 +59,8 @@ struct nullb_device {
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

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261210-null_blk-xarray-0448b1ed5065

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>


