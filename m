Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147837;
	b=gtO1vha4F25rhSyY4xf8yLh0UK334hxdZLuqrgFpd6RnSbAPnWPjpcpktWNwSXl/ZriH
	 A0tdCeXMnNUqlOuU6OgbBcsqJKGzWTr/R5JQYqWayRNF6EBodpNzCkPKifxXtH9gXQKeg
	 SflWJDxYi68va28B3nIm0FR/fpcxFUnlbkDxYEDNLpyV3Wd7/4MGtsde6+PG80kRdYLso
	 InorgNlGxTRwaD58EfbhmctZI3hFJyL3qQ+td60s/1uNYV6k/kTI30rHzx+g+Hws8qASs
	 NC1TXILSGVro95GWq9A+e70jPE/6aLG8THtTOiAp2cMFTzesCNoLmNHG079ihdLosoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ql4nUD2HjzDhzdQTWrOopk0fOcN2bJuVR0snvvBTqxU=;
	b=jDZyl4A4yrLbiezEkek3JJbvQzUSr51bYdaj+pFlK9Wc0BS3pI/ZHg9i2mRD6tIFvZGj
	 GiphMlVEQw+VbYAJ81QfHZSz8NxELAn8sokdEVf8QxFCKzOVYhfP6nCUtAFOUd+e7iA40
	 zIR88Cz5HcIkTUAqBLnkG876hmEFh+DkP597uGpncjlGTh5EFAZR8guzNg6YUCdZCuTIa
	 OQFB38CGvcpId7j04ZIUVXC2xWARMwgGnLaQ/kqVt65ddLDACacFBHx7+LWM97cYQ436F
	 Jo1HsMLqd/9FsOhqjQOZ4ZPBsLyVSaJKnUAkMhoMBBEbquq0Y+mGMN6PGC1mDU3uaxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Mz2i1oHi;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20BF606A31A
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 17:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C20BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Mz2i1oHi
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jf7rX3xpxzlfvqM;
	Tue,  1 Dec 2026 17:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796147833; x=1798739834; bh=ql4nU
	D2HjzDhzdQTWrOopk0fOcN2bJuVR0snvvBTqxU=; b=Mz2i1oHi3QcOi+CBQiNDB
	A8MsCalbxXE0c+prwxkHJ9WiqSCw2WPUsNN0Sofdi/LZBkf3WoxnXyRN6kQzhabb
	UVuAOfLWGneD1vDlaXPWx3oMuJwXVtwhwD2u7bXervoch7Q3A7tGZyKCLICZyCT9
	GUP9z0C5eO7mZ/hyZoqD3eaPgy6czXm5hWqNOgy3Og9iq3Wvtu20/7C8EfA5JdP5
	zhUoeHNMO8QGCDkveG/Is0/QGdqdgGMQG4mdHM9Knxf0ei7Xbr15fbxC/98bLfyt
	RFy37aXMBHA1i9AcD12F9rMRYcrkWdJryvCY0RbFKTeiU8/n3wYVmGlzpmSIX+5U
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id sMi2qgD-kbaA; Tue,  1 Dec 2026 17:57:13 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jf7rT0QR5zlfvqS;
	Tue,  1 Dec 2026 17:57:13 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Bart Van Assche <bvanassche@acm.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Hannes Reinecke <hare@suse.de>
Subject: [PATCH v2 3/3] mtip32xx: abort commands in flight on surprise removal
Date: Tue,  1 Dec 2026 09:56:11 -0800
Message-ID: <e52f91ad8baa88ebe97fb01430645fc1a76cdf85.1796147092.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796147092.git.bvanassche@acm.org>
References: <cover.1796147092.git.bvanassche@acm.org>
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

mtip_pci_remove() relies on blk_mark_disk_dead(), which only stops new
IO. del_gendisk() waits for the requests the driver still owns, and
nothing completes them for a removed device: the service thread exits as
soon as it sees MTIP_DDF_REMOVE_PENDING_BIT. The removal hangs.

Keep the service thread running until kthread_stop() after del_gendisk()
so it handles a removal seen while the disk is being deleted. Add
dd->sr_mutex and hold it across mtip_handle_surprise_removal() to
serialize the service thread against mtip_pci_remove(). In
mtip_pci_remove(), abort the commands in flight via
mtip_handle_surprise_removal() if MTIP_DDF_DEAD_BIT is already set, and
otherwise acquire and release dd->sr_mutex before calling del_gendisk()
to wait for any in-flight mtip_handle_surprise_removal() call that starte=
d
before MTIP_DDF_REMOVE_PENDING_BIT was set. Drop MTIP_PF_REBUILD_BIT once
removal is pending or mtip_ftl_rebuild_poll() returns <=3D 0 instead of
looping on it.

