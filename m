Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.195.37.255
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105311;
	b=wzIdIgpR/SL5tx9JLXs6vJEor90p5Y90lTWSubD1Eg6MBKZdvDFjF13buTph4L7WPC50
	 rUYxjqlMyUgf+JhRuhN0z21HUdg12lTOxlROAp27NfjK54v5+YIJnHdwMBJU1U18qTtTJ
	 MAK8UNJultMp12gElLlU6lz/98S1U771thCz7VM+hoe9qw9c19es6TXfsqqoQ5lo8TvEj
	 VNyzJ6KFZoZ0cfXhcBH63eqVNEA42aoFY+bMZC6gEUzbcYXPOiWIsxcWsabtWrBT7qTn+
	 8xNtdpLII8cMyHJn81Y5IhPX/K7Wb0QvkD2BIthtRsWQezkNVvFL/tYs+080NzDAPJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105311;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=B/2Re8i2YoUQgvAfJe43jnweKf8eFQSZ8w8QpEdAQf0=;
	b=Jdye/j43Ue99hXGWsGuqfU7Rcmyv4n4Cm5dpIr3gkgKoBnP9cDCgdJ0ima0VCzmw+rVf
	 B/A9BmjE0Sgs/fh04nlJC71oW9n97Xkdn+QaM9GS9olTROmTNMs4RVr1X/flyJ6qaLAs+
	 2QTvhIxepUo+ctpWdO98+izmBVO0v/7yW0cBJ4V/b4Xo64I0AXeFprmtHT2njJbgjjjz+
	 uMzHJW+ROW+eUC+UyX7y4goUH4g9JJTAUUyYEhxlzytEQR1aAloF+Kupn9ktpVcshewPf
	 CPKU9H/Kk1qBJndxqMpTeuSSgulBncqXvht4zpZtOn0YA8mKvdkkWCgSX3GO+XQa0Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dreschner.net;
	spf=pass smtp.mailfrom=dreschner.net;
	dkim=pass header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=ltH3EQCw;
	arc=none smtp.remote-ip=159.195.37.255
Received: from server-g12.dreschner.net (server-g12.dreschner.net [159.195.37.255])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CA3606A31A;
	Thu, 24 Dec 2026 09:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dreschner.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dreschner.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=ltH3EQCw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dreschner.net;
	s=202602; t=1798105308;
	bh=x+g+QtYBEWvQrqKKFB9nEjtH65lS0v5Ps/Z50KhzLXs=;
	h=From:To:Cc:Subject:Date:From;
	b=ltH3EQCwPOsG3P2U1wEFuyPxrjgUg2DiPGsrTQztUKqvJsp4G81hdn5MQGFQwj5UU
	 y6BepX9mtlhz3K+iasuytIXIX9mtN+8SvZz3ByjbV9nNFbD2RfdpK90hHv1SrdCyi2
	 +8fUV7bfufZC8s+Q7tFFaOdiAuCi2VmyTVIM/qe27kKNA7b0Kcv2eZTfPvk9tF1E9o
	 JXV5/VMqghhY2wkC4wvikrrdYqrpWBmRYq2SQIuYSiaYFdT5P/VMIo9rHLDmimHFId
	 OrmJid9sJu7zzvIvYWdByHvfYa9L0Dhy/zvR5CJbGz/EYvh8Mll9whjpFA/9m2tjFe
	 mQGxPYjhuu0XqGkLRVc4h1Y55pmvyrke31YjzqUxeLIXYFlBWrH3nZWfsGBocTAMlr
	 n+HKFFFukImXrLGqAZAXASs5q0S84gCmp78mGetxj184gQfYwjSpHBcH0Y7TxybxzI
	 H2ShbYdcYfxsX08R8OF4Q1tq1kjX7FaXfyM44Gfnc3ag4cBQx5UMLBHnKn2dGVGdld
	 j0OHFFKZQ2r0hjhgvOqUgt30dKhyvNedNcRS6OigF5FzjOlZOAmRhL6N8uRHlCvHxP
	 n2gX1SvN8P6CQVBcW4qCnBiz6kKusJKnGZc5gLwskxkWNQnMRXPvYYCZEgF4abbIlY
	 U0LJUR4nQOy0ilGIn+b7/0aQ=
