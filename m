Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263276;
	b=Gz68L9kGvGUZDmQzUW1scj4q+4AoV9p93kneNj2VGQg2Stl0E/cPrI/bGdevuicJ1pnT
	 denlqVjAQsouvgHCvimMcqtLABTac8HBq+VX1z2awnxeuwQpWuyXF0M/jNxYLp9FFm1BP
	 N1Ua0FJwl/Wqyf/8H9CIx712V9TWkqYkF1GTMcASSJ2pCvinVk/FwYnDGhfLiL4BsnO/R
	 HNA8IstGZrrmvDL+EcO6abTJrMK7mRnkXRm28uiALMDOqj/lxvIIl5M4OzeR2OMqQV0dE
	 zBJtuIHLVUaAu8G0NgaNEafpWP5WvXe9A2hn0vs0kMwQpvdz8C6Mi7NVVQB+J0jlNhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=eyIg6jeqgvjJRgbPH0lsTPBAN9nkiVu6NwqdYCQYRAo=;
	b=ZlZCryfybKTwBEXfIhSzKbdQSjQoeghdCSrpF1+0uqlUzgHiwgOf7nfoWrDaefVudIp5
	 Ig6GwxdFm8sJ7Au8664JfNI+mcwlVYh+hWMk3OBKlcqEN605jT4anmeFoUAn0qhK3bggE
	 y5uwBQQ2PhcOHNm+mVRyT4SBmZMPdJZtxwOqmTFbfyFjgXoxEW7kHYBKufEGnhYgyW2wl
	 wNsIj0guKj66IL/VmmKiMKbVrvYLLd6kxYI7XAOmYPjLdMduz/qAPMMATHupFO0uDjwHT
	 Q29XRIwA24PihjI7h6GwlsyOhtoMYd7nc96Rsx2VzuH1T0tjBerF+lDNx678e3C4QZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=OTp9Rkoh;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C042606A32F
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C042606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=OTp9Rkoh
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXX0TrtzlfvqD;
	Thu,  3 Dec 2026 02:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263273; x=1798855274; bh=eyIg6
	jeqgvjJRgbPH0lsTPBAN9nkiVu6NwqdYCQYRAo=; b=OTp9RkohGl+xsR7GyED8p
	WP6oX9u+OtaDu6mHsQVwXv3/pmSavpiobb72l6Z6rNREH5WScEF/bNs1iYd9wv05
	P0rsMS6WE3/z4GNc2T64aclRZ24Ug6SuaLdKkqJJw2k7dgfY60oPaDEQviI83M5b
	+6mzuFw3KmwA9qO6BJeKpuc4wXocBXErMSJe5XlJD7np9RVg3kdWeZtApuhMJSgS
	J+KAoeVXBg+51coOpUOOt8lWWosQ8EiA2gSFAmfa7+KlaAN2wFoaM+l0g8mfphLT
	qW3Q/oMIR/K3HSNxQVk1YkPiYV3iUkvtOxuCd1ac7QyO3HsP0z6dNBrEDKnM7ull
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id I4Tlo-ZBJOLQ; Thu,  3 Dec 2026 02:01:13 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXT4l4xzlfl7w;
	Thu,  3 Dec 2026 02:01:13 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 35/52] block: Add lock context annotations in block/elevator.c
Date: Wed,  2 Dec 2026 17:59:58 -0800
Message-ID: <9e5f43ce84de2568d9c025247378a3fc7165d1ad.1796261587.git.bvanassche@acm.org>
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

Annotate __elevator_find() with __must_hold(&elv_list_lock) since it
iterates over the elv_list and since all callers hold elv_list_lock.

Annotate elevator_exit() and elevator_switch() with
__must_hold(&q->elevator_lock). Both functions already verify this with
lockdep_assert_held().

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/elevator.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/block/elevator.c b/block/elevator.c
index 549cf51543a8..75bddc744443 100644
--- a/block/elevator.c
+++ b/block/elevator.c
@@ -97,6 +97,7 @@ static bool elevator_match(const struct elevator_type *=
e, const char *name)
 }
=20
 static struct elevator_type *__elevator_find(const char *name)
+	__must_hold(&elv_list_lock)
 {
 	struct elevator_type *e;
=20
@@ -150,6 +151,7 @@ static void elevator_release(struct kobject *kobj)
 }
=20
 static void elevator_exit(struct request_queue *q)
+	__must_hold(&q->elevator_lock)
 {
 	struct elevator_queue *e =3D q->elevator;
=20
@@ -560,6 +562,7 @@ EXPORT_SYMBOL_GPL(elv_unregister);
  * to restore the old io scheduler, so leaving the io scheduler being no=
ne.
  */
 static int elevator_switch(struct request_queue *q, struct elv_change_ct=
x *ctx)
+	__must_hold(&q->elevator_lock)
 {
 	struct elevator_type *new_e =3D NULL;
 	int ret =3D 0;
