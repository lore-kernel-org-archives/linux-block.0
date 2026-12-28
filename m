Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466072;
	b=kmyariYBzWFd+zWPuODSm6bpeBb64nfVHfiwPbfmxW+XWtkRDlPgomBpj1BiiuvPThKa
	 vQ+AOo4AhoelHvyI+yHv2sNLdauce8EwkgIrshwQt+Y/nmDKXEruRaR6eLvPrPL2PF2yv
	 r3ExC+C5GdgMT3xVZVowjAP75JCFC0z0s4RfWz6IPgwve3SXVCdFdYmylIitTIKGZ/4ZT
	 mbi+tsN49CI1bSARpI41ojifEMGvnm1Ax5YJSZF8qCp7sO3JjPs6WefQORovysSp8WbpB
	 IwnbEDmWSKbut9XXgi9tr7o5hdwisRPbitEr8rSa6WxgJ73IkMXNKNLBCie4tvJpi7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BLRsDOq1k+LV4qeQq6qP4cXMXwV/VWqmwvynezlUW8Q=;
	b=2HTnz0hsB+hADv12msob20WFPQz+xFm4+dMvSQiraFE40wIO+UliL/zFBQLBhubypTYn
	 aTeJcG19PIpU07GJrFXr7P1UidcKL7shen5ks8dgkmroyhZ2wWzwl5m7GNTGsnceEZv9u
	 dwatiZAc3qTdl+lCQTiXT68o6xpPhIrzNUS6jfMhlmunAgTxdR5LkQ5KspMis8sUd5igL
	 aR5kNqfDVLvs9COvIOpDhayl+vgi1063YFwLpG4mcATOAsZkqvRDdRAYTiJXN+eD8YbOR
	 w2NcUhVDdhncxS7yCgGQ6Mu7gpHAkjGrafbDiUoFkVYC/z8RAZ0mtAXPt0PrJ+r7L+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xxpsMTH;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E12606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xxpsMTH
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-483d290f398so2539528fac.2
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466070; x=1799070870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BLRsDOq1k+LV4qeQq6qP4cXMXwV/VWqmwvynezlUW8Q=;
        b=0xxpsMTHjasNPX05I667Ox9fFrry6LUlmi9cpZ0Np0knAifZkIHPzuPeHE02syN7sf
         gVUK7TZHcB6z6KrYqADRfHxWt7MbnJkekzCLUYH45AV/cDnukIj7nqIYShpj/l5EoElJ
         Y7LkeckDowCbHF8YKYKBWmLom/ksVtAS5KPlJaCkPsicRu16VLqA9QA5L3xvS3gzEXyW
         NSuTxIcRj2+/TinWk59U3x+VUOCMMJ4Rh4HWcSErV7JLhC4w5CqV62Xs0HNeOPRZeU1v
         hYUUSQIDZeOjCTsa79CvDIzv0w+noruxcaCH03OIHpIZzZ9KafXsVsQo8PbP8XHy0EDU
         CIbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466070; x=1799070870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BLRsDOq1k+LV4qeQq6qP4cXMXwV/VWqmwvynezlUW8Q=;
        b=bv7F7fuATnbEOPncY+LyPXs/umt3BvKArQU5zL5ECCFiGmU/DsZ3EailjodEraWk6r
         Plt8ZSpzBTpFwbwP1eIvWbRn2DG4PMDZnblfmbEQeY89D54xnVBOp3Wvr1C0ERoa0gdL
         +/2n/wNLev7KqX0Un9P4d4Bq0ITi2nl2Qo6EQPzOvAeO4LoRU1CxketA49ZdV1PEr+jH
         381w2UKgPFxtx1FaucrjrnSU2NaJUG7YGhCnMoKiVirPUtBGkqBcPJssqm9GJuz7M9+G
         z2eW0K7RW5l4alm3SCRXXA3kWLu99IZRg+UiSH9z4IDzvYEJBMPvSqXh8ZPIAghI9/gU
         J5eg==
X-Forwarded-Encrypted: i=1; AL+hErGeeWE1KCgiGBJKVL6wk6hDutG/dYU05xkWB3En1aMg117DE05H4lcS9oa1H42QmVH/6CWEUXt/QbhaJw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkQT9JA4YX9a24od0n9S/fMce+C5e4ovKSTErluTZP/kmlfC9C
	nJ6T7S8/p6syQpKhN6ySYN58COQ5sR0Cz2E9Vrb5vdCe96mMxe4ZSaZn
