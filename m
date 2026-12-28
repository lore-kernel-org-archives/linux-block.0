Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798497401;
	b=Yv/Yc4hxHyVtvQi3jlwXLjHX7uzeouIEl19/AUGEXtI2IP9IEdYe6vbQBy2XtPVbXKqQ
	 W92l3lN2ZiowASbLEg88qYI1flm8o2hc5Q4MaXAU3C2pzJVRcksLfs06OEi1zbkv8SSHc
	 u0KxvBHMNzlhpvDTZQtWrJxzkJ58GZTda4XCkVY4Ur5ebsgtLVoiM2y1k8tlZz2wZ8eLg
	 OOrwA7S3QAAGtIq289iCyEf02goXfl7kR2v5VrMlXUItDFpc61V9WqXDZduuhLyE295/k
	 maRW4dKh2i7XkYzDkJW0dvMdGFy3OrS+8sQ4p0jcIQaJNI6ID7aiXflMsqU5g87cliw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497401;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3dWNCO+0vKvPq/u+84w8GIfrf7j8RO+TjjF/qL8QCes=;
	b=Uqg7TcAywe4X+RxdzpaonI9jQFUKnZu4r4RVytFstEBdKq4XDs2STHBYTa5irZ8j3+ld
	 haidk4thK7YFJ44/lyEdwFw1SfC6ryTEnrDEfyPMC7u04LWIbmU+QTa2N7+eVXfB77ygw
	 c1eaz9RjBZrJ7umI0TTuRCGfLFlbMpF63eRRNURpmKbvGaJy8czMeEj728rtpUGwXEnga
	 02+bX/t4BbW+WE8d/FSxcRbkvcOTdoF3VpN5S5eJjl/GlBh9eOyvC8vfiumIcnoRCpfKS
	 9cL/Ky+xSp3/RR1QP0TxNnXzq9e2/Oeea+hYNPQ50TEdz80mmO36mZUaipr3aY7G0fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cv04Lnlk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76574606A687
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cv04Lnlk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798497401;
	b=RD23KJYPrtcrRpBhsr3pdHZo0B9SGcjAMZSrZ8jhQBCNNtFGsmEc9GHxNHSmYTx84rM4
	 VJWMXKYCvcgXnwYWi27jl8kGJlRD3g5v9tF37bZZ6kVSXLU0Oy3HrEwbHno71ql2RApoJ
	 vzdxqkcPgkUejmmbFZ6PeZ48Rdvh1vv6ihswOxceyOGQ5We5MigSjroA1N1G6ZQBUfDHu
	 jOngKAHS6AKIegrVaSeQ+VjDT7GlQMa0lazXkevy4fXXMDv/osblzpFzK6rd/WJKOROva
	 pdf22vQ3Ubi41nbcsqbfxjE3VRgxxSc/yasgA+e2cI8d9KCa+wgaYSiLntlI5OZCE2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798497401;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3dWNCO+0vKvPq/u+84w8GIfrf7j8RO+TjjF/qL8QCes=;
	b=UK2DfYZJ5n8inV6DUcxCGZEiFqkPX486rYnnE/35EQsDKma6ym7j4cLRV6WatWudYmU3
	 IsctI202VvBHFwKe7ntai6ADRAPt8vf8NPx0pcSX0OWAHaMFcUyqkCaddhG8kUQjPvlQu
	 p6AqK480624tBb0b8fdE1k5GiiUP5KXnXRWqKq0cbI0+3kzzEzT/ZflvKyf12wknIAREE
	 6NFuSZfEtTXpCixcIo+ZL9fAaMH3vakyrWBqhg6c81ZYpj5I5sMxJ6tgvHAtudMVTrWDN
	 40yACKrhRXyTsSjKIgOWLOr0DOANLdAip42vVLJEbrRQ0y/IQy0ewOx/HQlFoRxMNfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 50ACD1F000E7;
	Mon, 28 Dec 2026 22:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497400;
	bh=3dWNCO+0vKvPq/u+84w8GIfrf7j8RO+TjjF/qL8QCes=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Cv04LnlkHDD3Ghiu1nHtW4q4dqEdubbU4dgLo+sMe4bzV3qObGLTvP579hWyqvg9l
	 Tv1HIms37lQx+PpMfEtnYaPuJY72c4auJ7kot2VXF1FpY3zJpdQCgtDxCg0VhEHNuH
	 RmEut+ISaebM3QuAiNiviW8F7aWHWl6nPvDx5SbVktIz4+ogF4dLETHh/DkIDxKf4S
	 k3QuH3evXhQ9+BsciKfW9lmW1HHFkGmj6Z4GwLTv2KHiFkw/JriAdUlOfXhq01hgU1
	 WbubRiK+O1KIJm38VJ/9zWBRF+EpQaw6MIp/e9r2yAIhorj6s8Bs9yNj9oMXhEd4AG
	 tDJGxqgpjk9CA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D538E584C6;
	Mon, 28 Dec 2026 22:36:39 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 23:36:37 +0100
