Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263264;
	b=DDk1apV4dK1gJEX3kmWtbcTthA3dXwLKvp0mJyPu4bUkQi1Ek4u2iYr/3aTthBkBXipe
	 jBbpVUfWs8ey7Cpdg5FKrEfQ8NBYzN2Z/s8NJ45l3CeHBp0BB16w6T0j4P9orS1xyT7et
	 3zO8WzRGbYzzLNPeEywJ2PiAPhMWK8q8lObosKmt+UFCKOZdF7zEqwvc/f+5ZxwQsCj7c
	 D2TpmR0AHCu+smbuv91EPZwDNvj+bvk9Js6EIzRTYFe4zH9K/7jME1rMJmt8Hx553pokX
	 4LTfrWD5EvNuDfioT3yxDnvjWuhgIGBAUiWcFLJOS1Qv0rz5UljPDXsV0gdJdepxa+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=gZTm3b+hW3f21qbnNrL2PiZ4fGW7kojeO/ryQSMRlAE=;
	b=CKTo89p+/prKx0UrPjxSTGGWjGlXn+HDgMp6yylXuwXWMLHF0vSqaelq5oQAShc/iCSi
	 FYqKrpJu/cX0S0+PkLY9vWey4KCjwibMp8JFzwOhyY4oNzY1Z9pV6uh4GWt6gvtr0QByj
	 1gZaZM4jvrJyI5zhImFzraREo6tSJgCI3N0ut9RD4Khu/lnuSMlKbd3F51yiCfvCiFUD9
	 xp/liJiC8i4niIl1Y8vVBN9b8g5x9fRe6R51Q0zR3r5+mlyUSSQ2lqtf91EmdPB7HTKKZ
	 7q5n+BuriozuR/bvgdORzw/rPFrex8vdjywMFtuLTwkZVZ9EVA7N3La6A4cXantUwaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=LPClaCD1;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99720606A32D
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99720606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=LPClaCD1
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXH1Jzlzlfl7J;
	Thu,  3 Dec 2026 02:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263260; x=1798855261; bh=gZTm3
	b+hW3f21qbnNrL2PiZ4fGW7kojeO/ryQSMRlAE=; b=LPClaCD1fYJyUu59sPsTZ
	2lvxHx6LQwYxyuJHVY9OUz0ffMvkXruej19zInasWq3OlfuxeGLyhpFcAjIPka/+
	7OWsAqxyUOS71VJvkUScs8cqw2iyFH53dP4PDVvOLJ3NriU5y8wcJ9nMiCNFzUF3
	RCunJt3O2plILshQGj2+ES6vZHuHAS2kxt6GWdxHQUC/7oRZe2vOywRyqapTxXhn
	QRK/GLhsK2W7b32lXMv2wU1h3Zwl4WuDZPCkk0p68Glq0uetO8KgHbPyrS40sHP0
	KE8AUp9OLsUbITAg+WquJ98OVES54kqAkNhM1YmlSiUcA1XYisphdznlxtjCSqGx
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id QcTQJeuOZ1WU; Thu,  3 Dec 2026 02:01:00 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXD4VV3zlfl8b;
	Thu,  3 Dec 2026 02:01:00 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 14/52] blk-cgroup: Annotate all_blkcgs with LIST_HEAD_GUARDED()
Date: Wed,  2 Dec 2026 17:59:37 -0800
Message-ID: <f6f7c008c712e534c5569f2c29602e10e15f1ae0.1796261587.git.bvanassche@acm.org>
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

The all_blkcgs list is documented as being protected by
blkcg_pol_mutex. Replace that comment with LIST_HEAD_GUARDED() so that
Clang's context analysis can check that every access to the list
happens while blkcg_pol_mutex is held.

Do not annotate blkcg_policy[] since it is read without holding
blkcg_pol_mutex from several hot paths, e.g. blkg allocation and
freeing.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-cgroup.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 19e21e057a4b..5fe41367d5fb 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -58,7 +58,7 @@ atomic_t blkcg_nr_congested __read_mostly =3D ATOMIC_IN=
IT(0);
=20
 static struct blkcg_policy *blkcg_policy[BLKCG_MAX_POLS];
=20
-static LIST_HEAD(all_blkcgs);		/* protected by blkcg_pol_mutex */
+static LIST_HEAD_GUARDED(all_blkcgs, blkcg_pol_mutex);
=20
 bool blkcg_debug_stats =3D false;
=20
