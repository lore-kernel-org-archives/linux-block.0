Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263271;
	b=eJJ86RWmrbFgw1N0hy08Pc7H3ZoQmTAfDmiHA85hGZ+ruivvIJIr2VIRDt/I5Acx9Vl/
	 GJyyx3hwQ2kLeKX1BK+FuS3DKlS5bQGjFwoyPIochGLSvUuFaN1RWSjQGgLzyEp5N41OV
	 eh46bq0m4xq+4Tj0JV6ZvSIhot9RuOXstDBt1k6Iv6HftmOmaO/g8eXVjOer/WzsV8dKn
	 vl67GEHWJdFpWdzpPjeKZsryp8TeA63nDHRkQBnO7fvgLvWnQsA9nhx0DnOL5JJeJ7abj
	 NTPVBqKVFHMtVYvSiMvYh3yQJHPp/P2fK043Voy92Gr/EK7FaihjdtiGyV5LWkfVNIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=T7K5zcz7Oohkef109upMeiwTXSrrDuVlnFlZGZK7ujM=;
	b=cxKeyinNmtIog1nLaGg/uKy7LVqHm5EiSZOIoyXMg00oO2Vd82BEWHCIt251VJEsdqaK
	 4p6QkBikWKaXyTq/TytJqysFPwFtPexvnVdOYeFPDSynpw2BxVP91k2HQrdN9KUxGPDF5
	 OIrup6i3AZmxuA8FSZf9VX/SJK5nYY1+YFX9X7yIhCf2lGJS16Xeaq3uEED2NHZvCRts0
	 +sqSFVKpA3wzisv6DMsVZQyWSjZH10GJhJwUhII5w4TXqlL4M7V0FAIFGCd9hPNaWCX3J
	 7Zy5A1imJWvEuFGdq/TNkpYKVkuMMA+87fRbq7LKcdZGFXpDOkEvA8hoVipGpTMyLlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=3bPc7R7l;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822BB606A334
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 822BB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=3bPc7R7l
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXR1PmMzlfwHS;
	Thu,  3 Dec 2026 02:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263268; x=1798855269; bh=T7K5z
	cz7Oohkef109upMeiwTXSrrDuVlnFlZGZK7ujM=; b=3bPc7R7lG2QJ9K563yWgq
	g8S6tO0uCvb5jzZqBGKqieGjgOqWJAcp5bigOxY9hXCl4UYTFxuM55OZH4bYRT8P
	380FkGIcuCSJVlHkxzy2o4Qr+wz8TqZO0txxY3U6F8zjyStvP3PWkaDbLfnBq2M1
	0PDOu21u+N/4daygfNa8FLkc9RF6ULibvxIRL3hbeKMSO3K8ZPN2IndLhAAqy4BK
	dRymLOw0P4rbeBKUcE2yfb+xakscV4SSbr+tEWU4mUNPTg0ayfFYojRlhzagucuO
	j8zGM5ifSvU1GIyDJNnM+G0iVGbbPhUq2B+vrJlhzpxxoLC+gLAb8yyRoIn5qHwI
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id qrm-CN4yp-xA; Thu,  3 Dec 2026 02:01:08 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXN2NvSzlfvq4;
	Thu,  3 Dec 2026 02:01:08 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 26/52] blk-mq-debugfs: Pass q to blk_mq_debugfs_unregister_sched_hctx()
Date: Wed,  2 Dec 2026 17:59:49 -0800
Message-ID: <53badd162e1a5e372c2237efbf061560e3b293fd.1796261587.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796261587.git.bvanassche@acm.org>
References: <cover.1796261587.git.bvanassche@acm.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Pass the request queue pointer explicitly to
blk_mq_debugfs_unregister_sched_hctx(), as is already done for
blk_mq_debugfs_register_sched_hctx(). This change prepares for
annotating this function with __must_hold(&q->debugfs_mutex). Clang's
context analysis cannot determine that hctx->queue->debugfs_mutex and
the q->debugfs_mutex held by the caller refer to the same mutex.

No functional change is intended since the only caller passes a q that
equals hctx->queue.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-mq-debugfs.c | 7 ++++---
 block/blk-mq-debugfs.h | 6 ++++--
 block/blk-mq-sched.c   | 2 +-
 3 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/block/blk-mq-debugfs.c b/block/blk-mq-debugfs.c
index 1a8b655952f6..204882455e7e 100644
--- a/block/blk-mq-debugfs.c
+++ b/block/blk-mq-debugfs.c
@@ -819,11 +819,12 @@ void blk_mq_debugfs_register_sched_hctx(struct requ=
est_queue *q,
 			     e->hctx_debugfs_attrs);
 }
=20
-void blk_mq_debugfs_unregister_sched_hctx(struct blk_mq_hw_ctx *hctx)
+void blk_mq_debugfs_unregister_sched_hctx(struct request_queue *q,
+					  struct blk_mq_hw_ctx *hctx)
 {
-	lockdep_assert_held(&hctx->queue->debugfs_mutex);
+	lockdep_assert_held(&q->debugfs_mutex);
=20
-	if (!hctx->queue->debugfs_dir)
+	if (!q->debugfs_dir)
 		return;
 	debugfs_remove_recursive(hctx->sched_debugfs_dir);
 	hctx->sched_debugfs_dir =3D NULL;
diff --git a/block/blk-mq-debugfs.h b/block/blk-mq-debugfs.h
index 49bb1aaa83dc..f75bb358db09 100644
--- a/block/blk-mq-debugfs.h
+++ b/block/blk-mq-debugfs.h
@@ -31,7 +31,8 @@ void blk_mq_debugfs_register_sched(struct request_queue=
 *q);
 void blk_mq_debugfs_unregister_sched(struct request_queue *q);
 void blk_mq_debugfs_register_sched_hctx(struct request_queue *q,
 				       struct blk_mq_hw_ctx *hctx);
-void blk_mq_debugfs_unregister_sched_hctx(struct blk_mq_hw_ctx *hctx);
+void blk_mq_debugfs_unregister_sched_hctx(struct request_queue *q,
+					  struct blk_mq_hw_ctx *hctx);
=20
 void blk_mq_debugfs_register_rq_qos(struct request_queue *q);
 #else
@@ -69,7 +70,8 @@ static inline void blk_mq_debugfs_register_sched_hctx(s=
truct request_queue *q,
 {
 }
=20
-static inline void blk_mq_debugfs_unregister_sched_hctx(struct blk_mq_hw=
_ctx *hctx)
+static inline void blk_mq_debugfs_unregister_sched_hctx(struct request_q=
ueue *q,
+							struct blk_mq_hw_ctx *hctx)
 {
 }
=20
diff --git a/block/blk-mq-sched.c b/block/blk-mq-sched.c
index d7b45778732b..39676db0d54f 100644
--- a/block/blk-mq-sched.c
+++ b/block/blk-mq-sched.c
@@ -411,7 +411,7 @@ void blk_mq_sched_unreg_debugfs(struct request_queue =
*q)
=20
 	blk_debugfs_lock_nomemsave(q);
 	queue_for_each_hw_ctx(q, hctx, i)
-		blk_mq_debugfs_unregister_sched_hctx(hctx);
+		blk_mq_debugfs_unregister_sched_hctx(q, hctx);
 	blk_mq_debugfs_unregister_sched(q);
 	blk_debugfs_unlock_nomemrestore(q);
 }
