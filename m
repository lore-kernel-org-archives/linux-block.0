Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683019;
	b=LLapF4PBM7f/45gb6Xe6R4zRt7ei9wrHqSCLGDvw5KZMvqiF3DZyermslz41ZzsiE3x8
	 xlgLcF38oUnfVIXQ9XaoubPfaD5BK/L/+2BprSYxrCooXMm3StHUPNfgu4e55WGKBWp/i
	 bzLAPWz2T9vjBJUEkRBB58TYhwNhwz0ukVeKZGodts3PI2zHGqXDNC2cGC7jTk5g2F8f4
	 NMESHZnan4Epm6q/i4bnu7b4uIhJWJb6lAGNmXhUWSzORuKARve2a84NRfqYnsL/5tdNI
	 UhvJ180m951xvdu7yYfybws5Q3M9BKBtKuxjN0rBgOw2ARloKM8U7LWyB9ibbUBGcyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yxYg/gdIxp3vJD95lH9anKgAoUzRJHR50HPyH74Jqlk=;
	b=QGfYfl2yGNKxSp0W6HAfFLBo3/qho5xDLn3gYbI9lj43cjWCHJw2ukky1F5ykX2LDEt2
	 oV/brqgkrrNELrzZCrpu5kauYpRTQxvRD12d2HnbcU93cYNXHM/1NXWKsgdjbFqYxbrew
	 JjfAM8Kf+BPmKuvW+CvbTZB3plxga8LWj8M0CNBFdioXGbdkach+/cormn14WQeL687OL
	 toaPItjcY6pm8GgRCzSosXIBt1HX2FvbD+Ydm1D5BaAQdDCyHmLjtpmj0QuMfOpLGLVx0
	 3xSuD9wKBTdySIwXXTIR9Xy8C9tTqVBLJQTNpQunjmrw2AJRPuANeVzo3JaXymdAcNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dhavale.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KjMzNeZl;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA96606A692
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 22:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA96606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dhavale.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KjMzNeZl
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so7635724eec.1
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 14:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796683017; x=1797287817; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yxYg/gdIxp3vJD95lH9anKgAoUzRJHR50HPyH74Jqlk=;
        b=KjMzNeZlEoFKBEHml4J3QCZIL+U4HIHo6dOvbBLI6VoRCAYz8ZViS+UocCO91AvkKD
         b9S6krC7ab8vUD750eOf4p7qKi0SczTimIPoQZzGXobjOYhYIshMVTOPVCpYRP43Hvk0
         fbmNPdiC5QDpcSowOwCH0/4jdacyfs1DJfC9fPIm5tdFV3v8BvpQ/uwny9O9sOcir0TW
         bPd+OKOvF/46sbewmQt/bsfFBpEdwO6fhAb4ivktbgH8XhS30HsoASv6CU40jzgbotFK
         3e1IAmYizxtOxm3DuVr5l9Gbs3X6Xi8pYMfhbFp9QGeWW7eEKr888hqpcmaNBd0f+4xh
         NfoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683017; x=1797287817;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxYg/gdIxp3vJD95lH9anKgAoUzRJHR50HPyH74Jqlk=;
        b=lucGue9uDb6HbBTaDzDvOacpuAN1NEJAnPnoh+PcjsEzJV5Awf9Pz1T4U9hjIQS4R7
         NVp2MEtS3kqltkAOeSzwXy07sw3pCl6XW9NaX2GegSJFYC7F24D5tQa2+X4hO37iIM2j
         s9EnoQdoloDLqDldmiWkhF0WY3xLb1A4DVXZq0bw0dVjzFPT3zcFc9KSLnE8O8vIdghe
         wem6htwL8MAfMR7r4xZzhptSdLkTdgByH7HvE+V/qzoRBkPJSjGlg74dyUFveTO46qAj
         n7mBK0pOijPhbFkThSuIZnLEpeqWr/i4txku3LC1VIB7kcON3Z93Zxn24QoznNq0Pk4F
         5JZA==
