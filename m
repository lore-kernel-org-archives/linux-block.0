Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540848;
	b=CVSRdAEzOcq5j2K23SkUAh0B7+lhWCjM8jQkyqyPdF4OPtl6ya14zct3QDJHhFefGK2b
	 tHhqtLjxrfIwcW5byHR4rqFmwX+GOm0dr0jovv5I0nakX+Rz8WiZMlKLT5Fq0PrKrcbXl
	 sNnTyz0nsxsgQhi40BF7PhHzKIYoQ8+7Nn6fc4ym8U6j6BOtAzoZbRbLQSSsqVEsdNr8u
	 wbgMSH8hjkWe8yU+lylqjqeNz1yAi5HaKxb4ogAnH1G9A1gsIry3TaATN+3S3RVNXrEbn
	 DNgDwO1DTM7zJEXBREMB33I60MTZMNzNIyjI/AEUYr80Yw9gVY/uTUbC8F3DWD+Jilw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/CdrHtDakz5+hGILyTMJa8BvnqOjw5vTIO8br+A7FWE=;
	b=5ROKPIWe+ic4v+Yq6xnWbtfOEgqK4YXfNmXvckfB3dLc0p40pY9k+lIse853HzIj47D6
	 AYg+afyawX0DnsBE2PW1M+hBbWZHHSnt4abUUsbCcd2xRi0O2kEZQVY0QInCrZc8IcEVx
	 Cq3MAUCIfccxuwejmBIA1noGVq8WDXuwBlvSIoD84Ok/n5ffmVYHnzwpPfum3tGLW2HDI
	 Er4CtRIlKDE6goXk2Gm2aPmUVDsz0RJn9SfpdMOjNLEFhHMzdB9r40h9JSOGnTFlBTfM8
	 xYQzwj/0PDS/PiIuEkmsZ4KikI54Bad0nG1xTgZ8gLji8lO5Qr5wn3OXkwOFlETQBTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=uTSxq0DX;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14891606A31D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14891606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=uTSxq0DX
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jr31C4Q1hzlfvpy;
	Thu, 17 Dec 2026 20:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797540840; x=1800132841; bh=/CdrH
	tDakz5+hGILyTMJa8BvnqOjw5vTIO8br+A7FWE=; b=uTSxq0DXnMtMFp9bYUMeV
	rfDDIv4e0zFw9YeYnlBqjEqnOkqoIc+rmlINKmcufaA3z1/puo9+32TKTXB3BqCX
	tyIQDrErtfq8hMK6YUiUaOhLst7UvBfsQ6BILnBxLs6b13Q1Mrwr7nuExHSVxkYQ
	XBK11fB/sT9thNaMFI926kLR3QKtffZJEXVnvfLpupV4ngIGlcUh/pakCpFo7bUi
	/CodJrh2vBG00i6UqjTonTMdBr8/6YWrdJ2I1IAHFrABlTCrTJ3e3YwryBmOOekL
	T9X+lN2PrGQhzn6YqMZz2/eWdLynQC1q4YdoIJEpavdkjmNE1w7TC2yKXOd1h6Zm
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id q0BLpoQH64xO; Thu, 17 Dec 2026 20:54:00 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jr30y1KG4zlffvH;
	Thu, 17 Dec 2026 20:53:54 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Yu Kuai <yukuai3@huawei.com>,
	Hannes Reinecke <hare@suse.de>,
	Ming Lei <ming.lei@redhat.com>
Subject: [PATCH 4/8] blktrace: Guard blk_trace operations on dead disks
Date: Thu, 17 Dec 2026 12:53:16 -0800
Message-ID: <00aefc5b8c9b8964c6723b9fadf6c8a037a94f92.1797540420.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <cover.1797540420.git.bvanassche@acm.org>
References: <cover.1797540420.git.bvanassche@acm.org>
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

When an opener holds an unbound dead gendisk on a shared request_queue,
blktrace ioctls and sysfs attribute writes can still reach the queue and
interfere with or tear down blk_trace state belonging to a newly bound
disk.  Furthermore, copy_to_user() failure in blk_trace_setup() called
blk_trace_remove(q) unconditionally even if the disk had already died or
q->blk_trace had been replaced.

Reject blktrace ioctls (including setup, start/stop, and teardown under
q->debugfs_mutex) and sysfs attribute writes if !disk_live(bdev->bd_disk)=
,
execute BLKTRACETEARDOWN in NOIO context via blk_debugfs_lock(), assert
q->debugfs_mutex in __blk_trace_remove() and __blk_trace_startstop(), and
introduce blk_trace_setup_abort() to clean up only while the disk remains
live and q->blk_trace still matches.

