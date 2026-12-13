Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797184181;
	b=vmtcKw+nWzm0UCYZUqNeJOLzzqjTEpEkRAmTSMnHWJbkFkXzF0MYBrPMm285PTwbq77d
	 o43Ahx1olByKEp8Bu9sOm85ljmPlUJ8iL1MCRJ25JKekJCy3eaY4XJ4i+0eqCqwJtswKI
	 cytOJ+p0wZ7W3X5/UUSwFnkdrR8xtsAe+vXy75RQK/3kx3vi2AA/FxmYePGbsUCxvStx2
	 1DMVGxxqD7KwirnT5vPSip/QXUQWXp1upVId2pmmmuHEpiQlH5KMidq2MXudEQFD+20r5
	 thfFyzZQG/GS+LGriUStePSC2S1yYX/ldOwO9XS7k9DaiSFnGMB7Qk0e8feM3IwkNew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184181;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ImE58MUDZws/SAIHqHaCvA8E1+A+P4+gcYuHMCAM55E=;
	b=e/+RGfTwIEjVZL8NBS2aPxwVDchhT7DC4gHC2cvWp1Ae8nEGozN4O1FDBGpWi2/3Sk09
	 pq1BKkjWDVxxgEjt84K+GuA5KFot+214a0xRmh5CrWkBqAbH0XrDwL0GOJ9YTYV9/2p3a
	 tZGb5EGqrDRd4mOnSHqjw/dPVlqm5SQ5S4PyAhSpoGtrIr6di3gdQdeQMA7uG6gmgrKwz
	 2F3IXWzTKTMKkzMQcsljfNnNZ73DEend7NMgeOqF7v92WsulyRjXRTceoIMOAliOtPBPL
	 EpoU5n/jOUyTTAinczl8XANuwnfRO5gFhlSaJgGtFpzRgSsvd2i5XQ6OvPt3oW8dOmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jimR3ZOA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E24606A31D;
	Sun, 13 Dec 2026 17:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jimR3ZOA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797184181;
	b=gtL5UWR4OkbRmQL34fGnBPaMMFqOoR9E4veU3y5LTs2StdSlTQEpNKsktH1/crIy0KGK
	 yLErMtCZc01GRp4jePp0pOpMj43Afkkm+7MRsGxhViTS3d3dKz1xvmSineHoPasMxRaSq
	 HbjCw9jQKdre6hNY7wjvDx8st9Hu3hreJGkuNmzgBjD+8ZCFI8mCyj4w5yykCUqbEXnHA
	 mOlOoOQjDmMROGK3NUn6jwxc6T1XUl9FUPpyCjjROwXCU4lC5r+CPXG7CKmwG27tfv8AH
	 r5x9/ffURJ5wm9i0RXA12V+zmadrePYBROVYIao8DrIgVeKkIflyMeHF9NvQuCZZGWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797184181;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ImE58MUDZws/SAIHqHaCvA8E1+A+P4+gcYuHMCAM55E=;
	b=fnis1dgfq4PRovdQtXFrycF0kipPmLXA6UnLletSfljArkJQeaOftr8irqcGkRX4yAI3
	 bAWmvJFCXq1nlrz7lSKihNxWMxN9j3RikkqFq8gf2mhlAd/bk9GLlA2WCpa60jI4HEpaP
	 TOecu3BZ3pw/Z9rFQRQFymdf7klXxp2X4C6Tp7INgNDMEndcRiya7EJmkga4hsG8mKcyh
	 6TN9f669+prL+84nPYwzdl02OCiMPOOtRnB/08R1a0ZIVeE5mdX0AT6/jTl40/NVbg14/
	 AI87/4MjNnrJW5lQHBptDx2fgGDiP6vO8ARYZQGoAj8KVu/zaLB+6ymS4POAtz2S3ww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA8681F01563;
	Sun, 13 Dec 2026 17:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184181;
	bh=ImE58MUDZws/SAIHqHaCvA8E1+A+P4+gcYuHMCAM55E=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=jimR3ZOAfz87SSLMAPj9X8kYOWGns58wZpWHvAhKUexWeIDzBL4VsnPjhDlDP2XN/
	 nTxyyPek/6fvapnPe7PmWAQVIaRfNXVGdMxzA0onxGzSKvs19krUZD8w7vFK7H61+R
	 ATbEEjp/dVcbU5oWE0naeWD6gb3Jb0BtIqWrPzH2v1cJ8R5Anpl70zGjXDQN6V6q+u
	 2C7iVm+9/07zuf1ZsLgLUdOOfue3r3LgKbpYeXcPQKDzpQmtycCyi1xGGewSCFYIJJ
	 f5JkXKawBAyRROV+bVIUOW4yT4VmjC/dSop1p9FvQkuWIIiT6+oHiZYg4ZITwuTRC8
	 BwivZfHcPfabg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 39DFE535EB;
	Sun, 13 Dec 2026 17:49:40 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sun, 13 Dec 2026 17:47:38 +0000
Subject: [PATCH 6.18.y] block: unpin all pages of a bvec in
 bio_iov_iter_align_down()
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
Message-Id: <20261213-bvecpin-618-v1-1-a0a59e3054de@certik.com>
X-B4-Tracking: v=1; b=H4sIADnaHmsC/02NSw7CMAxEr1J5jQsOJYq4SsUiH0ODUFrFpQJVv
 TsJbFjO08ybFYRzZIFzs0LmJUocUwm0a8APNt0YYygZ1EFpUnREt7CfYkJNBrkL2tCp0yo4KIs
 p8zW+vrYedEumfcPlx+Xp7uznqqpNZ4XRZZv8UJFwCvM4PrDy/d8FbNsHCfLZEqMAAAA=
