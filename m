Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263295;
	b=Uziu0Tb44qFT5vxcQdyQtYVlRjlv+JeHPbHuIGRbpXCeDGX98yGddoNRdOWbVwXw0vKS
	 bTC+sLyS8MoQdsNX41vlMii3xKAIBwvL1fq2h2Yk/ATjQ9DUX9y8prk5FIQysTd20ojgs
	 gCvOYjFRHTuSI3XldXsJWnXISIWyPI1SkaXkQbB76lWo6ThoHCxRtcI0x/xdNe+77aOXe
	 qoFhEVG9zYLb5GupOgx7bEBH9NsBaq5aoMd8v2VB0R/XXtNB6Grz868NvNG7DuobTa3Im
	 OQmhqyZxMYAUOBRdXL9nFbLE7Z5Dl4EjBWZW/z4T5RbS/GiXmLLMPhVRsBIv0yrimpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=rwPManCAX2FPoEpLXC0VzHsfJDiFc9mYWMbNug1emrU=;
	b=IDrvMt3qxAWjc+ATw3i1EEEwVt/7CIYoijx1PLRf+85suK2lVWcqWuSw2z+cv/OjwbrA
	 q+5pnObttKGRAvejEg5amTZ2b0FEoYMoSYvEhNMIIFfTd0TP5VQl28xe2915JcmJJyz7u
	 sOSGHfyecptWsOTRC5MkpV1HI997ZtGimLJgqVT18/Xg1YwV15VnqNBGK6c4QRgythLdf
	 9kDKj2BlBnkAB0kQ/MitzhHi6Ay40owrgDCzuasLhjjkFSt+PXjSWpHaiKUrj3EsJPj5T
	 FlynqZcyQmCRKPXjJgzY+u7VawBnxMdH7JydNvi4adW/chfPRFeYQ79RmXs8xzLYMcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="EyCnGP+/";
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2E2606A32C
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2E2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=EyCnGP+/
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXt5rHszlfwH7;
	Thu,  3 Dec 2026 02:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263291; x=1798855292; bh=rwPMa
	nCAX2FPoEpLXC0VzHsfJDiFc9mYWMbNug1emrU=; b=EyCnGP+/XDml8JqtVaHGU
	92OAsRTMRXiVBudTBNYk1S8isgAn2S8ambNGiWcPIV22pWF9Rjux9Xn/WaBVJgwB
	PeYjPnsPxJ56+mmpTDvMsez3p4VPhEEN++PNwO1kCJK+oo/SW1t8f9BiLLgvD/Qt
	wBAGhCq30V5W8FLpiFfaC/CWCo5oBU0gDBRt9CXx0C8syeozJ1O98iM3QxoQ+WlP
	I9nAS9/t9WoHwhYBvT8tlZAFzcBmjSLrCaZG3pzYDC8G4mmkWFXyN5FxFB1V+XlN
	He1DtFGt5ago1slxsJKq9QmSAx1QAnq4ggTWDFvQWbmanfFClSIunChuGxLQKvpQ
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Vu-mBU4EjMHG; Thu,  3 Dec 2026 02:01:31 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXp4y6WzlfpMq;
	Thu,  3 Dec 2026 02:01:30 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 52/52] kyber: Add __guarded_by() annotations to struct kyber_hctx_data
Date: Wed,  2 Dec 2026 18:00:15 -0800
Message-ID: <1fd0730d479396092e1cb16a95e295e1d91cc2ea.1796261587.git.bvanassche@acm.org>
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

Annotate the rqs[], cur_domain, batching and domain_ws[] members of
struct kyber_hctx_data with __guarded_by(&lock) such that Clang's
context analysis verifies that these members are only accessed with
kyber_hctx_data.lock held. domain_ws[] is only accessed from
kyber_get_domain_token() and that function is called with
kyber_hctx_data.lock held.

Initialize rqs[], cur_domain and batching inside a spinlock_init scoped
guard, add a __must_hold() annotation to the debugfs rqs_next() callback
since the lock is acquired in rqs_start() and released in rqs_stop(),
and wrap the intentionally lockless reads in the debugfs show functions
with data_race(READ_ONCE(...)). The lockless check in kyber_has_work()
uses list_empty_careful(), which is already annotated as an intentional
lockless access.

