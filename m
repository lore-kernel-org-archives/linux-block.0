Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426058;
	b=lio/0sSrLvvyaN1GMc5iZnt524q3LO94S5VNAfVm62DiVX+sV9gRrt2pXtE+Taq7ZkV2
	 HYSw0G3Ze155tIr/oxjvKBnF4EXy/bvNADKtLpPNLhn7oWRdOD+IXoGnL06qXbhDfnS5y
	 LA87NbBGbrZTCLcvSqhL3ldu/v9ymVq0xdag0WQaTIv+PH2EcS2VrEIYtjtoNqSfWWDU/
	 husMsIWWfMCBOjV4KXs+AWtIATBDxaS57QQFNK4YzEHxTupuRU7ZHlczC4LCqc0RfJWss
	 yh8Qxym8KW6DgA4KWtI5O8xoG2pSNPs4MHzfP45EMgMIZzvJZ3KzLWZawac6PkTQC2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426058;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=4rxZcBUEOxlpRqXenKfva+f2TIdmKmTpOjwPwRS06Cc=;
	b=T8kTnvv2JsTqc92yo+ngy9UsP3sQyk2uBabNNrrD7baqagQL4eCGdHCAtWvFfphXH4FH
	 v1DWN6ES436YG9GFK4weds9GG9vSjlQcywZ8zr6wRObtRJ1pvPLkxIu1sNj1V0DksBIwA
	 s14WQ5PsG9dVpc8LxjDo1EzeBUCy1ABmyp3fsd3oLfs4Yps7+HLikLp/t3SN0kmmKY7dc
	 QimGxVQQQjgU658ScsGM1FpxRG//z5IdhnXdOWw6PnfobGH0wIBozQgBYa8wdW2M1jFCc
	 Uvqov8ttORCwGkRPN19CaB2HHHQhdQpxr0cMQsheTqbM8OZsZXVrWzNlP7ocRVFZXrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rswohQMf;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FCC606A31D
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 13:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0FCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rswohQMf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=4rxZcBUEOxlpRqXenKfva+f2TIdmKmTpOjwPwRS06Cc=; b=rswohQMfmhpz06aRIHtS7WO4Lj
	6XeJ+kfTvvnsea9xnynPrt9x2ivtJNBRdvGuDv6H21o2O6wlrXRTYIVJPnn5SWmS12gVEQEGXVP3s
	YZz8RGOSDZer7RhlWrjaqNJRf+WqAkt6kwS/yHXDpIiV9JBtnatIsMwDB/RiTMQiDWxvZv7to8f6C
	PL/U0oKFnM9yMNKOHdlupIpYOwDxU6V29m7tf4ludK3Ddu/VIaHLHvNy4V1wm3tsK63DwOAxiNfsU
	zL0OjqiKxboLewH7WFrfhiq9ps06S8B4yGiN4D2ofsE/8fSnESzPWv92eA1wPSuihPLy1wRN8hj83
	rmHKEV7A==;
Received: from [2a02:8108:9781:7300:7c08:be4b:c4cc:c822] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdocq-0000000DnVW-3xLb;
	Wed, 16 Dec 2026 13:00:57 +0000
From: Christoph Hellwig <hch@lst.de>
To: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org
Subject: [PATCH 1/2] block: allow injecting errors for zone management operations
Date: Wed, 16 Dec 2026 14:00:43 +0100
Message-ID: <20261216130050.826558-2-hch@lst.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216130050.826558-1-hch@lst.de>
References: <20261216130050.826558-1-hch@lst.de>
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

