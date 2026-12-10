Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902894;
	b=0P0LaacZbgb+EQV9GlX39lXf7YKrBKS4l7RRdGIVdB2+kkk06t7VkZkJ+ErJXrWnC7sc
	 7MSW4SmiqCzmH9npVBF4Tul4Hgs5dWkMhXNly//zzDF6TqWqi+5oFMOe900baBVrJYrco
	 kdrua7boISX/iCjM5eqo1Sgj/02xGjqemVudc3DWu1wcWstEHdReZS/kiul4qFo6lWTX3
	 GeXoRk44INNgciVlC0LA/PPrndWNN1zE+blCitqO1UpasmLmjGuJoUwemUk2osouXvdhu
	 wZGoyse06cmPZoytxa87EK01xkmIOg8JB/tDlOXV5jq4hr/fWg4pa6DMIAt6v9JChhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902894;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=J3Lbcwr2dSrObq3HufHRdLSeyqjXNYYGh7q0ESDXxQA=;
	b=bhdN98ad+u+6xtjLITdtFmAvQbq4Skxt1CT9etoA0/zvHN1VvY83jeWZWN7zUrrEwgzX
	 CvcnyaZ+ydoDFipEMAvhULqtzVNppYgWg4eQF8TlhF11SfppmUpWsYik/Qqj8+yEyP0Mv
	 J4iTEqcPGx7eX3Y3zIU/nfHO7ieXh/PdvXllH4qB7w3OeRHG6QFGH9g37WCIxclEDFtrm
	 akXDwdXtHT7gSJNDO0OrN+eP+47L1vmV/i0XxecPzkr0Ha5OpLqaB2qFsKgy3pFMbODld
	 4BxZSJayWihmMPhXLZj2eW5eE/jxeilM6toncMu0e6p/qA1CiHik1/QRp34unUo7b1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8vaFd6y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7042606A691
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 11:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8vaFd6y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 622C51F0092B;
	Thu, 10 Dec 2026 11:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902894;
	bh=J3Lbcwr2dSrObq3HufHRdLSeyqjXNYYGh7q0ESDXxQA=;
	h=From:Date:Subject:To:Cc;
	b=G8vaFd6y1+UsYxXe5UPuv1AZ4P9JHqg2F4fvp9sDjfzO7sZqAP66y/uu7vOhK76MI
	 Li3BmkPSMaUCBZsxEJ+8pKf9vFnqtTqNXtsvOjynchgN/pFHDo08sutZ1adGQ6Wxn5
	 Ea/wE6PPaSoU/OxzwYekcAvUGadcCFHbh1wo337Fs4AAu39PURl0TPmGaHydgEWF40
	 EKMWpbRFGyVIhl3u8oCHmwLj8vNmvRJ9kobH8zrrr+bTmb8neF9rngnpntU+3CHOAk
	 JC3Md7XDs8Eoh+gx4shpEfpG5LDCzi2f4VKyVZianH25RcymSr01afyt1s5tV0OcO/
	 xitnmDAGXEDmw==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Thu, 10 Dec 2026 12:40:58 +0100
Subject: [PATCH] null_blk: allocate backing memory with kmalloc()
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
Message-Id: <20261210-null_blk-kmalloc-v1-1-36f7927f6522@kernel.org>
X-B4-Tracking: v=1; b=H4sIAMmPGmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3bzSnJz4pJxs3ezcxJyc/GRdk8QUI2PTRENzk0QjJaC2gqLUtMw
 KsJHRsRB+cWlSVmpyCcgcpdpaADeXVBN0AAAA
