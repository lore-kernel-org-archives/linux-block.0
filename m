Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258079;
	b=oNC78ZNToTzGO/wMaLLy5bHqbKkrU962GqHr9ot4a1EETufibvMr9ynFAfW5+NY+wT1T
	 ByH837CjTJuEoddYkpVNsQV7fS0Wz2SKv2WkSxZy7/3dUUMMB4fXGQfC3QTcw0HtmNMJG
	 PbPYA6eayTU8LSR6yCv0Ke32KuhHR72V9TPn6NLOcSof3O1Metm34EMQ6rCwIrAwWyg5X
	 D22HEWvCXS+SOSwbhVw9UN+SLy5kx/gCJ8mLSh9nXn77J6fFKxtRjKn2rtaNAM/oB8i30
	 0lrboNGaWaFUgCfR/ifgHbVcpfgu/IgcdeWZoZau7/vAVAJIEklyo3LRARXdqCKWBGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258079;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=S5Gj165t2MLp9y14+Bf2xXvAXp75JgDwQ24ZwdMUiZ4=;
	b=u1pSs2mVZaPOBHt+vsTIzihj8H5ppciFAeIwc1FlaBZl9Vj5RB/GosEhFtHzL9cZHVvR
	 /bRbn1xHZVdf55KP3P7SLg6ycsq67IbjwTBphqSZPdeBTq68eyeDm1b4PEy6+qc0FoCs4
	 Yqh0M65BFwoPWhOFaYYp/MXZSfFOepTockLKJ4N5doAy3h8AnKOlgq+M2QlY+cZRGG0tx
	 JL5C9lqK3q0mbdwttMQh2qDd/2rRlETtkVlSyJZO/WI2RCQpYlgHLnSfOn2ZBvKkfWZnT
	 slg03W1np9tJyXQhlHMDIbHUWswa6w0lz6H2uL4PsKw8mlkqFSmP/P+R7zDsC0bO3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="RrNWwJZ/";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECF0606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 14:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ECF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RrNWwJZ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=S5Gj165t2MLp9y14+Bf2xXvAXp75JgDwQ24ZwdMUiZ4=; b=RrNWwJZ/KHdmacCAnnr9IXNbIZ
	FsJ0SErJs64q5MpTCn/XY/WRRQSz/y4BUNm5pYCmyezpv6CdLthO/mipAPfnq2Qk9aqotHFawzVsv
	XouszXcTj1UcBVhPkBoqnW4no/gNu34QWxuIXv0eCtmsYddmq/D+lFPGmkauljz+AUTQ3zaw/vPBQ
	O9BxitmIfE5hB49tndHMOsAm/wJELCwtW46G1O9LqwUqaVvHPdCtLlFgHpj/MpbMDmaYgLN5PDmEq
	ISe4hY289epJTQtg5DBFJwKFuBccu8Llgy26TOUfl/RSRK+huc5C2bIN0sJnKBy9q0SfPQq9/Uo5A
	fuIy27bg==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6vW-00000007oOT-1LEi;
	Mon, 14 Dec 2026 14:21:18 +0000
From: Christoph Hellwig <hch@lst.de>
To: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org
Subject: [PATCH 1/2] block: allow injecting errors for zone management operations
Date: Mon, 14 Dec 2026 15:20:57 +0100
Message-ID: <20261214142111.405613-2-hch@lst.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214142111.405613-1-hch@lst.de>
References: <20261214142111.405613-1-hch@lst.de>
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
index c883602ac0c9..2a027aefc09e 100644
--- a/block/error-injection.c
+++ b/block/error-injection.c
@@ -123,21 +123,39 @@ bool __blk_error_inject(struct bio *bio)
 	struct blk_error_inject *inj;
 	blk_status_t status = BLK_STS_OK;
 	unsigned int delay_us = 0;
+	sector_t start = bio->bi_iter.bi_sector;
+	sector_t end = bio_end_sector(bio);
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
+		start = 0;
+		end = (sector_t)-1;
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
+		if (start > inj->end || end <= inj->start)
 			continue;
 		if (inj->chance > 1 && (get_random_u32() % inj->chance) != 0)
 			continue;
-- 
2.53.0

