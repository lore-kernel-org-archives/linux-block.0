Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981691;
	b=ycfDKH4uXCbTOZofvAvFsih8lihTpjp/dbAxM5FopX7jOwomLfUY/1yJtxzxKi76AYBW
	 uS755bS2H7mSNJmoSXMBJUOjNxeK9uD74ZxU/b/HZRa6tj+wKbDLZKvsOH3y73KmLhBNC
	 5YyGsQ3fZ3wX988Y2v7Yge/BQjtSbms31oEchqYCyEyrKGAo9rvSS6cluC8fUMnww4fgv
	 FrDf3Kx4PgJmmcPxWFwOlm+mCtDwKImr9x7CiAgFH5Yb25NauLPBwL+soKMENaR/AI65C
	 7lI2PoPz//zF1Tba2uwQzJ5UXgz/nQb7ieyj5gFLxKOPPxipAnnz6KGeZ+Q0GLgBgYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981691;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=d/GQjUoowke6KUiq5M6Vcx3L9pVkYYoWwWAjxVz+gf4=;
	b=zZh4b8ta41EonS/ZJitMciKSZ+kyxxtqWAmAmPrIqG2ump1t8wMtkOIeNGUQ/aFpskyn
	 s0CobmxEDkUhI7BHq4JeUoVoANqhrKc8N4Kt+8Sfmh+F2iU1zZU3wBC69x44m4cpP7/eE
	 CekmFy7ZmbAeaTO/k+Tr6uC3ERmzNoyuwpUhUMBaKR/EKoytLHf5u5Yi6C79KvJnGUlPn
	 H1Tp7+ke4K5P/93nlO0TTeJyrdzbEMj+P3Ntf6FtZx0v/Hxl+UWxVJJ/iklNIg25ZFf6P
	 uXSPGS2N2sMYkWi5m6oQExuDw9kG+d2ZZ4LLIK6re6N3iIaRCuLhf9NVPbZilg1XIbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a28pwfZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DEB606A31A;
	Fri, 11 Dec 2026 09:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a28pwfZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DADA1F0093B;
	Fri, 11 Dec 2026 09:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981690;
	bh=d/GQjUoowke6KUiq5M6Vcx3L9pVkYYoWwWAjxVz+gf4=;
	h=From:Date:Subject:To:Cc;
	b=a28pwfZRuRCNdvhEBL17sI/M2s1HDHJ0UKl0dCU8eXXxqHmT/HHb++RAJf4ENHnKO
	 M/2IHryT+PNPSzuOXP2qIYkaxRU+kbur6VyHCVD4e0W0pVL5Kk5RhcXM84j86q9Ata
	 iZakGx9fJKkc53rWs6I+8XggdynWHRsla4HZiTTobpAQzUyJVVVUTgOUuHslNX2Azb
	 PvzN/OTHdMStdXRpPbsQ7by8pulgyU9daFi1Tfd0h+3fUSITxK1iHL++K5Jdc5rA/K
	 qINTz56aGyDU2AkifiaJucFwKa3m+mmHdBgRwqSmKGqJ4tZ8shTqSsktO0wwSJxnT7
	 VFTCfPnwFh4uw==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Fri, 11 Dec 2026 10:34:38 +0100
Subject: [PATCH v2] null_blk: allocate backing memory with kmalloc()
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
Message-Id: <20261211-null_blk-kmalloc-v2-1-902d35868727@kernel.org>
X-B4-Tracking: v=1; b=H4sIAK3DG2sC/2WNyw6CMBBFf4XM2ho6vIIr/8MQU2CASmlNC42G8
 O9SdOfyJOeeu4IjK8nBJVrBkpdOGr0DniJoBqF7YrLdGTDGnGNcMr0oda/VyMZJKGUalooWk0z
 wIhUI++xpqZOvI3mrvuyW+kHNHDrBGKSbjX0fn54H75fn8X/ec8ZZkndFiUWXZ4jXkawmdTa2h
 2rbtg9l+DAvwwAAAA==