X-Gm-Gg: AZFdTZf3ruoTUdsmwQzshaQJJEprh3MarM2jAME4NyOpBztC3PWsati8198pXxQEBGN
	pJ1SQXCCzckYHv/ZO2lge2PzCQ0+5OuSSAYpQRg9x03xEBJA+rcmRqAZ7jpGF/bdQ3+D57FfbEK
	u8Y5Yu7CYDGodG+fUITgws4pHc1KdW5tjfAga1d6GAHbAXQINstNl0+dafvIsMPpjYpT/2Psa7F
	8x3MHrOqEsmd/+e6I2vgGfNpFrdS5Ny2mDBRrAEzFyJv4Xf0cbHzBHPG/OWX/qLWB5cfSQ8f11j
	CBh73UDCRGLRGunH6zfdjDQzXLaS8RWeiVkWU0uv7l+c3/JVujJGUYldwx91mYu1DGyAOSe1MAb
	MrmsLdvdpAFmedxfbeyMtYWzA8xvSp09ty+QFH/Wxa9EvB/Wey6mvK9ORhzkIgpHoN0Td6gFqfT
	7+XGoT+NE+7jhNAxLtTWCFpaJwuH/mIe+5V4RoExABXEVNIB26J/I9Jp0MTnDPjUeEtQ4YQsu0i
	rMSWWadl7TwxGOOs1CD7yZKn5RCMX9NWgnqbqR7ISGeg62pTTA8DMIzzKN2Gt6Wurl6MISsYt8t
	I+3n7bG8JfBbXLH3iF8135bYWy56ECk2KeJGKnO3hv0jK4EuwFkyylxmXEvH8JJtgWIJkskuT46
	b2KffhPrEoVIXyO7F5hMcl0+nWh2lgLB+Xh+UNHSk1rhGNa1odkXQk6t9qPh2KHEjkmuaDhVpIL
	HJZ7a2bo1wwv/l0QXWdxvdijoSIoqtXfBd41uNXGU=
X-Received: by 2002:a05:6808:191c:b0:53a:88c6:96c8 with SMTP id 5614622812f47-589a4f93cbfmr17732682b6e.55.1798466070529;
        Mon, 28 Dec 2026 05:54:30 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:30 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>,
	George Salisbury <gsalisbury@apnic.net>
Subject: [PATCH 6.12.y 11/15] ublk: wait on ublk_dev_ready() instead of ub->completion
Date: Mon, 28 Dec 2026 21:53:19 +0800
Message-ID: <20261228135323.3014430-12-tom.leiming@gmail.com>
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

[ Upstream commit 432a9b2780c0a01caf547bd1fc2fcf28aeb8d173 ]

ub->completion is only re-armed by a successful START_USER_RECOVERY. If
the ublk server sends END_USER_RECOVERY without one - e.g. its START
failed with -EBUSY and the error was ignored - the wait is satisfied by
the stale completion of the previous recovery cycle, and the device is
marked LIVE and the requeue list kicked while the FETCH stream is still
running and ubq->canceling is still set. The kick redispatches a
previously requeued request, __ublk_queue_rq_common() sees ->canceling
and parks it again via __ublk_abort_rq(), and after the last FETCH
clears ->canceling nothing ever kicks the requeue list again: the
request is stranded there while holding its tag. If it is the flush
machinery's flush_rq, every subsequent fsync piles up in uninterruptible
sleep and teardown hangs on tag draining. This matches a report of a
lost PREFLUSH with ext4 on top of ublk after daemon crash recovery.

