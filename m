Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133738;
	b=bGzJneniZ1fTq6WC+BH3uZzET7BqGtg7TZnydJQ7t2NUS/qdF2QTSKppD/mhrIT9AW9f
	 OOnNBwhU+7JbNyoex50YGu1QMjf+GBsgG5XZEVQpIyF9j8BJwJPWMculBtpxczCdcVf+x
	 4EzgaxglVviFxTtsJH6qbBQyJQo4DBREDi4g4PP6I5ebjzRdS8t7Bae4tVWqmMBOS8HpJ
	 9+OEYVBu8LvWsDoF5lMdl688pXaV942nZPw4v3NsLtiFxQ3HXeDs/gwrDE19oCa98sw7I
	 vqrZaIp7+jUqiL6EhXceAooeLK7iJDjj+RfivMOHWpuGWGPPTCsBPW16WNZyimW2q2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qPQtKjwSPQWKeIuB2TcwcNpQgGAVXLH7gtC+FFxXGfE=;
	b=3MpyuL7f/LWqxxQIh3ucm65y4cv3l2djomudgOAFQbxxdLrUBoBsy0P8SWj8IKWfEXjN
	 sP1kr3fkM5e6HxFe2Y19qycmvMg9g+ZwriaepZOXZ53mBV1bbi/EWNBROheuh00fQYjim
	 tdV/UaEqEe7D9wfUULWMWyd+84Ut0G9qUCxFD4yB7sNKWCdIHRttE4oPwXpZEfxWgEtqu
	 K+IA139Gudt3Reum5FXax7RvZ1Rf01n1AzGdtT6skmY6iyKLP1rh/QFD3KB6MH1FKYm4i
	 sgmLNbH51/ZgywBbspZ8oW/MTro01SGM8s6gS0ta2sV9se4okaZVr18x2nWwTLVH2ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="tKN/+PMF";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4371606A31D
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 03:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4371606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tKN/+PMF
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1214574a91.3
        for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 19:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1797133735; x=1797738535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qPQtKjwSPQWKeIuB2TcwcNpQgGAVXLH7gtC+FFxXGfE=;
        b=tKN/+PMFFe+UH84vO58eV17bE8bnsyFo2N6DowlnoVVyah7bT4HV2NDVP8AcFKFmyO
         xH+qo7gHYlpoUg6RyKYYkrYFLJLs5mSOEYGWWkyCkHsx1cSRrgut/+eKapMKHXIw+ze2
         FQKQfmnhQMwd62tTp01Ec/fuupKK18mR14bGTyxrSymS9Af7Y8bnQ9nfrNmKWxaNQGAD
         LetUkHJKpW3ED/fOdZmpXSBOwWolNVjaAY5GMjEH6b19y9kpGkgZXVXn2qVGktC9rz0/
         fn00Hr0cocCZxhqz9JJ7AEDgHwl6Q5wdDWhCMyl9KoYUhd4dBjjfsEa6Ss5d1CF8Jqo4
         UmsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797133735; x=1797738535;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qPQtKjwSPQWKeIuB2TcwcNpQgGAVXLH7gtC+FFxXGfE=;
        b=QbdqtlC+ujErkkCxbylEOgDu9rB0NCnh1vhZ446E3O7xFCbjhG2jMXppjokQyubNzH
         TTMtl0TI2GX3RkbebrGX3aR8UMjTdTrMyuPM0+dMqSjFZ+j8Dp7JiJVLSKM31Nb1w1qq
         vwMf1zQGhzzOk/4jkBUOerHD+hP2o0YRAdHKtjK/E/CFC65U7odcDZoqpDXsRM1rZPHt
         ALAMSTEGcRkeii7EA+AENVIItCQTJ2zHlxCTSwopIEGvaWDMLQq+LYNd+dwDGt9d74AW
         Mx5lInfAbTj4G4YOhJzm6GALQc4vAGWEDiYyxcVhbf5diAAn+x7WGx7Cs43rIzd5xZxP
         xqew==
