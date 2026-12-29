Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565688;
	b=WRqfGNE8YJfLNLwCmkKuOBvShAQFLdy0S5bvEFqpEhL5NjjCoRWaAywIFx2YTqnxfwQa
	 gMk9tFwUn4oZRmPiLOC0kCJIqsHuByWOGKdtHyiC4m3Pi1wr9Ki/gQLpniFBiwSZT/unz
	 NUXZg/JvBKHPtvCCop4Z5bGaiY9nwQ+tpGcPJpT5qjqDBUsOnD9lKEeeIOPdsUp7G+8GQ
	 kHTLbp0WN54y65Q6Xe0dLzicp5zzc7C3Xr0tKunvV4g6rhhZJY3GpJmkt+0305fkJaEsf
	 j+jqMz6DT1H/QPQvYjo47jTcVaFOQw/vjuvm/AFIMC0NUdPE6Vo1e8BSOXh1KHe0ndQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/bx0g64TAh2+nCkNZpG7L2MAlPt7VJsbMtN7GSofrH8=;
	b=2o3P8Frm3Q7lRvN7R6L8zrqOJ/sG+G9qg65jpFK4/3t6qqqkWc3C8c4hMHt7I5pRyWDI
	 OC95hNLuHRB+oiXT06DEqQWsHiLHvoz5NqwQLO0Cnk9nBoE6nqhNfSDRbd6XAJFTZ3JIn
	 yrHaVD158G9X9tmVSIKRS/TcHXOIvX++B2IcRMOFg6Lw5GmqFGQbP0SvSnS81jfw5AZ1b
	 XI8HUMfa4ioV5p/GdM5atCmJJQqWB88G/l4KVb7nQPE+fvl9AJFRxp9YZovB43TRUcO+8
	 n00TP6isldmn8Gkppa8YN0C60RDVqZnp28RBO9gD8YMlTufqHWtdUaGkz4YkRGCjBng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxmivCeF;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28407606A683
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 17:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28407606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxmivCeF
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12106498eec.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 09:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798565687; x=1799170487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/bx0g64TAh2+nCkNZpG7L2MAlPt7VJsbMtN7GSofrH8=;
        b=HxmivCeFxXDCocVNitLFnYTLvtKwWwCShRmLQJBMxYL6KQ+J43+3TadFTt717u4jzy
         mfMEPV7jzJDSjpwmkKC/QqeLwXOUc3mLd4b65mG61EOrjJVbbJ2YBwbmLUY0uf1HxdKG
         Voppk8uY5b+OoVWTJqHRKEDQwnqNrBasn2hxr1HMLxiEwcmQE+9TstBej71I0SY4B8fQ
         T5bYd5ERdfJJW61RGN7JzdHN9Q/Ois7bf60YdL9sb69S/iq3/TCcUy32UGDhUyEEEs+W
         Kg3j74XB8pWVaILFMUV7j1Yxa7cNcfxYUdIDr36r6GwANPDEgd2fVLiGBHt+o0t/1Gor
         +XjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565687; x=1799170487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/bx0g64TAh2+nCkNZpG7L2MAlPt7VJsbMtN7GSofrH8=;
        b=hM82q7T0XxuecIkawjt/CdnqZEZ1SM6qbu+qxsjqCiYiA3Kurx5ir03NE+YFHx6LrL
         wNiFqR+S51VaEEcnQFMqvRDrRl4a4/ktuKYGMO6vUNIUU31fK+kaJdvKZNW0tY8pEjNW
         JqDjq4/9uxOCZnGlMnXON5NWr+XEM3QuEllUbpVBqo5W3dr3g0RirE05uKuqD4WuvdyH
         UgNJ0+KvHwlOBfnzlXp420pPuOnDeS2m/cIu3wvBFL6JC6lKQmK7iN/K1BasLy1Jcgv9
         M90e0Tsz8EER/ssJ6LUM5ZCurT2SVitJp5Xsqt9x9FXfmZshBDsXVMo7LjRuW9/u9CsX
         5Kcw==
X-Forwarded-Encrypted: i=1; AL+hErHvpGqp6iq+BZnZKCn8IlgGNFQXyABgnyMyvsMeIGj6kC+O/Bq3Mt1T/zyTTnbH8fMYOlHYkOy0cevCIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqoosGnxjoiaiOCIFpFBjfFbLaOt47A8gK7oXaR5itpHfKWaMP
	RMbkiLQ7/tNh/hTITXsgKjgE1wIgGBGsgtctZ9WCxMRT3dt1/CfE5/r5