Do not annotate kcqs, kcq_map[], domain_wait[] and wait_index[] since
these are not protected by kyber_hctx_data.lock.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/kyber-iosched.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/block/kyber-iosched.c b/block/kyber-iosched.c
index ec147e2cf923..5b664d4b9afe 100644
--- a/block/kyber-iosched.c
+++ b/block/kyber-iosched.c
@@ -173,13 +173,13 @@ struct kyber_queue_data {
=20
 struct kyber_hctx_data {
 	spinlock_t lock;
-	struct list_head rqs[KYBER_NUM_DOMAINS];
-	unsigned int cur_domain;
-	unsigned int batching;
+	struct list_head rqs[KYBER_NUM_DOMAINS] __guarded_by(&lock);
+	unsigned int cur_domain __guarded_by(&lock);
+	unsigned int batching __guarded_by(&lock);
 	struct kyber_ctx_queue *kcqs;
 	struct sbitmap kcq_map[KYBER_NUM_DOMAINS];
 	struct sbq_wait domain_wait[KYBER_NUM_DOMAINS];
-	struct sbq_wait_state *domain_ws[KYBER_NUM_DOMAINS];
+	struct sbq_wait_state *domain_ws[KYBER_NUM_DOMAINS] __guarded_by(&lock)=
;
 	atomic_t wait_index[KYBER_NUM_DOMAINS];
 };
=20
@@ -483,10 +483,14 @@ static int kyber_init_hctx(struct blk_mq_hw_ctx *hc=
tx, unsigned int hctx_idx)
 		}
 	}
=20
-	spin_lock_init(&khd->lock);
+	scoped_guard(spinlock_init, &khd->lock) {
+		for (i =3D 0; i < KYBER_NUM_DOMAINS; i++)
+			INIT_LIST_HEAD(&khd->rqs[i]);
+		khd->cur_domain =3D 0;
+		khd->batching =3D 0;
+	}
=20
 	for (i =3D 0; i < KYBER_NUM_DOMAINS; i++) {
-		INIT_LIST_HEAD(&khd->rqs[i]);
 		khd->domain_wait[i].sbq =3D NULL;
 		init_waitqueue_func_entry(&khd->domain_wait[i].wait,
 					  kyber_domain_wake);
@@ -495,9 +499,6 @@ static int kyber_init_hctx(struct blk_mq_hw_ctx *hctx=
, unsigned int hctx_idx)
 		atomic_set(&khd->wait_index[i], 0);
 	}
=20
-	khd->cur_domain =3D 0;
-	khd->batching =3D 0;
-
 	hctx->sched_data =3D khd;
=20
 	return 0;
@@ -911,6 +912,7 @@ static void *kyber_##name##_rqs_start(struct seq_file=
 *m, loff_t *pos)	\
 									\
 static void *kyber_##name##_rqs_next(struct seq_file *m, void *v,	\
 				     loff_t *pos)			\
+	__must_hold(&KYBER_HCTX_DATA(HCTX_FROM_SEQ_FILE(m))->lock)	\
 {									\
 	struct blk_mq_hw_ctx *hctx =3D m->private;			\
 	struct kyber_hctx_data *khd =3D hctx->sched_data;			\
@@ -953,8 +955,10 @@ static int kyber_cur_domain_show(void *data, struct =
seq_file *m)
 {
 	struct blk_mq_hw_ctx *hctx =3D data;
 	struct kyber_hctx_data *khd =3D hctx->sched_data;
+	/* Racy debugfs read. */
+	unsigned int cur_domain =3D data_race(READ_ONCE(khd->cur_domain));
=20
-	seq_printf(m, "%s\n", kyber_domain_names[khd->cur_domain]);
+	seq_printf(m, "%s\n", kyber_domain_names[cur_domain]);
 	return 0;
 }
=20
@@ -963,7 +967,8 @@ static int kyber_batching_show(void *data, struct seq=
_file *m)
 	struct blk_mq_hw_ctx *hctx =3D data;
 	struct kyber_hctx_data *khd =3D hctx->sched_data;
=20
-	seq_printf(m, "%u\n", khd->batching);
+	/* Racy debugfs read. */
+	seq_printf(m, "%u\n", data_race(READ_ONCE(khd->batching)));
 	return 0;
 }
=20
