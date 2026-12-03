Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263292;
	b=NE6OHQ2q2WLYqfLlbH1xDMqalJk6BWndlA5rK76+XuJF4losF9jc1T7ksuRCW+X44Oms
	 b/BWZOAOSb8ptA9yCEACbWR6e5Izu8N/jz2Ioc8AdJ4137/pa/WGP5vNprpQL6F4M3z6H
	 4Ms/7sFeKfiJH+j3GlqqvGBJUXJhfLUYkpx1uNgU2PgbKMDRINxag6vHxit+MO6retSub
	 ha4hzQXG9h718kZPyDC6LL1DbpL89tPe1/kx+w72qFShWjjgQD2Ru3tipi70tXnXwYOi3
	 NBES7bw48BIQCD1swaR4t+SJ1tBs2kZcCCk5ILcNwED3p9AkajjCjx0lfYKACPFW6RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=cEqi5kQX0M7AlkkV9A+x8R6Hb6EkEQNTrOPu0adJQLU=;
	b=lXvjwwAKKtKVz8SyVTz0lHzbED2Ix5PQsybmRH37F3bKDwPK9yoMH2dlaZzp5VVXsVti
	 3qYcn38PRIaiBbcK1EY/DCzBVt+JjOu6T2jCRTBTEp2iv/hGDh/KS39OEkcVJqaUGZ5KF
	 1PRl7VRsNZAO5QVgFzja3cw/OVKwbHVqD360yl4zB6Um+Oi9ri97bdHIcIWjuWlSblczA
	 8oAmv5XYWWnFZCMceX24+Hy8VFgpzo9gT7HuzkbB6H1q1kC2LDFCRdxYmzkAg9JxRFIvc
	 KwvfhEOGjpehc8/CitxokUOfIK6u2X1KByPAR52OFaz4HbtoBgt3mHW8+mhZQKoSs3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=vfyqmgeW;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1EC606A33D
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C1EC606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=vfyqmgeW
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXr1QWMzlfl6R;
	Thu,  3 Dec 2026 02:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263290; x=1798855291; bh=cEqi5
	kQX0M7AlkkV9A+x8R6Hb6EkEQNTrOPu0adJQLU=; b=vfyqmgeWZ3O6BbuV1V5zn
	USKfU5zAUcB9GJ+8NdQw+7qV7Z/S/6x4t9NpJz7o5xWlGM/UNA399MOIiILl21RE
	PlFAjnzHOQ8W2V7v0c54wbiMUgq42vJgfvY7Z3+XpwAcGQLbbuGlhNxdsAu4qoGa
	mB4fiTNOUn9wF4fRz3gJZHSTMIPpyqyyo9MMHjsAXvO10tpMxsJD12e+Ox4Lucqe
	K/dWcZ2DuLuZAG0xYwIt2PgDTHGv1KyrAN8YZXOaD1+STRD2AVSt6ZMA7FX1aZzf
	xQhG/2hBJmzlwuq85jnpQ+3vkFuGMsPORyVDIHdTOqRwvjV4e9dWOoTOlfXMHYD1
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id rKX4NadEooiw; Thu,  3 Dec 2026 02:01:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXp184Czlfl5k;
	Thu,  3 Dec 2026 02:01:30 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 51/52] kyber: Add __must_hold() annotations for khd->lock
Date: Wed,  2 Dec 2026 18:00:14 -0800
Message-ID: <ee22d0d64600d6a771b947491150bef53a8c109a.1796261587.git.bvanassche@acm.org>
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

kyber_flush_busy_kcqs(), kyber_get_domain_token() and
kyber_dispatch_cur_domain() are only called (directly or via
kyber_dispatch_cur_domain()) by kyber_dispatch_request() and the latter
function holds khd->lock while calling them. Annotate these three
functions with __must_hold(&khd->lock).

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/kyber-iosched.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/block/kyber-iosched.c b/block/kyber-iosched.c
index 2ee552ab8135..ec147e2cf923 100644
--- a/block/kyber-iosched.c
+++ b/block/kyber-iosched.c
@@ -667,6 +667,7 @@ static bool flush_busy_kcq(struct sbitmap *sb, unsign=
ed int bitnr, void *data)
 static void kyber_flush_busy_kcqs(struct kyber_hctx_data *khd,
 				  unsigned int sched_domain,
 				  struct list_head *list)
+	__must_hold(&khd->lock)
 {
 	struct flush_kcq_data data =3D {
 		.khd =3D khd,
@@ -692,6 +693,7 @@ static int kyber_domain_wake(wait_queue_entry_t *wqe,=
 unsigned mode, int flags,
 static int kyber_get_domain_token(struct kyber_queue_data *kqd,
 				  struct kyber_hctx_data *khd,
 				  struct blk_mq_hw_ctx *hctx)
+	__must_hold(&khd->lock)
 {
 	unsigned int sched_domain =3D khd->cur_domain;
 	struct sbitmap_queue *domain_tokens =3D &kqd->domain_tokens[sched_domai=
n];
@@ -740,6 +742,7 @@ static struct request *
 kyber_dispatch_cur_domain(struct kyber_queue_data *kqd,
 			  struct kyber_hctx_data *khd,
 			  struct blk_mq_hw_ctx *hctx)
+	__must_hold(&khd->lock)
 {
 	struct list_head *rqs;
 	struct request *rq;
