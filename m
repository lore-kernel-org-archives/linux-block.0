Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357903;
	b=fQV2YBQ1eYruY0zWTWBREH2MYCS+CcAvO8g/tP336GGCJtQJtF6+CZoVzkF3V8E+vMRG
	 vcZ8ez1EFZw2htgXWI632IMMHIEckTu7TbzrAiy7CiA6aKnBt10CpbX4vgAsVHLaoZwY3
	 LEHS5tn12aH5QZi1pNKib5JmIDidUwr+PHxeIaC332j5H29xJrxXYo8RxdQ8BMaxAyU20
	 GoknltnYsG2GwrwcIAoZHjgduAbcq+uz7LfeG9CB/gdjHSZp/Dg13JnUrt01J/qTiDnDn
	 ZZv8PkGQj+tEaf6vE+ayQ+c+lb9TZURXLLt/+w4bk1TXKgYKhTovUWmpx6qF+FgKK4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pcjatc9Vtz+SrKxrnkk8SqJicLdqHyMG+o45js5f1A8=;
	b=WResDO6rrNv0jnwRGpgblv0hlElf/rTeUpr9rJ90BlafMa5l1ODaqyStxmUYQQ9J+nmL
	 2TUOUaGqgz0927jJR+t8sGhXluJBzPZBuk/9+e9jUUqmQVUVNACyj/cXOT+BAzKBiFm7j
	 k99qwKuPj1HmRxaTTLuLOIiWBzcRyxxsHi64UMzCCJChDHVsrrpMvUKirM46KVR86Tzc9
	 q3JFv2O+eIRpxREyo7Hqjs2Qreh1YLwPkO03gw6M7s6xjtbHkEkkp6Blzamuk066a5xx+
	 aN64Q1wwSEMpufjJ+iL2NtjPRdkfz6Y614oD+GfvPBCiKkW+jNeLRyvR+OlXgZZeUOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yk+V2qWQ;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236EC606A32E
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 18:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 236EC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yk+V2qWQ
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-483c607ccb4so562094fac.0
        for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 10:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797357902; x=1797962702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pcjatc9Vtz+SrKxrnkk8SqJicLdqHyMG+o45js5f1A8=;
        b=yk+V2qWQ2bQmLn+c8nGF1CYM/gcotx6dfO/NV2CQJyZG8OVio1C2++thirX8LvzeMJ
         ZOAMAjQkZfUi4RRfxUN4CsbvF/PsOfaupyjYn3gyKawz/Zv386KFtE0Ry3/v49jqHUym
         cLCTL/NSQCLmAEgYg/XZxoMIklkEPeFt2TVT6ZDD2akR/LJPnypzTfNle55P3iTXe3XU
         tCm0b1wffVrgMItpBrP2Zv2/INugb34onKWi7JWPpZNiSHv7qIkdYOTPlUdosZjCsXMD
         dEtZQTkilxXbbrBlHjKFepPT6XqG4/iA/b1NUWHc7557OyzOcA8yz7/xBXzhNrKXH/XP
         njNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797357902; x=1797962702;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pcjatc9Vtz+SrKxrnkk8SqJicLdqHyMG+o45js5f1A8=;
        b=wJ8DGYQaWKPZhdEgfz3Je43GBa+G+6svnzQlmHtBMEKq2DfgBcOo0+5/ea93BeLcEq
         KqXmHBm/3cB0EY/QtqcWIRw1ijiexaA8e+jSvpWzXUGiP3uQvyVduLDftKU0fVd0jbwx
         UazdMt4CwBlRzGzLg1yFW/dnU0vX+4QsZEAsLHlUbkscH6U2K6sIAFvHYJSXXiduN74F
         QmevxqJ8yjr9GV5YT69Gkmby1nq8E3aGIJvb/7chUouzvzmTn5Z0kLplDs/gS5G+/jpG
         4Cip1K0aB4aJl3i8ZgH2T4HpVReW21lbo+kWZLKamB8m/w5i9xG+Za56cCYYTGN8DCoX
         r5fQ==
X-Forwarded-Encrypted: i=1; AL+hErECmlU1zl9ZBdiRghI+J/t+0Qw6JRKbCQQOvv8gm6GlHiBJlPfsgpA48BmtuLX772p2fcMkZRnXF6CF6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFW0wkpErsOmjrwq53dWnl07aUBmhmOUbtcSAA/qTmJe/GTp1fW
	4dc2M8pM3l6G8a0RUGsQPPDo8d6fYZuGwVOiMrYgIOj9KkJQEveOqcqh
