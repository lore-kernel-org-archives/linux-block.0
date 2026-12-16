Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797398694;
	b=zd5r5PAU+AVXvv/zehb7vnAJ2ZT3zqLS7mwQqdlQEyCo3yu/Jye/S5t9D+6YtXnan8LK
	 3KI6H9STxsl8xz2w1rsl+7Yehl8vNYMO8w/KgSLoTyJ4paJjo9s1twHNFPx6SzPUHMEBs
	 UzjkmwSlySNwMixtettGQEAhgAipIHWZMd1GxW/e4Ee7aYmEi7XQf76AKcYwPpH/K1S4B
	 OOVBE9SkjLTMdVfAFDOF+gQvZPmXZCsE0ApO5jnMFfx9cg8PAm9Bkbd+h/049jVpjn/s6
	 6WH9PHRj7X0QpSs65k9jwN/86ReC3BSQGW7m5c7wEo26o374E87Ja9YP6Wvjh1+2hNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398694;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4/2kEYzQv426sS3dYH3owLwOLd0UYr/G3UaVV+rGW4I=;
	b=K9nDD9ou/ugS1I0HjEUC0oIPyIk4uEOw0kAqnb9Y4AlJTc0uVrD157Sva7hje+p2+wlE
	 5ii01J4wWfAKcoDy/RHc5sS4K8ORoMb/ChlbTV5hovD2BqQy8cAbJnrK9/O265cozhybT
	 EpaWE2m752k8Wo39f5hLFApofIB43LltEj1GvpN63JHWy9vQhYIBVhUgpXZ4wPRyAxCnY
	 hGcmVk+AWthub9nFv94Z7wI8izUAXAoQdmF4MkBUii7ZtSkxLMHun7vAfdPN5L6F7S1pc
	 yV2Fv+vhJEqwEEuLNN/RWfMUgoCY9jjF92NHG8GgDue0phjHec/vuJnTqcvGhkRJb5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fE2uraPP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A64606A326;
	Wed, 16 Dec 2026 05:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fE2uraPP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797398693;
	b=1SU5uqasRxeAYAsLlRdPtrSeIQwGD5oFsDrMIVruyDX47asQhqXaAibtRg7JSlUnWTfS
	 zHsnWLFnnpzdmMNFIb4HPCcU1LKrytHiZyarLUYbHXlUoSUfnW3aS80LGB1QQchX8/YYC
	 k7ALwCfwDM9cOBjnwiVlfXS+bgUuZMQitaz41qUiUSlrzVVrWKvEzmOt9/zYqPhQFyFNx
	 bFBlvEdkE8ALZa+5GHw35ROXXQNw1O8Zzf6VBykDOpDf+Ll+NlovHOPuZlI8FybjkU+HN
	 rFrZx79hkISGG4LA4hFnL99o9MnGYT9xQtA5UiCt5lMnBBPeFKYY8EigyU+Qbz+l7zQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797398693;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4/2kEYzQv426sS3dYH3owLwOLd0UYr/G3UaVV+rGW4I=;
	b=KX1uLirtKRsnt6ZLOKvaMdSbd2turNO7qDfC6j1BSD89eGtqBb//y3W3d4v/0L5S2nHD
	 w1QzlbM7TsmwO7crK/zFCdBwmDOmyjscxvHoqyBbDIvYvT6+OgJ95icwJ5q2AmDnRLt21
	 EYx+Nne6agHClkcFSVuuz2FhRVKzFjucox3V8/zycJFTDCi6agUWPc77mip4umPm0cXuf
	 4uGI1atMqJbYZCD90jZ3h2kRQpTmLoJf19iTuU8cuRQutqletWaWxAoyjuz36sopzqXn2
	 UpKI6IsZbGwCRHfFbWAEjf2KOvh9XSq4cPq2q+0URF14twTFjf3jodLUaPiU+vgYN2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 43CCF1F01569;
	Wed, 16 Dec 2026 05:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797398693;
	bh=4/2kEYzQv426sS3dYH3owLwOLd0UYr/G3UaVV+rGW4I=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=fE2uraPPYQmW6HJqRn7mOvIgM+wuYmGvleDnBoMZEof9Pgdemgc/KHcI7hNKytKN8
	 s5HJOo4SQDfxpghRtosdv3nAAtHbzjHw1WLZkMn3lAgBWwlx3232Ri7y9KXPkY59ZJ
	 IDVi6odaqzaON5LYL/9ZMOM7bsXJYu6J1+kJyqoScCwmJIF3AcQpqvGW92uSO1/hP+
	 TQpRMyefMb6JU7qHmnEzw13sNc/V3snrHmSimcQbOmUwQOXWvNmgHraKuPRhd6+Cfj
	 ezoysqcRZbLc9e8JDbGSIy8ec7ARu9bExuqa29J66Syg4rA77ZVqIOuQ0rzW4uyYY+
	 J6yYMGk3Hb3+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C825B544FD;
	Wed, 16 Dec 2026 05:24:52 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH] null_blk: clamp cache flush and discard chunks to
 PAGE_SIZE
