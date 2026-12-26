Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798282465;
	b=kg9b65yjrVDdnQDLOqX0Q4c3XzsBE4uhhB+KXQxGcN43QLq1L02krJ7uKDrvTquX9khp
	 rvbnJ0OITyYDS/sJd2caGx/SyQ54fuQgA6crgZFLa9frHiF9ODI3QlmlFprwZnMDVGMRT
	 o2iRBSJody2EbuiWSqPWy/svsX91KQyGxliiii53E/XTF1+bxyEL9CYtHktPrcnPzn55a
	 /MUlF/MyKU3hLx2ARneVIauiknPtzEylE2jveD6g1CWvCZ8f+wZA5Y5WJ6BtsAsgtRCWp
	 BSFBSQWlyQMyphjLFBTr4/kfPgNgpWf1CD0ib6GsZKEQJMH8oC1gvu1xUo158hERcGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282465;
	h=Received:DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=hVh/3xvpfgsDOIRVoijUh4XHQArF2VUmrYhXMl9in74=;
	b=hYrgIuGrpBi/KeFxbv+sA0IDLDpxtYL4fQOZSf/zm9/g6HRkGqs+/A8yLl1MGysnWfru
	 njH9IJa4b1S7+YhFFgZBdoNHRPg00n84NL63lx2UdwDKZEx4mFwoH2j7L0BwOIZ6reI61
	 zygMppWLQueYyDtRZYhLlaQvGGT78Zqo1vkQyqzuxxiObEWCLVFhsesyn6UwA+V/UXR47
	 /hrMRKjxd3pVFn/srZp6+5zyqDJmICRjBC6DnV6imcXXKhYKkmWdxbbOigGxqROB+B36L
	 c/TBX/IiGRGMcXQO9/q4mzGS/i08w4bT9/xyWT9wVbD79sv6YXXe/qN/21bI5bc/LHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MV0lNWe/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70864606A31A;
	Sat, 26 Dec 2026 10:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MV0lNWe/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798282465;
	b=Pt/d/WfmbYduqDOpkjFQsYa/ZdEGqWpq/AI9YoFdBfQsY5hN6POP1le+SArLofWWRfAb
	 5pi0J8/TlVDR0CczP1S85Hq/HTvZ7fMS+v9WQr3wufM7jbXqbm9WsA5ouaAebg4kTM6L2
	 k4dXwCU8kuDIZHxKX/aAHIq5RxEHvXKO+kfvqdob4f2y0pn1nVcFyJZAM7AIzl8DoHuaa
	 pMIbgN+8RRJevqomAhVKheWAoePUkqm6vUrfvKyW8dPhN8EPbo2r2ZmZTCtpFthi3h/VT
	 oZSA38jQT240X9ZHuuaEK+Uvozyk5eUzrlG7uwZzSjdesSutZZ5QdzD81unHSRkXryQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798282465;
	h=DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=hVh/3xvpfgsDOIRVoijUh4XHQArF2VUmrYhXMl9in74=;
	b=q/Xjgla95NQLx8PtD0BEUuaWkNRKIn8NN5ki6jWuG1LQT+YDh9L4mM/6SxUUeeoaxx7t
	 4vYxVRg5OLgZhpWmawAl+tXwe1c7LXUP3ago0w0yJwkw3YL/gW+R4TC74iq7yoTOEJY/k
	 FrzmbHu3IFF08XONKVkr+3ekSwZPG/oqQM2IhdqaRB9c/tTMoF49ZPCPHymLbkUCY8gUY
	 Tyv09cYfFY2Wlh7LXp533LEWI6L8/YUikioQxxpVbhK/3WiQ56IvnRjTiF39GFLuESCEG
	 0I+huwRnb7Kd22Gcn3pC7eCpYWGbYOabZ27r2nOFk2DNC/GvyxtCEde9iPoYJbwG5Jg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D79161F000D9;
	Sat, 26 Dec 2026 10:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798282465;
	bh=hVh/3xvpfgsDOIRVoijUh4XHQArF2VUmrYhXMl9in74=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MV0lNWe/D0er5/xLfX9yBG6EuqTE/LhBItaJYa5kvAQDdlCw7Ze+2haitf8UzrMF8
	 So02p60d6DMIm+Y90g9Fg+bghg/Ek9y4RDoDDWf4xSKONMMx6Yd2ePSb/SnziCkwQ4
	 Lb0vAiiYy4uSRwyRdi58iVMM4d7pdQlKT0z2bvow/On4HH1CT2f5Bbuowl7ZVF9Ask
	 6mmVhgu7at8dFNh6MpXPY9u7YmhW6ZlvF0qaUkyvE60k+bh6p3ZTPt3wyUz2SLRNWV
	 7IUZIlpyhNrAE/vxorikpXM69Yk26vxHAlw5IfbfmFRjoDB0FZQe5l91h2uxcmC5fR
	 0dOdDw0M8PZBg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3538D57BD0;
	Sat, 26 Dec 2026 10:54:24 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 18:50:35 +0800
