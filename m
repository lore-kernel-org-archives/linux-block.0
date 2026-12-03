Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263278;
	b=rAkwKYw6kHouFxbhjbVLEPdmMrLv8lBkuwvXm3CEsbSbxTCL6f8JuPnxHzgpET/EHaP3
	 JCiMSMgRq+HFaOR4IT6O5/Xzn0VtwxrIbPkODScFeHYaul8atbLd4+m5yyrRoBSfGhxsV
	 Ecv5/LKiVNRaoncTU0A6x9iydLlirVXi4Jna/QypYJx1qtWT+ZZGr2rOsBy18cjb0Amz0
	 HOKPD4C5Pze6h1LOU8ad0GfZ60VdlNAU5Q4oY0W97Ro6JygRYHUs2Ab6qScN4JzJzd5Gx
	 1V6+eMEEQoysNiLZbUXFkNdOeTPj0pg9cCqM4uhduMXL5b1s8ozkk54dWpS/9ZtgPFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=SNnLm6I/FRSVF5KbOhC3L5H6mW4j80fh9q2Hc7taQkE=;
	b=jRU4rIRRbS7lFi522fprfBrLDBud6M+VaR5lI0yOSGD0VhHunJv5ARgMP2CtWKajKZ0H
	 hGvSJDNsgMsmmXT0si+lfdVfXM8nMIz5kZawKu3ZrEAq7yfNsQVKVhOjhCIbRsX9M9ciN
	 B1FfV1F6RrzdORWBa5aMFa54CPMZ2a89qzSuAxHWhJFDTgHwFPvBdaUnQhQvijhIq2wJQ
	 7hKwO/c2LGlULgV3IfgauhDNygFd8c2LoqVNr/eO0qgswvINrA0cuBhXXhYlD9wvWwgDO
	 dXll2r4tL9lKWI58BmZ5W3h3w/D2+8pDCM1w9w0MuPnbkWSiMXhvx4uHjfMuFwCeRzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gJLvCo7G;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE717606A334
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE717606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gJLvCo7G
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXX6CC2zlfwHP;
	Thu,  3 Dec 2026 02:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263271; x=1798855272; bh=SNnLm
	6I/FRSVF5KbOhC3L5H6mW4j80fh9q2Hc7taQkE=; b=gJLvCo7G2x/CUMqDGdvtl
	cR9WBmpfWSpFuIt963FX6tFttbNFg4zxkVxJ1j+Ynes17AZQU0smemDWVuVvFDMv
	+u0dvlcgTGRXBEUjZB9Ig5sBHxezLNqbilVDQG4EnjOW/bxTaPtdPubG9dKJQ89U
	j0//U4hChF6GSTyeBsikP6Bm7JdqkW5HpofniDXgrY2PKoVfMdKPZGb9DUEMp6DO
	IiRcFDzsmaRh4CcLuSsPFnGprmZv+TZ+QKbsP4b+6Mcg2CpjkQTH+EvOJVejvjmi
	03mZ6LP45Kf8zErhunpJlwo+ku3EDqGbycU2W2kwCljjS5C90Bi0WPof53BwFULA
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id qCjZSOUDro7D; Thu,  3 Dec 2026 02:01:11 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXR2zfhzlfpMp;
	Thu,  3 Dec 2026 02:01:11 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 31/52] block: Pass the gendisk pointer explicitly to several bdev.c functions
Date: Wed,  2 Dec 2026 17:59:54 -0800
Message-ID: <3b2eb04c488638844c6a4517b3ba7db2103cf301.1796261587.git.bvanassche@acm.org>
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

Pass a pointer to struct gendisk explicitly to set_init_blocksize(),
blkdev_flush_mapping(), blkdev_put_whole(), blkdev_get_whole(),
blkdev_get_part(), blkdev_put_part(), bdev_unblock_writes(),
bdev_unclaimed(), bdev_yield_write_access() and bd_yield_claim(). All
callers of these functions hold disk->open_mutex.

This change prepares for annotating these functions with
__must_hold(&disk->open_mutex). Clang's context analysis cannot
determine that expressions like bdev_whole(part)->bd_disk->open_mutex
or file_bdev(bdev_file)->bd_disk->open_mutex refer to the same mutex as
disk->open_mutex. The new argument is not yet used by
set_init_blocksize(), bdev_unblock_writes() and bdev_unclaimed(). It
will be used by the lock context annotations.

No functional change is intended since the gendisk pointer passed by all
callers equals bdev->bd_disk.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/bdev.c | 69 +++++++++++++++++++++++++++-------------------------
 1 file changed, 36 insertions(+), 33 deletions(-)