Received: from tuxedo.lan.heidelberg.dreschner.net (p5dc2d0f4.dip0.t-ipconnect.de [93.194.208.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by server-g12.dreschner.net (Postfix) with ESMTPSA id 7501B5F7C9;
	Thu, 24 Dec 2026 10:41:48 +0100 (CET)
From: David Dreschner <kernel-2026@dreschner.net>
To: axboe@kernel.dk
Cc: jack@suse.cz,
	dlemoal@kernel.org,
	cassel@kernel.org,
	linux-block@vger.kernel.org,
	linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Dreschner <kernel-2026@dreschner.net>
Subject: [PATCH] blk-mq: release driver tags of requests that were not dispatched
Date: Thu, 24 Dec 2026 10:41:35 +0100
Message-ID: <20261224094135.3646592-1-kernel-2026@dreschner.net>
X-Mailer: git-send-email 2.56.1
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

Since commit 613471549f36 ("block: Do not pull requests from the scheduler
when we cannot dispatch them"), __blk_mq_do_dispatch_sched() allocates the
driver tags for a whole batch. If the driver refuses the first request,
blk_mq_dispatch_rq_list() releases only its tag. The others go to
hctx->dispatch with their tags.

If another queue that shares the tags becomes active now, hctx_may_queue()
allows fewer tags. If the other requests already hold that many, the
refused request gets none, and they wait behind it. The queue stalls until
another queue is marked as idle.

Release the tags of all requests that were not dispatched, like their
budgets. blk_mq_prep_dispatch_rq() allocates new ones.

This happens behind SATA port multipliers with command-based switching,
because libata refuses commands while another device is active. In a VM
with a simulated one and three devices, a test that forces this order
stalled 32 writes for 6 s in 8 of 9 attempts, and in 0 of 9 with this
patch.

If libata reserves the port for the stalled device, the other one has to
wait as well. When forced, two devices stalled for 6 s to more than 60 s in
3 of 10 attempts, and in 0 of 20 with this patch. On 6.12.122, they stalled
for more than 200 s.

Claude Code (claude-opus-5-6) found the cause, wrote the patch and this
changelog, and tested it in a VM.

Fixes: 613471549f36 ("block: Do not pull requests from the scheduler when we cannot dispatch them")
Signed-off-by: David Dreschner <kernel-2026@dreschner.net>
---

Notes:
    The stall happened on 7.4-rc2 and on Debian's 6.12.122, with mq-deadline,
    bfq and kyber, but not without an I/O scheduler.
    
    Tested only in a VM, with KASAN and lockdep. The speed did not change.
    Under load with three devices, I saw the stall only with a libata patch
    that I was testing.

 block/blk-mq.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index 5ae22d556..e5b488267 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -2072,9 +2072,9 @@ static enum prep_dispatch blk_mq_prep_dispatch_rq(struct request *rq,
 	return PREP_DISPATCH_OK;
 }
 
-/* release all allocated budgets before calling to blk_mq_dispatch_rq_list */
-static void blk_mq_release_budgets(struct request_queue *q,
-		struct list_head *list)
+/* release the budgets and driver tags of requests that were not dispatched */
+static void blk_mq_release_budgets_and_tags(struct request_queue *q,
+					    struct list_head *list)
 {
 	struct request *rq;
 
@@ -2083,6 +2083,7 @@ static void blk_mq_release_budgets(struct request_queue *q,
 
 		if (budget_token >= 0)
 			blk_mq_put_dispatch_budget(q, budget_token);
+		blk_mq_put_driver_tag(rq);
 	}
 }
 
@@ -2172,11 +2173,12 @@ bool blk_mq_dispatch_rq_list(struct blk_mq_hw_ctx *hctx, struct list_head *list,
 			blk_mq_is_shared_tags(hctx->flags));
 
 		/*
-		 * If the caller allocated budgets, free the budgets of the
-		 * requests that have not yet been passed to the block driver.
+		 * If the caller allocated budgets and driver tags, free those
+		 * of the requests that have not yet been passed to the block
+		 * driver. The refused request may need one of these tags.
 		 */
 		if (!get_budget)
-			blk_mq_release_budgets(q, list);
+			blk_mq_release_budgets_and_tags(q, list);
 
 		spin_lock(&hctx->lock);
 		list_splice_tail_init(list, &hctx->dispatch);

base-commit: 83264369f1ff6e6ae52d2fe3e9dda6d34a003b5d
-- 
2.56.1

