Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227887;
	b=0fpmDAKn67AbfZOnBfLuTZga9CiXYq7pHawefH29w/4CD+0hAdmsaV3RcocQPk1YrMEC
	 ZoO7YHbX2RjahLHVjxgOV/KomZw+es0K6PDhnbx6VwyTBKtHbmNHw2Bh/UQlBzBOgH4AE
	 Q3UwOKPfs3++Gq8FhSgRkJCEFndrKp6sY9IAM9mURpGQWmn59vdEVyjnDioSHhiOuof6o
	 gBWQG05jofhF+n7NINIXX/JsEuJVpm8bTuKsnhwQAAtXE/Z0tm0dmf6fDilPj/ORvUq9/
	 IS4DAIKL4K+LlUUTWNAAxEj1AZltaiTQBKWtKxWFqiJNXjrn7eS5XfDX6/MW7z8rgZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227887;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=3KwzYwLHiCSBjSzhJ69ONDe/GHwWhlnutgSB5P2KjiM=;
	b=3+5EyuvwmZGlTTr92OBW3thkfiK5xm/HZaq4GTo0JPwjSHL7oldhSQm7TwHYd17uJiHF
	 fCibCOxMhPHXnK6NcK709GjZF7nH9KA2uO67bI/f4uLLTA3MXxAiWWH0m4sVga2Lq23+j
	 dl9oq5M7h2paBEpZoW0T2if6diB/NO4x9NlWrGrpR+zQex6871UZ13ze9+t4dNtWP5EvO
	 ut4AKGvglsd7JFRBqrGQmr0PzufcK39V94tK5+2i1mdsqmY8wg+1lhLAjlRUVAAGVAqu8
	 HCh0aLupaZFe11aYKm3zuj/LdehUx3XOpv2tEa+ZkaRAt/ian2n8yOF/ZQkgIdEOCXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=LYxvpbj6;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7EFB606A327;
	Mon, 14 Dec 2026 05:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7EFB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=LYxvpbj6
Received: from CPC-namja-026ON.localdomain (unknown [4.213.232.21])
	by linux.microsoft.com (Postfix) with ESMTPSA id 6644B20B7168;
	Sun, 13 Dec 2026 21:57:55 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 6644B20B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797227880;
	bh=3KwzYwLHiCSBjSzhJ69ONDe/GHwWhlnutgSB5P2KjiM=;
	h=From:To:Cc:Subject:Date:From;
	b=LYxvpbj63m40OSnYknlBZZngIDkUQUrdmS4qD/gsPg0RBFq9VI7MpTQpbnwjnD6wO
	 4hLzpTJ2bl6oMEgWAq4F72hx9lhEcRY9rT5GrkyYZQ/3QlwABFRPjp5u2gbyDTTCzU
	 9Yk2AZvcts+tPFY4gEqEoAsrHpbhm+8hgPxhmKq8=
From: Naman Jain <namjain@linux.microsoft.com>
To: hch@lst.de,
	david@kernel.org,
	axboe@kernel.dk,
	akpm@linux-foundation.org,
	viro@zeniv.linux.org.uk
Cc: osalvador@suse.de,
	logang@deltatee.com,
	leon@kernel.org,
	kbusch@kernel.org,
	ssengar@linux.microsoft.com,
	mkp@kernel.org,
	dlemoal@kernel.org,
	johannes.thumshirn@wdc.com,
	anuj20.g@samsung.com,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] iov_iter: Allow DMA-compatible device pages in bvec extraction
Date: Mon, 14 Dec 2026 05:57:51 +0000
Message-ID: <20261214055751.104062-1-namjain@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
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

