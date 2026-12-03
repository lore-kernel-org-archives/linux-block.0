Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263276;
	b=C+o7psRZ8vpdYAupylp1d2EJ/k7LTF+Anrx5r9+YvfG6Iyf9UZsdu39SsBytgZ7whBMt
	 WJbaszH7nm8Dr9bHstdRr822YkTZwGlAS4ne8T2rm7uStz7nxHAub6+QOpb2xwNjj5741
	 yIMRqfF2A2zgRphqHBmZznAcMj3sgRxO+YbSpj3vmSRX+YbcCDTc8oKVZBA/26Peff6FW
	 com5/1yU8THJBAZDBJbqQ98LDSzBeU4uEJRLcYvYXDNdSA4Ofymon66XYoLfsmHawnVXF
	 dbTazEu6ZFR9XBMugNyIdz4/LUU/oxFHmde9J+LM+Y0HWVyrowHr6SZ8gWXx5E3SyqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=tLBFHUD4kYiZLmgY8BD6FRf4xSpvGXFT7Dz6Ucj34es=;
	b=qylYCpTcI+X7PG4mEqsce/bv8VRa/XKjhvLPn9HZu5rkWqTJ7Y+ADGPH3+ltJQAdk1/v
	 7b7e34gzgJMRhlEmkWnP1sO1DLVqJRWEVlE5eDdNSwzpv0zwfOfk02UesL0xD85/IT4C5
	 CQpE1jQFISDIJqHGr2uZFLo4BECPt1J44wOuiVfGVJ9SCRQuVUA8Hol0go44F8wX5qjiH
	 IqO4ElimxjC9iWKFMCJ64+OWemgPg+JXCa4i+H/U87UqcwhcnMXRBy8Nr35QZUdbpJq6s
	 oO9fXTc4pj5veLTD7Mcx6n43ATwtihgAZUR8zqgD4xG1PYdG2JY2uzQUbm0p4l0CqdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tpSMuNuX;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D523F606A339
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D523F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tpSMuNuX
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXW2R8Wzlfl8W;
	Thu,  3 Dec 2026 02:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263273; x=1798855274; bh=tLBFH
	UD4kYiZLmgY8BD6FRf4xSpvGXFT7Dz6Ucj34es=; b=tpSMuNuXlUqjd1+ObwDFB
	9PKwdhOowYADGCl1nV+3oza0PfIXWPMAaAo1b2LbhDgscxXP+GK2yg5XYGJ1KtSc
	X97SQEgzy5eTSVfeRRXqV2095ovaLVL8gwlKemMnERboadQIxvP3QOibMT5wQIUj
	og9OO4BfNyVSCgo+kPCuayRddxFCZ46HKsrYwQCdEergYDjQ5Kn9B7GKmQK+kArr
	OgGLF1QFhJfYQS5JAMtXeJNB3gUOiQDBuM+vKzpSHvQgALXmfHWxzEbd8/CoQ/SG
	P149nB5+l8qBfruFMmXCETl4IcbMCzYd01Vo/fi1S5CajyXkbs2FdJaWz9aYwbo3
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 3gR8yVp1bxRX; Thu,  3 Dec 2026 02:01:13 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXT0qlpzlfl7Y;
	Thu,  3 Dec 2026 02:01:13 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 34/52] block: Add __must_hold() annotations for bdev_lock
Date: Wed,  2 Dec 2026 17:59:57 -0800
Message-ID: <8dfd41a8b210d6663f4a28447391056d2010bd59.1796261587.git.bvanassche@acm.org>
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

bd_may_claim() and bd_clear_claiming() must be called with bdev_lock
held. This is already verified at runtime with lockdep_assert_held().
Additionally annotate both functions with __must_hold(&bdev_lock) such
that Clang verifies at compile time that all callers hold bdev_lock.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/bdev.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/block/bdev.c b/block/bdev.c
index 87dbcffb21da..54446d97940b 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -585,6 +585,7 @@ long nr_blockdev_pages(void)
  */
 static bool bd_may_claim(struct block_device *bdev, void *holder,
 		const struct blk_holder_ops *hops)
+	__must_hold(&bdev_lock)
 {
 	struct block_device *whole =3D bdev_whole(bdev);
=20
@@ -660,6 +661,7 @@ int bd_prepare_to_claim(struct block_device *bdev, vo=
id *holder,
 EXPORT_SYMBOL_GPL(bd_prepare_to_claim); /* only for the loop driver */
=20
 static void bd_clear_claiming(struct block_device *whole, void *holder)
+	__must_hold(&bdev_lock)
 {
 	lockdep_assert_held(&bdev_lock);
 	/* tell others that we're done */
