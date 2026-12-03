Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263289;
	b=X3Ch9ql7+cePJ97fIq1SZfQyScX2rLSFOalzYvn/sgCtH6BDDx8aLF6BUxQedDUQNyms
	 f4V+EohftB0uUIGKHpki583aQKZtuhAboO/wKq7AI1wZ19ozJqSHCRj4hLcTxuB5DL02A
	 tY7dNWNsAuYg08DbDAqN6SQ6lwkElUl7rD7LKlE+4/1XHZMpFIMn/QwGrJXMdsKRhKcjI
	 PQ0d4+DFRKWG45/5UP+qeQXugBECN3qpZMcnmjLjjrODUHxTGGExy2brz81lWKbw7gMfn
	 Mdhze5Ke9Kj8nSpvZyKksVNuX56zLnExOeSbZiWzLcKm0eZiBksshkj/mdmkZqKRh3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=a8Lm0Tg3e5Pu3qT/rUToxGGTp7/EwFIvrkFcS4sUXM8=;
	b=ORUAOE4InIywrqdN00rbTxHMEjh3HxpZ1kLxYiDoMEAe4cEH86kCt7BoCFAD+55ikvFP
	 MAJVxiz774c0ToeN8uds3ClqOLOb4uaDJo0xTrLcOd56dmzVAWDEn2ezeClR9MS8XmC2m
	 vrdqfBbB1SXtp+Pn7cE5+I/gPznK3Zb8mPDZc8WV/fdsxYvERsfcw1Pwlc310anrD3Yfl
	 Ith4dgZ7NdAFzzLvkeWfbEEOIjCkBG2MAkSMAkQn3jtRTXLcpd9bjjTy2/bk9YCWaUWFZ
	 wXY0E5RzO2Y4oujkL05QTbY5GVcVqF6EIx37FoBW48luI48AI3obGKYtiMw30H0phQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gXKtr9uo;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2612E606A322
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2612E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gXKtr9uo
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXm6YHVzlfl5h;
	Thu,  3 Dec 2026 02:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263285; x=1798855286; bh=a8Lm0
	Tg3e5Pu3qT/rUToxGGTp7/EwFIvrkFcS4sUXM8=; b=gXKtr9uo1CUMlO4M9rnDE
	hDGbJeVq6EBUjeMwPoyWQJDk3hJ0HTRG/M767vGiYgdDqeSWSUc/4klCDf4PKHYC
	Ibr1sBzE01HLbBrFdaQ1iqbhOPxZ/YN7YFh1y1Hd8jZshjqzCFiNuANtmT4Yi4CL
	zDXEni12AUCyeGfdRDnTBdoBQ8z0vItX9o4FpwZbEa3/DbjGKnGZVjWJYXdifILq
	zop/m0OsWjN58LBNpMoD0Opdcckx1qCcMWZNDW/qqqTYoJPOWITfpQ7rm0GvV4yU
	I4Lxr8jBWdXbarA7dm8CsaSOGN/nbWE0akGDX9Sbvl0Pq8WPXTwvEp5PY2fImJVa
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id sIyWS7FupD8t; Thu,  3 Dec 2026 02:01:25 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXj27j3zlfl6R;
	Thu,  3 Dec 2026 02:01:25 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Thorsten Blum <blum@kernel.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: [PATCH 49/52] block: partitions: Add __must_hold() annotations
Date: Wed,  2 Dec 2026 18:00:12 -0800
Message-ID: <260e6e5174ead8089e3783309f3c19d0021d6233.1796261587.git.bvanassche@acm.org>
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

Annotate the functions in block/partitions/core.c that are called with
disk->open_mutex held with __must_hold(&disk->open_mutex):
- add_partition()
- blk_add_partition()
- blk_add_partitions()
- bdev_disk_changed() (both declaration in <linux/blkdev.h> and
  definition)

Remove the stale comment above add_partition() claiming it may be
called without open_mutex held, which contradicts both
lockdep_assert_held(&disk->open_mutex) and the new annotation.

Do not annotate drop_partition() since its callers obtain the mutex
through a different pointer, e.g. disk->open_mutex instead of
part->bd_disk->open_mutex, and since Clang cannot determine that these
expressions refer to the same mutex. The lockdep_assert_held() call in
drop_partition() keeps verifying the locking requirement at runtime.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/partitions/core.c | 8 ++++----
 include/linux/blkdev.h  | 3 ++-
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/block/partitions/core.c b/block/partitions/core.c
index b5c59b79ca7c..9d55a7ac83d9 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -288,13 +288,10 @@ static ssize_t whole_disk_show(struct device *dev,
 }
 static const DEVICE_ATTR(whole_disk, 0444, whole_disk_show, NULL);
=20
-/*
- * Must be called either with open_mutex held, before a disk can be open=
ed or
- * after all disk users are gone.
- */
 static struct block_device *add_partition(struct gendisk *disk, int part=
no,
 				sector_t start, sector_t len, int flags,
 				struct partition_meta_info *info)
+	__must_hold(&disk->open_mutex)
 {
 	dev_t devt =3D MKDEV(0, 0);
 	struct device *ddev =3D disk_to_dev(disk);
@@ -530,6 +527,7 @@ static bool disk_unlock_native_capacity(struct gendis=
k *disk)
=20
 static bool blk_add_partition(struct gendisk *disk,
 		struct parsed_partitions *state, int p)
+	__must_hold(&disk->open_mutex)
 {
 	sector_t size =3D state->parts[p].size;
 	sector_t from =3D state->parts[p].from;
@@ -581,6 +579,7 @@ static bool blk_add_partition(struct gendisk *disk,
 }
=20
 static int blk_add_partitions(struct gendisk *disk)
+	__must_hold(&disk->open_mutex)
 {
 	struct parsed_partitions *state;
 	int ret =3D -EAGAIN, p;
@@ -642,6 +641,7 @@ static int blk_add_partitions(struct gendisk *disk)
 }
=20
 int bdev_disk_changed(struct gendisk *disk, bool invalidate)
+	__must_hold(&disk->open_mutex)
 {
 	struct block_device *part;
 	unsigned long idx;
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 558918349888..daaf5c34e8d6 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -1015,7 +1015,8 @@ static inline unsigned int bdev_nr_zones(struct blo=
ck_device *bdev)
 	return disk_nr_zones(bdev->bd_disk);
 }
=20
-int bdev_disk_changed(struct gendisk *disk, bool invalidate);
+int bdev_disk_changed(struct gendisk *disk, bool invalidate)
+	__must_hold(&disk->open_mutex);
=20
 void put_disk(struct gendisk *disk);
 struct gendisk *__blk_alloc_disk(struct queue_limits *lim, int node,
