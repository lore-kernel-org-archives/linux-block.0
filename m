Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544626;
	b=LeP5Jy5YZY58S0UiCo514lObCVBmajCHl0JAPoLfV8mVsahoDjGipW/8yZs/NxF0ey+O
	 Qm+rXYpTbB7fFd8Us+e+/yjfzddATyW2AjMr1hzGS5n+3Heb+ufYyZwc0LRIXw0M2AaDx
	 KWp8A99IhdQkfo4L5Cz38I5Bw2tChF2ygj741ePzADNcGr2k9Z5BFYNhdRaT0AsiwKLOX
	 DYehEig7O6/n+fSp4HtJ+p7f3i0iF/o590ZML4qi7CqaMTtSKmDP4LIOLmkf7IaaaaBx9
	 1sKC2hl2MvAdKmyLkKt/96IfSWY15+W6pCrgPSTfGOvOq51o1RqpaY5tf9UO+sL1Rig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wNG/kH4TN57UdqV0KY1QFdEtPavyyHgQwlUoj/5SLtI=;
	b=t7FU10a13y/B88p+2XJWf1Ee1GxgH8/YYIcbWHx33Qx5xXhedxbzl+LAdFYjBSqv0pzq
	 UtIkGID6Nl65hhO/5cKo9yYSB2TJQSjHxPF57mpkR9tBRfGvm0+9e9FCyhd+4kDJIR3OQ
	 G1fHa9vowrxHEbVAR3FQO5HGrwjQyMbP0crdsVqMH4ORCyyNE/pkGXjmRtdazfqXa6/h5
	 kMoffLG2G3U4NrEC/1mpefPbINhGneGpWpJ+H+TQ+1n808V9JtqcNcdoZ/NnmIC9HxeDO
	 pdViZZoY0t5seLxwQ5vDJxOaWrYZ0QaNGx6b3vrUBsT5Sucn0VJWQrOtrnFkDGjf0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tRn3lNr/";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC16F606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 11:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC16F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tRn3lNr/
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so2346741b3a.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 03:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544625; x=1799149425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNG/kH4TN57UdqV0KY1QFdEtPavyyHgQwlUoj/5SLtI=;
        b=tRn3lNr/YvshPUqj0PL8JnwikuAuMFyP8F+ey/hhlH45giD2dxnO1w4KXxtLleCbiL
         fLVKlNOPBn23sCp190Ik6+H3O52gp912ivvZq0Vg+dlMGMatBXcX5RrEPy1O1oz0hCVr
         wd1o414PQVZa/B0GNZa/7ZTn1YnMXDMd/K3dREclnUkJSjzVtF3AgoZUdXvhMkxIMvX2
         tUXThLK+VxNun0AfF6niXip07ttC9TWPnPszNnpw3pVb3gUZboqHFpX86oh8OQdGMHKF
         m+k8GDH6TTt7n13bEJFwXQB75fxBZ0ipdeCMJ2PACxzpx6wldl3g1worPuUdGnyqLAzD
         PVkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544625; x=1799149425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wNG/kH4TN57UdqV0KY1QFdEtPavyyHgQwlUoj/5SLtI=;
        b=tiUeiPgTyMkMuNweSOA1dd8CZyB3lTZsVX8gfeaUIyxm3AORL+KllBm9NzxK+rQ/tQ
         +J2M5hfn5LMPPah7IWdBYaI0qfxkELrg9+0g9cEr1f3MrM4hvVyayXS/gvQL4VJ16AEl
         z9LuUjPt3WWgRJWgSlWXlN7xB13rsGx06LW8tJOn0oRN/FueeQgWFB1qK4mixJKs0kec
         cOZouDBMoxjoisLNG0yH/TC8GDIicSI4PplaEsQCWLP4ubzDhwOX5GU72O9DFQ910gxs
         gInN1tUtgjmCaMIMZV8SEYrEhHekaDm1lq5gElGOL+szZFA5e70C7wPwquaTAgRecLmy
         oJxw==
X-Gm-Message-State: AB4q+uExU+BGi9wwN/Fsz1wztpJovoLxWBsj5warBWIaHE9hyNJaQok9
	OcgEIrl051bJ222i1I2bscmfgW3P4zl7k8Xo4HKBvJvKRQPDXwrkgiUr
