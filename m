Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224561;
	b=UyGY7He42f5iehQL1iuBEec6Y1H1GdIA63tZd3ER4kxQfboJ/AsFgwRX8g/Pe+EOdHrj
	 88imPaO+bBmBwC2d2RVQghwtuV4VdwTd2q4cT4cfousCV8dQYM2qkcSRgtm/lO5tPM/Bp
	 6tASHC8conCf54WvZnZNse90qBZ4OZSL5gXJbsYTa1FababJag5YKZYuX+cxW35+yvwqZ
	 9wa7MlpO59lC19AmkHCAojQ3mebOvAS4Mlq3nLQpYq8xz55M2kHwbjCjntlY1Nq6zZqB4
	 SnroFE8TNzDeA+RRjzoJy2I+LAN7VnwaP8MCAtE1TAOy6nyzlYjg30L2f48goiJNrLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224561;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=XTe7Cgek3fggPLcds1Pacpk2RtMehaZFIr5u15OlTxM=;
	b=ltkEUDmHc4BG4g2p7Y13OoR5uR5YmsnbCZdJioWd2mQimRr6sF9GbptJhUlFCbC/0th8
	 s3tQEp8Nqs4j0UepzZEK4gNFI5S0cK+niIplRZKYpawDIZLV8knlNbhaJtce6Pu4ie3ql
	 nr3MZTFiDDI4WLUzRiWmMJ7rKIaxOh3nmY9H6ftoalveXxUDfovDNJLvNhZb0Z3f1pUo2
	 4I/yiGPjXQ2H6VGeDCnO7GkfQZ+vVL0or4vFmsROG8da6AhsLITdNnYVfsEGgrl7LoKno
	 lLk55Jjx9/r9WGArdjlw3+W0pH1cYHbUyCnCIo18uf9921RzpnzRhBKEFaJUuVdGXeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=2+K60dAf;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B92606A331;
	Wed,  2 Dec 2026 15:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B92606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=2+K60dAf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1796224439;
	bh=XTe7Cgek3fggPLcds1Pacpk2RtMehaZFIr5u15OlTxM=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=2+K60dAfI58LJ0/xIB5NK5bsz1IVV9dRt7vxOKmsLNNc60ESv2fk6LjPiIQtsIYbd
	 fudu9Ee6/QCswjD9FAW/SBLHpfpVkzi7Xxyboup+YNKc6RHSrRXvkMqMbANMmBrTeK
	 juPB8kdRn4UHrK8XkeIP73SVsIZM4EA9x9qi04NU=
X-QQ-mid: esmtpgz15t1796224427t882b3e96
X-QQ-Originating-IP: TIUXfQkSTLj1TUbwRJUwomcGQeEr5g67EBlubKQyD10=
Received: from hepeiyang-vm.wu.lxd ( [36.152.24.145])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 23:13:44 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 12120325741172858499
EX-QQ-RecipientCnt: 7
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: axboe@kernel.dk
Cc: ming.lei@redhat.com,
	fengnanchang@gmail.com,
	linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peiyang He <peiyang_he@smail.nju.edu.cn>
Subject: [PATCH] blk-mq: fix null-ptr-deref in blk_mq_run_hw_queues
Date: Wed,  2 Dec 2026 23:13:40 +0800
Message-ID: <F5E00FBB97BC76D9+20261202151340.2228227-1-peiyang_he@smail.nju.edu.cn>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: OXhWvHhbOVwt58pyLkyE84ik4Xesum/nlQmS7KZ3CSB77tMY2NDTaexE
	oEzs9a/7rQ3aPPeOhA4aXN1vVJPdPPgNaEjKdGrpLEiyQeXHuaXdER1T6mPeubzbtdP4qvM
	izzK0RCFkYJNWgYCk8Ftjw02wWr368cKRKB0sI51KfkgSETt0pjqKKzg86HJDn+9dPYUHBw
	mka/aXBht38/wzHPHGOd7PirBVluDxYQM7MSNM8ZrqO707rtvymkxkfAapIijZDWj3HGACU
	TSTDhnt84j+LvRuJRH+K4yU/nUfhaYnY9NtQl1T1m17mzSr5RnoKwxzUR79Jm9TS0CG1QB6
	foOzVqXd4d+GhII4rQL9jgOfeTIngWCaQ2nX/+rR0pGuMa45lwhVRu424XTcc6+PLaDj428
	nFIPVnoK63cKhDk6b9+FoJ4BO9uquvBhnQUOg20X1EFgn/c+BrFmq/lL4bYRh9nrfXG3EiS
	XjalodFH37WIe6EYmXSt00iNUF3Nh/zNOa9IUHK22OJ75NOx5Tm6FiZ6rgHiivgIvsi0yP7
	tIe3k0exbQLAuxdqk36gGa/VraNRLfiu8MpXcm3KvLuC4MOKIOhGnVdikgAcZ5fzcRkIDeg
	ZYRZLPq2k4ygVP82vhpZfDGRtdj2D2mb/dAh7vg+WgEYA0HhRbfb09l7ZkADzi0kElZmY0s
	8mUac900SzeYGZuLtbg0SKwy2A7cY4UMYe7JYTzhD7G2U9rintwBT1Nd7orNEfY73TGgRZj
	LEQUU+ELP2fHppEuuZligsuHBbNaKIP+J3fb+kHU+pxDh3FigYEB57nuly4Vr0jGb0QysXo
	hKEu4mKl7QlU4lDaCc/xxibxij0uh7RwGKcmPCMfY+wEaoGkWPOFj0WaHPvLj34ahsKhieW
	3CnI7i5460+TFZ5QnLYqoN7ZwPn/YBOI1TCMcwBDJJexfqqyUG1TmYW26dM+xzx3yrULZWm
	+sSkPrSWrWfU1oXuvUENHBZgAHyBqUVbi4ZTflmyFALIi/gSSsENxO7lNCGovd1Wxr/n8zI
	eJs5702Zp6ytRrIN+ZI+kBujnybgFljIGPoBVfc65Eo4DZmaag
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

