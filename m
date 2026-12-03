Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263283;
	b=qNiksWcMSVT8CFCzVZ8kH4X19iB7CCw6xTfGp7fMBmGAYcbATHzAM3CYLkx2S4fmZuZz
	 1fw43vmFWM4eC845Jzu+4RgR9an02zkxuvA4ezzZq+JzXAyY73vcO2LNby8t5XR37LO5N
	 ayYZ0lgzHSs/2H7QH6VC8r3ydI4aURF2rF36LcXj6cvg7hmyjSolAI0TE7b1SRIA4Rp+e
	 gpjBMey+G8E3BaL28BM50UOGHIfSyC7XhNGY2Dxf+jS/egFd8Bu2BBNQcWOY+KzOG6T8D
	 aDOSGF+x7PRZidAH1uKvP9417eTYqadUSV8IdRbZmtDa1greBG1hHjX/c7xBxmMIdvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=AEX/frsIpVzvzRzh0ln3qRInle0u5+SysUNhKShAVXA=;
	b=SOshgD/XM5IrhlagWVFdZTaDtTJlgRPKFnr2dACm9UempwrwQh+OPdXENPsghvykIkY0
	 giJUNyv7l6xOdI6OLh8C4III1P+gkorhgKkbReWAWXPWqUF3LZkwhgNoUwCKRbmptwfUJ
	 dsfFqXDYSuT8Db1vx8sUd3YqA5+MQZJwxOcSDbNHn1LvN7W9RqgNh3WbiUvKamRcLFEHj
	 VUfjRGUO+o1N/65qqhalP6KEKp8xQYd5sVLqGik7u8dcO5mdCTSOzaAeIV3TAISTcRPmS
	 EqeAiis2xK1fkD1ZfVDDjSafWsjw55Ha+MdFLGOWg6MA1qKJZy59bvKWdlW+VDxp9iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=WP9vNK9m;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF149606A32C
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF149606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=WP9vNK9m
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXf2Hyrzlfl6N;
	Thu,  3 Dec 2026 02:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263279; x=1798855280; bh=AEX/f
	rsIpVzvzRzh0ln3qRInle0u5+SysUNhKShAVXA=; b=WP9vNK9mpRGjtazXSBHvK
	u56Z+zH+8VhusNbiiBrHmYizt/tHucwELWVJNu5Eo5sHl7lAWimhNpy0BHplUx3I
	8/P9FiWV4+3VR6JcjBD0pWzf51s5bP/EebacoARJn8dNOKMtaWSAgTAcEk84xVPJ
	HjLlZWlCw9U8y+VacEXJYYT7sNTxJ3UT/qFYlxaFMzQRb0+7cfYlV2CmKIVe7jta
	0D5u6pAaahTfWcsKrDcHuPZn3sxTCJ/sL0DihtNDd89naYxZIdKvlsZMEqA5MVcX
	3v843JChohtOPCmhkOVxnbQFVCmRvl+lBsplbfAUrEX0xcsrSGyar3TK0gyRpkyo
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id ESPo9v-ItED0; Thu,  3 Dec 2026 02:01:19 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXZ5vwKzlfpMs;
	Thu,  3 Dec 2026 02:01:18 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 44/52] block: Annotate struct disk_events members with __guarded_by()
Date: Wed,  2 Dec 2026 18:00:07 -0800
Message-ID: <7f6b8fede9d294cd0ebb436df90b65a361f0f01c.1796261587.git.bvanassche@acm.org>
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

Annotate the block, pending and clearing members of struct disk_events
with __guarded_by(&lock). The block counter is protected by the
spinlock rather than by block_mutex since __disk_unblock_events()
modifies it without holding block_mutex. Move the member comments above
the members to keep the lines short.

Use scoped_guard(spinlock_init) to initialize ev->block, wrap the
existing lockless read of ev->clearing in disk_clear_events() with
data_race(READ_ONCE(...)), and wrap passing &ev->clearing to
disk_check_events() and reading ev->block during teardown with
context_unsafe(). This lets Clang's context analysis verify that the
annotated members are only accessed with ev->lock held. No functional
change.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/disk-events.c | 34 +++++++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/block/disk-events.c b/block/disk-events.c
index ce31d62f6bbc..dc9098a95a10 100644
--- a/block/disk-events.c
+++ b/block/disk-events.c
@@ -13,9 +13,12 @@ struct disk_events {
 	spinlock_t		lock;
=20
 	struct mutex		block_mutex;	/* protects blocking */
-	int			block;		/* event blocking depth */
-	unsigned int		pending;	/* events already sent out */
-	unsigned int		clearing;	/* events being cleared */
+	/* event blocking depth */
+	int			block __guarded_by(&lock);
+	/* events already sent out */
+	unsigned int		pending __guarded_by(&lock);
+	/* events being cleared */
+	unsigned int		clearing __guarded_by(&lock);
=20
 	long			poll_msecs;	/* interval, -1 for default */
 	struct delayed_work	dwork;
@@ -250,7 +253,8 @@ static unsigned int disk_clear_events(struct gendisk =
*disk, unsigned int mask)
 	 * if ev->clearing is not 0, the disk_flush_events got called in the
 	 * middle of this function, so we want to run the workfn without delay.
 	 */
-	__disk_unblock_events(disk, ev->clearing ? true : false);
+	/* Lockless read. */
+	__disk_unblock_events(disk, data_race(READ_ONCE(ev->clearing)));
=20
 	/* then, fetch and clear pending events */
 	spin_lock_irq(&ev->lock);
@@ -310,7 +314,11 @@ static void disk_events_workfn(struct work_struct *w=
ork)
 	struct delayed_work *dwork =3D to_delayed_work(work);
 	struct disk_events *ev =3D container_of(dwork, struct disk_events, dwor=
k);
=20
-	disk_check_events(ev, &ev->clearing);
+	/*
+	 * disk_check_events() reads *clearing_ptr locklessly before calling
+	 * ->check_events() and clears *clearing_ptr under ev->lock.
+	 */
+	disk_check_events(ev, context_unsafe(&ev->clearing));
 }
=20
 /*
@@ -445,9 +453,9 @@ int disk_alloc_events(struct gendisk *disk)
=20
 	INIT_LIST_HEAD(&ev->node);
 	ev->disk =3D disk;
-	spin_lock_init(&ev->lock);
 	mutex_init(&ev->block_mutex);
-	ev->block =3D 1;
+	scoped_guard(spinlock_init, &ev->lock)
+		ev->block =3D 1;
 	ev->poll_msecs =3D -1;
 	INIT_DELAYED_WORK(&ev->dwork, disk_events_workfn);
=20
@@ -484,7 +492,15 @@ void disk_del_events(struct gendisk *disk)
=20
 void disk_release_events(struct gendisk *disk)
 {
-	/* the block count should be 1 from disk_del_events() */
-	WARN_ON_ONCE(disk->ev && disk->ev->block !=3D 1);
+	if (disk->ev) {
+		/*
+		 * The block count should be 1 from disk_del_events() and no
+		 * other context can access disk->ev once it is about to be
+		 * freed.
+		 */
+		int block =3D context_unsafe(disk->ev->block);
+
+		WARN_ON_ONCE(block !=3D 1);
+	}
 	kfree(disk->ev);
 }