Fixes: dd7de3704af9 ("block: fix blktrace debugfs entries leakage")
Fixes: 6f8191fdf41d ("block: simplify disk shutdown")
Fixes: b769a2f409e7 ("blktrace: move copy_[to|from]_user() out of ->debug=
fs_lock")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 kernel/trace/blktrace.c | 49 ++++++++++++++++++++++++++++++++++++-----
 1 file changed, 44 insertions(+), 5 deletions(-)

diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
index e7acdaf33f85..4dd6ccc625d7 100644
--- a/kernel/trace/blktrace.c
+++ b/kernel/trace/blktrace.c
@@ -561,6 +561,8 @@ static int __blk_trace_remove(struct request_queue *q=
)
 {
 	struct blk_trace *bt;
=20
+	lockdep_assert_held(&q->debugfs_mutex);
+
 	bt =3D rcu_replace_pointer(q->blk_trace, NULL,
 				 lockdep_is_held(&q->debugfs_mutex));
 	if (!bt)
@@ -678,6 +680,9 @@ static struct blk_trace *blk_trace_setup_prepare(stru=
ct request_queue *q,
=20
 	lockdep_assert_held(&q->debugfs_mutex);
=20
+	if (bdev && !disk_live(bdev->bd_disk))
+		return ERR_PTR(-ENODEV);
+
 	/*
 	 * bdev can be NULL, as with scsi-generic, this is a helpful as
 	 * we can be.
@@ -778,6 +783,20 @@ static void blk_trace_setup_finalize(struct request_=
queue *q,
 	get_probe_ref();
 }
=20
+static void blk_trace_setup_abort(struct request_queue *q,
+				  struct block_device *bdev,
+				  struct blk_trace *bt)
+{
+	unsigned int memflags;
+
+	memflags =3D blk_debugfs_lock(q);
+	if ((!bdev || disk_live(bdev->bd_disk)) &&
+	    rcu_dereference_protected(q->blk_trace,
+				      lockdep_is_held(&q->debugfs_mutex)) =3D=3D bt)
+		__blk_trace_remove(q);
+	blk_debugfs_unlock(q, memflags);
+}
+
 int blk_trace_setup(struct request_queue *q, char *name, dev_t dev,
 		    struct block_device *bdev,
 		    char __user *arg)
@@ -816,7 +835,7 @@ int blk_trace_setup(struct request_queue *q, char *na=
me, dev_t dev,
 	blk_debugfs_unlock(q, memflags);
=20
 	if (copy_to_user(arg, &buts, sizeof(buts))) {
-		blk_trace_remove(q);
+		blk_trace_setup_abort(q, bdev, bt);
 		return -EFAULT;
 	}
 	return 0;
@@ -850,7 +869,7 @@ static int blk_trace_setup2(struct request_queue *q, =
char *name, dev_t dev,
 	blk_debugfs_unlock(q, memflags);
=20
 	if (copy_to_user(arg, &buts2, sizeof(buts2))) {
-		blk_trace_remove(q);
+		blk_trace_setup_abort(q, bdev, bt);
 		return -EFAULT;
 	}
 	return 0;
@@ -892,7 +911,7 @@ static int compat_blk_trace_setup(struct request_queu=
e *q, char *name,
 	blk_debugfs_unlock(q, memflags);
=20
 	if (copy_to_user(arg, &buts2.name, ARRAY_SIZE(buts2.name))) {
-		blk_trace_remove(q);
+		blk_trace_setup_abort(q, bdev, bt);
 		return -EFAULT;
 	}
=20
@@ -904,6 +923,8 @@ static int __blk_trace_startstop(struct request_queue=
 *q, int start)
 {
 	struct blk_trace *bt;
=20
+	lockdep_assert_held(&q->debugfs_mutex);
+
 	bt =3D rcu_dereference_protected(q->blk_trace,
 				       lockdep_is_held(&q->debugfs_mutex));
 	if (bt =3D=3D NULL)
@@ -943,9 +964,13 @@ EXPORT_SYMBOL_GPL(blk_trace_startstop);
 int blk_trace_ioctl(struct block_device *bdev, unsigned cmd, char __user=
 *arg)
 {
 	struct request_queue *q =3D bdev_get_queue(bdev);
+	unsigned int memflags;
 	int ret, start =3D 0;
 	char b[BDEVNAME_SIZE];
=20
+	if (!disk_live(bdev->bd_disk))
+		return -ENODEV;
+
 	switch (cmd) {
 	case BLKTRACESETUP2:
 		snprintf(b, sizeof(b), "%pg", bdev);
@@ -965,10 +990,20 @@ int blk_trace_ioctl(struct block_device *bdev, unsi=
gned cmd, char __user *arg)
 		start =3D 1;
 		fallthrough;
 	case BLKTRACESTOP:
-		ret =3D blk_trace_startstop(q, start);
+		blk_debugfs_lock_nomemsave(q);
+		if (disk_live(bdev->bd_disk))
+			ret =3D __blk_trace_startstop(q, start);
+		else
+			ret =3D -ENODEV;
+		blk_debugfs_unlock_nomemrestore(q);
 		break;
 	case BLKTRACETEARDOWN:
-		ret =3D blk_trace_remove(q);
+		memflags =3D blk_debugfs_lock(q);
+		if (disk_live(bdev->bd_disk))
+			ret =3D __blk_trace_remove(q);
+		else
+			ret =3D -ENODEV;
+		blk_debugfs_unlock(q, memflags);
 		break;
 	default:
 		ret =3D -ENOTTY;
@@ -2162,6 +2197,10 @@ static ssize_t sysfs_blk_trace_attr_store(struct d=
evice *dev,
 	}
=20
 	memflags =3D blk_debugfs_lock(q);
+	if (!disk_live(bdev->bd_disk)) {
+		ret =3D -ENODEV;
+		goto out_unlock_bdev;
+	}
=20
 	bt =3D rcu_dereference_protected(q->blk_trace,
 				       lockdep_is_held(&q->debugfs_mutex));
