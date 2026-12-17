Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540840;
	b=oAuFG6+uQpXX+aXPcuKGrfIMIOL7aAxGuNqEsoY3p2j5Gu+8pR0A5LJbki2uPIWA2NkL
	 DCvvXRuMGfrlNqGCa6JZc7gdv89hth6u4ylRgxET7hsgrhkmnUPIEiZ94Xsuf9Yx8onGG
	 b2P0ywohJCQXB34fXNwb00WNzl73tIRcStOqRDaeYVgpLhqJpIvp2xaC4ifbZef/xvbJg
	 CyR8nSzO49jb5rf7I+8DGiX6M1Tx+Xa6hoJQUJQ3etrc+nYm7F0h4v4C7iYjcYzdypYUy
	 M/FZMa1lvoX2tIJxEq9Rf6AwoVl9SZDOQyEOzraoBaGC6jGeXv2mx+kz4SfbWzUqpKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=pQtSgVanWAn7m6/TFmKQ8qF0QRG/Qa0hh4uzBHzKDxg=;
	b=p/B3UqsDAEHNXKgryURWYLGJelY1AcIjXVrdFBwSRhgTOYDO+u2QQC4DkZ37XQGZ9f0P
	 9jBS7qXQ1CYm98crLb6a3BtRsTKpEatw/AgHDjrgIm8C5iNYQpyLY+dNTn1PPNbb3NOOc
	 Of7JT0xYAj6DxM40JE31s6bDRfVV23DShzy/v4csBmK3V2AAnEM9+i8c6FQVOlqwim7QE
	 Rp33q5gGVF/FZwsRtSul7VM7hx/5J699AxmwzHQS6XDhU2V79VFoiJiu2CGCdHgicNqTt
	 rDd3CDcIjTdQgNXQ/t3sX+w2Z3wRGPIwVYJnX2Ex7/73WW3F8xqiwsISvpc+0LZyJfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Eyajkmg4;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEFD606A31D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Eyajkmg4
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jr3136w1MzlfhPN;
	Thu, 17 Dec 2026 20:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797540832; x=1800132833; bh=pQtSg
	VanWAn7m6/TFmKQ8qF0QRG/Qa0hh4uzBHzKDxg=; b=Eyajkmg4tnif9+bIwySfe
	nwYJo5kVdIGRCkaS674c7zlcF724w19znIX/DFtV7LzlGTCMesXiMxLAcaS91cFI
	IX+bRl+thYcDkrZMOJH1SiX6G27p/aWoWKvnWYCwiiAOn5T7l2aWNddvo4+A6qpk
	rcT3BmQ4Ny3ajS3VjCMCV2Rqjy68t5gHtJjv8/BNOWM5kXdu2nxKOtdZ8FurcE5V
	dovqdSAEPgr5Liu2jARxfZTXmwAm5yhHk3gV3lQBX/37oaAtJ8m+9AKNxyee1xBO
	cOBQgKcXlnTKK6D/J+50Te3uLB2jb0tJh3yxoepXS0TkrURhLFUKaE74tar9avtM
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id lsZUF5RUH6mE; Thu, 17 Dec 2026 20:53:52 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jr30w4L7Wzlfvpy;
	Thu, 17 Dec 2026 20:53:52 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>
Subject: [PATCH 2/8] scsi: core: Protect concurrent q->disk readers with RCU
Date: Thu, 17 Dec 2026 12:53:14 -0800
Message-ID: <1af5bcd203b33ce78da77a7e55826609bb25188a.1797540420.git.bvanassche@acm.org>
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

For shared request_queues (such as SCSI sd/sr with sg/bsg), passthrough
requests, command logging, and completions can access req->q->disk
concurrently with disk_release() clearing q->disk and tearing down the
gendisk.

Protect q->disk readers in scsi_end_request(), scsi_logging.c
(scmd_name(), scmd_format_header(), and scsi_print_sense()), and
scmd_dbg() (compiled directly to sdev_dbg() when dynamic/debug printing
is disabled) using rcu_read_lock() and READ_ONCE().