Subject: [PATCH v2 2/2] null_blk: batch uncached I/O to full backing pages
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
Message-Id: <20261228-submit-null-blk-storage-efficiency-v2-2-23a999e942fa@gmail.com>
References: <20261228-submit-null-blk-storage-efficiency-v2-0-23a999e942fa@gmail.com>
In-Reply-To: <20261228-submit-null-blk-storage-efficiency-v2-0-23a999e942fa@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Nilay Vaish <nilayvaish@google.com>, 
 Christoph Hellwig <hch@infradead.org>, Chung-Wei Lan <zwwe1f@gmail.com>, 
 Bin Luo <luob87709@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798497398; l=3280;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=01GnuPLrkFq++l9NEJa0uzbCKimNJ0CCJwKppuEzzQ8=;
 b=5W875AW9iN1JZL55d5IQLG/+7iZJAErGbker4eE+YUeT7zAOVn6OY5ZRv10TF7G49mYcMzMUJ
 10F/jGE/TgLBs7Wd9gkVHYrysJroNk3U72l8jB5BQohF9um9Y9QDEaY
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

With 512-byte logical blocks, copying a 4 KiB page takes eight
lookups of the same backing page and eight copies.

For an aligned full-page write, copy once and set all the sector
bits together. Copy a full page on read only if every sector is
valid. Keep the per-block copies for partial vectors, cached I/O
and FUA writes.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 drivers/block/null_blk/main.c | 35 ++++++++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index 7e36195a327bfa..84d0f5d69d8be2 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1151,9 +1151,16 @@ static size_t null_block_span(struct nullb_device *dev, loff_t pos, size_t len,
 	return min_t(size_t, bs - (pos & (bs - 1)), len);
 }
 
+static bool null_can_batch(struct nullb_device *dev, loff_t pos, size_t len)
+{
+	return len == PAGE_SIZE && !offset_in_page(pos) &&
+		dev->blocksize == SECTOR_SIZE;
+}
+
 static blk_status_t copy_to_nullb(struct nullb *nullb, void *source,
 				  loff_t pos, size_t n, bool is_fua)
 {
+	bool cached = null_cache_active(nullb);
 	size_t temp, count = 0;
 	struct nullb_page *t_page;
 	sector_t sector;
@@ -1161,19 +1168,24 @@ static blk_status_t copy_to_nullb(struct nullb *nullb, void *source,
 	while (count < n) {
 		temp = null_block_span(nullb->dev, pos, n - count, &sector);
 
-		if (null_cache_active(nullb) && !is_fua)
+		if (cached && !is_fua)
 			null_make_cache_space(nullb, PAGE_SIZE);
 
-		t_page = null_insert_page(nullb, sector,
-			!null_cache_active(nullb) || is_fua);
+		t_page = null_insert_page(nullb, sector, !cached || is_fua);
 		if (!t_page)
 			return BLK_STS_NOSPC;
 
+		if (!cached && !is_fua &&
+		    null_can_batch(nullb->dev, pos, n - count)) {
+			temp = PAGE_SIZE;
+			bitmap_set(t_page->bitmap, 0, PAGE_SECTORS);
+		} else {
+			__set_bit(sector & SECTOR_MASK, t_page->bitmap);
+		}
+
 		memcpy_to_page(t_page->page, offset_in_page(pos),
 			       source + count, temp);
 
-		__set_bit(sector & SECTOR_MASK, t_page->bitmap);
-
 		if (is_fua)
 			null_free_sector(nullb, sector, true);
 
@@ -1186,6 +1198,7 @@ static blk_status_t copy_to_nullb(struct nullb *nullb, void *source,
 static void copy_from_nullb(struct nullb *nullb, void *dest, loff_t pos,
 			    size_t n)
 {
+	bool cached = null_cache_active(nullb);
 	size_t temp, count = 0;
 	struct nullb_page *t_page;
 	sector_t sector;
@@ -1193,13 +1206,17 @@ static void copy_from_nullb(struct nullb *nullb, void *dest, loff_t pos,
 	while (count < n) {
 		temp = null_block_span(nullb->dev, pos, n - count, &sector);
 
-		t_page = null_lookup_page(nullb, sector, false,
-			!null_cache_active(nullb));
-		if (t_page)
+		t_page = null_lookup_page(nullb, sector, false, !cached);
+		if (t_page) {
+			if (!cached &&
+			    null_can_batch(nullb->dev, pos, n - count) &&
+			    bitmap_full(t_page->bitmap, PAGE_SECTORS))
+				temp = PAGE_SIZE;
 			memcpy_from_page(dest + count, t_page->page,
 					 offset_in_page(pos), temp);
-		else
+		} else {
 			memset(dest + count, 0, temp);
+		}
 
 		count += temp;
 		pos += temp;

-- 
2.98.0