X-Change-ID: 20261209-null_blk-kmalloc-4ad235a174a2
To: Jens Axboe <axboe@kernel.dk>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Andreas Hindborg <a.hindborg@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4781; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=U8SPG/GLGK+n8P4p0w5ftvaLnuxVzRGeVwzxFo9fC/g=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrG8Ow2u7zoeuwdT/y0sdPArBa3CRnVGuGuFfVT
 jJr++UsVz+JAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxvDsAAKCRD6UCkIqsW9
 0McAD/47KqZX90rAbZpkNW9x6XtIZp0R4iX40faCjepvhPZm1ZYdxBxyHp14V8KJt/E0BNah539
 K6wVjVzJucuY/XD0kHsWdjaSobPV5QUAY4NdgGu7cAJaNh4zZYNflaU9r+/1BibEXux1pAPk/RR
 qHjG6Pl6HSS6XLTjvmWEYwnCwYQdHgnwBeux5O31qkv++hnRJFQbOG3mJTGE08Jp8kjEfpCLBKT
 +aI9S3a8d9O4DokkY5EGoTQoDXJryV8drB9ticLTkfbgvLry35ilUdNrl2i8OSFt2iYQrlrOWGI
 s85pTPhTcuXFYHpgiCo+8Nitv4otioy+bO9bvz75XshXrIH0OOgo874/VJbhF2Hd5G1i8sxVb6K
 //atfAs/3ZSLCFlR600QZe19DUfcLDrrwG+mxa/RBQ34v9PGLBs3YkcYZvy+hpXuvkM488L83eT
 TV7e2TmDj/Ahco5PRVbQztmCcbTvSR+eqDQBdS9dY+8ho5kCuFw0aw0PJHIH2uXlDhJSrtgz9MY
 CLRq7xgpigzEIe+qkzkf9ciVqvJ6uOKsxu5GnMezCDzgHPEkcViaDC1OivEBPKyLyDn+zITSSC6
 +7dqrGeCY/ct3EgoFDNBtYBAcDJTz/hsWIrJlMdglceyYxS5NYtoqDwwU3fneniYp9MXBoccgu0
 vsBiCSl4xxpxSew==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

A memory backed null_blk device stores its data in pages that it
allocates directly from the page allocator with alloc_pages().

Drivers should not work on raw pages [1]. struct page is going to lose
its reference count and other fields, and code that needs metadata for
a page frame will have to use a proper memory descriptor.

null_blk does not need a page. It needs a PAGE_SIZE buffer to copy data
to and from. Allocate the buffer with kmalloc().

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
Changes in v2:
- Rebase on axboe/for-7.5/block.
- Drop the page index from `struct nullb_page`, since `page->private` is no longer used.
- Link to v1: https://msgid.link/20261210-null_blk-kmalloc-v1-1-36f7927f6522@kernel.org
---
 drivers/block/null_blk/main.c | 29 +++++++++++------------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index d3eef8d3bc46..d07560e418b6 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -49,7 +49,7 @@ enum nullb_device_flags {
 /*
  * nullb_page is a page in memory for nullb devices.
  *
- * @page:	The page holding the data.
+ * @data:	The PAGE_SIZE buffer holding the data.
  * @bitmap:	The bitmap represents which sector in the page has data.
  *		Each bit represents one block size. For example, sector 8
  *		will use the 7th bit
@@ -59,7 +59,7 @@ enum nullb_device_flags {
  * null_make_cache_space
  */
 struct nullb_page {
-	struct page *page;
+	void *data;
 	DECLARE_BITMAP(bitmap, MAP_SZ);
 };
 #define NULLB_PAGE_LOCK (MAP_SZ - 1)
@@ -879,8 +879,8 @@ static struct nullb_page *null_alloc_page(void)
 	if (!t_page)
 		return NULL;
 
-	t_page->page = alloc_pages(GFP_NOIO, 0);
-	if (!t_page->page) {
+	t_page->data = kmalloc(PAGE_SIZE, GFP_NOIO);
+	if (!t_page->data) {
 		kfree(t_page);
 		return NULL;
 	}
@@ -894,7 +894,7 @@ static void null_free_page(struct nullb_page *t_page)
 	__set_bit(NULLB_PAGE_FREE, t_page->bitmap);
 	if (test_bit(NULLB_PAGE_LOCK, t_page->bitmap))
 		return;
-	__free_page(t_page->page);
+	kfree(t_page->data);
 	kfree(t_page);
 }
 
@@ -1028,7 +1028,6 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page,
 	int i;
 	unsigned int offset;
 	struct nullb_page *t_page;
-	void *dst, *src;
 
 	t_page = null_insert_page(nullb, (sector_t)idx << PAGE_SECTORS_SHIFT,
 				  true);
@@ -1046,22 +1045,16 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page,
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
 	xa_erase(&nullb->dev->cache, idx);
 	null_free_page(c_page);
 	nullb->dev->curr_cache -= PAGE_SIZE;
@@ -1154,8 +1147,8 @@ static blk_status_t copy_to_nullb(struct nullb *nullb, void *source,
 		if (!t_page)
 			return BLK_STS_NOSPC;
 
-		memcpy_to_page(t_page->page, offset_in_page(pos),
-			       source + count, temp);
+		memcpy(t_page->data + offset_in_page(pos), source + count,
+		       temp);
 
 		__set_bit(sector & SECTOR_MASK, t_page->bitmap);
 
@@ -1183,8 +1176,8 @@ static void copy_from_nullb(struct nullb *nullb, void *dest, loff_t pos,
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
base-commit: fe225321b902907bc112577b33b0defd255844f2
change-id: 20261209-null_blk-kmalloc-4ad235a174a2

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>