X-Gm-Gg: AZFdTZe4x5njGBT5uEWQ+NhAoe1z/qIyD/CSGTD1zTzx1p1qrN5hkTgh69FiYspYBub
	g/0r095CbT/H6cUjJ4ykhM32eS68ORpAoiNWBk9PFwGCm9gYelTdmslA7IRD6whArqv//90FZuO
	1II47X9DjfY6R1w/dBbiC38rGdl5BEoYJJ66CXU9ix7zTI9yTl+KwoPVdM0Ig87hCf2yGWZoreZ
	nc+G0UN8jrNWXtx+laHH7DhEzdZpNqyn5gIIS/rQZd0fYA6XDClwfax81Znq3+IhehGwPpOP/IR
	pBDR1mF0+/d0zlraHE4tmclw7pu2f8YFKlCmCG28zCt9iN1QGXhvry+pVldDjsGy6wkIWGSRg2i
	2b1mj0itvWaX6WdsYN3tO1hs2Fqvn/fVHLkufoh4yp/tI4VUHmd2DLVtilUwSVZTtYcu5AGatvm
	su016ovFzVTTXRajBZOf0/7+1XhLYIKpo6uK1GmyvRlXboT3SeUg3ruJwu5Nh0qUQRGcwMbEhbZ
	CmqxYVqqXkbsCwwL+uRjY07kDmOiddoKru/uW/62aLY5EVx3fzHmDe1uQL93HyWLBXVP7302Q02
	S0bnNfJMI4ASs/GfkRYrAUm8Tzn5QjjHw/oceLoa83RFDJqxFyS95vHqXC1wm6xupwZhYuMLXEs
	=
X-Received: by 2002:a05:6a00:2e92:b0:8e0:5b4b:309c with SMTP id d2e1a72fcca58-8f274e22c8bmr17810145b3a.44.1798544624837;
        Tue, 29 Dec 2026 03:43:44 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm22386063b3a.16.2026.12.29.03.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:44 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 2/2] nvme: emit capacity and read-only uevents after unfreezing queue
Date: Tue, 29 Dec 2026 19:43:31 +0800
Message-ID: <20261229114331.694765-3-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261229114331.694765-1-zong.carry@gmail.com>
References: <20261229114331.694765-1-zong.carry@gmail.com>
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

nvme_update_ns_info_generic(), nvme_update_ns_info_block(), and
nvme_update_ns_info() (for the multipath head disk) call
set_capacity_and_notify() and/or set_disk_ro() while holding the
request queue frozen via blk_mq_freeze_queue().  Both helpers call
kobject_uevent_env() -> kobject_uevent_net_broadcast(), which takes
uevent_sock_mutex.  Any other task holding uevent_sock_mutex can enter
fs_reclaim (for example in alloc_uevent_skb()) and trigger writeback
against the frozen NVMe disk, creating a circular locking dependency:

  uevent_sock_mutex -> fs_reclaim -> q_usage_counter(io) ->
  uevent_sock_mutex

