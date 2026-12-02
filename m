Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228650;
	b=O2jfEMah4bajFpGcxghDrJg2rY276IIBIr1ebdwzYrrwISm/xvZz9puWTD2lIolILzeJ
	 lV7LjRHIGTs3Z926xjGQcfbueY+6DjzZ/6hmNPinyWOE39jI0vVcNr+MiPowFW6MGEwSc
	 30MX821mJevcWHg8GePkEwrHLIurZ1apwpoaEe7ZSbs/YI5BN1TKZnK/t02OyNg2TexOm
	 JD74vBx3fPj56G/kwswi8J45dEMGCwJUr0ltOROOACpR52kJe5q0n9H5Qr7XrAOAWqq08
	 r8Bou6nKvlEmBU2BvGs0bQ288jC6dIM4tdg1CYy5LQBqfzLhWL4HDtTq87G5mt5KInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=DJLOnpTZjowepU0E6stkQd/wBDy06cfP8zky0R11Asg=;
	b=WUpNpRqHE6ROpW7Agplm57zIwEK88JHS3ehx5bRyBS2Buu8ZHrdj3KDEODHmiovBA629
	 oZVW8oyMS/urPtyhxvBG63qLhyBCHw9Yb5IuKOqOHQxMYGCX41vLTwe+lKquIfXIGoNVP
	 lqV15b28h3ABx9TC+2WMPE77nTXv29tE5kBObzm0UjcD49CFPAlBbOg2zkz92rZ9llgrR
	 HLZjVhj6z8ckHyVNvlInTQzwPFa8R1vtDoCE5dYoOEkF81SMeoFaLKqu3pfUnn5aui2E5
	 bPg0ubIhiuaqu1WIrK8/v97BldEyukSDPsSrLipGzjHejlNDEv/uoyCrMfmTCU10T8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C7I5qCvD;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7BC606A68C
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 16:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7BC606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C7I5qCvD
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-861598e3f88so12403710a34.3
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 08:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796228647; x=1796833447; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DJLOnpTZjowepU0E6stkQd/wBDy06cfP8zky0R11Asg=;
        b=C7I5qCvDieYNCPTYy8gbhdPXG3j3CxccqZznS3vNfJXtVCoJps26ofMwexEqyzaBHw
         f5xEdEFbSlyfGlH92Fo8PYwG44/2rHktAkXjySwhzEG8wJUFT6MZWwfzG+Bj+XGIUHR+
         8Q23C9a+QVU+K5wtMMU1VFykcTCGuqETZhkS4w5IXCHcZ0TSIfaLSe+CbaVxhSTt2fc1
         k0apzf4v+q6lln2/LE+Jf6y7EiJskPoLz0P5RvUtG/j17EM+Meb2Vgs1pzKNlfLEPz0Q
         BuA+qdxGeK6AHO/s8Rgzb3tgynRTLO85sBLJdUN1Ymg+5lW+FDlJgrblTO4oMjoa5zi8
         D/gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228647; x=1796833447;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DJLOnpTZjowepU0E6stkQd/wBDy06cfP8zky0R11Asg=;
        b=sWdnj1rPnxZpLUAoHbDaJifBGN3ZKx1o70f03Mgig+QEoab0oyvjjL1izuSy70DRTh
         UcTtHP/37JGkKac3wTkQ7fdLRItkm5jfiXr6RlZQLChNIb4N2XEg/PwncTuidj9takRB
         nVNHlpj+NZQe9UcCmm/QnYze49G4YQp8Dzbew0OYxMHivX6UMfb1zVqbkL9PjZDOxS/l
         vXQBeBpIVf4rxkO2PLNvjZdFWgL6nvetlr6G1TO1yXsNxwLq4OH0mrBUOIJe5CLrW8Xe
         1jvr71GYr8GzzyCIS5AFXHyDizwz4aWmZqJbt7dSlL6CRjmV8L+FyNZ2UBEHXBDIOuXf
         H0rQ==
X-Forwarded-Encrypted: i=1; AL+hErFlrHgzw+Cj1Wy1rMKuf8DflR9IR7i+jwZTl//w1IdsTaHumwUPc8xOwwNwtXkS6Om07R4AUgee17tsrQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+6ASc0eTgs2jO86EKm04Go+YlY0Onk0SKhj2/FtdQHfGbGUAq1
	XF6BF87N8az/nzEa8FcI5rG4v1+oKgt6V9QtZuxYnQgbD8Dm8wBF11LnBkkWkaQ2obNYM7tcY7s
	Atg6b3Vx3phS9dgRmiRE7NBZR+hRsDw==
X-Received: from ilbdx19-n1.prod.google.com ([2002:a05:6e02:4213:10b0:524:7f06:cd03])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:244c:b0:557:4340:4d47 with SMTP id 5614622812f47-57a09400d0amr49043779b6e.35.1796228646798;
 Wed, 02 Dec 2026 08:24:06 -0800 (PST)
Date: Wed,  2 Dec 2026 16:24:05 +0000
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261202162405.2044419-1-zhenwenliang@google.com>
Subject: [PATCH] block: order the bi_status load after the waiter check in __blkdev_direct_IO()
From: Zhenwen Liang <zhenwenliang@google.com>
To: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Hou Tao <houtao@huaweicloud.com>, 
	Peter Zijlstra <peterz@infradead.org>, "Paul E . McKenney" <paulmck@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In the synchronous path, __blkdev_direct_IO() checks dio->waiter and,
once it is NULL, reads dio->bio.bi_status. When the waiter is already
NULL on the first check, so that the task never sleeps, only a control
dependency separates the two loads, and that does not order loads. On
weakly ordered CPUs the submitter can then see the waiter cleared but a
stale bi_status of 0 and report success for a failed I/O. The completion
side already orders its bi_status store before clearing the waiter
through the fully ordered atomic_dec_and_test().

Hou Tao reported this in 2021, and Peter Zijlstra suggested smp_rmb() on
the reader side; that patch was never respun. Add the smp_rmb().

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Link: https://lore.kernel.org/all/20210701113537.582120-1-houtao1@huawei.com/
Fixes: 542ff7bf18c6 ("block: new direct I/O implementation")
Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
Compile-tested only (arm64, W=1); the barrier is emitted as dmb ishld
between the two loads.

 block/fops.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/block/fops.c b/block/fops.c
index 0843797..da7a7c5 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -293,6 +293,11 @@ static ssize_t __blkdev_direct_IO(struct kiocb *iocb, struct iov_iter *iter,
 	}
 	__set_current_state(TASK_RUNNING);
 
+	/*
+	 * Order the dio->waiter load above before the dio->bio.bi_status load.
+	 * Pairs with atomic_dec_and_test() in blkdev_bio_end_io().
+	 */
+	smp_rmb();
 	if (!ret)
 		ret = blk_status_to_errno(dio->bio.bi_status);
 	if (likely(!ret))
