Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466068;
	b=D9hDX5tDhBh3b9yqudafHWa84HiZmhzp6z0hjyWZEy8ks2qSSEuJ0Fwy+c97gZOWVZwH
	 zBAsVrM5qBouG13Enu7rSBcFbbWUNW86fSzCY/kFK4kEAiYUjXv60PKM7+h2AKpsmNUvY
	 zkwb8mq1hFaFb7LexKsw4BGxOzMLeD4IrnnsFkSgvpjrR9gZUMLOqNUV7wtr0HXg1Rljm
	 SgeIDla2u0bf6IXEtgny7J0O8a6qjTvBxyTkJn8n5Ya4mHXfU3lSZSQQFObNkD7QU6wOv
	 BXlGammaxL/YRLjagRK+TMrlQ9Hvo4pdKNUIsnTWqC0LWnlWtY8utFuPGILPQ58M8kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ue6T+TXhmEux1A1rn1Co1bupJ/7+TYeQsfgZIJ/YJY4=;
	b=JKWAfd3HYZ+THuqNboBrqLbWd75ljhfmBM0TMTEQ5STipPNL+LSEnr8irKDBQj6u1d5t
	 k/QecLA8agoA5UZE97npHFoe/0plhjcgd0SBzuoaKlJ48mRzS7Ff2aZ7JBPg6mOWuQkiG
	 FQmUn8tIKmz4ukcjQucIw4PXicGAupZwikcmGu9kMe+Gh67OqHtJlSE5+wNq7njcvfSjm
	 FvESiluGziGdcg+wDnf2BRcXz92HhOEzOdNQagRl0GaO4mTQPQNPhmZRWy8IfpsnkRSi/
	 A52s2STiHrJ+khfzj6V9e+ViyvXtmnggIEgLbSMfDZLp5aGSRp+toSdz358JDCjUXeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfrmeqU1;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE182606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE182606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfrmeqU1
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-58b241fef78so2546643b6e.2
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466067; x=1799070867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ue6T+TXhmEux1A1rn1Co1bupJ/7+TYeQsfgZIJ/YJY4=;
        b=WfrmeqU1p6xsl3bab6Rl5KjtwA+M1NK/LVd6MbOfswOX97IZPwp3LGS7EmbGK/l+F2
         Y+UROBXi10hvUzq4kc4PIXE0tSZfu+M2vavGCA0oyCp/QcoLKIF6P8rYKqZOymWo4vJF
         Z0VyKZSQlM75z5bD+ivgkCqjZmMwAjdQk9ONEXEHF+XMyognHUvV9o2zndQSekVbTT3R
         t/JACnmlM5Y9XSg2s2iby5Azd1tIzMeRnG9gSc3l6Do6osA7UCXM/5YYoey6esPChtg0
         Xxi3FyAw52iyJY0UlpSDY4d/St+LgVAKxaCmbeE54E/9NXFTOWJfo9knLFBoWg/00TcD
         d78g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466067; x=1799070867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ue6T+TXhmEux1A1rn1Co1bupJ/7+TYeQsfgZIJ/YJY4=;
        b=LsgWMqQZl4JTUM2ZGjYIVT/HlqpCcJ6b9DXU5BGDCECKKPGjrRy/acShihDqtTbMoP
         VNlUdh2DPdY0mGhThBjT6ZcDE6LYiqxBWrrHXwQcvMOd41zvx3C1zEJZXmZtxrh245WI
         PC5VElYQYeOgZl4sip3vk/GU+i9ByXNs45pDvPsuiYDNfojUXlGW+6gg9zCw2NEn8DP6
         KtW+K/uCMMe1BidMcD9QT79MbFqTdEGrWkXejDk6bScKW5aDl70vCuulH3m/U46isXLB
         U6ZJ2253cYs/tunTVvked9XQ6vQT5vmEiKq9TDHVOEdKIqkG0Y9rKcpJvgZdBwfSGtNV
         Uv3A==
X-Forwarded-Encrypted: i=1; AL+hErGM/TIlw6HMRMLOu2x4AJCoVeIa2tWjvE2RTO3cR4v9vwUDqaSVOHo1f4Qzago6b6zMSO44VJmjNz3hlQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEiz46cj1CJmSBLC28YkYtC9+rrA7HvgZ0kgywIrshxjbrXC7Gg
	8SeGSbXROKdTXxyd3NBk2KTejxiupoMhqPyokRJoN2p94zmWzKUIN4fUKpFQKxhksas=