Subject: [PATCH v2] null_blk: clamp cache flush and discard chunks to
 PAGE_SIZE
To: Jens Axboe <axboe@kernel.dk>
Cc: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
 Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-ID: <179828246311.375.7896022133591245275.null-blk-lbs-oob-v2@b4>
X-Mailer: b4 0.16.0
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798282463; l=2944;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=oMsDaC1DSbyokTewOp5BYDVwQhk8tZcTbWLyaybyDvk=;
 b=6JNunspm2lyT7n2tnEdxvxvfjPKuWg2stuC1CFHMk4aclBTUuhV85depSNBVbGKRp7SSpkDep
 YOQjfalACuGAYRsyNkjhIwCHBnKWFQcPjLtd4F7bzJrKacepxqcg0eg
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Luo <luob87709@gmail.com>

Each page tracked in a memory-backed null_blk device's cache and data
xarrays is a single order-0 page (PAGE_SIZE). Since commit 47dd67532303
("block/bdev: lift block size restrictions to 64k") allows logical block
sizes up to 64K when CONFIG_TRANSPARENT_HUGEPAGE is enabled, dev->blocksize
can exceed PAGE_SIZE.

While copy_to_nullb() and copy_from_nullb() clamp each chunk to PAGE_SIZE
via null_block_span(), two paths still assume dev->blocksize <= PAGE_SIZE:

1. null_flush_cache_page() calls memcpy() with nullb->dev->blocksize bytes
   between kmap_local_page() mappings of single PAGE_SIZE pages, causing a
   KASAN slab-out-of-bounds read and corrupting adjacent kernel memory on
   flush when blocksize > PAGE_SIZE.

2. null_handle_discard() advances by dev->blocksize instead of at most
   PAGE_SIZE, so only the first page of each logical block is freed and
   the remaining pages retain stale data.

Clamp the per-page copy size and loop stride in null_flush_cache_page()
and the per-iteration discard step in null_handle_discard() to PAGE_SIZE.

Fixes: 47dd67532303 ("block/bdev: lift block size restrictions to 64k")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Rebase onto block/for-next (b1a2b6b9e475) after the xarray conversion
  and null_block_span() update, per Shin'ichiro Kawasaki.

 drivers/block/null_blk/main.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index d439f29..a8e12ea 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1027,6 +1027,8 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page,
 {
 	int i;
 	unsigned int offset;
+	unsigned int chunk = min_t(unsigned int, nullb->dev->blocksize,
+				   PAGE_SIZE);
 	struct nullb_page *t_page;
 	void *dst, *src;
 
@@ -1050,11 +1052,10 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page,
 	dst = kmap_local_page(t_page->page);
 
 	for (i = 0; i < PAGE_SECTORS;
-			i += (nullb->dev->blocksize >> SECTOR_SHIFT)) {
+			i += (chunk >> SECTOR_SHIFT)) {
 		if (test_bit(i, c_page->bitmap)) {
 			offset = (i << SECTOR_SHIFT);
-			memcpy(dst + offset, src + offset,
-				nullb->dev->blocksize);
+			memcpy(dst + offset, src + offset, chunk);
 			__set_bit(i, t_page->bitmap);
 		}
 	}
@@ -1211,11 +1212,12 @@ blk_status_t null_handle_discard(struct nullb_device *dev,
 {
 	struct nullb *nullb = dev->nullb;
 	size_t n = nr_sectors << SECTOR_SHIFT;
+	size_t step = min_t(size_t, dev->blocksize, PAGE_SIZE);
 	size_t temp;
 
 	spin_lock_irq(&nullb->lock);
 	while (n > 0) {
-		temp = min_t(size_t, n, dev->blocksize);
+		temp = min(n, step);
 		null_free_sector(nullb, sector, false);
 		if (null_cache_active(nullb))
 			null_free_sector(nullb, sector, true);


