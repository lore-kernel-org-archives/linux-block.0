Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925828;
	b=OuzuuSgLaJkseDDMBI5ncack77JaFcNxywaj/WY8qhNHV/VBewaavafem/JLNzIm6bgv
	 Z0kZCwWXu/pMWtNyrV1fJTl5Divgz+KKcX9jANcKlKVLA5AqaZYCxsrELtbdwtCt7wdYx
	 6W3t7VBzWXIlYMFbGbzhkjl8MCjjXDZUwqPrdh5jhIyw4GMqyASeRB9MEjRmlswZP7rbK
	 4X9OFLUAI7mdDPQSG3sgNtZX+zi9ZUPQ7lTtejKhdOw6CuZVY+S7yybuTeGTQjNKLGvIs
	 73n28Fm43sUGK+meH2mjA+/W3q8GBlmy/DXgePz5qFJs3erPBVLQAn6PoNM5ckWBldw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6tDu1OIJG/xIYrkShEhVqc3wwCHc6tLAhwnVLZZgKhc=;
	b=s8hTOw/ScWZoEnhdCrzTfADQY4wRYrF4CkD8fazBTNQ4AblwBifyN+13PAipUV+noVHb
	 Cqjg4G+4lqMbGDmre5D6EdWO85uxOzUFcU0IPV51AptNVTEOHtIszUdaLIF9nyyB0l2ZF
	 MRN1Tveo+B12Ty+S4WPTUoRibxaifzD1fJqHK57+BmpzcnGuF0XhUWEIs1hyydKuOvVea
	 nXMjUiBzmRgp1liMNTXsRLXGemXT9xPg33xgFz1mHAvjDIOk5ISJP+fUOuyjKU0+Q8PPM
	 Tz8Q/BBNp4BGti1/YtB9t7dvqFFvtfnvm06n3Q3pmnSsThds3/GGKVNZac+tZ7gLSRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/qV7hgT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F7F606A683
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 07:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/qV7hgT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07DE1F000DA;
	Tue, 22 Dec 2026 07:50:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797925828;
	bh=6tDu1OIJG/xIYrkShEhVqc3wwCHc6tLAhwnVLZZgKhc=;
	h=From:To:Cc:Subject:Date;
	b=f/qV7hgTNQ9NXEG0Xx+uf+P4KqfPZlHiA4PPuMmRadDNSQmC7SyiaW59zbOJbZ57/
	 B9pBiezSd10vLAvFvb3j0OqvfULW0x2j0RnOzmkr/bOd/BnNiwKMi3XhF53S7nM1uo
	 A4c3RM6zVoQKiDfdU9Lc88ytZt/Rl5FS/+FBVAlVKdxsp8zfOVF5JESzTJP0lQ3YBC
	 i5eHK16CFNWd7uj6GXCLkWQlaCMwsq4U1bqj7nQqNsb9Db3e0x/3y+zT9FozBc3cAB
	 TsHsjA8ukUjyFzkfqQHCrUFGb1X1D3fSgx6d8yo3Ivac0sMX17qRBbYu1IgPX3fKLn
	 dgF9/RCOR0Wzw==
From: Damien Le Moal <dlemoal@kernel.org>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>,
	Lingchen Kong <klc666@csu.edu.cn>
Subject: [PATCH] block: prevent merging of zone management commands
Date: Tue, 22 Dec 2026 16:50:26 +0900
Message-ID: <20261222075026.182352-1-dlemoal@kernel.org>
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
REQ_OP_ZONE_OPEN) getting merged as these commands are not excluded from
merging in rq_mergeable() and the BIOs for these commands are not flagged
with REQ_NOMERGE.

Prevent this by refactoring rq_mergeable(): simplify the function to
return true only for operations that we can merge, unless the commands are
flagged with REQ_NOMERGE_FLAGS or RQF_NOMERGE_FLAGS. This change includes
all the exclusion cases in the previous version (e.g. passthrough
commands).

Reported-by: Lingchen Kong <klc666@csu.edu.cn>
Fixes: 6c1b1da58f8c ("block: add zone open, close and finish operations")
Cc: stable@vger.kernel.org
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 block/blk.h | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/block/blk.h b/block/blk.h
index a6bc24c83135..fb79cbdc5288 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -181,24 +181,20 @@ static inline bool bvec_gap_to_prev(const struct queue_limits *lim,
 
 static inline bool rq_mergeable(struct request *rq)
 {
-	if (blk_rq_is_passthrough(rq))
-		return false;
-
-	if (req_op(rq) == REQ_OP_FLUSH)
-		return false;
-
-	if (req_op(rq) == REQ_OP_WRITE_ZEROES)
-		return false;
-
-	if (req_op(rq) == REQ_OP_ZONE_APPEND)
-		return false;
-
 	if (rq->cmd_flags & REQ_NOMERGE_FLAGS)
 		return false;
 	if (rq->rq_flags & RQF_NOMERGE_FLAGS)
 		return false;
 
-	return true;
+	switch (req_op(rq)) {
+	case REQ_OP_READ:
+	case REQ_OP_WRITE:
+	case REQ_OP_DISCARD:
+	case REQ_OP_SECURE_ERASE:
+		return true;
+	default:
+		return false;
+	}
 }
 
 /*
-- 
2.56.1

