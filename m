Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263279;
	b=xx1MbvTKt33Ns2n6hAYpT0TZeC0rR8N5bYyFYtQgZskyG1F2Mh8wQAeQcm8zR0tUCA8I
	 qATwKkcsOaqf7z38akEGPIEqSYseYAvKsisWmPkXcduuCXjUPmakBSEZrdHINFrCxAHAY
	 YyvU57ngeDBG7+dvrOiw9xGGtdUZarODHKLu6pHB1r684Q5/jAwCjA6ocoLoD9QKZVJrl
	 S0/9hbhBwKiRiL+CWU0jRG9GJ0/Uu0QEHJ8zwo1z38QG+E4ObHBYKG+ItgHL/Fev+TZwd
	 LY133OvGy823WlvMkd5b+SxhWANiW51vqNsIYier9sU4784tenIKU4xksk/NkqtNjtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=3c2gQ7zQaBdIQubRzufiEy7bLdqlW29FwYbqOgkgFhk=;
	b=YEEd4aPLniXVc7+Rr2z9neH0eAmFtuOSkYgla97NT0Rzov3LGBQ7g35ODsJq/LA/5CWJ
	 8T0x8Nus1VXLY+WYEgG+OtgT+3zcIEkZSHl/TcPavtJrUsk1RzHPkNnObrBwSsSE3yaD1
	 Gmv/7nSLXaEc+GA8lZtmszQ9bh709v3YITcxFCErA2PkD9P2K8RLahDPFlHCNZMIO8fI7
	 T3RC9QPX+JeUbmHuDElA9qOm9dFxywRyPmKwN+0hJVy/pVWgqdFG6aNlvNAgA4bacLP7l
	 KHkJuyH6QajhMosmBrHlN42bloOV/4GLstBqAKoBaRk+uVRnT8TfmyI3F8nEeuwkKyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=SiVBlY+f;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1CC606A330
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C1CC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=SiVBlY+f
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXb1vxBzlfl5V;
	Thu,  3 Dec 2026 02:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263277; x=1798855278; bh=3c2gQ
	7zQaBdIQubRzufiEy7bLdqlW29FwYbqOgkgFhk=; b=SiVBlY+fAmOaN+Fe3zaAx
	HEUAGHk9a2/ak6CRhCQqjegApMRMw3qT5hyiLibSVLaDdpF03g4er6HT7vgW8Ur9
	wXABZV6j2krN5LzXCR5lOSBZpkNAiq78N+KxbyRuOdiXKKKJlXfl55hKpMF0u08L
	FBj2U9I8jUsgfWvOGoDod8vv4tS0dIA+zGEmqX2veMVanlwywVrWOt9vHvGm+DoS
	+UCSm/5IH9aEeerUx6gr4qTKavD684JAoYT36MOw3CyrwlPwISg11q6iBwkv69tt
	vvZS7k4nGdLRbKQyJke78gKUTSoUiBOqLXfsAXVbwBpN/ZZNQXW2HUVOSN1rl4Sz
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id LkA43snfI1pg; Thu,  3 Dec 2026 02:01:17 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXY0QCTzlfpMp;
	Thu,  3 Dec 2026 02:01:17 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 41/52] block: Annotate bio_slabs and slab_ref with __guarded_by()
Date: Wed,  2 Dec 2026 18:00:04 -0800
Message-ID: <973193d797c212709ac884221cefe9f2ab109f6a.1796261587.git.bvanassche@acm.org>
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

The bio_slabs xarray and the slab_ref member of struct bio_slab are only
accessed with bio_slab_lock held. The internal xarray lock is not
sufficient since a lookup and the subsequent reference count update must
happen atomically. Annotate both with __guarded_by(&bio_slab_lock) such
that Clang's context analysis can verify that bio_slab_lock is held for
all accesses. Move the bio_slab_lock definition above the struct bio_slab
definition such that it can be referenced from the member annotation.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/bio.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/block/bio.c b/block/bio.c
index 48d42acd5d90..066aeee9edb7 100644
--- a/block/bio.c
+++ b/block/bio.c
@@ -76,14 +76,16 @@ EXPORT_SYMBOL(fs_bio_set);
 /*
  * Our slab pool management
  */
+static DEFINE_MUTEX(bio_slab_lock);
+
 struct bio_slab {
 	struct kmem_cache *slab;
-	unsigned int slab_ref;
+	unsigned int slab_ref __guarded_by(&bio_slab_lock);
 	unsigned int slab_size;
 	char name[12];
 };
-static DEFINE_MUTEX(bio_slab_lock);
-static DEFINE_XARRAY(bio_slabs);
+
+static __guarded_by(&bio_slab_lock) DEFINE_XARRAY(bio_slabs);
=20
 static struct bio_slab *create_bio_slab(unsigned int size)
 	__must_hold(&bio_slab_lock)
