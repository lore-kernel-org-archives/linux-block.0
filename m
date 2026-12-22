Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981607;
	b=TzFjjkZfHeGAuBNaMO8K9ZnotDzLm+oAvFnzKamoilGpUT8Kco59qj/ejC2nK5UT7dBy
	 Spk39HW0g67F6p0XCh9lE0z0QF2xi7hDqzp/66bGIlcO/jWtVenq58qd7Mr3qXBUBFv6A
	 gWUFXr6fEfl4xn05l4Rt7HBLP0FLitcVMaTwYjuG0b/LQV0uzoO/jEsVamV19zZhyQso/
	 PwFLSsWWOuBv+P96odO0osKpNpUNbeZ7HGVLqlMTEffcekjTNgBe7eSbOmy79V7Ph43Wz
	 C2o2dYiEoXhVvvW6EJkEf3zzztXbDGCLw/MKT1w1RMeDwrck7ICtr+/+/G0ZJDXcz8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n9dZcgqomOKs12ArWH2BoLVYhz8r0xwk1JnWldPF8xM=;
	b=Cy4ckUWdFpzv36QrNblg9ZVml4jNeyhP2TcDXrmTHajl2Kj6CU7J4Jx+82SQ02df+GJH
	 QxFOsKsYoJ+Yv6WsI/lcOjnqUeg7SRzzfuc1faShcXuhNLJpXbjDnLQbBv84rFhFUNRuA
	 4CszF7BNARCTHGWHWbEds74iz02zljunPwwa/y/JUVN53Bkn0ixzK1PRO/aMgiM3lfwgm
	 Bh6MaU1omGp/zrqmqPRi3mwpdJNo7qPuW/KPHqvRkC7KnIIWcXWHCP/PsxzaIQHbeO+EN
	 IDXvihYVFpOAI+X7RXDP0Y/y/tlsSQPyZ7g8N5vaD5WFHGdz+G10Ky/D6bGDUByT3Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIqCfKiR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79081606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 23:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIqCfKiR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897961F000DB;
	Tue, 22 Dec 2026 23:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981607;
	bh=n9dZcgqomOKs12ArWH2BoLVYhz8r0xwk1JnWldPF8xM=;
	h=From:To:Cc:Subject:Date;
	b=ZIqCfKiRQWcKzepJRBUqWljcRR1Uwl4Be4Cg5z1TeNTgzSXBb1HW7LVb38XTYHhz/
	 YwHm63C+BXh6mpxbGdqXqh/n2dmqCLD4w97I0cxRb7KoSrONYNoKvKtwC1ulkwU0ul
	 hHsnGSpe3xqz9j0SvykVDkMHPNc98vCrhqy/Q1RO4WtU2PzBNeMMkKYsJNuukoPDcJ
	 zyQiExS59raKgej25+Jrha29gkqPCYchaK5mWv9dKNvxk6qdO5Tq3N/eskMZuUfc6t
	 SWCx/7mGgA2STbU3um2tmbi90oDuLNxpyOBcP2cucSzA0R3Nqe9J0zhpeZD41Ksuqv
	 TR8f5rkany2Eg==
From: Damien Le Moal <dlemoal@kernel.org>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>,
	Lingchen Kong <klc666@csu.edu.cn>
Subject: [PATCH v3] block: prevent merging of zone management commands
Date: Wed, 23 Dec 2026 08:20:05 +0900
Message-ID: <20261222232005.301339-1-dlemoal@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Lingchen reported a problem with zone management commands (e.g.
REQ_OP_ZONE_OPEN) getting merged because these commands are not excluded
from merging by rq_mergeable() and the BIOs for these commands are not
flagged with REQ_NOMERGE.

Prevent this by refactoring rq_mergeable(). Simplify the function to
return true only for operations that we can merge, unless the commands
are flagged with REQ_NOMERGE_FLAGS or RQF_NOMERGE_FLAGS. This change
includes all the exclusion cases in the previous version (e.g. passthrough
commands). Operations that can be merged are checked using the new helper
op_is_mergeable(). The use of this helper is also added to bio_mergeable()
so that we can catch earlier in the code that a BIO is not mergeable,
before attempting to merge it with a request. The definition of
bio_mergeable() is moved from block/blk-mq-sched.h into block/blk.h to
be together with rq_mergeable().