X-Change-ID: 20261213-bvecpin-618-e4d6815462db
To: stable@vger.kernel.org
Cc: tz2294@columbia.edu, axboe@kernel.dk, hare@kernel.org, 
 shinichiro.kawasaki@wdc.com, hch@lst.de, linux-block@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797184057; l=4466;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=mPXnHUwLye4V741B6/0dssSxj0CEgbXAMS8O8tMhOCM=;
 b=7xdonpAWJjPN4vpTiCAwef8aF+80ZcmTjjvNyTk/32JSaHKVZI/RA2Of67LnDGgULtlBVt4V9
 Tt6fkZk/O5LBFefOY0qzvO+n+BlrOkKp50s0RqB8Qdyru0Z2vk5pOO1
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Tal Zussman <tz2294@columbia.edu>

commit b91a661514f3a3ce5add42fc1f2eb17b61eacaca upstream.

bio_iov_iter_align_down() drops trailing bvecs with unpin_user_page(),
but a bvec built by iov_iter_extract_bvecs() can span several pages of
one folio, each with its own pin. All but the first pin leak.

The partially trimmed bvec has the same problem. Shrinking bv_len does
not release the pins for the pages cut off by the trim, and
__bio_release_pages() only unpins the pages bv_len still covers at
completion.

Both issues occur only with a logical block size above PAGE_SIZE and a
large folio backing the user buffer. On a device with a 64K logical
block size, an O_DIRECT pwritev() from a hugetlb mapping that ends 16K
past a block boundary leaks one huge page per call, whether the
remainder is its own bvec or the tail of a larger one.

Unpin all pages of a dropped bvec with bvec_unpin(), and unpin the
pages trimmed off the last bvec as well. Move bvec_unpin() up and split
its page count into a helper so both sites share it.

Fixes: 20a0e6276edb ("block: align the bio after building it")
Assisted-by: Claude:claude-fable-5
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Tested-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Link: https://patch.msgid.link/20261009-blkdev-fixes-v6-8-307939c387df@columbia.edu
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[ adapted to 6.18.y: use range unpin for bvecs spanning several folios ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.18.y has no bvec_unpin() and its bio_add_folio() can merge
contiguous pages from different folios into one bvec, so the helper
unpins by page range with unpin_user_page_range_dirty_lock() instead
of unpin_user_folio() on the first folio. Page arithmetic replaces
nth_page(), which this branch lacks. The fix is already in 7.3.y as
2bfdba4243ac.

Tested on v6.18.67: allmodconfig W=1 builds of block/bio.o, base vs
patched, no new warnings. Under QEMU/KVM with a virtio-blk disk
reporting 64K logical sectors, O_DIRECT write/read round trips at
64K, 256K and 1M pass on both kernels with balanced GUP pin counters,
and the gup_test PIN_BASIC_TEST and PIN_FAST_BENCHMARK cases pass.
The hugetlb tail-trim leak itself was not reproduced.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 block/bio.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/block/bio.c b/block/bio.c
index 63994b8cd8e1f..e3e3ac04877be 100644
--- a/block/bio.c
+++ b/block/bio.c
@@ -1284,6 +1284,20 @@ static int __bio_iov_iter_get_pages(struct bio *bio, struct iov_iter *iter)
 	return ret;
 }
 
+static unsigned int bvec_nr_pages(const struct bio_vec *bv)
+{
+	return ((u64)bv->bv_offset + bv->bv_len - 1) / PAGE_SIZE -
+		bv->bv_offset / PAGE_SIZE + 1;
+}
+
+static void bvec_unpin(const struct bio_vec *bv, unsigned int first,
+		       unsigned int nr_pages)
+{
+	struct page *page = bv->bv_page + bv->bv_offset / PAGE_SIZE + first;
+
+	unpin_user_page_range_dirty_lock(page, nr_pages, false);
+}
+
 /*
  * Aligns the bio size to the len_align_mask, releasing excessive bio vecs that
  * __bio_iov_iter_get_pages may have inserted, and reverts the trimmed length
@@ -1303,11 +1317,24 @@ static int bio_iov_iter_align_down(struct bio *bio, struct iov_iter *iter,
 		struct bio_vec *bv = &bio->bi_io_vec[bio->bi_vcnt - 1];
 
 		if (nbytes < bv->bv_len) {
+			unsigned int npages, kept_pages;
+
+			/*
+			 * __bio_release_pages() only unpins the pages still covered by
+			 * the trimmed bv_len. Count the pages spanned before and after
+			 * the trim and unpin the difference.
+			 */
+			npages = bvec_nr_pages(bv);
 			bv->bv_len -= nbytes;
+			kept_pages = bvec_nr_pages(bv);
+			npages -= kept_pages;
+			if (npages && bio_flagged(bio, BIO_PAGE_PINNED))
+				bvec_unpin(bv, kept_pages, npages);
 			break;
 		}
 
-		bio_release_page(bio, bv->bv_page);
+		if (bio_flagged(bio, BIO_PAGE_PINNED))
+			bvec_unpin(bv, 0, bvec_nr_pages(bv));
 		bio->bi_vcnt--;
 		nbytes -= bv->bv_len;
 	} while (nbytes);

---
base-commit: 18432203ad73e7a43af5a25973d8c8f0746a8121
change-id: 20261213-bvecpin-618-e4d6815462db

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