X-Gm-Gg: AZFdTZdttTvbcq2BZkN5vJGfdusAyds8g3577G8ISTqebXWItmqTmnHXkW01+RNLwGU
	zWhwbT4nC0Y6eZEsfkCrDgCeonckXhRF3YkiOcZ2VTh4/UA7bVVe5hCkZKMTsXX7JWW4r6ASHAh
	KCvhJ/0sP4yK3fIGA8Zp9feHrhofNn9/aZ1X8a4i4RSHYFRpUCsWyJDlmt7D6j/ZUgXUHOb3w+t
	KBwj0vmZfUv+2lqHZGT5epcd8K8wGd1qYnUIT4GusfcMf+S767FBjGXTykQrtCKQ8ywK2pi45BC
	Zzvx6AA5tug/W554yf0eIupPCjjnU7a0B8wD5oB/WPDAK6UUrbrGD9jjTaxkDkA7zqcSU4x1I8Z
	kBrPByluGyaxZku5VpNiYGwtUBoSGiwttoydIPe22v5l4rKAhbnJ4mkOu8B9IcC2GFwWh2vooDj
	L22bo2WiewXIYuZ51hIav3G9tw0ZQU5vfahA8G+NxK1KpynrLO9WuzBvVq1QRMYJMvi2qaigq2h
	Vbix2Y85T/izXNFjc4FKRdMf/kpXgxSh9fCrPpGfhwk8HTRH9wVDW86jbJdzzGVUro5KXlXGEhO
	GmDk/QZEB+oDTCbAhi5EyUv2ZiXAqcziegoMMp5lyD/WttvFj4Cd19cOzNoNgpzjrtLoRAwI5vP
	Q/NGh6RKoTjlUkFKUiOwnugIuqJI0DFxfzdjgg/t2reHrmV8XcXlEu0KXsbEqLaKVlCLklHiwtb
	e/QYHthoXjkyRk+S20QV6IBraADZKbN4gX7/v1X0c=
X-Received: by 2002:a05:6808:538d:b0:587:322c:e3ea with SMTP id 5614622812f47-5899d7b2028mr14808147b6e.13.1798466066662;
        Mon, 28 Dec 2026 05:54:26 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:26 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Josef Bacik <josef@toxicpanda.com>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 10/15] ublk: refuse to go live after an io command was canceled
Date: Mon, 28 Dec 2026 21:53:18 +0800
Message-ID: <20261228135323.3014430-11-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 7bf71ecab1c225d4f7d0717ec482638a03527be2 ]

Since commit "ublk: keep a canceled FETCH round canceling until the
server is gone", a device whose FETCH round saw a cancel keeps its
queues canceling until the server goes away, but START_DEV and
END_USER_RECOVERY still bring it up. Without UBLK_F_USER_RECOVERY, or
with UBLK_F_USER_RECOVERY_FAIL_IO, every request of the new disk fails.
With UBLK_F_USER_RECOVERY, requests are requeued and never kicked: after
START_DEV the partition scan hangs under disk->open_mutex, and after
END_USER_RECOVERY every read parks while the command returned 0. The
server cannot fetch the canceled commands again, so the device can't
serve I/O until it restarts anyway.

Return -EBUSY from START_DEV and END_USER_RECOVERY while ub->canceling
is set. In ublk_ctrl_start_dev() check it and publish ub->ub_disk in one
cancel_mutex section, and have ublk_start_cancel() read the disk in its
cancel_mutex section. Today ublk_start_cancel() samples the disk before
taking the mutex, so a server dying during its own START_DEV can mark
the queues without quiescing a disk START_DEV published in between, with
its first I/O past the canceling check. Now either START_DEV sees the
cancel, or the cancel sees the disk and quiesces it before marking. The
END_USER_RECOVERY check is best effort: the disk exists there, and a
cancel after it is the ordinary death of the new server, which
ublk_start_cancel() handles by quiescing and marking.

[ Ming: 6.12.y has no cancel_mutex or ub->canceling: check the flag of
  every queue, and publish the disk under ub->lock, which
  ublk_abort_requests() already takes to read the disk and mark the queue.
  In the documentation, a device which START_DEV refused has to be
  deleted, because 6.12.y does not reset the queues when /dev/ublkc* is
  closed. ]