diff --git a/block/bdev.c b/block/bdev.c
index f20f91b3176e..d277b528759c 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -136,7 +136,7 @@ int truncate_bdev_range(struct block_device *bdev, bl=
k_mode_t mode,
 					     lend >> PAGE_SHIFT);
 }
=20
-static void set_init_blocksize(struct block_device *bdev)
+static void set_init_blocksize(struct gendisk *disk, struct block_device=
 *bdev)
 {
 	unsigned int bsize =3D bdev_logical_block_size(bdev);
 	loff_t size =3D i_size_read(BD_INODE(bdev));
@@ -750,7 +750,8 @@ static void bd_end_claim(struct block_device *bdev, v=
oid *holder)
 	}
 }
=20
-static void blkdev_flush_mapping(struct block_device *bdev)
+static void blkdev_flush_mapping(struct gendisk *disk,
+				 struct block_device *bdev)
 {
 	WARN_ON_ONCE(bdev->bd_holders);
 	sync_blockdev(bdev);
@@ -758,17 +759,17 @@ static void blkdev_flush_mapping(struct block_devic=
e *bdev)
 	bdev_write_inode(bdev);
 }
=20
-static void blkdev_put_whole(struct block_device *bdev)
+static void blkdev_put_whole(struct gendisk *disk, struct block_device *=
bdev)
 {
 	if (atomic_dec_and_test(&bdev->bd_openers))
-		blkdev_flush_mapping(bdev);
-	if (bdev->bd_disk->fops->release)
-		bdev->bd_disk->fops->release(bdev->bd_disk);
+		blkdev_flush_mapping(disk, bdev);
+	if (disk->fops->release)
+		disk->fops->release(disk);
 }
=20
-static int blkdev_get_whole(struct block_device *bdev, blk_mode_t mode)
+static int blkdev_get_whole(struct gendisk *disk, struct block_device *b=
dev,
+			    blk_mode_t mode)
 {
-	struct gendisk *disk =3D bdev->bd_disk;
 	int ret;
=20
 	if (disk->fops->open) {
@@ -783,7 +784,7 @@ static int blkdev_get_whole(struct block_device *bdev=
, blk_mode_t mode)
 	}
=20
 	if (!atomic_read(&bdev->bd_openers))
-		set_init_blocksize(bdev);
+		set_init_blocksize(disk, bdev);
 	atomic_inc(&bdev->bd_openers);
 	if (test_bit(GD_NEED_PART_SCAN, &disk->state)) {
 		/*
@@ -792,19 +793,19 @@ static int blkdev_get_whole(struct block_device *bd=
ev, blk_mode_t mode)
 		 */
 		ret =3D bdev_disk_changed(disk, false);
 		if (ret && (mode & BLK_OPEN_STRICT_SCAN)) {
-			blkdev_put_whole(bdev);
+			blkdev_put_whole(disk, bdev);
 			return ret;
 		}
 	}
 	return 0;
 }
=20
-static int blkdev_get_part(struct block_device *part, blk_mode_t mode)
+static int blkdev_get_part(struct gendisk *disk, struct block_device *pa=
rt,
+			   blk_mode_t mode)
 {
-	struct gendisk *disk =3D part->bd_disk;
 	int ret;
=20
-	ret =3D blkdev_get_whole(bdev_whole(part), mode);
+	ret =3D blkdev_get_whole(disk, bdev_whole(part), mode);
 	if (ret)
 		return ret;
=20
@@ -814,13 +815,13 @@ static int blkdev_get_part(struct block_device *par=
t, blk_mode_t mode)
=20
 	if (!atomic_read(&part->bd_openers)) {
 		disk->open_partitions++;
-		set_init_blocksize(part);
+		set_init_blocksize(disk, part);
 	}
 	atomic_inc(&part->bd_openers);
 	return 0;
=20
 out_blkdev_put:
-	blkdev_put_whole(bdev_whole(part));
+	blkdev_put_whole(disk, bdev_whole(part));
 	return ret;
 }
=20
@@ -849,15 +850,15 @@ int bdev_permission(dev_t dev, blk_mode_t mode, voi=
d *holder)
 	return 0;
 }
=20
-static void blkdev_put_part(struct block_device *part)
+static void blkdev_put_part(struct gendisk *disk, struct block_device *p=
art)
 {
 	struct block_device *whole =3D bdev_whole(part);
=20
 	if (atomic_dec_and_test(&part->bd_openers)) {
-		blkdev_flush_mapping(part);
+		blkdev_flush_mapping(disk, part);
 		whole->bd_disk->open_partitions--;
 	}
-	blkdev_put_whole(whole);
+	blkdev_put_whole(disk, whole);
 }
=20
 struct block_device *blkdev_get_no_open(dev_t dev, bool autoload)
