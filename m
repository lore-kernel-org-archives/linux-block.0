Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680619;
	b=ONk+Z+82aHl2wnmGQ1GS1oVEaRA3AAlF8wbaqKbu7sK0FzWrSLBpEV2prTic0/6Qb26I
	 ifC801d27aNOEx0bjuOYoGYZfvcxmhVMh2YHJ9BYSZ41UNp7DkUsrGa83on+jP9RJDuEW
	 dudBoc5Iz7/vdwVlnUEZAJD4+D2q9kk/HAMU62HRnqrc2oNSJ0CWHYNii+vX8ISGjmUMD
	 VZox0q2g8PO4zib242UHvWrqh5FrZIp4/gat1pkf0MhrJd0bc9p6MrnKZxO/enBauxEjL
	 x1gcMuWPs5WgWE+FK2OJfcl7JR+vFlCAYK2E694TjJDjVscpk6p5TlM9ZUmK++Yvmew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=10f3g0y0tAjdf93512qn67OfHqFMNLlsrDk0IzF+1w8=;
	b=d8J4qPJwywNR0NDKvySb/kN0I0vYahVpj5RohtYjl5iQ4LORfRSAiLsEOP10FcW5ZmVK
	 b7Nza6E3ShF31EPAZFxHyfQkEj5U5nFxT0/AZUzhep8XyReSOUypJkz8j3RX/NPEtrlK4
	 kqWzTf/noWRkGXaeRNYTZy1UipWtvA6sBQ7Mf5yBB+xVdzOhQFLgsnM0TGDCmryf2S/IF
	 RGT5cSvGQwl6XDjcrvGFIpRyY44Neuvj4DEmG2r7BeuJ/u31DfLgIvwnNzy+653oHHci5
	 fu+b0xGQvlHsJ6uuZcb33rW86+fI574Kqa/Dp0uRJGbdcWnWzD8t40oHdAxo5Lme+KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irPqcxwc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E074C606A337
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 11:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irPqcxwc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 179E31F000DA;
	Sat, 19 Dec 2026 11:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680618;
	bh=10f3g0y0tAjdf93512qn67OfHqFMNLlsrDk0IzF+1w8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=irPqcxwca1AomRNI9QjwM0ydHyBN0ys4JpnGx55hgF35rmKJ0omLB3tf/J99E9yDD
	 5ByAN2Yks/rO9OeT03VWD2xWaNG4j5ZLmn/fZHmtH1nUSlmk6Uy0Jn3n0RnNWTjUA/
	 BiCsblo6snsk34QG/RXRtibxi3iqWZ1aCsKM1ILv6JWFXeCHAZ4Qr7qDweitapY9n8
	 YAeff7agAzjPS4Wt9ggeJmQh8202pYQex9DBTKqtCVE/mPCKdtuENjcktIDTReU6gl
	 FQCAgXTepK/G1SGxLBGwpNeHt7iTDOTtX5jMl45+IiGruxsJFsIgvZt8yvmTO8Z0Fi
	 fQPeC3/VrhEWQ==
From: Sasha Levin <sashal@kernel.org>
To: Yu Kuai <yukuai@fygo.io>,
	Jens Axboe <axboe@kernel.dk>
Cc: Bart Van Assche <bvanassche@acm.org>,
	Ming Lei <ming.lei@redhat.com>,
	Muchun Song <muchun.song@linux.dev>,
	linux-block@vger.kernel.org
Subject: [PATCH v2 2/2] block, bfq: don't take queue_lock under bfqd->lock in bfq_schedule_dispatch()
Date: Sat, 19 Dec 2026 06:43:36 -0500
Message-ID: <20261219114336.1550795-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219114336.1550795-1-sashal@kernel.org>
References: <20261219114336.1550795-1-sashal@kernel.org>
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

bfq_schedule_dispatch() holds bfqd->lock and calls blk_mq_run_hw_queues(),
which takes q->queue_lock to recheck a quiesced queue. bfq_pd_offline()
takes bfqd->lock under q->queue_lock and gets to bfq_schedule_dispatch()
through bfq_bfqq_move(), so removing an io cgroup while a request-based
dm device using bfq is suspended can hang:

  WARNING: possible recursive locking detected
  kworker/0:2/42 is trying to acquire lock:
  (&q->queue_lock){-...}-{3:3}, at: blk_mq_run_hw_queue+0xa3/0x390
  but task is already holding lock:
  (&q->queue_lock){-...}-{3:3}, at: blkcg_unpin_online+0x121/0x1c0
  blk_mq_run_hw_queues+0x21a/0x300
  bfq_bfqq_move+0x2e8/0x3a0
  bfq_pd_offline+0xfd/0x4c0

Use blk_mq_delay_run_hw_queues() with no delay, which doesn't take
q->queue_lock; the run work checks the quiesce state itself.

Found with slockdep.

Fixes: 6bda857bcbb8 ("block: fix ordering between checking QUEUE_FLAG_QUIESCED request adding")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes since v1:
- Moved the blk-mq change to patch 1/2.
- Shortened the commit message.

v1: https://lore.kernel.org/all/20261218164733.3543882-1-sashal@kernel.org/

 block/bfq-iosched.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/bfq-iosched.c b/block/bfq-iosched.c
index b21ddba30df16..de31c883605c4 100644
--- a/block/bfq-iosched.c
+++ b/block/bfq-iosched.c
@@ -470,7 +470,7 @@ void bfq_schedule_dispatch(struct bfq_data *bfqd)
 
 	if (bfqd->queued != 0) {
 		bfq_log(bfqd, "schedule dispatch");
-		blk_mq_run_hw_queues(bfqd->queue, true);
+		blk_mq_delay_run_hw_queues(bfqd->queue, 0);
 	}
 }
 
-- 
2.53.0