Assisted-by: LLM
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20261011063555.1142277-9-tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 Documentation/block/ublk.rst |  9 +++++++--
 drivers/block/ublk_drv.c     | 34 +++++++++++++++++++++++++++++++++-
 2 files changed, 40 insertions(+), 3 deletions(-)

diff --git a/Documentation/block/ublk.rst b/Documentation/block/ublk.rst
index ff74b3ec4a98..ba4b3dc11cc1 100644
--- a/Documentation/block/ublk.rst
+++ b/Documentation/block/ublk.rst
@@ -118,7 +118,10 @@ managing and controlling ublk devices with help of several control commands:
   After the server prepares userspace resources (such as creating per-queue
   pthread & io_uring for handling ublk IO), this command is sent to the
   driver for allocating & exposing ``/dev/ublkb*``. Parameters set via
-  ``UBLK_CMD_SET_PARAMS`` are applied for creating the device.
+  ``UBLK_CMD_SET_PARAMS`` are applied for creating the device. Once all
+  queues are ready, the command fails with ``-EBUSY`` if an I/O command
+  fetched by the server was canceled, because its io_uring is gone. The
+  server can't fetch it again, and the device has to be deleted.
 
 - ``UBLK_CMD_STOP_DEV``
 
@@ -195,7 +198,9 @@ managing and controlling ublk devices with help of several control commands:
   command is accepted after ublk device is quiesced and a new process has
   opened ``/dev/ublkc*`` and get all ublk queues be ready. When this command
   returns, ublk device is unquiesced and new I/O requests are passed to the
-  new process.
+  new process. It fails with ``-EBUSY`` if an I/O command of the new
+  process was canceled already. The recovery can be started over once the
+  new process has exited.
 
 - user recovery feature description
 
diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index b4c558479948..d78541104f91 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2441,6 +2441,16 @@ static struct ublk_device *ublk_get_device_from_id(int idx)
 	return ub;
 }
 
+static bool ublk_dev_canceling(struct ublk_device *ub)
+{
+	int i;
+
+	for (i = 0; i < ub->dev_info.nr_hw_queues; i++)
+		if (ublk_get_queue(ub, i)->canceling)
+			return true;
+	return false;
+}
+
 static int ublk_ctrl_start_dev(struct ublk_device *ub, struct io_uring_cmd *cmd)
 {
 	const struct ublksrv_ctrl_cmd *header = io_uring_sqe_cmd(cmd->sqe);
@@ -2459,6 +2469,7 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub, struct io_uring_cmd *cmd)
 		.dma_alignment		= 3,
 	};
 	struct gendisk *disk;
+	bool canceled;
 	int ret = -EINVAL;
 
 	if (ublksrv_pid <= 0)
@@ -2516,8 +2527,23 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub, struct io_uring_cmd *cmd)
 	disk->fops = &ub_fops;
 	disk->private_data = ub;
 
+	/*
+	 * A canceled command can't be fetched again, don't bring up a disk
+	 * over it.  Check and publish the disk in one ub->lock section:
+	 * either this sees ->canceling, or ublk_abort_requests() sees the
+	 * disk and quiesces it before marking the queue.
+	 */
+	spin_lock(&ub->lock);
+	canceled = ublk_dev_canceling(ub);
+	if (!canceled)
+		ub->ub_disk = disk;
+	spin_unlock(&ub->lock);
+	if (canceled) {
+		put_disk(disk);
+		ret = -EBUSY;
+		goto out_unlock;
+	}
 	ub->dev_info.ublksrv_pid = ublksrv_pid;
-	ub->ub_disk = disk;
 
 	ublk_apply_params(ub);
 
@@ -3050,6 +3076,12 @@ static int ublk_ctrl_end_recovery(struct ublk_device *ub,
 		ret = -EBUSY;
 		goto out_unlock;
 	}
+
+	/* as in ublk_ctrl_start_dev(), but best effort: the disk exists here */
+	if (ublk_dev_canceling(ub)) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
 	ub->dev_info.ublksrv_pid = ublksrv_pid;
 	pr_devel("%s: new ublksrv_pid %d, dev id %d\n",
 			__func__, ublksrv_pid, header->dev_id);
-- 
2.56.1