X-Gm-Gg: AZFdTZfwLz1OmaNY+0/XmvXn1NWbLOLnba1xOh2YeZ3RbfFyGFgCo8TDDqzHV4oFnhJ
	8LFpmNOwfT/lJEmYfKeXluIptfxy58KB1tXkoJCY7J3xHylaRf+x318A2HpcaOcQlhSqoyL3Cdm
	LspK5e+oE3cRyR2JuiPm7eQXpl7JbDXDcVSVIXVsxwgWw/WQlNYNJ2ZTW2YqKXcqel5PifLFSJI
	CI2VpDR0b8/6c0kcQRGSn30vUiT0ULjmcVQCBOHp6Sbw+5/MIuZReIKK44UBCEn7U/QdoItBxJp
	kJ3LJ117rduPpoRsjrzEoUkizuw+8Z0fJjROItKPnMNICY9sfjazbHVIQV1toDx6YbvtdP6N4ul
	ZLonY9/4XGme+sloubze00nKfPmWBbiSu+eGOI4A2bmj9vG8tZq7RhtAC8LtxLFIj6MFLX/+zvy
	x+JXCz6KcCMXGO2BaiZ4O50Turoaj9kg4mcrfIVVLdO3XDH4AiL1Z+K9a/NDLtUuLv0biXTj/yJ
	VqFLmU6dV4AJXaxEUFEzx4aRz3LAXPIA+0AMbe44Hx/4DOEovk2cWvYXKwGjYh8ujaB22Vyz+Of
	zjjjFLEtmu4odYVd1/HWflClZNE1A6EFBrMx7vX33ZV/Mlf8TDo15ut4+TbuJMIZeeoxmSpPpAK
	OQTMS7EFjtm0mknQXvm8aT1g=
X-Received: by 2002:a05:7300:6da4:b0:386:959c:11ac with SMTP id 5a478bee46e88-38b2787c0edmr32870383eec.6.1798565687106;
        Tue, 29 Dec 2026 09:34:47 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm54467541eec.27.2026.12.29.09.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:34:46 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@bacik.io>,
	Jens Axboe <axboe@kernel.dk>,
	Yu Kuai <yukuai@fygo.io>
Cc: cgroups@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+810e8f3d667f9bed@bugs.sh
Subject: [PATCH] block, bfq: unlink bfqq from old group position tree on move
Date: Tue, 29 Dec 2026 09:34:24 -0800
Message-ID: <20261229173423.997527-2-bestswngs@gmail.com>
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

bfq_bfqq_move() only unlinks bfqq->pos_node via bfq_pos_tree_add_move(),
which is skipped when bfqd->nonrot_with_queueing is true. Because
bfq_update_hw_tag() can flip nonrot_with_queueing from false to true at
runtime, a queue inserted into old_parent->rq_pos_tree before the flip
keeps a dangling bfqq->pos_root after bfqg_and_blkg_put(old_parent)
frees old_parent, and bfq_remove_request() later calls rb_erase() on it:

  BUG: KASAN: slab-use-after-free in rb_erase (lib/rbtree.c:443)
  Write of size 8 at addr ffff88800f87e5b0 by task kworker/0:1H/129
  Workqueue: kblockd blk_mq_run_work_fn
  Call Trace:
   rb_erase (lib/rbtree.c:443)
   bfq_remove_request (block/bfq-iosched.c:2433)
   bfq_dispatch_request (block/bfq-iosched.c:5310)
   __blk_mq_sched_dispatch_requests (block/blk-mq-sched.c:307)
   blk_mq_sched_dispatch_requests (block/blk-mq-sched.c:329)
   blk_mq_run_work_fn (block/blk-mq.c:2612)

  Allocated by task 132:
   ...
   bfq_pd_alloc (block/bfq-cgroup.c:517)
   blkg_alloc (block/blk-cgroup.c:372)
   blkg_create (block/blk-cgroup.c:419)

  Freed by task 0:
   ...
   kfree (mm/slub.c:7014)
   rcu_core (kernel/rcu/tree.c:2920)

Unlink bfqq->pos_node and clear bfqq->pos_root before dropping
old_parent's reference in bfq_bfqq_move().

Fixes: 8cacc5ab3eac ("block, bfq: do not merge queues on flash storage with queueing")
Cc: stable@vger.kernel.org
Reported-by: <co+810e8f3d667f9bed@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
 block/bfq-cgroup.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/block/bfq-cgroup.c b/block/bfq-cgroup.c
index 6039c6394689..a2d3d3d0e522 100644
--- a/block/bfq-cgroup.c
+++ b/block/bfq-cgroup.c
@@ -685,6 +685,11 @@ void bfq_bfqq_move(struct bfq_data *bfqd, struct bfq_queue *bfqq,
 		bfq_deactivate_bfqq(bfqd, bfqq, false, false);
 	else if (entity->on_st_or_in_serv)
 		bfq_put_idle_entity(bfq_entity_service_tree(entity), entity);
+
+	if (bfqq->pos_root) {
+		rb_erase(&bfqq->pos_node, bfqq->pos_root);
+		bfqq->pos_root = NULL;
+	}
 	bfqg_and_blkg_put(old_parent);
 
 	bfq_reassign_last_bfqq(bfqq, NULL);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