Commit 38446014648c ("block: don't merge different kinds of P2P transfers
in a single bio") made bio_add_page() reject pages from different
dev_pagemaps. This was needed for PCI P2PDMA, but also rejected pages
with compatible DMA mapping requirements.

Commit 41c665aae2b5 ("block: relax pgmap check in bio_add_page for
compatible zone device pages") allows these pages in separate bvecs.
Commit 13920e4b7b784 ("block: add pgmap check to biovec_phys_mergeable")
prevents physically contiguous bvecs from different pgmaps from being
merged into one segment.

But iov_iter_extract_bvecs() still rejects pages from different pgmaps
without checking their DMA compatibility. Direct I/O uses this helper,
so a non-atomic request submitted as a single bio transfers only the
data before the pgmap boundary and returns fewer bytes than requested.

Fix this by moving zone_device_pages_compatible() from blk.h to
memremap.h and using it in iov_iter_extract_bvecs(). Rename the helper to
zone_device_pages_dma_compatible() to make its purpose clear.

Fixes: 12da89e8844a ("block: open code bio_add_page and fix handling of mismatching P2P ranges")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Naman Jain <namjain@linux.microsoft.com>
---
Changes since v2:
https://lore.kernel.org/all/20261203084315.3776182-1-namjain@linux.microsoft.com/
- Correct the Fixes tag to 12da89e8844a ("block: open code bio_add_page
  and fix handling of mismatching P2P ranges"), which introduced the
  pgmap check in the page-extraction loop, as noted by sashiko-bot.
- Add Christoph's Reviewed-by and David's Acked-by.
- Rebase onto next-20261211. No code changes since v2.

Changes since v1:
https://lore.kernel.org/all/20261126053433.88531-1-namjain@linux.microsoft.com/
Address David and Christoph's comments:
- Rename the helper to zone_device_pages_dma_compatible() and update
  all callers.
- Convert the comment to kernel-doc and explain DMA mapping compatibility.
- Reword the subject and commit message around DMA compatibility, with
  direct I/O as an example of the failure.
Other changes:
- Correct the kernel-doc: COHERENT pages can appear in bios and use the
  normal DMA mapping path.

 block/bio-integrity.c    |  2 +-
 block/bio.c              |  2 +-
 block/blk.h              | 19 -------------------
 include/linux/memremap.h | 28 ++++++++++++++++++++++++++++
 lib/iov_iter.c           |  3 ++-
 5 files changed, 32 insertions(+), 22 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index aaea5802ecd5d..56a01980502dd 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -231,7 +231,7 @@ int bio_integrity_add_page(struct bio *bio, struct page *page,
 	if (bip->bip_vcnt > 0) {
 		struct bio_vec *bv = &bip->bip_vec[bip->bip_vcnt - 1];
 
-		if (!zone_device_pages_compatible(bv->bv_page, page))
+		if (!zone_device_pages_dma_compatible(bv->bv_page, page))
 			return 0;
 		if (zone_device_pages_have_same_pgmap(bv->bv_page, page) &&
 		    bvec_try_merge_hw_page(q, bv, page, len, offset)) {
diff --git a/block/bio.c b/block/bio.c
index 0bf72f7b9f4dc..42440be5b39d1 100644
--- a/block/bio.c
+++ b/block/bio.c
@@ -1081,7 +1081,7 @@ int bio_add_page(struct bio *bio, struct page *page,
 	if (bio->bi_vcnt > 0) {
 		struct bio_vec *bv = &bio->bi_io_vec[bio->bi_vcnt - 1];
 
-		if (!zone_device_pages_compatible(bv->bv_page, page))
+		if (!zone_device_pages_dma_compatible(bv->bv_page, page))
 			return 0;
 		if (zone_device_pages_have_same_pgmap(bv->bv_page, page) &&
 		    bvec_try_merge_page(bv, page, len, offset)) {
diff --git a/block/blk.h b/block/blk.h
index a6bc24c83135c..6e4fa080e3453 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -141,25 +141,6 @@ static inline bool biovec_phys_mergeable(struct request_queue *q,
 	return true;
 }
 
-/*
- * Check if two pages from potentially different zone device pgmaps can
- * coexist as separate bvec entries in the same bio.
- *
- * The block DMA iterator (blk_dma_map_iter_start) caches the P2PDMA mapping
- * state from the first segment and applies it to all subsequent segments, so
- * P2PDMA pages from different pgmaps must not be mixed in the same bio.
- *
- * Other zone device types (FS_DAX, GENERIC) use the same dma_map_phys() path
- * as normal RAM.  PRIVATE and COHERENT pages never appear in bios.
- */
-static inline bool zone_device_pages_compatible(const struct page *a,
-						const struct page *b)
-{
-	if (is_pci_p2pdma_page(a) || is_pci_p2pdma_page(b))
-		return zone_device_pages_have_same_pgmap(a, b);
-	return true;
-}
-
 static inline bool __bvec_gap_to_prev(const struct queue_limits *lim,
 		struct bio_vec *bprv, unsigned int offset)
 {
diff --git a/include/linux/memremap.h b/include/linux/memremap.h
index b5e5e626c7a59..9fe04b15ec151 100644
--- a/include/linux/memremap.h
+++ b/include/linux/memremap.h
@@ -201,6 +201,34 @@ static inline bool is_pci_p2pdma_page(const struct page *page)
 		folio_is_pci_p2pdma(page_folio(page));
 }
 
+/**
+ * zone_device_pages_dma_compatible() - Check DMA mapping compatibility
+ * @a: First page
+ * @b: Second page
+ *
+ * Check whether two pages have compatible DMA mapping requirements.
+ * The block DMA iterator determines the P2PDMA mapping state from the
+ * first segment and reuses it for subsequent segments. If either page
+ * is P2PDMA, both must belong to the same pgmap.
+ *
+ * FS_DAX, GENERIC and COHERENT pages use the same dma_map_phys() path
+ * as normal RAM and may belong to different pgmaps. DEVICE_PRIVATE
+ * pages are not CPU-addressable and are not valid inputs to this helper.
+ *
+ * Pages from different pgmaps must still remain in separate physical
+ * segments.
+ *
+ * Return: %true if the pages have compatible DMA mapping requirements,
+ * otherwise %false.
+ */
+static inline bool zone_device_pages_dma_compatible(const struct page *a,
+						    const struct page *b)
+{
+	if (is_pci_p2pdma_page(a) || is_pci_p2pdma_page(b))
+		return zone_device_pages_have_same_pgmap(a, b);
+	return true;
+}
+
 static inline bool folio_is_device_coherent(const struct folio *folio)
 {
 	return folio_is_zone_device(folio) &&
diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index 0d8d279d69bb0..af174dc4b6cb2 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -4,6 +4,7 @@
 #include <linux/fault-inject-usercopy.h>
 #include <linux/uio.h>
 #include <linux/pagemap.h>
+#include <linux/memremap.h>
 #include <linux/highmem.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
@@ -2198,7 +2199,7 @@ ssize_t iov_iter_extract_bvecs(struct iov_iter *iter, struct bio_vec *bv,
 		unsigned int nr_to_add;
 
 		if (*nr_vecs > 0 &&
-		    !zone_device_pages_have_same_pgmap(bv[*nr_vecs - 1].bv_page,
+		    !zone_device_pages_dma_compatible(bv[*nr_vecs - 1].bv_page,
 				pages[i]))
 			break;
 

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