Fixes: e8b58ef09e84 ("mtip32xx: fix device removal")
Reported-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/block/mtip32xx/mtip32xx.c | 26 ++++++++++++++++++++------
 drivers/block/mtip32xx/mtip32xx.h |  1 +
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/block/mtip32xx/mtip32xx.c b/drivers/block/mtip32xx/m=
tip32xx.c
index 24cef62136f1..2b8a60e35d56 100644
--- a/drivers/block/mtip32xx/mtip32xx.c
+++ b/drivers/block/mtip32xx/mtip32xx.c
@@ -2459,7 +2459,10 @@ static bool mtip_queue_cmd(struct request *req, vo=
id *data)
=20
 static void mtip_handle_surprise_removal(struct driver_data *dd)
 {
-	bool removing =3D test_bit(MTIP_DDF_REMOVE_PENDING_BIT, &dd->dd_flag);
+	bool removing;
+
+	guard(mutex)(&dd->sr_mutex);
+	removing =3D test_bit(MTIP_DDF_REMOVE_PENDING_BIT, &dd->dd_flag);
=20
 	if (dd->queue) {
 		if (!removing)
@@ -2515,10 +2518,6 @@ static int mtip_service_thread(void *data)
 			test_bit(MTIP_PF_SVC_THD_STOP_BIT, &port->flags))
 			goto st_out;
=20
-		if (unlikely(test_bit(MTIP_DDF_REMOVE_PENDING_BIT,
-				&dd->dd_flag)))
-			goto st_out;
-
 		set_bit(MTIP_PF_SVC_THD_ACTIVE_BIT, &port->flags);
=20
 		if (test_and_clear_bit(MTIP_PF_SR_BIT, &port->flags)) {
@@ -2599,7 +2598,9 @@ static int mtip_service_thread(void *data)
 		}
=20
 		if (test_bit(MTIP_PF_REBUILD_BIT, &port->flags)) {
-			if (mtip_ftl_rebuild_poll(dd) =3D=3D 0)
+			if (test_bit(MTIP_DDF_REMOVE_PENDING_BIT,
+				     &dd->dd_flag) ||
+			    mtip_ftl_rebuild_poll(dd) <=3D 0)
 				clear_bit(MTIP_PF_REBUILD_BIT, &port->flags);
 		}
 	}
@@ -3769,6 +3770,7 @@ static int mtip_pci_probe(struct pci_dev *pdev,
 	if (!dd)
 		return -ENOMEM;
 	mutex_init(&dd->ioctl_mutex);
+	mutex_init(&dd->sr_mutex);
=20
 	/* Attach the private data to this PCI device.  */
 	pci_set_drvdata(pdev, dd);
@@ -3937,6 +3939,18 @@ static void mtip_pci_remove(struct pci_dev *pdev)
 	set_bit(MTIP_DDF_REMOVE_PENDING_BIT, &dd->dd_flag);
 	mutex_lock(&dd->ioctl_mutex);
=20
+	/*
+	 * Wait for any in-flight mtip_handle_surprise_removal() to complete
+	 * before del_gendisk() tears down the queue, and abort any remaining
+	 * requests if surprise removal was already detected.
+	 */
+	if (test_bit(MTIP_DDF_DEAD_BIT, &dd->dd_flag)) {
+		mtip_handle_surprise_removal(dd);
+	} else {
+		mutex_lock(&dd->sr_mutex);
+		mutex_unlock(&dd->sr_mutex);
+	}
+
 	if (test_bit(MTIP_DDF_INIT_DONE_BIT, &dd->dd_flag))
 		del_gendisk(dd->disk);
=20
diff --git a/drivers/block/mtip32xx/mtip32xx.h b/drivers/block/mtip32xx/m=
tip32xx.h
index 5bc86363a4c7..6e8ea053d0b2 100644
--- a/drivers/block/mtip32xx/mtip32xx.h
+++ b/drivers/block/mtip32xx/mtip32xx.h
@@ -439,6 +439,7 @@ struct driver_data {
=20
 	struct blk_mq_tag_set tags; /* blk_mq tags */
 	struct mutex ioctl_mutex;
+	struct mutex sr_mutex;
=20
 	struct mtip_port *port; /* Pointer to the port data structure. */
=20
