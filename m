Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577904;
	b=rs5ZtDbc5fnnzDRwZkgFkEBYkBcV3/LxdfMuXzqxAWBXp6rffK/nBm0T2DB/bL0fS/OY
	 7xwKDW8wbqGXMaBIG44BEL4sUxZJP1XbyzfGHAMPCIzC+oN7dh91wgnBzUxRIy/DOmt1I
	 Agsm9feTV7LiAJxMRT22EKz9trlJRKxsXpXa5Oz0yvT6GxhDJ9csmOSU15rFR8aMOsdil
	 jInLndqw2/iBumJyCcz71QRjj+hXS3wuVYcDrFSpqmHlzgzMdk8TQRS+YassQDjDnjNCz
	 E5SKTctI48I0DJg39EKH7HsZYduc61zVtj+6dnBZMsBafhUIxouPP5RlAVVcxNc8fJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wZG+IFVC+hi5dqKnFquVM7ud8QM80I/06dNgOkdB1ak=;
	b=KLMnFmDQyb/Rn93znljSI7HcsY32FggdrI4zT/SnUf/7j+JL3SOqbYl/kCvA6eXW39Zm
	 bRByFt7WjY8+vCyAdS2SrIg/KL7hYCOZx05DLKJJYvahnNA36Tpk/DF+R08mbe29kukNB
	 qc1BNfa3vrkYG06qEvd3dIUNukDCPwyYYm/QbjPJnbfLlJt8nEKrYhY27jgdDTrRM8ZMn
	 70zLBRXbtlpR0xWr9tP9VqpZQT0mupHa78ZT35Vci3MXjVh3km34jmqX1uEUsWaelflOr
	 6K3DhknoZ+xL/hcWuRCaowdgBFpa0IsYselbFZAznImfcG0rLxeYlRBa1gCIdj1uBDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--domhuh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BYvzf1Ge;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201FB606A682
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 20:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 201FB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--domhuh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BYvzf1Ge
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa164ef9bso3171802eec.1
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 12:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798577903; x=1799182703; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wZG+IFVC+hi5dqKnFquVM7ud8QM80I/06dNgOkdB1ak=;
        b=BYvzf1Ge3EuyO4rltRjW7wiN5sUZSboAeuo/yWzRNmgu42OB5lKlZlnRcOp8kobiUH
         etU3Ed7fgrBDwIvSoQzzBcwGi+pGJn28pGUX2omEQZ+zEwIaTLwyzc3kdzB7ybMw6sQ8
         CH6GVczhANkLpy/v9smKUNV/w4vQdvL7oMSHBJlHm/DUzBmlOG6Rum970Z8hcWQAjjP6
         xuqelKx4dBleSaCguctbacd2uRIpTPQGpk190YQEFXw+TCVTzZU16hFwrWxBdmd73zdO
         rZJvrAPeTPvQIfesVqLKtJHZM9NwirF0FZV2IBzEbZyCIvi6YyX32vBzRZy5NBP5e3R2
         zR7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577903; x=1799182703;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wZG+IFVC+hi5dqKnFquVM7ud8QM80I/06dNgOkdB1ak=;
        b=NXvtYB6JYcGwZmu0ZJDLwcmn7J+dZAwvfSL/JpFYxXJrYvBPy0bhkkCj7ukM1Pe/4G
         qWUbmnoEIx7LIZMFHTOhwhddL6pVBgsw4SFmQOabuZ4oJ2NgVxq17XLGWtjEWlYczC/F
         BkuEYKasbYRoLD0QgEVpWhcyt0IKKeP9bEkdf0Qv/ZKxmVxbq8pXmT0CGTcdtFPLOxQX
         CnjLBEo1+nE2Z0fhDwXqwZ4sdqLK9YNSbatEVmzn0LR196lvg9tVvg0GFzlIiEZSC4uX
         MD8IxVcHvcwqFsEXlONTJT1Yb8xIiGdoQJNTx3eiheTLP70TIWtR9cfZpHXzeA1YXP5c
         6BRQ==
X-Forwarded-Encrypted: i=1; AL+hErGJMTlecdv2MTAQuaS8bznpGNnUSuS11YJLTTCA48P9UTAPOUWRc3Sv+H3hNteDjABuqiX28/tMKkLcAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ+iFdZVsLXHHhCJU5xoCv6I/Hw6UL/tMwT/NALr2lpTa3suGV
	xpe1mueJofyCY0CJAB3pnfVv5NjwSYSRQ4Tkgmbrv7jh12/5PvsVpVqLst8gDYXbvB8ZrdFd/XX
	xTF+2hg==
