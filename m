Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568543;
	b=dnXTnBlsPqne0WpDxRk4DkADrVXxHFeQ/kMCYAyRZCkj7LJy7no7pwpjlXNG+yvXjX3g
	 Sa9aasFDGCic5KqvpsbZkJPZ/+t0BKQfYM1HP4+pvyf4vkbJ7BdVpYHc4jJGB4Xhsx5ab
	 wzlZCRMll0zhLlyQ9nJE/9gH4LR5iPnMyF7YxAr/urc4HWDtbJBgPneRGuTH+F5NTQmp2
	 B6+KwoZkhx6ieCucU5id5K3Ou1ke/vfy03CD1s+e1SulTZtI+93rGTXRdWd+ED+SQNYPM
	 bEQS9MJ4gq6gKavbsrpEqaQQF/RuU9uD/v5DZ9tsJ3ePwIznZoDWQjm0vbspIUyKspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BoxUuqD33g9caPgaGj4KiSokK9gMYKKQt7SelSlaqR4=;
	b=hotcrT3RvgD8tSl7DIU+WieajYC8oOcO0F0kjM78kQ1Q+fx/eh7rYC8pQjL+geJr/8Ab
	 nSfwmsc1eqwo1uTGyXrHmcEqrUDecsmCdu7sT9/ws4wtUHO2SlTIJglcauL0KvlQbRwYi
	 F6uOW/fcG9Tn1Hl2gfjKCX/Et4GHue2IRTYriDcURfn5NZZCpW3HQqR9U5XcIJmzPujQg
	 3vwGjFRFFikwcJ1Ou7XU3tuPx2ELzvYGY3jFH7oRq6XdKbt/1puzP28mjcflBmPu4piaL
	 GdPpeqgOo2j63giqy9gTKJo5ofYmtq9Q7re1Z/eU4TmoZMTZySrmldj9q9bgmtpO23Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMl811j3;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39F7606A32C
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 04:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39F7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMl811j3
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-486f013db83so543853fac.0
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568542; x=1798173342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BoxUuqD33g9caPgaGj4KiSokK9gMYKKQt7SelSlaqR4=;
        b=iMl811j3JgqddoSnESNVRRo2N3e0O9kHphA0/LJ5Rq40PTgNMOrGWDQKqZ50W5FvNi
         BoSaG76CvBeTnFTeQN55m3dCaeM3XNquDsI+vhqofluh13Y9rg06wtLsQ4fREhX1nI90
         yWHHdJ6I54ReEtub1Dx5CrwehfM9iU5p91IBH5oezkB7AU4VCZUcOFT731dD2GwCIYW5
         t1a8ztOSbBAfjKdbUPbTTCLvZK2B+RBxOaA1gO1dlOko/t6BF6LgZg0GIpccT9vOnukM
         5KdIHwPdC6so/fYZ7oXkk7MNE64yJIoljdkJkK/doUJJM8Unt2qJtPpXhhdvCNDvpU05
         x06w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568542; x=1798173342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BoxUuqD33g9caPgaGj4KiSokK9gMYKKQt7SelSlaqR4=;
        b=xoMg3YA7oXL7T9q6z5cFuRhoHwpTax28/3aPhO/NUqFAYa8BJ2jQdE/3mzQzoPgAxm
         Dsa4TNWUkUBUVdzGW8HQGeC/t4pNi+wE3KlopDYsVFVUJqYMnMDYB+l7cBmi+UaMktts
         uaVLvaV/OGBL9bh/dJtVF8dyVNhn0a//EBi5pzUV7+1tcggOZLOtjrlUYqyEMuPfHTkp
         KSPTYwafjd1BjN2A8PHx9ujlnMLlmLkRF87iwI6vAVyAhlVOMtXLM1YOA6+laPuSwp8G
         OYGhas6bshCOGMh+CBNx0BMwxUy1CNqi3iS+anMKxsrCF/Hz/xFXRlfYVP3rwoQZVVTX
         GV1A==
