Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935256;
	b=W79L5P4tTOu32IZpyzRIqYYzFdvOH45LO2+DwrxCYCKRv2tXUh+zAH+1jE9JWJstVb5O
	 YTcJ2jHEPey1RbskiCt+9Q4DBS+DWfqmU3gp2jIJArlcNK0iUj48wnh2QjfFYZcEvpNrl
	 6XL9xIKoA9N7lM3O81g0QdpESdziJsTAcLD/jsEZdb90+Zn/FljihVB7bJI9hKKrFQcoG
	 tGNlC0jjluPEb0q7HZirs+qK6letAnh2vKit54refOzK35BXbx51dVQs5y8nL50Bu6Ses
	 ltL2xaJeuetIwb3pAy1+CcpO/D6KOGDbd0IpeGKjGDc48HHe7Jl1qAUzHf5lKDkxVzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KvLWOcKuyu+4TjuXKIumefyIzqYPSorNVlhUhb7S950=;
	b=P5GKnH9/WjE2MbmTyRHUNLfgcUFg3NKXk5Ur/MRERXcuYnXS0EmHBAtVVidXTdoaccGN
	 An0UfjlZSjpBX33oEidBIUZM8Ikz4vdx4wvGt/YfkPPAXeZX4SkWxXkUBPzbEo3w9SbeU
	 fIyglHTFBNiyFL3nWVSHriLNvaPdemNlKTLngx7X2oRF2CXcPU5QI+JjBLh4eA4/3csEh
	 BPW4GbF8wNAOQbbs8+jkuRsYmjeFsJmdDEPqUCUbRpgOk+6WJczsAxFMkdZhUpvqus0kx
	 78sakm5UUkzL15szJ6rNhT/lb/rYLjn4Q+ONBJJufSHcLIFWI1UAHCOZ6XAdN4u/28A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imgs2tU9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94566606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 10:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imgs2tU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7FE61F000D9;
	Tue, 22 Dec 2026 10:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935256;
	bh=KvLWOcKuyu+4TjuXKIumefyIzqYPSorNVlhUhb7S950=;
	h=From:To:Cc:Subject:Date;
	b=imgs2tU9eXCTtF0elT70oLduYkFSaIp3mmxt9Lkgcr8VYI8lecZr8JJj9Se5UiWBk
	 yVfFzNAmxnR13jzPByXX2BLvciDEr21AlqL0n6Lbq33tTA55HWICJwKROt7x8HGq//
	 DMGbd1XajpJcdvXVu0tiwHgnL6gRgOq6OrpYq4i6JNLoKF0YnZnQ6PHC1EPHDMFNb8
	 QHM96m1m/NdUChqMrHgWZk8+ZCRXdEGpT6rXuGQMsxKK5cKe20MmnqUfsFOlVsbzXr
	 J2sPcusXga0spRoTVmipJZsV6UM7pK/VD/mjqWo0eo3w9sf3r4qGTsb1Tp//YiIIoy
	 W8oxuDdfP9gzQ==
From: Damien Le Moal <dlemoal@kernel.org>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>,
	Lingchen Kong <klc666@csu.edu.cn>
Subject: [PATCH v2] block: prevent merging of zone management commands
Date: Tue, 22 Dec 2026 19:27:33 +0900
Message-ID: <20261222102733.261762-1-dlemoal@kernel.org>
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
commands). Operations that can be merged is checked using the new helper
op_is_mergeable(). The use of this helper is also added to bio_mergeable()
so that we can catch earlier in the code that a BIO is not mergeable,
before attempting to merge it with a request. The definition of
bio_mergeable() is moved from block/blk-mq-scheduler.h into block/blk.h to
be together with rq_mergeable().

Reported-by: Lingchen Kong <klc666@csu.edu.cn>
Fixes: 6c1b1da58f8c ("block: add zone open, close and finish operations")
Cc: stable@vger.kernel.org
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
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
index 1a5812fa4052..3ef08155d83d 100644
--- a/include/linux/blk_types.h
+++ b/include/linux/blk_types.h
@@ -451,6 +451,25 @@ enum req_flag_bits {
 #define REQ_NOMERGE_FLAGS \
 	(REQ_NOMERGE | REQ_PREFLUSH | REQ_FUA)
 
+/*
+ * Check if a BIO or request is mergeable based of the operation code. If this
+ * helper returns true for a BIO or a request, this does not necessarilly imply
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

