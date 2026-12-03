Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263266;
	b=IT2i2xkY958l5cUhd0rz8sn4OGegLDYRNliu6aLMg6YuuvAxLjy9v76ujz9r/E6R52ND
	 jq9+t926MK/HcyDQbJOim2qA2nNPgC9RB+L0zCVJbVlNfKzBD+DbX4HfjWM9+RX4L/0lo
	 oHj0vPaPtW7xdQj09qoqE15Lc6fbj1QlQCWEd6J3YdiSSzVPqx4eWbjeVTXhajm1cr3RO
	 svfIWK9Lt1ykA9upctHvyL311/ClJStp1AcWyaAnqSH+/QjKLu9zkyU5GA3843gqrvQs7
	 OGB97k/di/pTNuSq6V3mQTW4MBgb4puaN9V5htBWT9bs+/Vs+jxJxBfyQbup7AyW/+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=airlbaozVyr/trY3caBdVvOeHwOdGRlNzuzrshKAacI=;
	b=E9vgGZnJPCpwwfgboMUXTZ2ixmOhVRuejwXUdXarecU/X1JvRlSKe+GJhJdzaosAmnhr
	 n0DGYHIKxF/YOUBHhUT1+g2PXVJfXOB07w5lkkpEfdpmNXmHfRzUUVQqKKqs9meX7vSgx
	 GPWZhLoXlCUycY8zBluGn/tbZc6204/g7/HWCtvMFhEvzYHj0OcuhfNSZ8dFQRTV2Tb39
	 XojkhsCrKzSGVGKdLdg5geaBNcc2muFEMpbiG1Rcg6AwigUHng1i8oPb6Rh0hRBgxOsTt
	 e8Izh1dfKxzIGxtqmf7f1CVbOu1oGBStl3Df2ppyJqC4ikIvZGQuutv7s6qKjcEXpOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ndiDEDkF;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96078606A322
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96078606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ndiDEDkF
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXK2lDXzlfvqK;
	Thu,  3 Dec 2026 02:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263262; x=1798855263; bh=airlb
	aozVyr/trY3caBdVvOeHwOdGRlNzuzrshKAacI=; b=ndiDEDkF6QFqrN7BWWYyJ
	vILUKjfYuECyDFs90kToas7EdmNMFBs/2OH1+oQB/KsU0ikjzGXeMC+8bBoZpXBb
	bDRvo7mqkNzRRYR7Yvi4DE5Fc4qQWFG1HAAT/oJYeMdGL4nFxVMRbsvnfBCq7SWd
	qdRPnP5ldgntXp3BGztSwFnZ1+6/44k0sKsLB5ft1/sv8JPgQ29RkSUIQKicvY6w
	mWeGJCNbMz6NMdXZq+/yzh2h8wRoXS/4ek/toOMo/z2VuUPHMs3A1qag37mj2/+V
	38C9C93z3qUOChFdTpoHd0dLh+8dTlRGHYmAza2dOuXnY3X5og1lKJ2zN9wk4NsN
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 82smmYS9U2Pv; Thu,  3 Dec 2026 02:01:02 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXG3Ft8zlfvq4;
	Thu,  3 Dec 2026 02:01:02 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 17/52] block: Annotate struct blk_flush_queue members with __guarded_by()
Date: Wed,  2 Dec 2026 17:59:40 -0800
Message-ID: <afe55f7807007a3ea3e6ed9fcdc1b0802357fb33.1796261587.git.bvanassche@acm.org>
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

All accesses of the flush state machine members of struct
blk_flush_queue happen with mq_flush_lock held. Document this by
annotating these members with __guarded_by() such that Clang's context
analysis verifies that the lock is held when these members are
accessed. Leave flush_rq unannotated because it is set once during
allocation and read without holding mq_flush_lock.

Initialize the flush_queue[] lists inside a spinlock_init scoped guard
such that the context analysis accepts these initialization accesses.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-flush.c |  8 ++++----
 block/blk.h       | 18 ++++++++++++------
 2 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/block/blk-flush.c b/block/blk-flush.c
index 34220e2dc480..37fe39578b13 100644
--- a/block/blk-flush.c
+++ b/block/blk-flush.c
@@ -495,16 +495,16 @@ struct blk_flush_queue *blk_alloc_flush_queue(int n=
ode, int cmd_size,
 	if (!fq)
 		goto fail;
=20
-	spin_lock_init(&fq->mq_flush_lock);
+	scoped_guard(spinlock_init, &fq->mq_flush_lock) {
+		INIT_LIST_HEAD(&fq->flush_queue[0]);
+		INIT_LIST_HEAD(&fq->flush_queue[1]);
+	}
=20
 	rq_sz =3D round_up(rq_sz + cmd_size, cache_line_size());
 	fq->flush_rq =3D kzalloc_node(rq_sz, flags, node);
 	if (!fq->flush_rq)
 		goto fail_rq;
=20
-	INIT_LIST_HEAD(&fq->flush_queue[0]);
-	INIT_LIST_HEAD(&fq->flush_queue[1]);
-
 	return fq;
=20
  fail_rq:
diff --git a/block/blk.h b/block/blk.h
index c990d8f000c2..b60556e482b2 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -34,12 +34,18 @@ extern struct dentry *blk_debugfs_root;
=20
 struct blk_flush_queue {
 	spinlock_t		mq_flush_lock;
-	unsigned int		flush_pending_idx:1;
-	unsigned int		flush_running_idx:1;
-	blk_status_t 		rq_status;
-	unsigned long		flush_pending_since;
-	struct list_head	flush_queue[2];
-	unsigned long		flush_data_in_flight;
+	unsigned int		flush_pending_idx:1
+		__guarded_by(&mq_flush_lock);
+	unsigned int		flush_running_idx:1
+		__guarded_by(&mq_flush_lock);
+	blk_status_t		rq_status
+		__guarded_by(&mq_flush_lock);
+	unsigned long		flush_pending_since
+		__guarded_by(&mq_flush_lock);
+	struct list_head	flush_queue[2]
+		__guarded_by(&mq_flush_lock);
+	unsigned long		flush_data_in_flight
+		__guarded_by(&mq_flush_lock);
 	struct request		*flush_rq;
 	struct rcu_head		rcu_head;
 };