blk_mq_run_hw_queues() iterates over q->queue_hw_ctx via
queue_for_each_hw_ctx() without synchronizing against concurrent
__blk_mq_update_nr_hw_queues(). While the queue is frozen,
__blk_mq_realloc_hw_ctxs() can set entries in q->queue_hw_ctx to NULL
when shrinking nr_hw_queues or when hctx reallocation fails. A
concurrent caller such as blk_mq_unquiesce_queue() can then get a NULL
hctx from queue_hctx() and dereference hctx->state in
blk_mq_hctx_stopped(), causing a NULL pointer dereference.

Acquire q->q_usage_counter via percpu_ref_tryget() in
blk_mq_run_hw_queues() and release it with blk_queue_exit(), similar
to blk_mq_queue_tag_busy_iter(). This serializes the hctx iteration
with queue freezing and hctx reallocation. If the queue has been fully
frozen and q_usage_counter has reached zero, blk_mq_run_hw_queues()
returns early without accessing q->queue_hw_ctx.

Fixes: d0c98769ee7d ("blk-mq: use array manage hctx map instead of xarray")
Cc: stable@vger.kernel.org
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---
Found by our research tool based on Syzkaller when fuzzing the nbd driver;
we manually write the PoC, confirm this bug exists in the latest Linux
and the fix is valid:

BUG: KASAN: null-ptr-deref in instrument_atomic_read include/linux/instrumented.h:82 [inline]
BUG: KASAN: null-ptr-deref in _test_bit include/asm-generic/bitops/instrumented-non-atomic.h:141 [inline]
BUG: KASAN: null-ptr-deref in blk_mq_hctx_stopped block/blk-mq.h:242 [inline]
BUG: KASAN: null-ptr-deref in blk_mq_run_hw_queues+0x1bd/0x390 block/blk-mq.c:2426
Read of size 8 at addr 0000000000000050 by task syz.0.132/9244

CPU: 1 UID: 0 PID: 9244 Comm: syz.0.132 Not tainted 7.1.0 #14 PREEMPT(full) 
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 check_region_inline mm/kasan/generic.c:-1 [inline]
 kasan_check_range+0x3c7/0x3f0 mm/kasan/generic.c:200
 instrument_atomic_read include/linux/instrumented.h:82 [inline]
 _test_bit include/asm-generic/bitops/instrumented-non-atomic.h:141 [inline]
 blk_mq_hctx_stopped block/blk-mq.h:242 [inline]
 blk_mq_run_hw_queues+0x1bd/0x390 block/blk-mq.c:2426
 nbd_clear_que drivers/block/nbd.c:1054 [inline]
 nbd_clear_sock+0xb6/0x170 drivers/block/nbd.c:1428
 nbd_clear_sock_ioctl drivers/block/nbd.c:1575 [inline]
 __nbd_ioctl drivers/block/nbd.c:1603 [inline]
 nbd_ioctl+0x341/0xe60 drivers/block/nbd.c:1663
 blkdev_ioctl+0x5e8/0x750 block/ioctl.c:797
 vfs_ioctl fs/ioctl.c:51 [inline]
 __do_sys_ioctl fs/ioctl.c:597 [inline]
 __se_sys_ioctl+0x101/0x170 fs/ioctl.c:583
 do_syscall_x64 arch/x86/entry/syscall_64.c:63 [inline]
 do_syscall_64+0x15f/0x560 arch/x86/entry/syscall_64.c:94
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f5c289a6dcd
Code: 04 25 28 00 00 00 48 89 45 c8 31 c0 48 8d 45 10 c7 45 b0 10 00 00 00 48 89 45 b8 48 8d 45 d0 48 89 45 c0 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1a 48 8b 45 c8 64 48 2b 04 25 28 00 00 00
RSP: 002b:00007f5c273f70a0 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007f5c2979ffe0 RCX: 00007f5c289a6dcd
RDX: 0000000000000000 RSI: 000000000000ab04 RDI: 0000000000000008
RBP: 00007f5c273f70f0 R08: 0000000000000000 R09: 00007f5c273f76c0
R10: 0000000000000000 R11: 0000000000000246 R12: 00007f5c273f76c0
R13: ffffffffffffffb0 R14: 000000000000000e R15: 00007f5c2979fdd0
 </TASK>
==================================================================

 block/blk-mq.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index 54ccfc43c27c..bf129a6a77b5 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -2412,6 +2412,14 @@ void blk_mq_run_hw_queues(struct request_queue *q, bool async)
 	struct blk_mq_hw_ctx *hctx, *sq_hctx;
 	unsigned long i;
 
+	/*
+	 * __blk_mq_update_nr_hw_queues() updates nr_hw_queues and queue_hw_ctx
+	 * while the queue is frozen. So we can use q_usage_counter to avoid
+	 * racing with it.
+	 */
+	if (!percpu_ref_tryget(&q->q_usage_counter))
+		return;
+
 	sq_hctx = NULL;
 	if (blk_queue_sq_sched(q))
 		sq_hctx = blk_mq_get_sq_hctx(q);
@@ -2427,6 +2435,7 @@ void blk_mq_run_hw_queues(struct request_queue *q, bool async)
 		    !list_empty_careful(&hctx->dispatch))
 			blk_mq_run_hw_queue(hctx, async);
 	}
+	blk_queue_exit(q);
 }
 EXPORT_SYMBOL(blk_mq_run_hw_queues);
 

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.43.0