Date: Wed, 16 Dec 2026 13:24:51 +0800
Message-ID: <20261216052451.482-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398691; l=3771;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=J/kKHhZqZXqUxZzeXBLEHlY47sdZbto54Ek8gE8hYYA=;
 b=XQG95I45mvIAqg09sUzofj9rG76cBx41309GKP+HtCkAYiTZX+Zx1rMj943x84emyDE0ReOH9
 si5iFhV7mMrB+uo/7D+ZDU1PQy/5IHnJK4WHr3cByuDoHR7Y/cxV8t6
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

Each page tracked in a memory-backed null_blk device's cache and data
radix trees is allocated as a single order-0 page (PAGE_SIZE) in
null_alloc_page().  After commit addc3a68de85 ("null_blk: Don't bother
validating blocksize") delegated block size validation to
blk_validate_limits() and commit 47dd67532303 ("block/bdev: lift block
size restrictions to 64k") raised BLK_MAX_BLOCK_SIZE to SZ_64K when
CONFIG_TRANSPARENT_HUGEPAGE is enabled, null_blk accepts logical block
sizes larger than PAGE_SIZE (e.g., 8K..64K on 4K-page systems).

While copy_to_nullb() and copy_from_nullb() already clamp each transfer
iteration to PAGE_SIZE - offset_in_page(pos), two paths still assume
dev->blocksize <= PAGE_SIZE:

1. null_flush_cache_page() copies nullb->dev->blocksize bytes directly
   between kmap_local_page() mappings of single PAGE_SIZE pages.  With
   memory_backed=1, cache_size>0, and blocksize=65536 on a 4K-page
   kernel, flushing the cache performs a 64K memcpy() across 4K pages,
   immediately triggering a KASAN slab-out-of-bounds read and corrupting
   up to 60K of adjacent kernel memory with user data:

     BUG: KASAN: slab-out-of-bounds in null_make_cache_space+0x4e7/0x9f0
     Read of size 65536 at addr ffff88800dd43000 by task kworker/0:1H/75
      __asan_memcpy+0x23/0x60
      null_make_cache_space+0x4e7/0x9f0
      null_queue_rq+0x9c5/0xc50
     Oops: general protection fault, probably for non-canonical address 0xeb4b474b4b4b4b50: 0000 [#1] SMP KASAN PTI
     KASAN: maybe wild-memory-access in range [0x5a5a5a5a5a5a5a80-0x5a5a5a5a5a5a5a87]

2. null_handle_discard() steps by dev->blocksize instead of at most
   PAGE_SIZE, calling null_free_sector() only on the first page of each
   logical block and leaving the remaining pages (e.g., 60K of a 64K
   block) populated with stale data.

Clamp the per-page copy size and loop stride in null_flush_cache_page()
and the per-iteration discard step in null_handle_discard() to
min_t(..., dev->blocksize, PAGE_SIZE).

Fixes: 47dd67532303 ("block/bdev: lift block size restrictions to 64k")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/block/null_blk/main.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ec0d7ba..a3bfaf8 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1049,6 +1049,8 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page)
 {
 	int i;
 	unsigned int offset;
+	unsigned int chunk = min_t(unsigned int, nullb->dev->blocksize,
+				   PAGE_SIZE);
 	u64 idx;
 	struct nullb_page *t_page, *ret;
 	void *dst, *src;
@@ -1075,11 +1077,10 @@ static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page)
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
-- 
2.43.0



