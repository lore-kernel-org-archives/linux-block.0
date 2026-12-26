Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323752;
	b=kjBOjXpyGGyEIINda9c0EqKGkqib9k8VRZSYv59Puco47QJiHpXdqL8c8pq9eyfflcP5
	 oD2OBqGFDR7TlkV4T+m+NlxbgpBlG+I3gvzqMEM8AqCXnWtbw17Jub1q3yBYIbszGTfFo
	 89JOUTLOyMwO1+b0CVjhB/03EJuiiH7R/Vw2ZpO/biwvWLyNWawr66jKh17ZVtggu7m37
	 tyPxmh4q20RbPQwNzm+I+H6wnEFFn2WKj4TnNStUDwT7kOgWvYgns//Gw9inZ49Fge9xk
	 D9d4PogiF7GxMUUuDIONOPnKM/EgRpD7olbzUvlQ6huHm4TrBAg5hssfM1qso8sj3Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tSJtBruSQlsWTIRgGxKJfHKXRz1z+OBEVIP+9cMhKDc=;
	b=qgTxVPEslYg/UIYJqv+o8xwU2ZUe1dlukGBdMU/FL87YkHa7JXvRXwil8p0RDTSix5fN
	 mPu+ql+7uv2Rj4f1H2l6ZpzFEEF8sldTPovhAPTKHXKAp2iW0xiYnP6w2DIg8ffSQVYUo
	 MQGeS9QEbzuFs4rIll5ce7FF9GUdtwe5qRWuozVw/xb8+IDEpb+ad40vKirOjoWdAS0vF
	 SyROvlEMHRAJptjmWrCmZKq11aPSMqrDxTXQg/jtX3FwJY111TkmRrhFX5T1dNNnMCy1j
	 9NEFu3Ny4JhcIqhq4yGwXYU/l6L61x6nGFwHQ8Xt6B1gcboz9YH8sJFhHlBhnDwLD1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4XeUaG8;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FD4606A32C
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 22:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FD4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4XeUaG8
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4f4095a7aso35498187b3.0
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 14:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798323751; x=1798928551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSJtBruSQlsWTIRgGxKJfHKXRz1z+OBEVIP+9cMhKDc=;
        b=F4XeUaG835m2f11jWP6m3J9qRzKSrpu0CUys9YYlWOfT+6cs5WWjDR18+SY0MR1XgI
         FEAO3Ux/w7PrQJxVSccReJV8LGKobwJO82XSPi1mlZLvSYxoLDAPp/vXepCQ+KsVXJhs
         5snbArYTfEdSM4LqziZUPta+N2MrtEXSwj2D/PWBNw7cIwVd4SbMnftSlqjHHCZKvNdi
         dUA+LmdtnpOxToc5ayLXQiLC5KHD5HNNmDP8azUOqwsP+87b9AhgQrY5x4jVaLAtQhNN
         ikE+gIElZi7pd3FFs9I2XCNOtLXwMfs7QCKxmzTRGOx2raItlgOiHJsqW+oUUs4x4Z24
         pQ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798323751; x=1798928551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSJtBruSQlsWTIRgGxKJfHKXRz1z+OBEVIP+9cMhKDc=;
        b=NFabqssnu0K3yNKxJP6bxdnbOx3s0HCEvLacmFtANKhpZ+mYMAnQUcfLwpQzFOghUR
         +xMKpp1BPTdwW7QDWT8vSK/qTndVAzHuQN0KIVuk8P1F0qaWiIYGJT0AGXmEbC8T38Ti
         R/Lzz0bviVbzUu2uSvhAKJtI9CmwppnX749Tmuz5gYwbaYXtGbRncVVS3F3r8MsZEk+U
         lxgyghQQSGbRQlZCaySJo4xIoBc28kps5CnZmsypdNzbOQLhv02I97NkqDLXAA49M76d
         3p/al9yTMboYWGtx5ntlXxGq8HszO8whaIoBau3sAGpZeNaS+6C4JpmwfM0ba61JiSx9
         iLGw==
X-Gm-Message-State: AB4q+uHpzmqSt0ANAO0TQZyagOZLC47pj6OVl4stoKemo+AqrTLI2UTG
	m1nu81618JTJ207LxoOm+feF76yqsZ0yDb2OJxGtyejcyIrQPcy49XC5OwMTSpCFijupQw==
X-Gm-Gg: AZFdTZe8YHy4TXn2Tx/mAd7vXPDVfgZA7Kt3vQrPR9Fb0WUqDvZyNKanQptfubryo8J
	Ql8JBnBjC8DbkVsaxpxmyfeLVXdFyVNpV6NPEODkiJhlykcW1Jt2gpuZCUSbcvmMTOAr0m2tfbQ
	+0W/zEup8rEY2ub4gxtGunR0cCGDQAOE3e5oNWKMEZDdVtxNXYTueYIfnNFB9s5y/6H68iasTFO
	h8KweBIXb+yHJ/IKGMqh5VbRxn2c3Mnsmg4DgkAIeanDvoBF1HZwzloJbCyWZrtknb+PoVUfFeq
	yUn7yimOLOypAm3zpCcpUUxTAmEqYqJu2vK8m1DZuvLRWvH14XpB+JP45I1ZbNoeCRDGaf7rMYE
	WOcLwIUpEOsdLmqPG6LmVy7n5ljS7hwJ6NQUb/Zp5Sv6Pe2GQKdy5eHE4wuRdkQA7kZpyiI7IvL
	yPPZjfsT2HHJHi4fCAQ9iv9/NFFlx2bvPnxZqQOasqagtVhDTKSgb+l2rm1FXKWhTKtjVP2QO7d
	Aq/JF77ocP7ojr4VNc0qvCiQ5r9QPNR79fMcxoe4UXkWeueWSDKKQ2u6F2QFLTRJQWQe4Pp+3vb
	HG+3X3sQ64G3Uhf9DMhD4S3w9DnMBoBhaazK9KEyxCXUJEdfJ8H9lvTaP/dgWp6m+Q==