Observed during fuzzing on Linux v7.4-rc5+ (d14d00a5fea1, Not tainted):

  [   55.111481] WARNING: possible circular locking dependency detected
  [   55.112757] 7.4.0-rc5-gd14d00a5fea1 #1 Not tainted
  [   55.115053] kworker/u8:0/13 is trying to acquire lock:
  [   55.116110] ffffffff886b77c0 (uevent_sock_mutex){+.+.}-{4:4}, at: kobject_uevent_net_broadcast+0x2cc/0x5d0
  [   55.118068] but task is already holding lock:
  [   55.119267] ff11000014468060 (&q->q_usage_counter(io)#16){++++}-{0:0}, at: blk_mq_freeze_queue_nomemsave+0x1a/0x30
  [   55.124488] -> #2 (&q->q_usage_counter(io)#16){++++}-{0:0}:
  [   55.126927]        blk_alloc_queue+0x544/0x680
  [   55.127949]        __blk_mq_alloc_disk+0x161/0x340
  [   55.129024]        nvme_scan_ns+0x156a/0x5ae0
  [   55.136923] -> #1 (fs_reclaim){+.+.}-{0:0}:
  [   55.138960]        fs_reclaim_acquire+0x7f/0x120
  [   55.141970]        alloc_uevent_skb+0x7d/0x230
  [   55.142961]        kobject_uevent_net_broadcast+0x35f/0x5d0
  [   55.152894] -> #0 (uevent_sock_mutex){+.+.}-{4:4}:
  [   55.157867]        kobject_uevent_net_broadcast+0x2cc/0x5d0
  [   55.159045]        kobject_uevent_env+0x51e/0x5e0
  [   55.160055]        set_capacity_and_notify+0x22c/0x300
  [   55.161157]        nvme_update_ns_info+0x2498/0x3780
  [   55.162217]        nvme_scan_ns+0x138a/0x5ae0

Keep set_capacity() inside the frozen section so geometry changes,
zero-capacity gating for unsupported metadata, and
nvme_mpath_revalidate_paths() remain atomic with respect to I/O, and
emit the resize notification via disk_notify_capacity_change() along
with set_disk_ro() after blk_mq_unfreeze_queue() at all three sites.

Fixes: cb224c3af4df ("nvme: Convert to use set_capacity_revalidate_and_notify")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 drivers/nvme/host/core.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index cb2773773398..126c0271ae3a 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2289,8 +2289,8 @@ static int nvme_update_ns_info_generic(struct nvme_ns *ns,
 
 	memflags = blk_mq_freeze_queue(ns->disk->queue);
 	ret = queue_limits_commit_update(ns->disk->queue, &lim);
-	set_disk_ro(ns->disk, nvme_ns_is_readonly(ns, info));
 	blk_mq_unfreeze_queue(ns->disk->queue, memflags);
+	set_disk_ro(ns->disk, nvme_ns_is_readonly(ns, info));
 
 	/* Hide the block-interface for these devices */
 	if (!ret)
@@ -2452,6 +2452,7 @@ static int nvme_update_ns_info_block(struct nvme_ns *ns,
 	struct nvme_zone_info zi = {};
 	struct nvme_id_ns *id;
 	unsigned int memflags;
+	sector_t old_capacity;
 	sector_t capacity;
 	unsigned lbaf;
 	int ret;
@@ -2561,11 +2562,14 @@ static int nvme_update_ns_info_block(struct nvme_ns *ns,
 		goto out;
 	}
 
-	set_capacity_and_notify(ns->disk, capacity);
-	set_disk_ro(ns->disk, nvme_ns_is_readonly(ns, info));
+	old_capacity = get_capacity(ns->disk);
+	set_capacity(ns->disk, capacity);
 	set_bit(NVME_NS_READY, &ns->flags);
 	blk_mq_unfreeze_queue(ns->disk->queue, memflags);
 
+	disk_notify_capacity_change(ns->disk, old_capacity, capacity);
+	set_disk_ro(ns->disk, nvme_ns_is_readonly(ns, info));
+
 	if (blk_queue_is_zoned(ns->queue)) {
 		ret = blk_revalidate_disk_zones(ns->disk);
 		if (ret && !nvme_first_scan(ns->disk))
@@ -2629,6 +2633,8 @@ static int nvme_update_ns_info(struct nvme_ns *ns, struct nvme_ns_info *info)
 		struct queue_limits *ns_lim = &ns->disk->queue->limits;
 		struct queue_limits lim;
 		unsigned int memflags;
+		sector_t old_capacity = 0;
+		sector_t capacity = 0;
 
 		lim = queue_limits_start_update(ns->head->disk->queue);
 		memflags = blk_mq_freeze_queue(ns->head->disk->queue);
@@ -2665,22 +2671,29 @@ static int nvme_update_ns_info(struct nvme_ns *ns, struct nvme_ns_info *info)
 		if (ret)
 			goto unfreeze_head_queue;
 
-		set_capacity_and_notify(ns->head->disk, get_capacity(ns->disk));
-		set_disk_ro(ns->head->disk, nvme_ns_is_readonly(ns, info));
+		old_capacity = get_capacity(ns->head->disk);
+		capacity = get_capacity(ns->disk);
+		set_capacity(ns->head->disk, capacity);
 		nvme_mpath_revalidate_paths(ns->head);
 
 unfreeze_head_queue:
 		blk_mq_unfreeze_queue(ns->head->disk->queue, memflags);
 
 		/*
-		 * Wait until the head queue is unfrozen before revalidating
-		 * its zones. blk_revalidate_disk_zones() takes the queue limits
-		 * lock and then freezes the queue on its own, so it must not be
-		 * called with the queue already frozen. This is also what
-		 * nvme_update_ns_info_block() does for ns->disk.
+		 * Wait until the head queue is unfrozen before emitting
+		 * uevents or revalidating its zones.  kobject_uevent_env()
+		 * acquires uevent_sock_mutex (which can enter fs_reclaim),
+		 * and blk_revalidate_disk_zones() takes the queue limits lock
+		 * and then freezes the queue on its own, so neither may run
+		 * with the queue already frozen.
 		 */
-		if (!ret)
+		if (!ret) {
+			disk_notify_capacity_change(ns->head->disk,
+						    old_capacity, capacity);
+			set_disk_ro(ns->head->disk,
+				    nvme_ns_is_readonly(ns, info));
 			ret = nvme_mpath_revalidate_zones(ns->head);
+		}
 	}
 
 	return ret;
-- 
2.49.0