X-Received: from dyblf35.prod.google.com ([2002:a05:7301:a23:b0:38d:4df4:7a7b])
 (user=domhuh job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1695:b0:36c:a321:9fbc
 with SMTP id 5a478bee46e88-38b181e7623mr38022129eec.1.1798577902839; Tue, 29
 Dec 2026 12:58:22 -0800 (PST)
Date: Tue, 29 Dec 2026 20:58:22 +0000
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229205822.434321-1-domhuh@google.com>
Subject: [PATCH] blk-mq: order rq->deadline before publishing MQ_RQ_IN_FLIGHT
From: Dom Huh <domhuh@google.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Keith Busch <kbusch@kernel.org>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

blk_mq_rq_ctx_init() resets rq->deadline to 0 with WRITE_ONCE().
When a request starts, blk_mq_start_request() sets rq->deadline via
blk_add_timer() and then marks the request MQ_RQ_IN_FLIGHT with a
plain WRITE_ONCE(). Concurrently, blk_mq_req_expired() reads
rq->state via blk_mq_rq_state() (READ_ONCE()) and then reads
rq->deadline with a plain READ_ONCE().

Nothing orders these accesses, so on weakly ordered CPUs such as
arm64 the timeout scanner can observe MQ_RQ_IN_FLIGHT together with
the stale 0 deadline (or an older deadline on reuse). On 64-bit
kernels, time_after_eq(timeout_start, 0) is always true, so a newly
started request is treated as expired. This is amplified when
CONFIG_BLK_WBT=y with CONFIG_BLK_RQ_ALLOC_TIME and
CONFIG_BLK_INLINE_ENCRYPTION disabled, placing rq->state at offset
124 (cacheline 1) and rq->ref (128) and rq->deadline (136) in
cacheline 2: req_ref_inc_not_zero() in blk_mq_find_and_get_req()
pulls cacheline 2 (with deadline == 0) into the scanner CPU's cache,
letting the submitting CPU's store to rq->state become visible before
its buffered store to rq->deadline.

Although blk_mq_timeout_work() scans in two passes, the queue is not
quiesced during the second pass (blk_mq_handle_expired()). Hitting the
window in both passes invokes ->timeout() on a healthy, freshly
started request. Commit 12f5b9314545 ("blk-mq: Remove generation
seqeunce") dropped the rq->gstate_seq seqcount that previously paired
these accesses without adding replacement ordering.

Publish rq->state with smp_store_release() in blk_mq_start_request()
and read it with smp_load_acquire() in blk_mq_req_expired(). On arm64
this emits STLR/LDAR with no full DMB.

Reproduced and verified on vanilla Linux 6.18.67 (where
blk_mq_start_request() and blk_mq_req_expired() match mainline) on a
72-vCPU Neoverse-V2 arm64 VM with CONFIG_HZ=1000, CONFIG_BLK_WBT=y,
CONFIG_BLK_CGROUP_IOCOST=n, and CONFIG_BLK_INLINE_ENCRYPTION=n, using
16 null_blk devices (queue_mode=2, irqmode=2, completion_nsec=5000,
submit_queues=64, hw_queue_depth=256, scheduler=none) and 64 fio
io_uring 4k randread jobs pinned to CPUs 0-63 (iodepth=128,
batch=32):

- Unpatched:
  * 60s, io_timeout=50ms (max lat 1.40ms): 9946 pass-2 calls,
    3 null_timeout_rq calls (all deadline - jiffies == +50 on entry).
  * 60s, io_timeout=50ms, without pass-2 probe (max lat 2.34ms):
    6 null_timeout_rq calls (all +50), fio exited with err=110.
  * 60s, io_timeout=500ms (max lat 1.22ms): 2764 pass-2 calls,
    1 null_timeout_rq call (deadline - jiffies == +500 on entry).
  * In an initial 30s run at io_timeout=50ms, a probe on
    blk_mq_handle_expired() also captured state=MQ_RQ_IN_FLIGHT with
    deadline=0 directly 17 times.
- Patched:
  * 0 pass-2 calls and 0 timeouts across 300s total (three 60s runs
    matching the above plus a 120s soak at io_timeout=50ms; ~20.9B
    I/Os, 28,571 timeout scans).
- Throughput (irqmode=0, 64 devices, 30s, io_timeout=50ms):
  * 95.6M IOPS unpatched (avg lat 80.77us) vs 95.6M IOPS patched
    (avg lat 80.71us).

Build-tested block/blk-mq.o with W=1 on mainline for arm64 (LLVM=1,
CONFIG_PM=y and CONFIG_PM=n) and x86_64.

Fixes: 12f5b9314545 ("blk-mq: Remove generation seqeunce")
Cc: stable@vger.kernel.org
Assisted-by: Gemini
Signed-off-by: Dom Huh <domhuh@google.com>
---
 block/blk-mq.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index b33d9ddae4b9..cf0f558f6cdc 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -1428,7 +1428,14 @@ void blk_mq_start_request(struct request *rq)
 	WARN_ON_ONCE(blk_mq_rq_state(rq) != MQ_RQ_IDLE);
 
 	blk_add_timer(rq);
-	WRITE_ONCE(rq->state, MQ_RQ_IN_FLIGHT);
+	/*
+	 * Order the rq->deadline store in blk_add_timer() before publishing
+	 * MQ_RQ_IN_FLIGHT. Pairs with smp_load_acquire() in
+	 * blk_mq_req_expired(), so that the timeout handler can never observe
+	 * MQ_RQ_IN_FLIGHT together with a stale (e.g. zeroed) deadline and
+	 * time out a request that was just started.
+	 */
+	smp_store_release(&rq->state, MQ_RQ_IN_FLIGHT);
 	rq->mq_hctx->tags->rqs[rq->tag] = rq;
 
 	if (blk_integrity_rq(rq) && req_op(rq) == REQ_OP_WRITE)
@@ -1726,7 +1733,8 @@ static bool blk_mq_req_expired(struct request *rq, struct blk_expired_data *expi
 {
 	unsigned long deadline;
 
-	if (blk_mq_rq_state(rq) != MQ_RQ_IN_FLIGHT)
+	/* Pairs with smp_store_release() in blk_mq_start_request(). */
+	if (smp_load_acquire(&rq->state) != MQ_RQ_IN_FLIGHT)
 		return false;
 	if (rq->rq_flags & RQF_TIMED_OUT)
 		return false;

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0.rc2.307.g244b56dba8-goog