X-Forwarded-Encrypted: i=1; AL+hErF+BpDLrZ4naMD1hYdHmFCGigfSxw0zeRy2zIwx9lGMLXfgLD+Adbv8fKsLcgOJ4MWl7VBI5wyn2SLCqw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+gbTf2F9/oJgK+guqWrs7S/pHnOkZI3jLKYbpEcZkKLkCGASy3
	T7S6PWu/YzZHcBdHbdq1NLxF46mGxHfuSFEW+tLU2DmLQ40BLhQeqJIzB4B14NWoBj9iE+gmQMv
	+DzyYGBU32A==
X-Received: from dled5-n1.prod.google.com ([2002:a05:701b:42c5:10b0:1b5:a9b3:6bcc])
 (user=dhavale job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:ccd8:20b0:1a3:8d5f:6f93
 with SMTP id a92af1059eb24-1b5d70def34mr11908759c88.17.1796683016392; Mon, 07
 Dec 2026 14:36:56 -0800 (PST)
Date: Mon,  7 Dec 2026 14:36:46 -0800
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207223647.472703-1-dhavale@google.com>
Subject: [PATCH] ublk: set BLK_MQ_F_STACKING on tag_set
From: Sandeep Dhavale <dhavale@google.com>
To: Ming Lei <tom.leiming@gmail.com>, Jens Axboe <axboe@kernel.dk>
Cc: kernel-team@android.com, Sandeep Dhavale <dhavale@google.com>, stable@vger.kernel.org, 
	Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

ublk_add_tag_set() currently omits BLK_MQ_F_STACKING from tag_set.flags,
so blk-mq registers every ublk hardware queue on CPUHP_AP_BLK_MQ_ONLINE.
When the last online CPU mapped to a hctx goes offline while requests
are still in flight on that hctx, blk-mq waits for all in-flight
requests to complete before allowing the CPU to go offline.

Because ublk requests are completed by a userspace daemon rather than
hardware interrupts, the daemon may be unable to make progress while a
CPU is being taken offline. For example, on Android systems where
snapuserd uses multi-queue ublk to serve virtual A/B OTA snapshots,
system suspend freezes userspace (including snapuserd) before
freeze_secondary_cpus() takes non-boot CPUs offline. If an asynchronous
read (such as readahead) remains in flight on a non-boot hctx when
userspace is frozen, taking the last CPU of that hctx offline stalls
waiting for the frozen daemon to complete the request until a wakeup
event occurs or a hardware watchdog resets the device.

Like loop and dm-rq, ublk is a virtual driver whose userspace server
commonly stacks I/O on top of underlying blk-mq storage devices, has no
managed IRQs or per-CPU hardware resources that must be quiesced before
CPU hotplug, and can complete in-flight I/O from any online CPU once
thawed or rescheduled. Set BLK_MQ_F_STACKING on ub->tag_set.flags so
blk-mq skips the CPUHP_AP_BLK_MQ_ONLINE drain callback and lets CPU
offline proceed without deadlocking.

Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sandeep Dhavale <dhavale@google.com>
---
Note: Gemini was used to assist with root-cause analysis, test
reproduction; all analysis, code changes, and tests were reviewed
and verified by the author.

Tested on an 8-CPU VM running a 4-queue ublk server (Android snapuserd
via snapshot_bench) with an in-flight async read pinned to hctx2
(CPUs 4-5): before the patch, offlining CPU 4 hung in
blk_mq_hctx_notify_offline() and pm_test=processors suspend stalled on
CPU 4; with the patch, CPU 4 offlines cleanly and I/O completes with
verified data after resume/thaw.

 drivers/block/ublk_drv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 642b2d14b599..89e9d2d146e5 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -4505,7 +4505,7 @@ static int ublk_add_tag_set(struct ublk_device *ub)
 	ub->tag_set.nr_hw_queues = ub->dev_info.nr_hw_queues;
 	ub->tag_set.queue_depth = ub->dev_info.queue_depth;
 	ub->tag_set.numa_node = NUMA_NO_NODE;
-	ub->tag_set.flags = BLK_MQ_F_NO_SCHED_BY_DEFAULT;
+	ub->tag_set.flags = BLK_MQ_F_STACKING | BLK_MQ_F_NO_SCHED_BY_DEFAULT;
 	ub->tag_set.driver_data = ub;
 	return blk_mq_alloc_tag_set(&ub->tag_set);
 }

base-commit: 537338f3ca7edc90776bd6d48cb4b38dc3da7aee
-- 
2.56.1.987.g2ec0ab4260-goog