Reported-by: Lingchen Kong <klc666@csu.edu.cn>
Closes: https://lore.kernel.org/linux-block/704fba57.d5f1.1a298606d15.Coremail.klc666@csu.edu.cn/
Fixes: 6a0cb1bc106f ("block: Implement support for zoned block devices")
Cc: stable@vger.kernel.org
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
Changes from v2:
 - Corrected typos in commit message and code comment.
 - Added closes and reviewed-by tag
Changes from v1:
 - Introduced op_is_mergeable() and reworked bio_mergeable().

 block/blk-mq-sched.h      |  5 -----
 block/blk.h               | 15 +++++++--------
 include/linux/blk_types.h | 19 +++++++++++++++++++
 3 files changed, 26 insertions(+), 13 deletions(-)

diff --git a/block/blk-mq-sched.h b/block/blk-mq-sched.h
index 5678e15bd33c..e3126f44ec1b 100644
--- a/block/blk-mq-sched.h
+++ b/block/blk-mq-sched.h
@@ -72,11 +72,6 @@ static inline void blk_mq_sched_restart(struct blk_mq_hw_ctx *hctx)
 		__blk_mq_sched_restart(hctx);
 }
 
-static inline bool bio_mergeable(struct bio *bio)
-{
-	return !(bio->bi_opf & REQ_NOMERGE_FLAGS);
-}
-
 static inline bool
 blk_mq_sched_allow_merge(struct request_queue *q, struct request *rq,
 			 struct bio *bio)
diff --git a/block/blk.h b/block/blk.h
index a6bc24c83135..797d569b1c32 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -179,18 +179,17 @@ static inline bool bvec_gap_to_prev(const struct queue_limits *lim,
 	return __bvec_gap_to_prev(lim, bprv, offset);
 }
 
-static inline bool rq_mergeable(struct request *rq)
+static inline bool bio_mergeable(struct bio *bio)
 {
-	if (blk_rq_is_passthrough(rq))
-		return false;
-
-	if (req_op(rq) == REQ_OP_FLUSH)
+	if (!op_is_mergeable(bio_op(bio)))
 		return false;
 
-	if (req_op(rq) == REQ_OP_WRITE_ZEROES)
-		return false;
+	return !(bio->bi_opf & REQ_NOMERGE_FLAGS);
+}
 
-	if (req_op(rq) == REQ_OP_ZONE_APPEND)
+static inline bool rq_mergeable(struct request *rq)
+{
+	if (!op_is_mergeable(req_op(rq)))
 		return false;
 
 	if (rq->cmd_flags & REQ_NOMERGE_FLAGS)
diff --git a/include/linux/blk_types.h b/include/linux/blk_types.h
index 1a5812fa4052..f7fd37359ef1 100644
--- a/include/linux/blk_types.h
+++ b/include/linux/blk_types.h
@@ -451,6 +451,25 @@ enum req_flag_bits {
 #define REQ_NOMERGE_FLAGS \
 	(REQ_NOMERGE | REQ_PREFLUSH | REQ_FUA)
 
+/*
+ * Check if a BIO or request is mergeable based on the operation code. If this
+ * helper returns true for a BIO or a request, this does not necessarily imply
+ * that the BIO or request can be merged. The final decision on merging also
+ * depends on the BIO or request flags, the use of priority, etc.
+ */
+static inline bool op_is_mergeable(enum req_op op)
+{
+	switch (op) {
+	case REQ_OP_READ:
+	case REQ_OP_WRITE:
+	case REQ_OP_DISCARD:
+	case REQ_OP_SECURE_ERASE:
+		return true;
+	default:
+		return false;
+	}
+}
+
 enum stat_group {
 	STAT_READ,
 	STAT_WRITE,
-- 
2.56.1