X-Forwarded-Encrypted: i=1; AL+hErHkD8EyJuUNQw1ryh4sS4VpZfMoxQjImXC4E7UPvJLAsG+1gVCX0yKB9BemEnVh1dTw3ZVy627x8GYIVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEyCjlhEf3j6UT3nzZ96GCnC7m2kMwYV8rApZTANojmY95XCIem
	PoxEdMYA6LSWoWKg/v2MmzQ3QzM9UZmDhv+TYK0SfRHxuHOtPYzi2ELgXKLiaMZ58ElL9Q==
X-Gm-Gg: AZFdTZehcPfUGaYyJURTxiHjSzrxKJrF0xkwlCsIfyVYDpx+xNpJRNEn4loqOkfXA/L
	zJcXOLMq8kmTBIcyg3WpsN81xFMjhyhFp9rigJz4Wa5rXuLhw0Mx777Sz75TZrzhWdTMRFtOVLu
	MDakuqOhb7Ej+JvcP3F7A6/NFT4jVJ3yALnHu8rlwwpfFEdo9ivD6F/eybNKV4jLVyMkIcnsEgZ
	hMfOec7bzJh+QXyKA8JtGKgN9NSnayTFUxP86VH3k0/HrMtGXFLGxcXnuuzUP9rG7tZaEWTnJ6t
	5f4rM3sUqMNx58Xe+GpAWkU/WFL0nCgAt3yLKTxsXw37oB5g7HhNmQbUqriXAzVWmW/tXMo3xYK
	TLbllxd69x1Ir04S2YSqh/mHy8VzBk7n+nG7NbnyOTKy/axBTr+dE2RWtRVS2zI+EGsWKp1n8QF
	0sOYrI0vjpmmshuWowPPuWru+un+t4EyBTY5z59PqwRMub8ddQmxxtqzJxVOT9klfcIg1cr5Et0
	pT42xK86ISltz4f47thdmsqeLF2rbuUiKUTfyfpP3lNwwBHKa8Iv6Njj2Yju9s6A5btoTNgJCWX
	PARcPr00/ScHCVdsOV3zjEFfWh5zRN8KfnPMcDl5BFQgPOCfEr11hHNG+K4VwvIZi7u6L05B/7V
	IEKW/4byXotrpOJGeirLjwNp5RdHJmLYjuV5hHU8/UEFGsII067BQxr9RSEsrpFOHtF8NLLi24M
	ni44lZoHUqKzILxPkr3LCMMcSTJ+g16+iqG9xEgHztb+l97FHcNF8i9T01JoDB
X-Received: by 2002:a05:6871:4724:b0:4a6:f51a:7f67 with SMTP id 586e51a60fabf-50c8f4b291dmr3056570fac.43.1797568541884;
        Thu, 17 Dec 2026 20:35:41 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm9485476fac.6.2026.12.17.20.35.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:35:41 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH 3/6] ublk: let the cancel helpers take a drained flag
Date: Fri, 18 Dec 2026 05:35:08 +0100
Message-ID: <6b5da8e27f2e737065e4ae34b73ba06fe128d0a5.1797567835.git.tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797567835.git.tom.leiming@gmail.com>
References: <cover.1797567835.git.tom.leiming@gmail.com>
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

ublk_cancel_cmd() doesn't cancel a command whose request is started,
because task work may be queued for it. The command is then left to a
later cancel, or to the task work.

A caller which has drained the device, i.e. no request was in flight
when ->canceling got set, knows that no such task work exists. But it
can still meet a started request: ublk_prep_req() starts a request
before ->canceling is checked and __ublk_abort_rq() requeues it, and a
flush data request stays started while it waits for its post-flush.
The command of that request would be skipped, and it stays pending for
ever if the caller cancels only once.

Add a 'drained' parameter to ublk_cancel_cmd(), ublk_cancel_queue() and
ublk_cancel_dev(), which skips the started check. All callers pass
false, so there is no functional change. QUIESCE_DEV will pass true in
the following patch.