@@ -899,7 +900,7 @@ static void bdev_block_writes(struct block_device *bd=
ev)
 	bdev->bd_writers--;
 }
=20
-static void bdev_unblock_writes(struct block_device *bdev)
+static void bdev_unblock_writes(struct gendisk *disk, struct block_devic=
e *bdev)
 {
 	bdev->bd_writers++;
 }
@@ -928,25 +929,27 @@ static void bdev_claim_write_access(struct block_de=
vice *bdev, blk_mode_t mode)
 		bdev->bd_writers++;
 }
=20
-static inline bool bdev_unclaimed(const struct file *bdev_file)
+static inline bool bdev_unclaimed(struct gendisk *disk,
+				  const struct file *bdev_file)
 {
 	return bdev_file->private_data =3D=3D BDEV_I(bdev_file->f_mapping->host=
);
 }
=20
-static void bdev_yield_write_access(struct file *bdev_file)
+static void bdev_yield_write_access(struct gendisk *disk,
+				    struct file *bdev_file)
 {
 	struct block_device *bdev;
=20
 	if (bdev_allow_write_mounted)
 		return;
=20
-	if (bdev_unclaimed(bdev_file))
+	if (bdev_unclaimed(disk, bdev_file))
 		return;
=20
 	bdev =3D file_bdev(bdev_file);
=20
 	if (bdev_file->f_mode & FMODE_WRITE_RESTRICTED)
-		bdev_unblock_writes(bdev);
+		bdev_unblock_writes(disk, bdev);
 	else if (bdev_file->f_mode & FMODE_WRITE)
 		bdev->bd_writers--;
 }
@@ -997,9 +1000,9 @@ int bdev_open(struct block_device *bdev, blk_mode_t =
mode, void *holder,
 	if (!bdev_may_open(bdev, mode))
 		goto put_module;
 	if (bdev_is_partition(bdev))
-		ret =3D blkdev_get_part(bdev, mode);
+		ret =3D blkdev_get_part(disk, bdev, mode);
 	else
-		ret =3D blkdev_get_whole(bdev, mode);
+		ret =3D blkdev_get_whole(disk, bdev, mode);
 	if (ret)
 		goto put_module;
 	bdev_claim_write_access(bdev, mode);
@@ -1136,7 +1139,7 @@ struct file *bdev_file_open_by_path(const char *pat=
h, blk_mode_t mode,
 }
 EXPORT_SYMBOL(bdev_file_open_by_path);
=20
-static inline void bd_yield_claim(struct file *bdev_file)
+static inline void bd_yield_claim(struct gendisk *disk, struct file *bde=
v_file)
 {
 	struct block_device *bdev =3D file_bdev(bdev_file);
 	void *holder =3D bdev_file->private_data;
@@ -1146,7 +1149,7 @@ static inline void bd_yield_claim(struct file *bdev=
_file)
 	if (WARN_ON_ONCE(IS_ERR_OR_NULL(holder)))
 		return;
=20
-	if (!bdev_unclaimed(bdev_file))
+	if (!bdev_unclaimed(disk, bdev_file))
 		bd_end_claim(bdev, holder);
 }
=20
@@ -1171,10 +1174,10 @@ void bdev_release(struct file *bdev_file)
 		sync_blockdev(bdev);
=20
 	mutex_lock(&disk->open_mutex);
-	bdev_yield_write_access(bdev_file);
+	bdev_yield_write_access(disk, bdev_file);
=20
 	if (holder)
-		bd_yield_claim(bdev_file);
+		bd_yield_claim(disk, bdev_file);
=20
 	/*
 	 * Trigger event checking and tell drivers to flush MEDIA_CHANGE
@@ -1184,9 +1187,9 @@ void bdev_release(struct file *bdev_file)
 	disk_flush_events(disk, DISK_EVENT_MEDIA_CHANGE);
=20
 	if (bdev_is_partition(bdev))
-		blkdev_put_part(bdev);
+		blkdev_put_part(disk, bdev);
 	else
-		blkdev_put_whole(bdev);
+		blkdev_put_whole(disk, bdev);
 	mutex_unlock(&disk->open_mutex);
=20
 	module_put(disk->fops->owner);
@@ -1215,8 +1218,8 @@ void bdev_yield_claim(struct file *bdev_file)
 	disk =3D bdev->bd_disk;
=20
 	mutex_lock(&disk->open_mutex);
-	bdev_yield_write_access(bdev_file);
-	bd_yield_claim(bdev_file);
+	bdev_yield_write_access(disk, bdev_file);
+	bd_yield_claim(disk, bdev_file);
 	/*
 	 * Tell release we already gave up our hold on the
 	 * device and if write restrictions are available that