X-Gm-Gg: AZFdTZeJXI5+To02uGJuYe2gkyXzN0bbM8Ct/dhemvQwvVRVpO2EL8mpT+Qo8xxcuVl
	xp81qIwP/xN79jCQ3NS2TxXkiec2hPSEwWt1cBVoMCI7PLEDGwoHfG5BiwdGVbrJU5GzGwTFIMq
	H85v3OBqXEssT/rFXD3G+Ye3bXnW4ZHrPJNharh+MEkcNmV4XjQE1LJTkxXViTNT6JvSBV733si
	iZrimDdPRsB4jyXL73STiilciL/lnEL7VNWfW0VBPTzfOfzXHbV9rq2oR885tJQTEeeKbOXjr/0
	TS9+MlHw7BBLaSJforrvJT9vm7KWa3B00jooyTn5dz1Ug8yqICbUfh/7MfqWZwGAb0Eh1k4lEro
	TPS4mU/tK5oO2SKOzoVPOBtUrHboR6Btgkv77naPH3daOm+qpMLIWB0HK02SnL3+hxkTDGZC7Yt
	ksKq6u2WX1gz4n91FvOQaUhFuk0cH5QQtD8xTiAfyZsRVTos+prI+HCOmGlCzOgBfDcvnzELqAN
	KdCkpALe+UAU/Lm8YVQaWlpdz/hKJfIo1qAITnmE+Xi4zpZXqaEwdQKDf00xhdgkveLO8YMR4no
	SgdMyNb76fQzioTNgd5JyS64707FkCB85EcTwIR60xnEFTHj2O1illBUriO46Py0KzSSSUq0XYB
	FwD5FBNpF+yC8wgDxvR6xiT6LxWbbKy2PkHVhP9cV7ffZaQq/0WvWAOuvV+F4jnRMn6ncrKA/EY
	3wG5R/ZHLui68DbU25DQpJjmjYznGR7En/Ow==
X-Received: by 2002:a05:6871:d216:b0:4b9:7bfe:14b6 with SMTP id 586e51a60fabf-508c2a54ff7mr353709fac.17.1797357901878;
        Tue, 15 Dec 2026 10:05:01 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1810asm2066959fac.5.2026.12.15.10.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:05:01 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>,
	virtualization@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] virtio_blk: set up the queue locks before finding the virtqueues
Date: Tue, 15 Dec 2026 18:03:59 +0000
Message-ID: <20261215180458.3089298-1-oss.patchbox@gmail.com>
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

init_vq() initializes each queue's lock and records its virtqueue only
after virtio_find_vqs() returns, but the virtqueues are live inside it,
and vblk->vqs comes from kmalloc. A device that sends a used
notification that early (the spec forbids it before DRIVER_OK) makes
virtblk_done() take an uninitialized spinlock and pass a garbage
pointer to virtqueue_get_buf().

Initialize the locks before finding the virtqueues, and let
virtblk_done() use the virtqueue it is given.

Fixes: 6a27b656fc02 ("block: virtio-blk: support multi virt queues per virtio-blk device")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6, same virtio_blk.c as this base) with
KASAN, in a QEMU/KVM q35 guest with virtio-blk-pci. A test-only QEMU
change posts a used entry and raises the queue interrupt as soon as the
driver enables the queue. Without this patch the guest crashes in probe
(3/3 with one vCPU, and once more with two):

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000009: 0000 [#1] SMP KASAN PTI
  RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360
  Call Trace:
   <IRQ>
   virtblk_done+0x199/0x2f0
   vring_interrupt+0x204/0x560
   ...
   vp_modern_find_vqs+0x7f/0xd0
   init_vq+0x425/0x8b0
   virtblk_probe+0x464/0x1eb0

Here the stale vq pointer happened to be NULL. With the patch, the
driver logs "req.0:id 0 is not a head!", the disk returns I/O errors and
the guest keeps running (3/3, and with two vCPUs). Without the QEMU
change, both kernels read the disk normally. A W=1 build of the file
shows no warnings.

 drivers/block/virtio_blk.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
index 2b462005cdb6..449aadbf854f 100644
--- a/drivers/block/virtio_blk.c
+++ b/drivers/block/virtio_blk.c
@@ -366,7 +366,7 @@ static void virtblk_done(struct virtqueue *vq)
 	spin_lock_irqsave(&vblk->vqs[qid].lock, flags);
 	do {
 		virtqueue_disable_cb(vq);
-		while ((vbr = virtqueue_get_buf(vblk->vqs[qid].vq, &len)) != NULL) {
+		while ((vbr = virtqueue_get_buf(vq, &len)) != NULL) {
 			struct request *req = blk_mq_rq_from_pdu(vbr);
 
 			if (likely(!blk_should_fake_timeout(req->q)))
@@ -1025,12 +1025,14 @@ static int init_vq(struct virtio_blk *vblk)
 	}
 
 	for (i = 0; i < num_vqs - num_poll_vqs; i++) {
+		spin_lock_init(&vblk->vqs[i].lock);
 		vqs_info[i].callback = virtblk_done;
 		snprintf(vblk->vqs[i].name, VQ_NAME_LEN, "req.%u", i);
 		vqs_info[i].name = vblk->vqs[i].name;
 	}
 
 	for (; i < num_vqs; i++) {
+		spin_lock_init(&vblk->vqs[i].lock);
 		snprintf(vblk->vqs[i].name, VQ_NAME_LEN, "req_poll.%u", i);
 		vqs_info[i].name = vblk->vqs[i].name;
 	}
@@ -1065,7 +1067,6 @@ static int init_vq(struct virtio_blk *vblk)
 			goto out;
 		}
 
-		spin_lock_init(&vblk->vqs[i].lock);
 		vblk->vqs[i].vq = vqs[i];
 	}
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.56.1