X-Forwarded-Encrypted: i=1; AL+hErHEYCVTyuRVVUxhdKil0+R/vIFe8peRtB4phaDRyGL41BIr8mNBAEbu3Dh1G5L21GTs7O6BtNC368gEYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgxtNZGFxuCBaQVgj+itZUeTlYMBD6yDEeTccne9MzEJg0ushE
	nK/lqnZ+mL5oG5doktZzRT/ZceMD2St0fj24fsRL6C9raWF/8YP2Z7hVqOH9sZV2ZNY=
X-Gm-Gg: AZFdTZcBQvDuFO2Cw4J64y5uM5b8Wou4f68uisORgp+GZjNQPlkZhvAYOimjUR4orXk
	AOuyRy59xqfWnpG4znLrFE2Nv7bMTf6UPINP18XnZ/FWLkUficl6B57o87bxg1X/U94wW2ZdQvO
	4F3uHG7ILQ36/4biJgNSDcfNJUvUeDHJusHMzaXmgNISdLCmR8dYd8a1CJAAvoVUY6MK3GU59Sf
	bfipSTGd2o115Y9J4TWkH9wydMjaQ0IXoLcTwfIm6plUPtchGq9ZLTlbIr5zyjJKWTHKZU3TyDx
	nD/9zl173bC0o1sVLBQLpHEsqmcHc9gH4YZ/eV5MLbpPPk2udfCmixKAfCa7W3VwZ2MtmzbcHve
	L47GrfBFokWG0cXJQ0sW3D2v35IPe1qpDdkxRCDnY8cbpr23x1zB5xvyfKg52oRPcfrzuzL+xSk
	u76kRQKEL5VuvzPg1UE9TFWOz8jPXP47iHuqVrHvhpkNBEAvRVoxC1c6EN2BkllD09CPklmTQm2
	3S/lIfak8d6KKl6odFw69n+J50UF9UJD74a2WDrqmNLRJ7FqPl0qgW5f1sOfcAjbdXTAdEnBDMY
	qAbhvCwlMqUjE4EA0Ig9qr85juO4nDCsYTDsECws/fNkgTPtKKrhgpwGSgUlXzv++nv/O+L6hK1
	ki9E7CQbYp+xD6T7FBuHV0sPtyagaMemfRlLwDA==
X-Received: by 2002:a17:90b:4b:b0:3ac:ffb8:1809 with SMTP id 98e67ed59e1d1-3b8e06d01fbmr2125634a91.39.1797133735498;
        Sat, 12 Dec 2026 19:48:55 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:3615:487a:e6ec:82f2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc431b44sm6163975a91.4.2026.12.12.19.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:48:55 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: axboe@kernel.dk,
	linux-block@vger.kernel.org
Cc: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] block: don't hold the RCU read lock across ->poll in iocb_bio_iopoll()
Date: Sun, 13 Dec 2026 12:48:47 +0900
Message-ID: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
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

iocb_bio_iopoll() calls into ->poll with the RCU read lock held.
nvme-tcp's ->poll handler takes the socket lock, which may sleep:

  BUG: sleeping function called from invalid context at net/core/sock.c:3910
  in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 154, name: x1poll
  RCU nest depth: 1, expected: 0
  locks held by x1poll/154: 4
   #1: (rcu_read_lock){....}-{1:3}, at: iocb_bio_iopoll+0x25/0x130
   #3: (sk_lock-AF_INET-NVME){+.+.}-{0:0}, at: nvme_tcp_try_recv+0xcb/0x520
  Call Trace:
   __might_resched+0x31c/0x520
   lock_sock_nested+0x47/0xd0
   nvme_tcp_try_recv+0xcb/0x520
   nvme_tcp_poll+0x141/0x3f0
   blk_hctx_poll+0xf0/0x1f0
   bio_poll+0x1a4/0x480
   iocb_bio_iopoll+0x78/0x130
   io_do_iopoll+0x4f0/0xd20

The RCU read side is only there to keep @bio from being freed while it is
dereferenced, because the bio cache uses SLAB_TYPESAFE_BY_RCU.  It is not
what keeps the queue, the hardware queues or the requests alive: the
q_usage_counter reference does that.  The hctx array is only reallocated
once a queue freeze has completed, which cannot happen while that
reference is held.