X-Change-ID: 20261209-null_blk-kmalloc-4ad235a174a2
To: Jens Axboe <axboe@kernel.dk>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
 linux-block@vger.kernel.org, Andreas Hindborg <a.hindborg@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6663; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=g1QdcEYBepC/tI8ZO9GLAtupcz04bLjK3j0OX1uXrZs=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrGo/jzBQiupxyzlNd2NPZn0gikjKWIHG0Zg4Hz
 FNyML1bm/WJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxqP4wAKCRD6UCkIqsW9
 0CeoD/0cPyDiWdQKi8h3AMAgEWbwZbs0VhZdGKbANEkvQeP4bdxF0j4su2Fo0gnfZh4BXomo9IY
 wignxqw/KRyIYjiMXW8UpCzbmddcQzZBt9RqwKrgNK3M4Dki1BnGmutBUx/GPVME2yZ9/wQqMmM
 TyDvaAoJbf5v7tJYKfHKqqH+kp88fhHESKTcGHvKW6Mp1qmCjxcEY8bp0/faLfPR/GdvqYUpL8R
 MT3xpSc+lEpPTSDWCM1/K7uffzB8zrFyymv8UiOJdjZa7n8jQJjcpGSbnwj+AMYcJewz+25vNvh
 cKssT9xVx3SVXtBNnlXhb1Dor+YcZ+JOlBMt8Fcj6zeByHHA1pZ98/hummJhef8wDxChFzXoZWx
 WoXW4Vd9dQ4GtA2Ps4kVQAz5BHi2s+GIGaONM8uo8m4e/+yvA+RI7WCNj5FAaBpTok5AXYDhxmQ
 fyfuYn3qvWOIzwNy7q6GJYTaFfC1uvBL92gLTyDo6K6lzyUBu49NCdKahA7dn3ltpxO0qUfHawJ
 5EKYfsOF9AUX77WD/Py5O+/6XgYF1mC5vY1JJF4kl7n46NfHtKrMxVfRfKpjOGtHD9pTxwL4ZBs
 58uB2QHP68mlYv1mDHereTbQTHHPXBrE3iMKL9u2E64HD90LT8vK2vpZm1JYTnwJAfZMg9Wmbzx
 KVO1LN27aT2SBng==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

A memory backed null_blk device stores its data in pages that it
allocates directly from the page allocator with alloc_pages(). It also
stores the index of each page in the private field of struct page.

Drivers should not work on raw pages [1]. struct page is going to lose
its reference count and other fields, and code that needs metadata for
a page frame will have to use a proper memory descriptor.

null_blk does not need a page. It needs a PAGE_SIZE buffer to copy data
to and from. Allocate the buffer with kmalloc() and store the index in
struct nullb_page.

The buffer is always mapped, so access it directly with memcpy() instead
of using kmap_local_page(), memcpy_to_page() and memcpy_from_page().
memcpy_to_page() also flushed the data cache for the page. That is not
needed, as the buffer is never mapped to user space.

The memory still comes from low memory, as alloc_pages() was called
without __GFP_HIGHMEM. It is still not zeroed either. The bitmap in
struct nullb_page tracks which sectors hold data, and sectors without
data are read as zeroes.

