Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612455;
	b=1UY1Xry7amckOr2ggee1RNgCdzHP4Sm3g7yaQXriF7m9JldsH1zEM6yehy54hc9N9Thf
	 X1Yq+bWVwVXx+jOBCNYCabJt8IpFsiYLlNpeHW+L+kWdPYNOdFk6taJqUfI3uztkBjYNX
	 jS3Uqvku8Cn3S57pUUmu4RMMN6mXFEJKE8AzArffbOkX4/VBMOk7hkyIo3z7xDdRAyjc1
	 XBUjtHALgrBP1CNB5PSf/XKWs1PAd7165XsQIPvCKfHHddQrotjSTBwOTSIyGWZJu+Ned
	 KdfLhVT8/EQ9c4SyKWGcBmK4xO2lLbnbu+R01PzIFcAwwrc2q7R/9fa+WpttNvGXczA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612455;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=44h+sA5MKZTnymenV06wUkqkKHp2g7XofdzfZn0xrYg=;
	b=urHcjSg7JNkLW4IwDrAaSvdi/kPN12eXSN9P8zw8a0JNalrdrAp6hcqIaglDnSksOP7F
	 3San/LLtXvS4BJZINSQFBpfbbV4jyrrv4kg/cIj6hhn3Ih4cjXoJ02918tXqVA4GFVQ08
	 WxY1NpfFfaEBmVHVbnRrh/kAGvF1g+sH59yitokPOoZWwxKt6YWLAiSTorXFDRqdnhXGs
	 GImZuztkUGxN4joQI+rTmKRkO3PfpUiolJQAxGiN1mrgc5FO03pAB2IWzKzHCpsq7lWAl
	 g/j+eVHZ3IbRAQMc5ZDwHTvMiDgtP7cagSqgdUMf9T+eZJjPdhy0iRu8w+0B++SzDvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRJfHpuy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC3B606A6B3
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 16:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRJfHpuy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 392CD1F000E4;
	Fri, 18 Dec 2026 16:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612454;
	bh=44h+sA5MKZTnymenV06wUkqkKHp2g7XofdzfZn0xrYg=;
	h=From:To:Cc:Subject:Date;
	b=gRJfHpuy7RYKmcC31Jk5hSwMO97p0JTNQkwMzvkdH6+XOgUkgxoOpLz4mtAAYAjgb
	 cEG8tt625MXPqatYc7Bu8dMdxkiHZJhYzNE2KK87S+OK0tWug7CNvs1A/SHrLIhp9i
	 TG0i/oNtBwmVvJtG8bpusAstgp/j15gfHgY3tfRdPX6T39wpGFkU1uIn2qOWPtG3+n
	 TvagPbPVvdNBl+sUK1znUF5rS8k93X4C+trnZOqw22C/sz5uck1SF1VoSdOCkemzWU
	 S/tECH54evbbMSuZibXwWijndG7Cjl7AsPEoPMRtM9d2hmrJkLk7aMIp3t5b3WyqOV
	 ehT4+WSKda9pQ==
From: Sasha Levin <sashal@kernel.org>
To: Yu Kuai <yukuai@fygo.io>,
	Jens Axboe <axboe@kernel.dk>
Cc: Ming Lei <ming.lei@redhat.com>,
	Muchun Song <muchun.song@linux.dev>,
	linux-block@vger.kernel.org
Subject: [PATCH] block, bfq: don't take queue_lock under bfqd->lock in bfq_schedule_dispatch()
Date: Fri, 18 Dec 2026 11:47:33 -0500
Message-ID: <20261218164733.3543882-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

bfq_schedule_dispatch() is called with bfqd->lock held and calls
blk_mq_run_hw_queues(). If the queue is quiesced while bfq still has
requests queued, blk_mq_run_hw_queue() takes q->queue_lock to recheck
the quiesce state. That inverts the q->queue_lock -> bfqd->lock order of
blkcg_destroy_blkgs() -> bfq_pd_offline(). When bfq_pd_offline() itself
gets there through bfq_bfqq_move(), the cgroup offline worker takes the
q->queue_lock it already holds and hangs. Removing an io cgroup while a
request-based dm device using bfq is suspended can do that:

  WARNING: possible recursive locking detected
  kworker/0:2/42 is trying to acquire lock:
  (&q->queue_lock){-...}-{3:3}, at: blk_mq_run_hw_queue+0xa3/0x390
  but task is already holding lock:
  (&q->queue_lock){-...}-{3:3}, at: blkcg_unpin_online+0x121/0x1c0
  blk_mq_run_hw_queues+0x21a/0x300
  bfq_bfqq_move+0x2e8/0x3a0
  bfq_pd_offline+0xfd/0x4c0

Use blk_mq_delay_run_hw_queues() with no delay instead. It only queues
the run work, which checks the quiesce state itself, and doesn't take
q->queue_lock. Let it reset a pending run_work to no delay, as
blk_mq_run_hw_queues() does, so bfq's kick isn't held back by the
BLK_MQ_BUDGET_DELAY run that the dispatch path queues while bfq idles.
No other caller passes a zero delay.

Found with slockdep.

Fixes: 6bda857bcbb8 ("block: fix ordering between checking QUEUE_FLAG_QUIESCED request adding")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/bfq-iosched.c | 2 +-
 block/blk-mq.c      | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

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
 
diff --git a/block/blk-mq.c b/block/blk-mq.c
index 54ccfc43c27c2..5e393b2f01995 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -2450,9 +2450,10 @@ void blk_mq_delay_run_hw_queues(struct request_queue *q, unsigned long msecs)
 		 * If there is already a run_work pending, leave the
 		 * pending delay untouched. Otherwise, a hctx can stall
 		 * if another hctx is re-delaying the other's work
-		 * before the work executes.
+		 * before the work executes. A run without delay can't
+		 * extend a pending delay, so let it through.
 		 */
-		if (delayed_work_pending(&hctx->run_work))
+		if (msecs && delayed_work_pending(&hctx->run_work))
 			continue;
 		/*
 		 * Dispatch from this hctx either if there's no hctx preferred
-- 
2.53.0

