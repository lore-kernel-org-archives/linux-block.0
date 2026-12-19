Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680618;
	b=P2ujpgPtMDW4koZhPWN95WpwHkhUGv0xPT43b7+EyD2yzlNexCGhQ3OpYC2yARUhfMqh
	 vYMs3Kper+IF1DSBPXG0uqHitXZKSJ7Y7DCrRhjMMtLPEwgixurOrePzWNLoMF/Le0iGC
	 OvzvkmS8V35riBoJSu5/4dwb8ctBSZl+/j2/H7q/BrRVqiiGTsCnaWi9cp9nyXS1oqVMQ
	 QT0Trrm3xgC/Rh0ggb2p4tVn0hMlr3rSOW8bBXBbmi08DkuZUgtjSDq2MRES3vJphlMqn
	 ezTYFRGdOAEmvE/+3tMcMf2Gbdmu1+n6PON5vtn+qJm7QRkm08VWTeqBjk+Bhy5q5nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mYE6+RQzjvnTIls6oid60kL7PQR25zhIG7EFSiBgHgc=;
	b=5VeAK2ien/s8DjrqAOUYZbNh89TwPMyb5WEbL7Tm6EoTaL54eLUFtq8a8g2pfUooQ08i
	 2yZeKZ55P+kEU+Y7rq82lAIH8EKeoSOSHKhNFKY7tRr5btG0PY65aTI0OSOzScoWTLP0m
	 oZ69MHcez+GpPcXyqlBQdne+6KScU8Aj6NRqz0JBC02/dN0QiNrr0osZAehBKgQu2/Yzo
	 v/Z52C/yOLKLQNB3p0heZMl9lI0HrQ5f7JCRlSv5V3hf5+ylLctnhQYiDZD/Gk52Z8kKY
	 BZQkOb9Wm9CrA5n+MJNHv7Au+y9GYkSk3ShuzAi9pfhcgvmeQ4C2km6069uQEoP9uJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2Qwk2lA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B2E606A32F
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 11:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2Qwk2lA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 211AA1F000D9;
	Sat, 19 Dec 2026 11:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680617;
	bh=mYE6+RQzjvnTIls6oid60kL7PQR25zhIG7EFSiBgHgc=;
	h=From:To:Cc:Subject:Date;
	b=W2Qwk2lA18uFjDEwtQA8ZDgZzsHFebGEGKf3yWUFtBfdzxuwlfwZU4CqHjUZ4Zxb2
	 B/xSD5P6aIsmyT5z7r5EBLmQPwsqic22vcAFpGauPsJBbhFu6yAatpwGQlXIUPpXD6
	 CxtvKbOSX5J80i66eSOuUQKcuw0bKNWa+ZbkjDEIXMGDxJoFoKWEEmjm24AqM904PO
	 ixOmDpotBJoFtD9GQ24VH84mIwCnXaeBXjwJ2cMWo6aYJvbyNRCOiqCkcXdyscgGUz
	 Rgt0LA6cG+3Rk6UJ2kaNL+D33ySwLzKMVQ/w4G9WtXpCxyNh/TMkwaFQAWMQe4U9qT
	 Pi6+eG1Mtj5aQ==
From: Sasha Levin <sashal@kernel.org>
To: Yu Kuai <yukuai@fygo.io>,
	Jens Axboe <axboe@kernel.dk>
Cc: Bart Van Assche <bvanassche@acm.org>,
	Ming Lei <ming.lei@redhat.com>,
	Muchun Song <muchun.song@linux.dev>,
	linux-block@vger.kernel.org
Subject: [PATCH v2 1/2] blk-mq: don't skip a run without delay in blk_mq_delay_run_hw_queues()
Date: Sat, 19 Dec 2026 06:43:35 -0500
Message-ID: <20261219114336.1550795-1-sashal@kernel.org>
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

blk_mq_delay_run_hw_queues() skips an hctx whose run_work is already
pending, so that a new delay can't push back a pending run. A call with
no delay is skipped as well and waits for the pending run, such as the
BLK_MQ_BUDGET_DELAY retry, while blk_mq_run_hw_queues(q, true) would
queue the work without delay. Skip a pending run_work only when a delay
is asked for, since a run without delay can't extend a pending delay.
No caller passes a zero delay yet; the next patch makes bfq use one.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes since v1:
- Split out of the bfq patch.

v1: https://lore.kernel.org/all/20261218164733.3543882-1-sashal@kernel.org/

 block/blk-mq.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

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