Link: https://lore.kernel.org/r/410e230b-a0b7-4439-9a47-95e556e9d2d7@kernel.org [1]
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 drivers/block/null_blk/main.c | 43 +++++++++++++++++++------------------------
 1 file changed, 19 insertions(+), 24 deletions(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ec0d7ba4d938..e63d755376fb 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -49,7 +49,8 @@ enum nullb_device_flags {
 /*
  * nullb_page is a page in memory for nullb devices.
  *
- * @page:	The page holding the data.
+ * @data:	The PAGE_SIZE buffer holding the data.
+ * @index:	The index of the page in the radix tree holding it.
  * @bitmap:	The bitmap represents which sector in the page has data.
  *		Each bit represents one block size. For example, sector 8
  *		will use the 7th bit
@@ -59,7 +60,8 @@ enum nullb_device_flags {
  * null_make_cache_space
  */
 struct nullb_page {
-	struct page *page;
+	void *data;
+	pgoff_t index;
 	DECLARE_BITMAP(bitmap, MAP_SZ);
 };
 #define NULLB_PAGE_LOCK (MAP_SZ - 1)
@@ -879,8 +881,8 @@ static struct nullb_page *null_alloc_page(void)
 	if (!t_page)
 		return NULL;
 
-	t_page->page = alloc_pages(GFP_NOIO, 0);
-	if (!t_page->page) {
+	t_page->data = kmalloc(PAGE_SIZE, GFP_NOIO);
+	if (!t_page->data) {
 		kfree(t_page);
 		return NULL;
 	}
@@ -894,7 +896,7 @@ static void null_free_page(struct nullb_page *t_page)
 	__set_bit(NULLB_PAGE_FREE, t_page->bitmap);
 	if (test_bit(NULLB_PAGE_LOCK, t_page->bitmap))
 		return;
-	__free_page(t_page->page);
+	kfree(t_page->data);
 	kfree(t_page);
 }
 
@@ -941,7 +943,7 @@ static struct nullb_page *null_radix_tree_insert(struct nullb *nullb, u64 idx,
 	if (radix_tree_insert(root, idx, t_page)) {
 		null_free_page(t_page);
 		t_page = radix_tree_lookup(root, idx);
-		WARN_ON(!t_page || t_page->page->private != idx);
+		WARN_ON(!t_page || t_page->index != idx);
 	} else if (is_cache)
 		nullb->dev->curr_cache += PAGE_SIZE;
 
@@ -964,7 +966,7 @@ static void null_free_device_storage(struct nullb_device *dev, bool is_cache)
 				(void **)t_pages, pos, FREE_BATCH);
 
 		for (i = 0; i < nr_pages; i++) {
-			pos = t_pages[i]->page->private;
+			pos = t_pages[i]->index;
 			ret = radix_tree_delete_item(root, pos, t_pages[i]);
 			WARN_ON(ret != t_pages[i]);
 			null_free_page(ret);
@@ -990,7 +992,7 @@ static struct nullb_page *__null_lookup_page(struct nullb *nullb,
 
 	root = is_cache ? &nullb->dev->cache : &nullb->dev->data;
 	t_page = radix_tree_lookup(root, idx);
-	WARN_ON(t_page && t_page->page->private != idx);
+	WARN_ON(t_page && t_page->index != idx);
 
 	if (t_page && (for_write || test_bit(sector_bit, t_page->bitmap)))
 		return t_page;
@@ -1033,7 +1035,7 @@ static struct nullb_page *null_insert_page(struct nullb *nullb,
 
 	spin_lock_irq(&nullb->lock);
 	idx = sector >> PAGE_SECTORS_SHIFT;
-	t_page->page->private = idx;
+	t_page->index = idx;
 	t_page = null_radix_tree_insert(nullb, idx, t_page, !ignore_cache);
 	radix_tree_preload_end();
 
@@ -1051,9 +1053,8 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page)
 	unsigned int offset;
 	u64 idx;
 	struct nullb_page *t_page, *ret;
-	void *dst, *src;
 
-	idx = c_page->page->private;
+	idx = c_page->index;
 
 	t_page = null_insert_page(nullb, idx << PAGE_SECTORS_SHIFT, true);
 
@@ -1071,22 +1072,16 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page)
 	if (!t_page)
 		return -ENOMEM;
 
-	src = kmap_local_page(c_page->page);
-	dst = kmap_local_page(t_page->page);
-
 	for (i = 0; i < PAGE_SECTORS;
 			i += (nullb->dev->blocksize >> SECTOR_SHIFT)) {
 		if (test_bit(i, c_page->bitmap)) {
 			offset = (i << SECTOR_SHIFT);
-			memcpy(dst + offset, src + offset,
-				nullb->dev->blocksize);
+			memcpy(t_page->data + offset, c_page->data + offset,
+			       nullb->dev->blocksize);
 			__set_bit(i, t_page->bitmap);
 		}
 	}
 
-	kunmap_local(dst);
-	kunmap_local(src);
-
 	ret = radix_tree_delete_item(&nullb->dev->cache, idx, c_page);
 	null_free_page(ret);
 	nullb->dev->curr_cache -= PAGE_SIZE;
@@ -1112,7 +1107,7 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 	 * avoid race, we don't allow page free
 	 */
 	for (i = 0; i < nr_pages; i++) {
-		nullb->cache_flush_pos = c_pages[i]->page->private;
+		nullb->cache_flush_pos = c_pages[i]->index;
 		/*
 		 * We found the page which is being flushed to disk by other
 		 * threads
@@ -1167,8 +1162,8 @@ static blk_status_t copy_to_nullb(struct nullb *nullb, void *source,
 		if (!t_page)
 			return BLK_STS_NOSPC;
 
-		memcpy_to_page(t_page->page, offset_in_page(pos),
-			       source + count, temp);
+		memcpy(t_page->data + offset_in_page(pos), source + count,
+		       temp);
 
 		__set_bit(sector & SECTOR_MASK, t_page->bitmap);
 
@@ -1196,8 +1191,8 @@ static void copy_from_nullb(struct nullb *nullb, void *dest, loff_t pos,
 		t_page = null_lookup_page(nullb, sector, false,
 			!null_cache_active(nullb));
 		if (t_page)
-			memcpy_from_page(dest + count, t_page->page,
-					 offset_in_page(pos), temp);
+			memcpy(dest + count,
+			       t_page->data + offset_in_page(pos), temp);
 		else
 			memset(dest + count, 0, temp);
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261209-null_blk-kmalloc-4ad235a174a2

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>