Fixes: f3fa33acca9f ("block: remove the ->rq_disk field in struct request=
")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/scsi/scsi_lib.c     |  7 ++++--
 drivers/scsi/scsi_logging.c | 45 +++++++++++++++++++++++++++----------
 include/scsi/scsi_device.h  | 25 ++++++++++++++++++---
 3 files changed, 60 insertions(+), 17 deletions(-)

diff --git a/drivers/scsi/scsi_lib.c b/drivers/scsi/scsi_lib.c
index 3d9ef83d3d10..8eee09dad78f 100644
--- a/drivers/scsi/scsi_lib.c
+++ b/drivers/scsi/scsi_lib.c
@@ -671,8 +671,11 @@ static bool scsi_end_request(struct request *req, bl=
k_status_t error,
 	if (blk_update_request(req, error, bytes))
 		return true;
=20
-	if (q->limits.features & BLK_FEAT_ADD_RANDOM)
-		add_disk_randomness(req->q->disk);
+	if (q->limits.features & BLK_FEAT_ADD_RANDOM) {
+		rcu_read_lock();
+		add_disk_randomness(READ_ONCE(req->q->disk));
+		rcu_read_unlock();
+	}
=20
 	WARN_ON_ONCE(!blk_rq_is_passthrough(req) &&
 		     !(cmd->flags & SCMD_INITIALIZED));
diff --git a/drivers/scsi/scsi_logging.c b/drivers/scsi/scsi_logging.c
index 0a9a2f7c1966..1f944e61b9b2 100644
--- a/drivers/scsi/scsi_logging.c
+++ b/drivers/scsi/scsi_logging.c
@@ -8,6 +8,7 @@
=20
 #include <linux/kernel.h>
 #include <linux/atomic.h>
+#include <linux/rcupdate.h>
=20
 #include <scsi/scsi.h>
 #include <scsi/scsi_cmnd.h>
@@ -29,10 +30,12 @@ static void scsi_log_release_buffer(char *bufptr)
 static inline const char *scmd_name(struct scsi_cmnd *scmd)
 {
 	const struct request *rq =3D scsi_cmd_to_rq(scmd);
+	const struct gendisk *disk;
=20
-	if (!rq->q || !rq->q->disk)
+	if (!rq->q)
 		return NULL;
-	return rq->q->disk->disk_name;
+	disk =3D READ_ONCE(rq->q->disk);
+	return disk ? disk->disk_name : NULL;
 }
=20
 static size_t sdev_format_header(char *logbuf, size_t logbuf_len,
@@ -53,6 +56,18 @@ static size_t sdev_format_header(char *logbuf, size_t =
logbuf_len,
 	return off;
 }
=20
+static size_t scmd_format_header(char *logbuf, size_t logbuf_len,
+				 struct scsi_cmnd *scmd)
+{
+	size_t off;
+
+	rcu_read_lock();
+	off =3D sdev_format_header(logbuf, logbuf_len, scmd_name(scmd),
+				 scsi_cmd_to_rq(scmd)->tag);
+	rcu_read_unlock();
+	return off;
+}
+
 void sdev_prefix_printk(const char *level, const struct scsi_device *sde=
v,
 			const char *name, const char *fmt, ...)
 {
@@ -93,8 +108,7 @@ void scmd_printk(const char *level, struct scsi_cmnd *=
scmd, const char *fmt,
 	logbuf =3D scsi_log_reserve_buffer(&logbuf_len);
 	if (!logbuf)
 		return;
-	off =3D sdev_format_header(logbuf, logbuf_len, scmd_name(scmd),
-				 scsi_cmd_to_rq(scmd)->tag);
+	off =3D scmd_format_header(logbuf, logbuf_len, scmd);
 	if (off < logbuf_len) {
 		va_start(args, fmt);
 		off +=3D vscnprintf(logbuf + off, logbuf_len - off, fmt, args);
@@ -187,8 +201,7 @@ void scsi_print_command(struct scsi_cmnd *cmd)
 	if (!logbuf)
 		return;
=20
-	off =3D sdev_format_header(logbuf, logbuf_len,
-				 scmd_name(cmd), scsi_cmd_to_rq(cmd)->tag);
+	off =3D scmd_format_header(logbuf, logbuf_len, cmd);
 	if (off >=3D logbuf_len)
 		goto out_printk;
 	off +=3D scnprintf(logbuf + off, logbuf_len - off, "CDB: ");
@@ -208,9 +221,7 @@ void scsi_print_command(struct scsi_cmnd *cmd)
 		for (k =3D 0; k < cmd->cmd_len; k +=3D 16) {
 			size_t linelen =3D min(cmd->cmd_len - k, 16);
=20
-			off =3D sdev_format_header(logbuf, logbuf_len,
-						 scmd_name(cmd),
-						 scsi_cmd_to_rq(cmd)->tag);
+			off =3D scmd_format_header(logbuf, logbuf_len, cmd);
 			if (!WARN_ON(off > logbuf_len - 58)) {
 				off +=3D scnprintf(logbuf + off, logbuf_len - off,
 						 "CDB[%02x]: ", k);
@@ -375,7 +386,18 @@ EXPORT_SYMBOL(__scsi_print_sense);
 /* Normalize and print sense buffer in SCSI command */
 void scsi_print_sense(struct scsi_cmnd *cmd)
 {
-	scsi_log_print_sense(cmd->device, scmd_name(cmd),
+	char disk_name[DISK_NAME_LEN];
+	const char *name;
+
+	rcu_read_lock();
+	name =3D scmd_name(cmd);
+	if (name)
+		strscpy(disk_name, name, sizeof(disk_name));
+	else
+		disk_name[0] =3D '\0';
+	rcu_read_unlock();
+
+	scsi_log_print_sense(cmd->device, disk_name[0] ? disk_name : NULL,
 			     scsi_cmd_to_rq(cmd)->tag, cmd->sense_buffer,
 			     SCSI_SENSE_BUFFERSIZE);
 }
@@ -393,8 +415,7 @@ void scsi_print_result(struct scsi_cmnd *cmd, const c=
har *msg, int disposition)
 	if (!logbuf)
 		return;
=20
-	off =3D sdev_format_header(logbuf, logbuf_len, scmd_name(cmd),
-				 scsi_cmd_to_rq(cmd)->tag);
+	off =3D scmd_format_header(logbuf, logbuf_len, cmd);
=20
 	if (off >=3D logbuf_len)
 		goto out_printk;
diff --git a/include/scsi/scsi_device.h b/include/scsi/scsi_device.h
index e6fd6bc30644..2ad0c0ea5f7b 100644
--- a/include/scsi/scsi_device.h
+++ b/include/scsi/scsi_device.h
@@ -3,6 +3,7 @@
 #define _SCSI_SCSI_DEVICE_H
=20
 #include <linux/list.h>
+#include <linux/rcupdate.h>
 #include <linux/spinlock.h>
 #include <linux/workqueue.h>
 #include <linux/blk-mq.h>
@@ -323,16 +324,34 @@ sdev_prefix_printk(const char *, const struct scsi_=
device *, const char *,
 __printf(3, 4) void scmd_printk(const char *, struct scsi_cmnd *, const =
char *,
 				...);
=20
+#if defined(CONFIG_DYNAMIC_DEBUG) || \
+	(defined(CONFIG_DYNAMIC_DEBUG_CORE) && defined(DYNAMIC_DEBUG_MODULE)) |=
| \
+	defined(DEBUG)
 #define scmd_dbg(scmd, fmt, a...)					\
 	do {								\
 		struct request *__rq =3D scsi_cmd_to_rq((scmd));		\
+		struct request_queue *__q =3D __rq->q;			\
+		struct gendisk *__disk;					\
 									\
-		if (__rq->q->disk)					\
+		rcu_read_lock();					\
+		__disk =3D READ_ONCE(__q->disk);				\
+		if (__disk) {						\
+			char __name[DISK_NAME_LEN];			\
+									\
+			strscpy(__name, __disk->disk_name,		\
+				sizeof(__name));			\
+			rcu_read_unlock();				\
 			sdev_dbg((scmd)->device, "[%s] " fmt,		\
-				 __rq->q->disk->disk_name, ##a);	\
-		else							\
+				 __name, ##a);				\
+		} else {						\
+			rcu_read_unlock();				\
 			sdev_dbg((scmd)->device, fmt, ##a);		\
+		}							\
 	} while (0)
+#else
+#define scmd_dbg(scmd, fmt, a...)					\
+	sdev_dbg((scmd)->device, fmt, ##a)
+#endif
=20
 enum scsi_target_state {
 	STARGET_CREATED =3D 1,
