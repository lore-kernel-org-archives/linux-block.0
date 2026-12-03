Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263279;
	b=3wvOwQ+WENJBX7AmgzbUqEVyEzgZPEW5qgWCoh7D8ymBTakNzjTsTy0C7kSVnobLeKJN
	 R5lvDwHPom6v/yTW+coTrfKJu7hv3feukzmLbQrtl6l3KMVeL04N8HFy/tt6cozMhC5tU
	 RdJroYEhv8Kgnqd9U7I8J5MIVwXeISJ2Y/C8u8omo3Xb+tLdTiJDR27CmRpFtP5dVpVCL
	 8sLyodnkyKecK3gV1QDC7vyaMZX3XLgDdqnLljWZY2dDpTrqvk+Yzd6LyENGlFdUnRmeA
	 4kSOxddP2dAIBnmuOwp5Lovf0os2MGrg4pq0OrNw+k5xHJsKiIUxudZ/9TvLp9HQI6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=OUiladiOy2V/YzB+xP7LbtlwUrC2oEx2uxgA1lzqxnU=;
	b=ZYBWu2aYRVtwEm9ZZpRFUlKRDT8TXJe80WTIB4ypgRYlZ3+PpbbhpCk1H//kMM8ISLNv
	 Mpq9S4TBUsczFaQjIwdpsmJRdOUWgkiIBa+PtEP0nBcYKSfU5SQejRu3DePeYnT6Tg/H6
	 5ifKbkCTheWcM7UiU5EI1END2Jzv8y5xTUIDV/8vyMfe+c8H9YRoYR2gGSB2u0NYBybdD
	 reRiZsm4REvQ1Kjjs/ZRC0iInxTeHx/JIToPNSKFUg1ivxFAID9haQ+o7BFQ5VY0KUQ3a
	 ziH2aWuXtQdZsRAo+iExGL/s3b/DargURTVhX+qFbHkD4PBob5KnjOnazmAMs7wEejA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="K/rLPKv9";
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D1A606A333
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D1A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=K/rLPKv9
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXZ3FCTzlfl6C;
	Thu,  3 Dec 2026 02:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263276; x=1798855277; bh=OUila
	diOy2V/YzB+xP7LbtlwUrC2oEx2uxgA1lzqxnU=; b=K/rLPKv9Z8rjum0ra8qaQ
	xUSDSavGAdRPRtSKqFB89UXF+vZhpnPilJuHiqNTFU3SnMkDsciMyUHR01B8UEhZ
	zG7hm9GJg/A0qUHYzsZ/8No6yB7iTr0BCwvRx9xxKcRN7euFAWt0O/lJd97/ndok
	iCi1IPH60AVdUxb/Yu/q5LdiP0Z6x8NpVH6qgCXzRsP+G88ouyg8DxIj+YhjOxAc
	demgiV8y+Chm12tR6RbxnRxnkO1hWv5KuwPZi4PXib6otTqyoSkmUL2X2xvYQwBu
	kzroiUYbyFTkkDCYAIP1GqXjsp3dm+vBfW2RnwPaNFZl32V4Ig+t9zDR/lIbbG5w
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id xckUBCKv-K78; Thu,  3 Dec 2026 02:01:16 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXX3XgwzlfpMs;
	Thu,  3 Dec 2026 02:01:16 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 40/52] block: Add a __must_hold() annotation for bio_slab_lock
Date: Wed,  2 Dec 2026 18:00:03 -0800
Message-ID: <9430e6c7a000dc1b6737af6394b0747781d679f4.1796261587.git.bvanassche@acm.org>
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

create_bio_slab() modifies the bio_slabs xarray. That xarray is
protected by bio_slab_lock and the only caller of create_bio_slab(),
bio_find_or_create_slab(), holds that mutex. Annotate
create_bio_slab() with __must_hold(&bio_slab_lock).

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/bio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/block/bio.c b/block/bio.c
index b0fcc69de653..48d42acd5d90 100644
--- a/block/bio.c
+++ b/block/bio.c
@@ -86,6 +86,7 @@ static DEFINE_MUTEX(bio_slab_lock);
 static DEFINE_XARRAY(bio_slabs);
=20
 static struct bio_slab *create_bio_slab(unsigned int size)
+	__must_hold(&bio_slab_lock)
 {
 	struct bio_slab *bslab =3D kzalloc_obj(*bslab);
=20
