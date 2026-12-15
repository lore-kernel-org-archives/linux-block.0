Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338476;
	b=AThv8wIvay+d7GGEG14JEZIWwBGol3JuFg0YASw5/wTpWP9yrF3zy8VIy/x53JFiA9Al
	 aI6J7Rxm/q9//3WjKld4mV43iCQn7a36p+Akzqy2duMMcc19NCAFpCZ079D4d7AeA4UJ3
	 FznhI8CQ2abVmVKcLpbbqoSRtuL0MHGs3UJtB2zqyy/b3CtdHwvTHOX8NDZBsTG/YB1PT
	 HUwFEjIalI10sTZqmiHru5IQWpuEzGPD6aINOik64794PSzc+HOaG1c80x92uyxIT/+ee
	 FyvEvh+BobjeoZ7AljSttJfSfEs4M+/KLJ3KqG2SGXwXhpOhM/GpfiVwjiKVuMu6AHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338476;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=4rxZcBUEOxlpRqXenKfva+f2TIdmKmTpOjwPwRS06Cc=;
	b=C4q1BjP2ot5T73hzjx1AMsd5Ip8P8INAUnUOQlP6wE3tqUVwHJR7N6HkQKejd9mDqyuH
	 x9+QlY8h8dOKwoI5+AeTExfW10z4PMUCtpaY7E0zxfx+J2uKLqk1WI4+OZZNvd11/H6zk
	 zazGAwh1HiynKjCXv/fU7F7QL1LAFtwppTkQsHARKdaD2K2P9PwKl/b/WD60ApH8NR2un
	 otH+uPfUKsiNLXPs2E8Y8PaxSGJz1R217whzCj3oOGiYXB+imju5gLqRN7mfOgFf5qeLg
	 KGk4gSGyJJxRQAhrPh1DaN/bFLoTHDsvdjMQZ3CfjjaD1a7+alLXQciukNWwdpZPqGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IyXfb5uv;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E26606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 12:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IyXfb5uv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=4rxZcBUEOxlpRqXenKfva+f2TIdmKmTpOjwPwRS06Cc=; b=IyXfb5uv9NP9pH4lfCTycuKitQ
	pzZypG1RD2POYg0slvwksNkGM5Ai1n3uP1JI9SXhNCD1GBZaLZ9EYbxYV9i3G1ZX9Ded/7Sx3wjZw
	tLCPxjQhK/2gGTqCb3uqcjI10kp/LoKJsad2zm0XKtyrxKaPZs6hdg6AIfUPpG2qtzSzxFRQ2Y0J2
	zEKM0AXw84ZP8BrBs6olwt9xBp+ACN1yN4sGlfNtIneKFusN9ubndbmn2ebLxF4rVhVmMAoEuFs3E
	xNEjcDm/N46vLKdUhYzJj5eygkRJCwThOjKo1KbRXWzXnIEipfB8oxij4KRmdEXujnV4gAWhO6Ayy
	7VOpM0fA==;
Received: from [185.104.138.131] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRqE-0000000AWtN-31lv;
	Tue, 15 Dec 2026 12:41:15 +0000
From: Christoph Hellwig <hch@lst.de>
To: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org
Subject: [PATCH 1/2] block: allow injecting errors for zone management operations
Date: Tue, 15 Dec 2026 13:40:08 +0100
Message-ID: <20261215124046.686326-2-hch@lst.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215124046.686326-1-hch@lst.de>
References: <20261215124046.686326-1-hch@lst.de>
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
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

From: Johannes Thumshirn <johannes.thumshirn@wdc.com>

Zone management operations carry no data, so the sector range of their
bio is empty and never overlaps the range of an injection rule. Errors
can therefore not be injected for them at all.

Match these operations on the single sector they act on, and let
REQ_OP_ZONE_RESET_ALL match any range as it acts on the whole device.
Unlike an empty write they are identified by their operation, so no rule
for another operation starts matching.

Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: Christoph Hellwig <hch@lst.de>
---
 block/error-injection.c | 38 ++++++++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/block/error-injection.c b/block/error-injection.c
index c883602ac0c9..aa8ca7808b5d 100644
--- a/block/error-injection.c
+++ b/block/error-injection.c
@@ -123,21 +123,39 @@ bool __blk_error_inject(struct bio *bio)
 	struct blk_error_inject *inj;
 	blk_status_t status = BLK_STS_OK;
 	unsigned int delay_us = 0;
+	sector_t start = bio->bi_iter.bi_sector;
+	sector_t end = bio_end_sector(bio);
+	bool check_range = true;
+
+	/*
+	 * Zone management operations are always 0-sized, but act on the zone
+	 * starting at bi_sector, so match them on that single sector.
+	 * ZONE_RESET_ALL acts on the entire device and thus matches any range.
+	 *
+	 * This can't be generalized to all 0-sized bios: an empty WRITE is a
+	 * pure REQ_PREFLUSH, and a WRITE rule must not trigger for flushes.
+	 * To make that work we'd first have to use REQ_OP_FLUSH for pure
+	 * flushes at the bio level like we already do in blk-mq.
+	 */
+	switch (bio_op(bio)) {
+	case REQ_OP_ZONE_RESET_ALL:
+		check_range = false;
+		break;
+	case REQ_OP_ZONE_RESET:
+	case REQ_OP_ZONE_OPEN:
+	case REQ_OP_ZONE_CLOSE:
+	case REQ_OP_ZONE_FINISH:
+		end = start + 1;
+		break;
+	default:
+		break;
+	}
 
 	rcu_read_lock();
 	list_for_each_entry_rcu(inj, &disk->error_injection_list, entry) {
 		if (bio_op(bio) != inj->op)
 			continue;
-		/*
-		 * This never matches 0-sized bios like empty WRITEs with
-		 * REQ_PREFLUSH or ZONE_RESET_ALL.  While adding a special case
-		 * for them would be trivial, that means any WRITE rule would
-		 * trigger for flushes.  So before we can make this work
-		 * properly, we'll need to start using REQ_OP_FLUSH for pure
-		 * flushes at the bio level like we already do in blk-mq.
-		 */
-		if (bio->bi_iter.bi_sector > inj->end ||
-		    bio_end_sector(bio) <= inj->start)
+		if (check_range && (start > inj->end || end <= inj->start))
 			continue;
 		if (inj->chance > 1 && (get_random_u32() % inj->chance) != 0)
 			continue;
-- 
2.53.0