So for the blk-mq case resolve the device, the queue and the cookie under
RCU, grab the queue reference, and drop the RCU read lock before polling.
A stale cookie is only a hint and is already handled by blk_mq_poll(), and
nothing past the rcu_read_unlock() dereferences the bio or the block
device.  The passthrough path dropped its RCU read lock for the same
reason in commit a7a7dabb5dd7 ("nvme: core: don't hold rcu read lock in
nvme_ns_chr_uring_cmd_iopoll").

Bio based drivers are passed the bio itself in ->poll_bio, so that case
keeps the RCU read lock.

Fixes: 3e08773c3841 ("block: switch polling to be bio based")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
nvme-tcp is where I hit this, but the contract looks like the real
problem: ->poll is documented as "called to poll for completion of a
specific tag", and nothing tells a driver that it runs inside an RCU
read-side critical section.

Two things I would like direction on:

 - This does not fix bio based dm stacked on nvme-tcp.  dm_poll_dm_io()
   polls the clone with bio_poll() from inside ->poll_bio, so that poll
   still runs inside the caller's RCU read-side critical section, and I
   measured that the warning remains there with this patch applied.
   Should ->poll_bio get a way to pin the dm_io and drop the RCU read
   lock, or should nvme-tcp's ->poll decline to block instead?

 - With CONFIG_PREEMPT_RCU=n the RCU read lock disables preemption, so
   the same path goes on to "BUG: scheduling while atomic" and to the
   warnings that follow from a clobbered preempt count; in one run out of
   two here it ended in a refcount_t underflow and a panic in an
   unrelated task, which I did not chase any further.

 block/blk-core.c | 36 +++++++++++++++++++++++++++++++++---
 1 file changed, 33 insertions(+), 3 deletions(-)

diff --git a/block/blk-core.c b/block/blk-core.c
index 2ee079c1ce150e..222c411d82b6b0 100644
--- a/block/blk-core.c
+++ b/block/blk-core.c
@@ -1030,6 +1030,9 @@ EXPORT_SYMBOL_GPL(bio_poll);
 int iocb_bio_iopoll(struct kiocb *kiocb, struct io_comp_batch *iob,
 		    unsigned int flags)
 {
+	struct block_device *bdev;
+	struct request_queue *q;
+	blk_qc_t cookie;
 	struct bio *bio;
 	int ret = 0;
 
@@ -1050,15 +1053,42 @@ int iocb_bio_iopoll(struct kiocb *kiocb, struct io_comp_batch *iob,
 	 * For cases 2) and 3) above the RCU grace period ensures that bi_bdev
 	 * is still allocated. Because partitions hold a reference to the whole
 	 * device bdev and thus disk, the disk is also still valid.  Grabbing
-	 * a reference to the queue in bio_poll() ensures the hctxs and requests
-	 * are still valid as well.
+	 * a reference to the queue ensures the hctxs and requests are still
+	 * valid as well.
 	 */
 	rcu_read_lock();
 	bio = READ_ONCE(kiocb->private);
-	if (bio)
+	if (!bio)
+		goto out_unlock;
+
+	bdev = READ_ONCE(bio->bi_bdev);
+	cookie = READ_ONCE(bio->bi_cookie);
+	if (!bdev || cookie == BLK_QC_T_NONE)
+		goto out_unlock;
+
+	q = bdev_get_queue(bdev);
+	if (!queue_is_mq(q)) {
+		/* ->poll_bio is passed @bio, which only RCU keeps alive */
 		ret = bio_poll(bio, iob, flags);
+		goto out_unlock;
+	}
+
+	blk_flush_plug(current->plug, false);
+	if (!percpu_ref_tryget(&q->q_usage_counter))
+		goto out_unlock;
+
+	/*
+	 * The queue reference keeps the hctxs and the requests alive, and
+	 * nothing below dereferences @bio or @bdev, so ->poll may sleep.
+	 */
 	rcu_read_unlock();
 
+	ret = blk_mq_poll(q, cookie, iob, flags);
+	blk_queue_exit(q);
+	return ret;
+
+out_unlock:
+	rcu_read_unlock();
 	return ret;
 }
 EXPORT_SYMBOL_GPL(iocb_bio_iopoll);
-- 
2.43.0

