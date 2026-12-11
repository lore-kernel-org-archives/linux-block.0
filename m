Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000794;
	b=NeNKCXWRgmCt8ZVf7qqqWpRbVV2pQnUDRYmAe8mmN2Enfg2HynSFXhAd6+Xzilw6FXJ0
	 kbb9wfRZ6OLkGENjLeS1eCcwp293aikqFz9NVXPtY/KP9PxW1S4GjHeAD2UwglBW0qJwd
	 8IVX5hPFLDcgCZg6OZLO0HhK9R+MfldGyF4vg7jL4gKrz9ZeQi/vRLH3uNK8W8eVJSqr+
	 kIWwFwpaJW55P0nwzY7HytzvFWL3mXnkwVEPVPUzu4RCsXRPzN3dIL5uxIwIJdaUGx4jw
	 ENvHSZ9MGanwoFZIChRXbbvPguZ9pggRsik1bM6/5KsyKOD6DJL7Tzv4Y1bFTKmjahw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000794;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=TjQmVUnATPIwU4Qs6a1QKmstdrRz1lz/0Xtf7UC53M0=;
	b=sli+INV7xjMtZdT+EG+/oku/FROS6yvlyr+pcq8JJnTX8UO3JXyqxoYtIbnSMjhHFMey
	 uYbb1wwNErwcEJc04cGr1v4p5ddTJ/SciOPsNz+Chvj1wKP+LI91vtQgMwVFv/LRXNT8T
	 a9BKTTEsSjouda4Ou7YxUYHNdMrYALHUTMgZEOtCI1CRl2puVDmn6PLfkOEDoA6gdmdtX
	 jBwgRkGtcohyxavZdkliwXWD3jDkv7m37qgzEQr/I/eGax33nHKurnTqfM01JPYH+xAZH
	 7m2T8IvwwmYFmo0f2ze9qWuXscJeSZmK8z8pq6Prx/RCz6FZovMxptvjtK+oI0EEfpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=G4VBLrR4;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657B7606A680;
	Fri, 11 Dec 2026 14:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657B7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=G4VBLrR4
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709e93c3f;
	Fri, 11 Dec 2026 22:53:07 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Justin Sanders <justin@coraid.com>
Cc: linux-block@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] aoe: initialise aoenet before publishing the char device
Date: Fri, 11 Dec 2026 22:53:05 +0800
Message-ID: <20261211145306.1635232-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26597f6a503a1kunm17ecc6e9e2ab7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHhpMVhpOT0JPSEtDQhlMGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=G4VBLrR4dlU0lR2gMe419qcSEyHhMbUqJ0aufAngHcV1/px0v9hSFjql/7Q8dZunuTtVWoVOEcoNl/tbQ7CcTK+HnDKVxjZRpF8d1+eZ2PzqN/KfgZujtWhMXbAcox/FPDo+Bmg8sIsqW/b4kxJ6UGavRQvV5qcDEtCqO9va7Q0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=TjQmVUnATPIwU4Qs6a1QKmstdrRz1lz/0Xtf7UC53M0=;
	h=date:mime-version:subject:message-id:from;

aoe_init() registers the /dev/etherd character device with aoechr_init()
before aoenet_init() initialises the module-static transmit state in
drivers/block/aoe/aoenet.c (skbtxq, txwq and txlock are file-scope BSS
objects, only initialised by aoenet_init()).  register_chrdev()
(aoechr.c:291, inside aoechr_init()) makes major 152 reachable as soon
as it returns, so for the rest of aoe_init() a root user writing
/dev/etherd/discover reaches aoechr_write() -> discover() ->
aoecmd_cfg() -> aoenet_xmit(), which takes the uninitialised txlock
(spinlock bad magic) and then calls skb_queue_tail() on the all-zero
skbtxq: __skb_insert() writes prev->next with
prev == skbtxq.prev == NULL and the kernel oopses with a NULL pointer
write in skb_queue_tail().

Trace from a v7.3 KASAN test kernel with an unmodified aoe module; a
test module held aoe_init() at the end of aoeblk_init(), before
aoenet_init(), while a shell wrote to /dev/etherd/discover:

 BUG: KASAN: null-ptr-deref in skb_queue_tail+0x58/0x90
 Write of size 8 at addr 0000000000000000 by task sh/76
 CPU: 1 UID: 0 PID: 76 Comm: sh Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  skb_queue_tail+0x58/0x90
  aoenet_xmit+0xad/0x100 [aoe]
  aoecmd_cfg+0x323/0x420 [aoe]
  aoechr_write+0x9d/0xd0 [aoe]
  vfs_write+0x1b1/0x7d0
  ksys_write+0xc9/0x160
  do_syscall_64+0x116/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000000
 Oops: Oops: 0002 [#1] SMP KASAN NOPTI

Move aoenet_init() ahead of aoechr_init() and reorder the failure-path
labels to unwind in the new order; aoe_exit() already tears aoenet down
first, so it needs no change.

Fixes: eb086ec59667 ("aoe: use a kernel thread for transmissions")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/block/aoe/aoemain.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
aoe module built from the unmodified v7.3 source: with a test module
holding aoe_init() for 3 s at the end of aoeblk_init(), before
aoenet_init(), a root shell writing to /dev/etherd/discover produced
the report above in 3/3 runs; with this patch applied the same test
gave no report in 1/1 run and the module initialised normally.
checkpatch --strict is clean.  The aoe_init() order is unchanged on the
torvalds tree as of 2026-12-10 (aoemain.c checked directly), where the
patch applies.  Call-trace frames above the faulting function and the
user-register lines are trimmed from the trace.

A reproducer is available privately on request.

diff --git a/drivers/block/aoe/aoemain.c b/drivers/block/aoe/aoemain.c
index 3b21750038ee..e316631c13ea 100644
--- a/drivers/block/aoe/aoemain.c
+++ b/drivers/block/aoe/aoemain.c
@@ -51,15 +51,15 @@ aoe_init(void)
 	ret = aoedev_init();
 	if (ret)
 		goto dev_fail;
+	ret = aoenet_init();
+	if (ret)
+		goto net_fail;
 	ret = aoechr_init();
 	if (ret)
 		goto chr_fail;
 	ret = aoeblk_init();
 	if (ret)
 		goto blk_fail;
-	ret = aoenet_init();
-	if (ret)
-		goto net_fail;
 	ret = aoecmd_init();
 	if (ret)
 		goto cmd_fail;
@@ -76,12 +76,12 @@ aoe_init(void)
  blkreg_fail:
 	aoecmd_exit();
  cmd_fail:
-	aoenet_exit();
- net_fail:
 	aoeblk_exit();
  blk_fail:
 	aoechr_exit();
  chr_fail:
+	aoenet_exit();
+ net_fail:
 	aoedev_exit();
  dev_fail:
 	destroy_workqueue(aoe_wq);
-- 
2.43.0

