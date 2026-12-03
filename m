Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263270;
	b=f9K2pAMk97spBHuvdZV0kmtJwGkqXm/elMCw/tTNS2GaUBv+/ne9mwoPLRwxyElWwrZy
	 lB7dFUgPPwItc9Ktj8QH6xO/KdHrAMvynHJpi/ZcgXWaB8jAsFYQvv9CMVzmFNI61mcoO
	 nED0yiHKnPGAGBepfjRspkSIDh9BJ2Ze88pHHN//3a9tnnjb/M2WfRAtM1CVt0hShp9QA
	 PE6AJ1o5W2L7Fgf2ALp+j/j2i5wZdvtgF0Qc2D9LQ72bcMwsq7cdJbMxfRHl6Ib4J1kcN
	 +U1w9kv2ESuYwULlslFdPwmtgeanoqDQeO03SKyZ7tC1xuAkLHGKOZ5gVe6C4QWua+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=xQQhj0ZfzcNXh+8KBYqnfg+nHTPqeGosnq65old4j10=;
	b=iA7JpuQfcZvNKffmpaHDHfdeyIPAeyWsT7fduC6TsYXk6A3Un4hJIOEKFynlSxz4IMwk
	 Z7DySTVk4zFXIrzIw5SLd+BePRPQbGyKeoejMPrYaRRfAz15pD5NvbKacAZ1kn0hDEqLy
	 wApgNrIHzjPaCTBNaSb6AU0aHPpe90oRL8VU/JrkV4FtoUxfIp8LhLRquHxUVnT/fay4s
	 Vv2O8g/t9YceBPWdE6dxitEKSJWcWWbFRMoEIWUggZpKZP/XcSavgzLjkg70JUICM3F6A
	 4Excwram71jxD0Sr8BaHhTP2pH0pzTFYM8g2omGwz5oG2wtXYgKEvNAODc6JJiS9u0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=BZYSIO0R;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46233606A334
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46233606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=BZYSIO0R
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXP6Lhkzlfl7b;
	Thu,  3 Dec 2026 02:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263266; x=1798855267; bh=xQQhj
	0ZfzcNXh+8KBYqnfg+nHTPqeGosnq65old4j10=; b=BZYSIO0R3d+5yCsi6fwXt
	ud8AlJZbnWn0ncdFIlDuk1eL3M9dWyjEPtKD2RLGE+/LpR4bTqfNg4wD5bZzrEl6
	wIQUXXOGFeBfaUoy5I0R/enEnX8FJHnNeKuJkR25LXgT55NzbS0YFcKCHnFBQBQI
	O68UeEqBBPfsY3Em2a8ORYxiF9TrMsDNmRrMehJlnN/u04y6erD/XB2VNaDXINhR
	csobinbZZxHbl7Zggb025ESFkJCunT/3wwdW+lVpK0EwvS0IGDWlZ9UILwKbyiDg
	TVy+hG/RkAm12NHurr0W2SU/9dmLmAtw/H6RIs+38EvgzflOm+Kj12OCxUZww6VG
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id TjOuUX2kXn3s; Thu,  3 Dec 2026 02:01:06 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXL18JjzlfvqD;
	Thu,  3 Dec 2026 02:01:06 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 23/52] blk-iolatency: Annotate child_latency_info with __guarded_by()
Date: Wed,  2 Dec 2026 17:59:46 -0800
Message-ID: <d93554825e6c057895a4806488a51c598a879c37.1796261587.git.bvanassche@acm.org>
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

Annotate the last_scale_event, scale_lat, nr_samples and scale_grp
members of struct child_latency_info with __guarded_by(&lock) such that
the Clang context analysis can verify that these members are only
accessed with the child_latency_info lock held. Leave scale_cookie
unannotated since it is an atomic_t that is accessed without holding
the lock.

Mark the two intentional lockless reads in check_scale_change() such
that the context analysis accepts these. Use context_unsafe(READ_ONCE())
for scale_lat since all writers of that member use WRITE_ONCE() and
hence there is no need to disable KCSAN for this read. Use
data_race(READ_ONCE()) for nr_samples since that member is updated with
plain assignments. Both reads are hints only and their result is
allowed to be stale.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-iolatency.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/block/blk-iolatency.c b/block/blk-iolatency.c
index 9d1b30e89e76..4c8db4ef925c 100644
--- a/block/blk-iolatency.c
+++ b/block/blk-iolatency.c
@@ -109,16 +109,16 @@ struct child_latency_info {
 	spinlock_t lock;
=20
 	/* Last time we adjusted the scale of everybody. */
-	u64 last_scale_event;
+	u64 last_scale_event __guarded_by(&lock);
=20
 	/* The latency that we missed. */
-	u64 scale_lat;
+	u64 scale_lat __guarded_by(&lock);
=20
 	/* Total io's from all of our children for the last summation. */
-	u64 nr_samples;
+	u64 nr_samples __guarded_by(&lock);
=20
 	/* The guy who actually changed the latency numbers. */
-	struct iolatency_grp *scale_grp;
+	struct iolatency_grp *scale_grp __guarded_by(&lock);
=20
 	/* Cookie to tell if we need to scale up or down. */
 	atomic_t scale_cookie;
@@ -412,7 +412,11 @@ static void check_scale_change(struct iolatency_grp =
*iolat)
=20
 	lat_info =3D &parent->child_lat;
 	cur_cookie =3D atomic_read(&lat_info->scale_cookie);
-	scale_lat =3D READ_ONCE(lat_info->scale_lat);
+	/*
+	 * Lockless read. All writers use WRITE_ONCE(), see also
+	 * iolatency_check_latencies() and iolatency_clear_scaling().
+	 */
+	scale_lat =3D context_unsafe(READ_ONCE(lat_info->scale_lat));
=20
 	if (cur_cookie < our_cookie)
 		direction =3D -1;
@@ -438,7 +442,8 @@ static void check_scale_change(struct iolatency_grp *=
iolat)
 		 * or less of the IO's for the last summation just skip this
 		 * scale down event.
 		 */
-		samples_thresh =3D lat_info->nr_samples * 5;
+		/* Lockless hint read; stale values are fine. */
+		samples_thresh =3D data_race(READ_ONCE(lat_info->nr_samples)) * 5;
 		samples_thresh =3D max(1ULL, div64_u64(samples_thresh, 100));
 		if (iolat->nr_samples <=3D samples_thresh)
 			return;
