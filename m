Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798328246;
	b=XTNiL+ws62j5R1PRstVlsHbILebOfvqVeqZZwDr7G7ml06K4ys80ZBSyrVkO5rwqB08Y
	 RL77g+zLoJurRnCR6wm2OLky3s7jgZkBtqBO4Jnv3r6a5lEtZPXtQsK4/EWylXEVJ1gVO
	 Yh7L7U11p6ruD4YGkic88Y+yik3P/CPjnuJ+8a9MhiRMf2Uqqf/RIM+pmSCTVE9VMpFl1
	 Ldk9Qj57N7D5Yq/F8gO376kd9YiUfD3UdkDsnS58UwQ2VbDlKNy/q9cWnbLyHARYgfLNb
	 aF3Sykov7fTfQj0DE4UIBfvXpt4Kbfgj+tAMAnyynBw0F8//9bZ0W+QraEJChWQ7bzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798328246;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KRtSy77pLiLKVK59Zo20oInp5pf9XDsMZA1adQWruqc=;
	b=GhgNzbK98r5WDgWxV+AzhnNTEYTf1o1L/yyKEEnZVcPMjmjnflz0VwdPSeF0S7G0wmaY
	 8dMw6FdvSKmFggR1M6UEk8gSjgaTwC37CeMlUHmF0iaTJIiR8h6QQvJ0m82YIh2A7p1rX
	 DJZI652SwxqKo0sc+YEmnvqjMpehnOhQAy2rN1vG9vvOKZ8xzmE3rJmtJMka1l/rHHH1f
	 f1weG+TMMKoDiSIk0mBhs4jlKaE4tPk5KLgstjibIxH44R8Q+R6cQSSXLeYhb0Cm8MhNU
	 Eu2cuDm+D0c2nOR8RyH1TudMhd6GS7a08xHGPz10x3QXz238XLEA4OJnWGLriGC37PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=DRkeZWfK;
	arc=none smtp.remote-ip=109.224.244.107
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch [109.224.244.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BBE606A31A
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 23:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89BBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=DRkeZWfK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798328240; x=1798587440;
	bh=KRtSy77pLiLKVK59Zo20oInp5pf9XDsMZA1adQWruqc=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=DRkeZWfKhtk0lKYlOSPoA3w8McogJ4BtBtMguebj4/ogy3RB0phz0r43tfaKJNr1+
	 wQ/KyKRKYb/75yTOjB75YK9lUlbHX6Y5nONNEr806Oz6OairBpa9sreJMX9QHj3vzJ
	 VdFKVhwXxP4FpVZG2R4CLcQ+j6mSTmHhRxS1VxY5joM05nnXZ9a/2N1bLxGjAVECIk
	 7SM7+61cYGDxSSaqYTDj61t8rTJ1Q+W2pzjNsbL8lOl92axc/zRJxFbHx4DgWWmJ3P
	 bawbly7thUOdp5qmBpOfBnpEdn2Nv90i4HrlS9/nSK3uYrT76S/TrYZiPj2AlY7MtX
	 AoAFyuIX5vETw==
X-Pm-Submission-Id: 4jxfCG0bqrz2Sdyw
From: Miroslav Cimerman <mc@raidlab.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: Zizhi Wo <wozizhi@huawei.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nilay Vaish <nilayvaish@google.com>,
	Yingjie Wang <x-professor@outlook.com>,
	Chung-Wei Lan <zwwe1f@gmail.com>,
	Niklas Cassel <cassel@kernel.org>,
	Kyungchan Koh <kkc6196@fb.com>,
	linux-block@vger.kernel.org
Subject: [PATCH v2] null_blk: don't let overwrites bypass the write cache
Date: Sat, 26 Dec 2026 23:37:09 +0000
Message-ID: <20261226233709.2815886-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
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

With cache_size set, writes should go to the cache first, and a power
off should discard the cache. But if a block is already on the disk, an
overwrite of it survives the power off.

null_insert_page() currently uses null_lookup_page(), which looks for an
existing page on the disk if there is no cache page. A write then goes
straight to the disk.

If a write goes to the cache, look up only the cache pages. If there is
no memory for a cache page, the write fails.

A block can be split over two pages of a request. Make space in the
cache only at the start of a block, so its first part is not evicted
before the second part is written.

Fixes: deb78b419dfd ("nullb: emulate cache")
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Changes in v2:
 - Don't make space in the cache in the middle of a block. With v1, a
   block split over two pages could be evicted after its first half was
   written. The second half could then go to a new cache page, and the
   first half was lost (Sashiko).
 - Look up only the cache pages also when there is no memory for a new
   one. The write now fails and doesn't bypass the cache (Sashiko).

v1: https://lore.kernel.org/linux-block/20261226215828.2573356-1-mc@raidlab.org/

Reproducer. It prints "new" without the patch and "old" with it:

  modprobe null_blk nr_devices=0
  cd /sys/kernel/config/nullb
  mkdir n0
  echo 1 > n0/memory_backed; echo 64 > n0/cache_size
  echo 1 > n0/power
  echo old | dd of=/dev/n0 oflag=direct conv=sync,fsync
  echo new | dd of=/dev/n0 oflag=direct conv=sync
  echo 0 > n0/power
  echo 1 > n0/power
  head -c 3 /dev/n0

 drivers/block/null_blk/main.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index d439f29e5210..d8e75dce7a7f 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -986,7 +986,7 @@ static struct nullb_page *null_insert_page(struct nullb *nullb,
 	u64 idx = sector >> PAGE_SECTORS_SHIFT;
 	struct nullb_page *t_page, *cur;
 
-	t_page = null_lookup_page(nullb, sector, true, ignore_cache);
+	t_page = __null_lookup_page(nullb, sector, true, !ignore_cache);
 	if (t_page)
 		return t_page;
 
@@ -1019,7 +1019,7 @@ static struct nullb_page *null_insert_page(struct nullb *nullb,
 	null_free_page(t_page);
 out_lock:
 	spin_lock_irq(&nullb->lock);
-	return null_lookup_page(nullb, sector, true, ignore_cache);
+	return __null_lookup_page(nullb, sector, true, !ignore_cache);
 }
 
 static int null_flush_cache_page(struct nullb *nullb, struct nullb_page *c_page,
@@ -1161,7 +1161,9 @@ static blk_status_t copy_to_nullb(struct nullb *nullb, void *source,
 	while (count < n) {
 		temp = null_block_span(nullb->dev, pos, n - count, &sector);
 
-		if (null_cache_active(nullb) && !is_fua)
+		/* Don't evict a half-written block. */
+		if (null_cache_active(nullb) && !is_fua &&
+		    pos == sector << SECTOR_SHIFT)
 			null_make_cache_space(nullb, PAGE_SIZE);
 
 		t_page = null_insert_page(nullb, sector,

base-commit: 09c6a57ac580dd4af6bcfb46911f120db68167d3
-- 
2.53.0

