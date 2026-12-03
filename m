Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263283;
	b=qwIH5gpigQRfslqaZXh/qOg8VpYleliViDWEJUOiQs1cLkILL37lUx0BFH3nH9beVbB/
	 gbeqOBTIRtect8cl57ZYdu/AoZJPniIeC3lkFoS9lv8faDUDbOVUYN1QCIdEeBBPhV1ns
	 WdQyINMINaNOluh1eFQNZZowWgPfyZRkzPJSgKnGCCwVSI+fCFGD4/3opBo4uxAufdR+C
	 ztIO4q66XMkwOlKs0U0VvuCNnsEhs0AOXLPtGE9rZHpHDuO2B2FD29U99xJxLpgQ2mt6h
	 Vry/fWZMMPDk0OL2iY7k/R24WAqD6l0eYSgIKT68s/6LrbmWInbx5CcoQwbFHjLuuNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=dRxRPC3CmE4cHQmeVoCwKSsCOSadEnRY9GW9Vv91Jw8=;
	b=Wxg5ehrS1PAfVwlQowPNCVmuF5Sn1NGJmQYl1hZH7QvzSk37Ljn1leRB1nBtFueKfAMv
	 5vn6qjFKDsa0fY5NN1LyH7XdUxfGiV0q3db0t56xR8Bg6udMEoT7UwOpNudneHsszy8ct
	 DEGVzF+G03s0tSfzYVT78JeygvX/btO1JId6BC566p4lU0e5dcRgnUMl5i5Jag+wCSyZU
	 9la0ZUYwMUym0ojvIt3DBJnhF2ZLVzuZZB6r47aUnjHXCGNg3jpi8uMODSCtCi5XMoNDU
	 GIa3oXW1CD0Xwh1YEExxdr9cEE0yYL9I+0VbuXy95DmpmhRhrHAKfU9AHkedmeYLMeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=RQ8roU23;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29475606A32D
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29475606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=RQ8roU23
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXf3WQwzlfpMs;
	Thu,  3 Dec 2026 02:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263280; x=1798855281; bh=dRxRP
	C3CmE4cHQmeVoCwKSsCOSadEnRY9GW9Vv91Jw8=; b=RQ8roU23Ysibi+rmFzUJz
	mIxiS0evLX34KikQu8QtLZU3ZSKyqO6FkQaFhZn32dLT2DRlU0LLRonCTtERddni
	n0uGrNIiHDJyz8bGSdWnieHI8SXAYlHmtxCYfv+3A6DZA5BkOkImzBbFx9LWD0d2
	1gpfe1NvT4iZQsa+BrbwTWxVut3WAVwX5wuwJKSAjpXVDW9Ez6jX5mM3e8ToZLbD
	eI/Q+0kG55YNOD87ISZ/HLahU2kJA0oVfL8ULsO2loRAYXO+PGtUH/Idpqp4LMLf
	GdtwdesSuAgJ6ijYExL25rc/ZS0Q/9vNNxaU+HBEVARpWWpqzngi3Y5dJT0w2cGJ
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id fWzYunU3GByQ; Thu,  3 Dec 2026 02:01:20 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXb6dKpzlfl5W;
	Thu,  3 Dec 2026 02:01:19 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 46/52] block: Annotate major_names with __guarded_by()
Date: Wed,  2 Dec 2026 18:00:09 -0800
Message-ID: <b160ae180139c8bfc50a1fd4e70a278aacdba914.1796261587.git.bvanassche@acm.org>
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

The major_names[] hash table is modified with both major_names_lock and
major_names_spinlock held, while readers hold only one of the two:
blkdev_show() holds the spinlock and blk_probe_dev() and the free slot
search in __register_blkdev() hold the mutex. This matches the semantics
of __guarded_by() with multiple locks: reads require holding at least
one of the locks and writes require holding all of them.

Annotate major_names[] accordingly and move the lock definitions above
the table so that the annotation can reference them.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/genhd.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/block/genhd.c b/block/genhd.c
index 647765449670..d6c4f7a0eeeb 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -175,6 +175,8 @@ EXPORT_SYMBOL_GPL(bdev_count_inflight);
  *
  */
 #define BLKDEV_MAJOR_HASH_SIZE 255
+static DEFINE_MUTEX(major_names_lock);
+static DEFINE_SPINLOCK(major_names_spinlock);
 static struct blk_major_name {
 	struct blk_major_name *next;
 	int major;
@@ -182,9 +184,8 @@ static struct blk_major_name {
 #ifdef CONFIG_BLOCK_LEGACY_AUTOLOAD
 	void (*probe)(dev_t devt);
 #endif
-} *major_names[BLKDEV_MAJOR_HASH_SIZE];
-static DEFINE_MUTEX(major_names_lock);
-static DEFINE_SPINLOCK(major_names_spinlock);
+} *major_names[BLKDEV_MAJOR_HASH_SIZE]
+	__guarded_by(&major_names_lock, &major_names_spinlock);
=20
 /* index in the above - for now: assume no multimajor ranges */
 static inline int major_to_index(unsigned major)
