Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263261;
	b=tN4oySNMEmaRW/MUBpN88Xvn7o5vyOfwZEuVip+0OCztVvUXm10smTlPVazLZPSWCML2
	 gOS9jD0oLClYC5P+VGHbWa47dp/0aICYlZoZTlYg5Nz4jmxCkzGoDxs0cCZ8j2b0KMZe/
	 KBIk2t5TCCO3NQ0IJoQhMICkM8ymF98/rbrraHzbgLCoY7ZztwDPoQaqFSlxlTaQvn4Vd
	 54m50rYYs75V8wFunm9OgowajC6o1PN/1MebVaVZCIXpk/zwu0jvLTf4fxq3MrKZ39i9h
	 xSVBGFMZeaukdOEslSBBFMXMP7JGK7dlYiAtxgZ80Vk3uVlGYR+ij5JByEWwP39apxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=iFbp/HF6ucwMGLxOcPhidHiRK04OR264NlmQLstxKaI=;
	b=3sQf5yMh/nId04+5B5oBC7V+rJlz/qJUhW7T8Y98d6ffGEBHa/jVNNBn2TXnBMP7x32L
	 FH64l31cv0Lplo+AY+7qI9rNyUrWbHqA9/XpxVMGqKU/p4+pbfAmFjgKUCc1UBGabk4eH
	 qozrre2laJyenIv2LiSJyaVwvSlwvYszEtV9LaZQ62sHHT38RhBxKBrheU+sspTV0gqfd
	 0v4hibbPq6tWcZx3JnzgFLX32sZ29gdZVgmmV+1aJm/dgJtnruNIsod21hgEZuj7K6pBE
	 KGIaMcW82VJGuAr5gWbQSTVo9yTj52rxxOTf7NYx1G6xnn3tRLXAsi0Y6RO1U1RM/Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ntCCZqSE;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F38606A32D
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F38606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ntCCZqSE
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXD4Zpwzlfl8c;
	Thu,  3 Dec 2026 02:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263258; x=1798855259; bh=iFbp/
	HF6ucwMGLxOcPhidHiRK04OR264NlmQLstxKaI=; b=ntCCZqSEAZPdDksXy/XZs
	idrEc3ZUDjvs/C8tYseRu81vHaR7b02wrk5qqJcNTJyjTX0MUPRlJgRCSPozQVZo
	3elIsPx4Y1vaRErb4sD9s7tDZ0dd3ghLV1cgjv9ZSpQurn3wIpUldErIbRNQZvvn
	awBiULJ9kuuJYJSJxO6t4q+HS1Tfc5lrkJ0fZHcAlL6OMHFrrEow/InHY3PuTbnT
	kBYwu31/E64YRN5CBhHjJ1z6dwOw6/+RyN9B5nSV9qfKJGxwLw3hwVXa2oWqSIlz
	/OYusIC6M+ivqCl2qwQvyVtPdBDCepMdKqLCbKTtrqhGRqpqU018ZcxZSa5H+9/6
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id h55cVxtx3Qob; Thu,  3 Dec 2026 02:00:58 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyX83kwMzlfwH7;
	Thu,  3 Dec 2026 02:00:56 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Yu Kuai <yukuai@fygo.io>
Subject: [PATCH 08/52] block, bfq: Replace an unreachable branch in bfq_exit_icq()
Date: Wed,  2 Dec 2026 17:59:31 -0800
Message-ID: <46d4ef1e22929e71327e6b18140bf92e81879030.1796261587.git.bvanassche@acm.org>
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

If bic_to_bfqd() returns NULL, bfq_exit_icq() calls _bfq_exit_icq()
without holding bfqd->lock. _bfq_exit_icq() calls bfq_put_stable_ref()
and bfq_exit_icq_bfqq(), both of which require bfqd->lock to be held
and access bfqq->bfqd.

bic_to_bfqd() cannot return NULL in practice: ioc_exit_icq()
dereferences q->elevator before calling .exit_icq(), elevator_exit()
calls ioc_clear_queue() before blk_mq_exit_sched(), and
bfq_exit_queue() never clears elevator_data. Replace the unreachable
else branch and its stale comment with WARN_ON_ONCE(!bfqd).

This change prepares for folding _bfq_exit_icq() into bfq_exit_icq()
and annotating bfq_exit_icq_bfqq() with __must_hold(&bfqd->lock).

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/bfq-iosched.c | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/block/bfq-iosched.c b/block/bfq-iosched.c
index b21ddba30df1..d9db66b0b650 100644
--- a/block/bfq-iosched.c
+++ b/block/bfq-iosched.c
@@ -5481,22 +5481,12 @@ static void bfq_exit_icq(struct io_cq *icq)
 	struct bfq_data *bfqd =3D bic_to_bfqd(bic);
 	unsigned long flags;
=20
-	/*
-	 * If bfqd and thus bfqd->num_actuators is not available any
-	 * longer, then cycle over all possible per-actuator bfqqs in
-	 * next loop. We rely on bic being zeroed on creation, and
-	 * therefore on its unused per-actuator fields being NULL.
-	 *
-	 * bfqd is NULL if scheduler already exited, and in that case
-	 * this is the last time these queues are accessed.
-	 */
-	if (bfqd) {
-		spin_lock_irqsave(&bfqd->lock, flags);
-		_bfq_exit_icq(bic, bfqd->num_actuators);
-		spin_unlock_irqrestore(&bfqd->lock, flags);
-	} else {
-		_bfq_exit_icq(bic, BFQ_MAX_ACTUATORS);
-	}
+	if (WARN_ON_ONCE(!bfqd))
+		return;
+
+	spin_lock_irqsave(&bfqd->lock, flags);
+	_bfq_exit_icq(bic, bfqd->num_actuators);
+	spin_unlock_irqrestore(&bfqd->lock, flags);
 }
=20
 /*