Fixes: b465ae7b2524 ("ublk: add feature UBLK_F_QUIESCE")
Cc: stable@vger.kernel.org
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index d3459f11c695..8788cc6db6ce 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2869,7 +2869,7 @@ static void ublk_complete_cancelled_cmd(struct ublk_queue *ubq,
 }
 
 static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
-		unsigned int issue_flags)
+		unsigned int issue_flags, bool drained)
 {
 	struct ublk_io *io = &ubq->ios[tag];
 	struct ublk_device *ub = ubq->dev;
@@ -2887,9 +2887,14 @@ static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
 	 * then this uring_cmd is canceled next time, or it will be done in
 	 * task work function ublk_dispatch_req() because io_uring guarantees
 	 * that ublk_dispatch_req() is always called
+	 *
+	 * @drained: no request was in flight when ->canceling got set, so no
+	 * such task work exists, and a request seen started here is heading
+	 * to __ublk_abort_rq() or waits for a post-flush. Don't skip its
+	 * command.
 	 */
 	req = blk_mq_tag_to_rq(ub->tag_set.tags[ubq->q_id], tag);
-	if (req && blk_mq_request_started(req) && req->tag == tag)
+	if (!drained && req && blk_mq_request_started(req) && req->tag == tag)
 		return;
 
 	ublk_complete_cancelled_cmd(ubq, io, issue_flags);
@@ -2995,7 +3000,7 @@ static void ublk_uring_cmd_cancel_fn(struct io_uring_cmd *cmd,
 	/* NULL if a cancel from the control path took it meanwhile */
 	cur = READ_ONCE(io->cmd);
 	WARN_ON_ONCE(cur && cur != cmd);
-	ublk_cancel_cmd(ubq, pdu->tag, issue_flags);
+	ublk_cancel_cmd(ubq, pdu->tag, issue_flags, false);
 }
 
 static inline bool ublk_queue_ready(const struct ublk_queue *ubq)
@@ -3008,7 +3013,7 @@ static inline bool ublk_dev_ready(const struct ublk_device *ub)
 	return ub->nr_queue_ready == ub->dev_info.nr_hw_queues;
 }
 
-static void ublk_cancel_queue(struct ublk_queue *ubq)
+static void ublk_cancel_queue(struct ublk_queue *ubq, bool drained)
 {
 	u16 i;
 
@@ -3018,16 +3023,16 @@ static void ublk_cancel_queue(struct ublk_queue *ubq)
 	}
 
 	for (i = 0; i < ubq->q_depth; i++)
-		ublk_cancel_cmd(ubq, i, IO_URING_F_UNLOCKED);
+		ublk_cancel_cmd(ubq, i, IO_URING_F_UNLOCKED, drained);
 }
 
 /* Cancel all pending commands, must be called after del_gendisk() returns */
-static void ublk_cancel_dev(struct ublk_device *ub)
+static void ublk_cancel_dev(struct ublk_device *ub, bool drained)
 {
 	u16 i;
 
 	for (i = 0; i < ub->dev_info.nr_hw_queues; i++)
-		ublk_cancel_queue(ublk_get_queue(ub, i));
+		ublk_cancel_queue(ublk_get_queue(ub, i), drained);
 }
 
 static bool ublk_check_inflight_rq(struct request *rq, void *data)
@@ -3152,7 +3157,7 @@ static void ublk_stop_dev(struct ublk_device *ub)
 	/* no server: nothing to cancel */
 	if (!file)
 		return;
-	ublk_cancel_dev(ub);
+	ublk_cancel_dev(ub, false);
 	__fput_sync(file);
 }
 
@@ -5540,7 +5545,7 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 	 * No ublk char device means no server, and nothing to cancel.
 	 */
 	if (file) {
-		ublk_cancel_dev(ub);
+		ublk_cancel_dev(ub, false);
 		fput(file);
 	}
 	return ret;
-- 
2.56.1

