Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263265;
	b=YCE+xDdo22VtihKNh5IPPRcf9KcKCxC8saKPTcu0lsPAvfDsQnN1xMnX/86BpQYi778h
	 LUuPjSlI8omnQaHYNbY96Z7tdLAeC2PFTV3yc7HmR7u9NLDWkPjNMY8I91Jbl7sUILGjK
	 CavdOu7xyfcmDZF676QPS0lJ5H/honStpgRUU6s5d9krdmGdrZnlb5wqqGqno9Sku+mV1
	 tHXEWexYR8SwtIlCY5JnAGhVmKuUc0Zj+5UaT1Du2UvohvuqoZgiLbu2aFQ88AJ6u6MXE
	 0fwr6ym2hIcWJRTwCgUD88DALM3HIyu8YcoO0ANdOE70d8pMM2PhFmm8xbl7KK20ZLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=DxSueBOMCkbweUYza9Am2towktNymyFYkmAzw7Xhh6Y=;
	b=Fho314OMF1uNdCIcNVAe5fBjZhM7uqoGTS8c3VgbEnwhZ2lgXUSABRrbTfqDp2/rW/m7
	 0MXG17OmZI6KZCEpukYB+FXeJqr0KegL/BGDt/GGP/Bu3EC5WufsOsTlhkymrq4u58qgE
	 4ZRpWRHv1hzzMI4lz9bPTKsUroyphFEErNuvyNY3AzPU27W6fmJRfwINxGZPKV0A1S/wK
	 8lAjlz+Hk4xFrouKcUeaDEcU7FefYIPEwhnH/vL7zyqsg2yj2jgtr1AdsA4Z+vbMc98Y5
	 fGTq50mDs8LHixzl24T9N6XFegbV+GunptvYQk/qNwJL4F96f1SW+9QW+9MN/pXRqoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="t0QbUH/m";
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF0C606A330
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF0C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=t0QbUH/m
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXJ1sBGzlfvqR;
	Thu,  3 Dec 2026 02:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263262; x=1798855263; bh=DxSue
	BOMCkbweUYza9Am2towktNymyFYkmAzw7Xhh6Y=; b=t0QbUH/mJpuQNWV01KA20
	moMPn5C0IdL/5hSlIUKOnwR1iEu9P9l7BxZyRjLnOUx6AUfrDBzZiEI+/7T36usN
	C4dYKK30WilNL7s3fTYewXDDBGtnny/sJKpFhxx0lyKfvS7a83qHgHEJI7Wr8n2l
	UusqF2GgDkXEfiG+Mavz1OndUF0gkKM6QKm71JQUutws0hUL6xKKn2olwZFgHnmM
	ubxZP7JeDLjXirRpAaEKSuR1E7TlQhD7vYXXEKlIv2vQqFDDTKCB2RxMlkJCQaX3
	IWSDbYXl3DWxZsDuxy5ZrdJYiSr88ZmVVfmArk/zU3m7CSrUrMzixus3YYvLwUvm
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id QMLPncliE2f5; Thu,  3 Dec 2026 02:01:02 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXF64zxzlfvqQ;
	Thu,  3 Dec 2026 02:01:01 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 16/52] block: Add __must_hold() annotations for fq->mq_flush_lock
Date: Wed,  2 Dec 2026 17:59:39 -0800
Message-ID: <e2cb595a425094513e09aad749b4bc0b9bc384d8.1796261587.git.bvanassche@acm.org>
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

blk_flush_complete_seq() and blk_kick_flush() modify the flush queue
state and hence must be called with fq->mq_flush_lock held. Annotate
both functions with __must_hold(&fq->mq_flush_lock). Annotate both the
forward declaration and the definition of blk_kick_flush().

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-flush.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/block/blk-flush.c b/block/blk-flush.c
index 38bd4ae5d9e7..34220e2dc480 100644
--- a/block/blk-flush.c
+++ b/block/blk-flush.c
@@ -92,7 +92,8 @@ enum {
 };
=20
 static void blk_kick_flush(struct request_queue *q,
-			   struct blk_flush_queue *fq, blk_opf_t flags);
+			   struct blk_flush_queue *fq, blk_opf_t flags)
+	__must_hold(&fq->mq_flush_lock);
=20
 static inline struct blk_flush_queue *
 blk_get_flush_queue(struct blk_mq_ctx *ctx)
@@ -148,6 +149,7 @@ static void blk_account_io_flush(struct request *rq)
 static void blk_flush_complete_seq(struct request *rq,
 				   struct blk_flush_queue *fq,
 				   unsigned int seq, blk_status_t error)
+	__must_hold(&fq->mq_flush_lock)
 {
 	struct request_queue *q =3D rq->q;
 	struct list_head *pending =3D &fq->flush_queue[fq->flush_pending_idx];
@@ -281,6 +283,7 @@ bool is_flush_rq(struct request *rq)
  */
 static void blk_kick_flush(struct request_queue *q, struct blk_flush_que=
ue *fq,
 			   blk_opf_t flags)
+	__must_hold(&fq->mq_flush_lock)
 {
 	struct list_head *pending =3D &fq->flush_queue[fq->flush_pending_idx];
 	struct request *first_rq =3D
