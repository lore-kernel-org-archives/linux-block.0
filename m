Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263284;
	b=VDTEDqkvX1003rYOxJG3Z1cXcbzdB4OjrTHAYaQeb3sccL7Yg7A5MvLG3elqa1807gvP
	 CggKCCR9wASiQBNmIexgaT5OyyW4idi7fFPj/vX2aEeIG8WmncRIIQzlmhNr4qhq3fg0C
	 QiK7cJUoQF0apM4worXRDsdIwUdvaEMpif8aldOBPyTvlgn8upG2BlYxo9NjUy7WXO9dk
	 2sffuD4sTV/dTFIqDMUW7EtzLtn8/aXEdH+L5a5jCLpKMF9MKFmx1m+Eu9fTZoMpM+B+4
	 y/XACc68gcBdxQS8BBrHNPRySKTVeFRgUvMdivq8ovlBr2miCSbp77NerPptWnoa+jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=xAA1AezkpL8zGhmWP186zOnjUC+/3oFpDhcv7eY1zFE=;
	b=DhmXHa+WW7oJ0wsdipo15ko5Eme9deSyuO/PmWvBzuAnhojzImfhx7Yn45Wa4TNaB6lp
	 ZW2Pi9bJIY5+KRh9LcSeAZNGvDKaQ28rIRg+09QrC5c7xKARJ+SUcAga+0WbjH4a+x+02
	 1SBVm4EaIqIoC++VOcwSCZSTXg0aw29XAWvkrukGrLbqK1j4wR3flrA6wC1f/NOlKrcBU
	 28H8/O6z3w0l7/A47t33I+sgwnmlcgYYTf5HAFzd2LYnDutn+w7aq7DLL9GUbmBL8XDXz
	 NYrQT6QYOjaVskAHkAOvtWXDWUF0wUEREAP/kAVJo0lEoxo1QF6eKFJS98OziUBwcpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=KLp5SfzS;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC430606A33B
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC430606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=KLp5SfzS
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXg1skZzlfl5b;
	Thu,  3 Dec 2026 02:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263280; x=1798855281; bh=xAA1A
	ezkpL8zGhmWP186zOnjUC+/3oFpDhcv7eY1zFE=; b=KLp5SfzSfjslFCvkafUi+
	fUfDRh+shv81JOe2a8LfFgDZS3dVHRg3KDRkasXvbWvgR9sVfmWirbYXnqpyUSU+
	js+0z5FqoFBCfXnfu7fMA6KXZ38mg72sLqVaX8Xps4GSGNef32IkShY4NuYkw6UZ
	oF7PwkNfuF2hFtzHlJgM9CzWUDUE+VVOcoSchrDXeTSfLUii47Fa2lrHmfjlZwaC
	VdOfbeFtIiPmg5ybTzQtxIK9aRkzQWveLMXY3CsRaUcXFWrkfD9Vn/HFZ5Xm2a4F
	aryA8QmrhFYq8Iifn5hQ5YOZfl2yZNt3A+rdvI0fTJ1JEv0f5yGW8TSXaVYsuanw
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id TTFGx0l0VXKP; Thu,  3 Dec 2026 02:01:20 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXc3JbKzlfl6R;
	Thu,  3 Dec 2026 02:01:20 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 47/52] loop: Pass disk instead of lo to __loop_clr_fd()
Date: Wed,  2 Dec 2026 18:00:10 -0800
Message-ID: <5c5cb28a1d02078980d48ecba2bc65219368a43f.1796261587.git.bvanassche@acm.org>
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

Change __loop_clr_fd() to take struct gendisk *disk instead of struct
loop_device *lo and use disk directly instead of lo->lo_disk. Its sole
caller is lo_release(), which already has disk and holds
disk->open_mutex.

This change prepares for annotating lo_release() and __loop_clr_fd()
with __must_hold(&disk->open_mutex). Clang's context analysis cannot
prove that lo->lo_disk equals disk across disk->private_data.

No functional change is intended since disk->private_data =3D=3D lo and
lo->lo_disk =3D=3D disk.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/block/loop.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index d122cb008811..2034205c9cc7 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -1030,8 +1030,9 @@ static int loop_configure(struct loop_device *lo, b=
lk_mode_t mode,
 	return error;
 }
=20
-static void __loop_clr_fd(struct loop_device *lo)
+static void __loop_clr_fd(struct gendisk *disk)
 {
+	struct loop_device *lo =3D disk->private_data;
 	struct queue_limits lim;
 	struct file *filp;
 	gfp_t gfp =3D lo->old_gfp_mask;
@@ -1059,15 +1060,15 @@ static void __loop_clr_fd(struct loop_device *lo)
 	lim.io_min =3D SECTOR_SIZE;
 	queue_limits_commit_update(lo->lo_queue, &lim);
=20
-	invalidate_disk(lo->lo_disk);
+	invalidate_disk(disk);
 	loop_sysfs_exit(lo);
 	/* let user-space know about this change */
-	kobject_uevent(&disk_to_dev(lo->lo_disk)->kobj, KOBJ_CHANGE);
+	kobject_uevent(&disk_to_dev(disk)->kobj, KOBJ_CHANGE);
 	mapping_set_gfp_mask(filp->f_mapping, gfp);
 	/* This is safe: open() is still holding a reference. */
 	module_put(THIS_MODULE);
=20
-	disk_force_media_change(lo->lo_disk);
+	disk_force_media_change(disk);
=20
 	/*
 	 * Remove all partitions, including partitions added manually with
@@ -1076,7 +1077,7 @@ static void __loop_clr_fd(struct loop_device *lo)
 	 * open_mutex has been held already in release path, so don't acquire
 	 * it here.
 	 */
-	err =3D bdev_disk_changed(lo->lo_disk, false);
+	err =3D bdev_disk_changed(disk, false);
 	if (err)
 		pr_warn("%s: partition scan of loop%d failed (rc=3D%d)\n",
 			__func__, lo->lo_number, err);
@@ -1090,7 +1091,7 @@ static void __loop_clr_fd(struct loop_device *lo)
 	 */
 	lo->lo_flags =3D 0;
 	if (!part_shift)
-		set_bit(GD_SUPPRESS_PART_SCAN, &lo->lo_disk->state);
+		set_bit(GD_SUPPRESS_PART_SCAN, &disk->state);
 	mutex_lock(&lo->lo_mutex);
 	WRITE_ONCE(lo->lo_state, Lo_unbound);
 	mutex_unlock(&lo->lo_mutex);
@@ -1695,7 +1696,7 @@ static void lo_release(struct gendisk *disk)
 	mutex_unlock(&lo->lo_mutex);
=20
 	if (need_clear)
-		__loop_clr_fd(lo);
+		__loop_clr_fd(disk);
 }
=20
 static void lo_free_disk(struct gendisk *disk)