ub->completion is an edge-triggered latch used as a proxy for the level
condition "every queue has fetched all I/O commands", which can regress
(F_BATCH's UNPREP, daemon death) and whose re-arm can be skipped. Drop
it and wait on the real condition instead: the new helper
ublk_wait_dev_ready_and_lock() waits on ublk_dev_ready() via
wait_var_event_interruptible(), woken from ublk_mark_io_ready(), then
re-checks it under ub->mutex, waiting again on regression, and returns
with the mutex held and readiness guaranteed.

Readiness becomes true in the same ub->mutex critical section that
clears the last queue's ->canceling, so END_USER_RECOVERY marks the
device LIVE and kicks the requeue list strictly after ->canceling
clears. The wait stays interruptible, so a server whose daemon died can
still be signalled out. For ublk_ctrl_start_dev() this replaces the
fail-fast -EINVAL on an F_BATCH ready->UNPREP regression with waiting
until the device is ready again.

[ Ming: 6.12.y has no ublk_dev_ready(), add it. There is no pid check
  after the wait, and nr_queue_ready is called nr_queues_ready. In 6.12.y
  the queues stay ready until START_USER_RECOVERY, so an
  END_USER_RECOVERY without it is refused by the check for canceled
  commands and not by this wait. ]

Reported-by: George Salisbury <gsalisbury@apnic.net>
Fixes: 728cbac5fe21 ("ublk: move device reset into ublk_ch_release()")
Cc: stable@vger.kernel.org
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20260719134540.120269-1-tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Stable-dep-of: c8b349f9daf6 ("ublk: let STOP_DEV cancel the server's commands before its release")
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 40 ++++++++++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index d78541104f91..38ea258cb7aa 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -19,6 +19,7 @@
 #include <linux/errno.h>
 #include <linux/major.h>
 #include <linux/wait.h>
+#include <linux/wait_bit.h>
 #include <linux/blkdev.h>
 #include <linux/init.h>
 #include <linux/swap.h>
@@ -26,7 +27,6 @@
 #include <linux/compat.h>
 #include <linux/mutex.h>
 #include <linux/writeback.h>
-#include <linux/completion.h>
 #include <linux/highmem.h>
 #include <linux/sysfs.h>
 #include <linux/miscdevice.h>
@@ -184,7 +184,6 @@ struct ublk_device {
 
 	struct ublk_params	params;
 
-	struct completion	completion;
 	unsigned int		nr_queues_ready;
 	unsigned int		nr_privileged_daemon;
 
@@ -1674,6 +1673,11 @@ static inline bool ublk_queue_ready(struct ublk_queue *ubq)
 	return ubq->nr_io_ready == ubq->q_depth;
 }
 
+static inline bool ublk_dev_ready(const struct ublk_device *ub)
+{
+	return ub->nr_queues_ready == ub->dev_info.nr_hw_queues;
+}
+
 static void ublk_cancel_queue(struct ublk_queue *ubq)
 {
 	int i;
@@ -1812,8 +1816,8 @@ static void ublk_mark_io_ready(struct ublk_device *ub, struct ublk_queue *ubq)
 		if (capable(CAP_SYS_ADMIN))
 			ub->nr_privileged_daemon++;
 	}
-	if (ub->nr_queues_ready == ub->dev_info.nr_hw_queues)
-		complete_all(&ub->completion);
+	if (ublk_dev_ready(ub))
+		wake_up_var(&ub->nr_queues_ready);
 }
 
 static void ublk_handle_need_get_data(struct ublk_device *ub, int q_id,
@@ -2285,7 +2289,6 @@ static int ublk_init_queues(struct ublk_device *ub)
 			goto fail;
 	}
 
-	init_completion(&ub->completion);
 	return 0;
 
  fail:
@@ -2451,6 +2454,26 @@ static bool ublk_dev_canceling(struct ublk_device *ub)
 	return false;
 }
 
+/*
+ * Wait until all queues have fetched their I/O commands, and return with
+ * ub->mutex held and readiness guaranteed. Ready may regress between
+ * wakeup and mutex_lock() (START_USER_RECOVERY), so re-check it under the
+ * mutex and wait again.
+ */
+static int ublk_wait_dev_ready_and_lock(struct ublk_device *ub)
+{
+	while (true) {
+		if (wait_var_event_interruptible(&ub->nr_queues_ready,
+						 ublk_dev_ready(ub)))
+			return -EINTR;
+
+		mutex_lock(&ub->mutex);
+		if (ublk_dev_ready(ub))
+			return 0;
+		mutex_unlock(&ub->mutex);
+	}
+}
+
 static int ublk_ctrl_start_dev(struct ublk_device *ub, struct io_uring_cmd *cmd)
 {
 	const struct ublksrv_ctrl_cmd *header = io_uring_sqe_cmd(cmd->sqe);
@@ -2508,10 +2531,9 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub, struct io_uring_cmd *cmd)
 	if (ub->params.basic.attrs & UBLK_ATTR_ROTATIONAL)
 		lim.features |= BLK_FEAT_ROTATIONAL;
 
-	if (wait_for_completion_interruptible(&ub->completion) != 0)
+	if (ublk_wait_dev_ready_and_lock(ub))
 		return -EINTR;
 
-	mutex_lock(&ub->mutex);
 	if (ub->dev_info.state == UBLK_S_DEV_LIVE ||
 	    test_bit(UB_STATE_USED, &ub->state)) {
 		ret = -EEXIST;
@@ -3045,7 +3067,6 @@ static int ublk_ctrl_start_recovery(struct ublk_device *ub,
 	ub->mm = NULL;
 	ub->nr_queues_ready = 0;
 	ub->nr_privileged_daemon = 0;
-	init_completion(&ub->completion);
 	ret = 0;
  out_unlock:
 	mutex_unlock(&ub->mutex);
@@ -3062,13 +3083,12 @@ static int ublk_ctrl_end_recovery(struct ublk_device *ub,
 	pr_devel("%s: Waiting for new ubq_daemons(nr: %d) are ready, dev id %d...\n",
 			__func__, ub->dev_info.nr_hw_queues, header->dev_id);
 	/* wait until new ubq_daemon sending all FETCH_REQ */
-	if (wait_for_completion_interruptible(&ub->completion))
+	if (ublk_wait_dev_ready_and_lock(ub))
 		return -EINTR;
 
 	pr_devel("%s: All new ubq_daemons(nr: %d) are ready, dev id %d\n",
 			__func__, ub->dev_info.nr_hw_queues, header->dev_id);
 
-	mutex_lock(&ub->mutex);
 	if (ublk_nosrv_should_stop_dev(ub))
 		goto out_unlock;
 
-- 
2.56.1

