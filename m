Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263279;
	b=KfUbvMLfbge9qUwPRv2tKoaPDax0xAyCZik8tgFMLj0HCTugEx92cO5nW96Tsc2SIfP4
	 r09R+hZugCXugsu++AVQK0tYKsAYPPBnDX+Hl49W9m3WbPmax2nqEsAmcrIiGTIFKozen
	 Gr0idppDDpwlSMieakVmNt35lUttKxz5xhP4jpMLmXAuHh82c/FTpy62sO7F5r7ox10gO
	 IuEahiikB+VmsAPTtHFaeCNju5/q0C5pZPdouN1GFEiOOu/abNkQKTDx6S2GcXCXNWk57
	 Ju8TtM48YuwCjDPjAjdagMyqyLEbJ9fOCjYZqlYAShw+aK2XOazjgi8cOZ9i2lr6IAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=hdD3yYsM4O2P1LRhbkWlZJ/RYVSPxs8uq2Pfy66Ai3Y=;
	b=VmKoNa3ytHpSsx1SyYpJjm35GyyeXP6nYQUuzFpkpldT47kFW974T6T38YaJl3L+tSga
	 ruF7DwIZebe+RJCVHQ+x66y3sojr1wPzqM80WVZ0rWAuFEOtBfMuZbW5grZl9sQq5XhLv
	 7EQ9pSfJQfQvqHKevkUToL7ZZacjCRjfrdC9pACqDk8qPAbFo2LrQrOjbkf6nElAg8km6
	 sjsaU6uSOiXFSbiBmHoA3biVEe9eBux5QPn5ZEnhDXbCYsR3ecQaVf2hMSb8g3z8zbZim
	 15BHp5CfrHEw85xLTZx/HwNLYA9Yr6AD2aqZvrpftZIsgKcOntizgfWd+rZqr/hYTcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=vXfOWwgN;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D22C606A33C
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D22C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=vXfOWwgN
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXZ1d2tzlfl6G;
	Thu,  3 Dec 2026 02:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263275; x=1798855276; bh=hdD3y
	YsM4O2P1LRhbkWlZJ/RYVSPxs8uq2Pfy66Ai3Y=; b=vXfOWwgNxORSvWLVQbROu
	mDHtuGmL7DMXrw8mr4M0nKrnk3daeorLv/gFlm1C/K1HeN4M+k0dfzlepMUvtyBP
	qbiixmgx4+01uCAfeFsqDERSKb0zPaRok3YXc5X4xvQ6uO9yO9EM4trt+iwgN/4P
	kZQdFzlvHy2oEW5nSo9WUviIJZQ41QS+1ws1qoAk+5IEL+FzLXPxypfOLQSwMkRo
	ZXry5dipVVTaHaj0k2PQ+xduCZVUB4Op59NtKAq1hOvKn7txTdkBnBoKRp+YqOTS
	bSaA5PAW1oaz27O7fnSQMkPo9/7IiQ5UhRCfsF+OmtA7oCdP3lHK68WFTJCoTvQU
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Nb1325I-yljJ; Thu,  3 Dec 2026 02:01:15 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXW2bdfzlfl6C;
	Thu,  3 Dec 2026 02:01:15 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 38/52] block: Add __must_hold() annotations for the IA ranges sysfs functions
Date: Wed,  2 Dec 2026 18:00:01 -0800
Message-ID: <bb2423b8f29d51ec3fa292e4a332483e3968c462.1796261587.git.bvanassche@acm.org>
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

disk_register_independent_access_ranges() and
disk_unregister_independent_access_ranges() must be called with
q->sysfs_lock held. This is already verified at runtime with
lockdep_assert_held(). Additionally annotate both the declarations in
block/blk.h and the definitions with
__must_hold(&disk->queue->sysfs_lock) such that Clang verifies at
compile time that all callers hold that lock.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-ia-ranges.c | 2 ++
 block/blk.h           | 6 ++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/block/blk-ia-ranges.c b/block/blk-ia-ranges.c
index 7be8b58893c9..9a0d83e099f4 100644
--- a/block/blk-ia-ranges.c
+++ b/block/blk-ia-ranges.c
@@ -106,6 +106,7 @@ static const struct kobj_type blk_ia_ranges_ktype =3D=
 {
  * Register with sysfs a set of independent access ranges for @disk.
  */
 int disk_register_independent_access_ranges(struct gendisk *disk)
+	__must_hold(&disk->queue->sysfs_lock)
 {
 	struct blk_independent_access_ranges *iars =3D disk->ia_ranges;
 	struct request_queue *q =3D disk->queue;
@@ -149,6 +150,7 @@ int disk_register_independent_access_ranges(struct ge=
ndisk *disk)
 }
=20
 void disk_unregister_independent_access_ranges(struct gendisk *disk)
+	__must_hold(&disk->queue->sysfs_lock)
 {
 	struct request_queue *q =3D disk->queue;
 	struct blk_independent_access_ranges *iars =3D disk->ia_ranges;
diff --git a/block/blk.h b/block/blk.h
index b60556e482b2..264baeabc964 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -711,8 +711,10 @@ long compat_blkdev_ioctl(struct file *file, unsigned=
 cmd, unsigned long arg);
=20
 extern const struct address_space_operations def_blk_aops;
=20
-int disk_register_independent_access_ranges(struct gendisk *disk);
-void disk_unregister_independent_access_ranges(struct gendisk *disk);
+int disk_register_independent_access_ranges(struct gendisk *disk)
+	__must_hold(&disk->queue->sysfs_lock);
+void disk_unregister_independent_access_ranges(struct gendisk *disk)
+	__must_hold(&disk->queue->sysfs_lock);
=20
 int should_fail_bio(struct bio *bio);
 #ifdef CONFIG_FAIL_MAKE_REQUEST