X-Received: by 2002:a05:690c:a404:20b0:8b5:6873:5294 with SMTP id 00721157ae682-8b91909aa25mr36840227b3.6.1798323751445;
        Sat, 26 Dec 2026 14:22:31 -0800 (PST)
Received: from beelink ([187.13.210.239])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef411csm105043337b3.35.2026.12.26.14.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:22:31 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Justin Sanders <justin@coraid.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] aoe: hold d->lock while aoedev_downdev() tears down the frame lists
Date: Sat, 26 Dec 2026 19:22:22 -0300
Message-ID: <20261226222223.1613814-2-qwe.aldo@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226222223.1613814-1-qwe.aldo@gmail.com>
References: <20261226222223.1613814-1-qwe.aldo@gmail.com>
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

The retransmit timer used to call aoedev_downdev() with d->lock held.
Commit cffc873d68ab ("aoe: defer rexmit timer downdev work to
workqueue") moved that call to the device work item so that it may
sleep in blk_mq_freeze_queue(), and since then the function only takes
d->lock to clear DEVFL_UP and DEVFL_DEAD. It drops the lock before it
walks d->factive[], d->rexmitq, d->targets[] and d->rq_list, and
downdev_frame() puts every frame back on t->ffree through
aoe_freetframe().

The I/O paths touch those lists under d->lock, and nothing stops them
from running at the same time. A response that arrives while a device
that timed out is being taken down is still processed:
aoecmd_ata_rsp() looks the frame up with getframe() or
getframe_deferred(), unlinks it and calls aoecmd_work(), which takes
requests from d->rq_list; ktiocomplete() returns frames to t->ffree;
aoecmd_cfg_rsp() may reallocate d->targets through grow_targets(); and
the retransmit timer moves frames between the same lists.

With a target that stops answering while I/O is in flight and then
answers again, so that late responses meet the aoe_deadsecs timeout,
a KASAN kernel with CONFIG_DEBUG_LIST reports:

  list_add corruption. next->prev should be prev (ffff88800b35a010),
  but was ffff888003164500. (next=ffff888003164200).
  WARNING: lib/list_debug.c:29 at
  __list_add_valid_or_report+0xef/0x200, CPU#2: aoe_ktio0/128
  CPU: 2 UID: 0 PID: 128 Comm: aoe_ktio0 Not tainted 7.4.0+ #1 PREEMPTLAZY
  RIP: 0010:__list_add_valid_or_report+0xf6/0x200
  Call Trace:
   <TASK>
   aoe_freetframe+0xf3/0x1e0
   ktio+0x8da/0x1c90
   kthread+0x1b1/0x3b0
   ret_from_fork+0x3cf/0x820
   ret_from_fork_asm+0x1a/0x30
   </TASK>

Here ktiocomplete() and downdev_frame() add to t->ffree at the same
time. The walk in aoedev_downdev() can also go wrong itself when the
receive path moves the frame that it has cached as the next entry:

  Oops: general protection fault, probably for non-canonical address
  0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  Workqueue: aoe_wq aoecmd_sleepwork
  RIP: 0010:aoe_freetframe+0xd7/0x1e0
  Call Trace:
   <TASK>
   aoedev_downdev+0x206/0xcf0
   aoecmd_sleepwork+0x1b5/0x260
   process_one_work+0x917/0x1790
   worker_thread+0x62f/0x1020
   kthread+0x382/0x4a0

The second report needed a delay added inside the list walk to trigger
quickly; the first one came from an unmodified kernel.

Keep d->lock held across the whole list teardown, as the timer path
did before that commit, and release it before the part that sleeps.
The call from flush() gets the same protection.

Fixes: cffc873d68ab ("aoe: defer rexmit timer downdev work to workqueue")
Cc: stable@vger.kernel.org
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
---
v2: no change.

Testing (QEMU, base a79543c10b20, KASAN, PROVE_LOCKING, DEBUG_LIST; a
user space AoE target on a veth pair that stops answering under I/O and
then answers again):
 - unmodified kernel: the list_add corruption above in 1 of 5 runs,
   35 seconds into that run; the other four ran for 300 to 600 seconds
   without a report.
 - with mdelay(5) per frame added to the walk in aoedev_downdev(): the
   general protection fault above within 6 seconds.
 - with this patch: 2400 seconds without the delay (723 device-down
   events) and 902 seconds with it (248 events), no report and lockdep
   stays quiet.
Not tested: real hardware or a real AoE target.

 drivers/block/aoe/aoedev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/aoe/aoedev.c b/drivers/block/aoe/aoedev.c
index 4eb2e68..ff9b576 100644
--- a/drivers/block/aoe/aoedev.c
+++ b/drivers/block/aoe/aoedev.c
@@ -204,7 +204,6 @@ aoedev_downdev(struct aoedev *d)
 
 	spin_lock_irqsave(&d->lock, flags);
 	d->flags &= ~(DEVFL_UP | DEVFL_DEAD);
-	spin_unlock_irqrestore(&d->lock, flags);
 
 	/* clean out active and to-be-retransmitted buffers */
 	for (i = 0; i < NFACTIVE; i++) {
@@ -233,6 +232,7 @@ aoedev_downdev(struct aoedev *d)
 		blk_mq_start_request(rq);
 		blk_mq_end_request(rq, BLK_STS_IOERR);
 	}
+	spin_unlock_irqrestore(&d->lock, flags);
 
 	/* fast fail all pending I/O */
 	if (d->blkq) {
-- 
2.53.0

