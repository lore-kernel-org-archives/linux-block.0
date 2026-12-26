Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317985;
	b=m5pQxndc2U0UtzxVUu44fFG/q2zH2k/5oGDLQKWxkLc7Vw6DVxLYxxy/9Jm54rguKKad
	 JlYegxTaV1jDHSh+P1pjdIr5MaBJcjdEpi7Mzw2UsAmz2i42hoRphyoUyyGH/4sMFiXn4
	 5T71YUOela2sb14Jjk8bHPeGiqtfu3so5kPIzjGrF0qTbeeCSaXf/vpkRnUtM2AxYFNoq
	 5FUiojmcNUu8yiTyMOIFMxGOZduGG97Vbc1dKQoK9Ayw1GfSVa4qOuMC0f9gCnh4gwxcE
	 szqrHzd+4d8kVcgukPIaPanABCl2AkL1bkQ5pUhiR/QrqLdAz7gyUUQasLHXdY+wQ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9hjuqTt8wKlT7FAkNDjXkCtpnfwOeRnBoNtNd1KMJy0=;
	b=zoIEUd9JPjC9SCxiOk86gPgyCVuIpXMDmkYbzSZut1J1/fi/iO2wpRs6C/PlyeQh0v3x
	 J0CtWCTeUXNiRA2o5kOS7WHTUnsf+gxA6VdiHtEfR5NFlToGR2M10QFePuznr9pJixPq6
	 i86EcBg4NRIOGwoBWl7H+xxv087KvMVMBh+2PTnjNyL0Vs0BQZJNxCQn0F1NwHQxPFjge
	 4/Y/oaisFI41LfiwwtVIvIcJW7i5ESAHw8KoV//YPKLm3PV/Vd/IZnzc2D+ot1Uy89f9u
	 t2OnbFD7zEIRxkwTd9OyCqk1bo+DQ14mhXYGym4so3u026NIJccWM2wHM7h717H3UYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEqXwavC;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFBF606A32C
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 20:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFBF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEqXwavC
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-68093fbb824so2815446d50.3
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 12:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798317983; x=1798922783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9hjuqTt8wKlT7FAkNDjXkCtpnfwOeRnBoNtNd1KMJy0=;
        b=qEqXwavC6Ohr03zOVCLb37JztRBl/GQLf8hp4mYUTsY+KnjQfMzvT5DA50fziQNx1j
         3UsmCgd130tB5bfEiPpiYb5W/QWOEHD9GRhppXz3CA3O8ojJatAvhu4tTgVBeyNr0R1m
         AFqgPXhEua0v2yfoWioaEBSRzpYPjXam/we5GY1SKAe5ZxXeTF3jfGiYsJCBzoq5cviP
         EAD2xNT7Bkpu193Q96iQBSq+ltQTtP23bJ/VIIi8CDBsIqG7wlfpebJE9dZtmNcki9Hh
         DG+jy0cFuI7QfyiuavkoJR29HcxBcS/fJFg805cYcDBGIUSCJvY412cU1nySmDpqg+ZP
         IwTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317983; x=1798922783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9hjuqTt8wKlT7FAkNDjXkCtpnfwOeRnBoNtNd1KMJy0=;
        b=GKOitxzAvmVkds3+ACJyA0Gt9wkDaI7rXkR8/r1SRAJVjw41HKcdLWs487Y1RuYyZ2
         /k/h6heIqSo3OVWQDgzE7RrZPYaZEF5lFa/qZBn0bBj45ktVEo1I1MaVWkdP2m9ywt7W
         6Z753gOzu+YuozXsYDG+2BsKwsIjoAbXEar5CD/KV5uNU4QbrZoOJJBLBUql9x3/AkBU
         Lhv1JmLYVvN/cqPbJAt4fQ4YtJ40eryOT8lwfRq76BOTl0EMBEdD18U0/uX7T/Fean4t
         sOysVPQuO3OmshO0FqtnLVgDuVTo9d5+LIDK1VyH42+WvbMSdyiJTCvk2NQ2H1KKRXy4
         PRyw==
X-Gm-Message-State: AB4q+uED5etVXfJQxvodSVIT8U7l2/MFPrzKkxzLIZfoNXFlL07H9Bki
	h5M1wCE67gJa9ACN9e4vH9pVLopsLSyB4P1R7AGQ8Oao5N2Reu8AVokG
X-Gm-Gg: AZFdTZcxBElzKiw/hR+w964LYCoyiNrysbWPWtGcj8DqCbDybniX3BGQAC1MFss9Y+o
	zrtQji+QwmrkYlHpTVzOdzAEYMrM6FopwpMzhkOtyvKIGxtSBTSr4+AGa4aBywSkn3JmZTqM7uw
	QT7OUfIbHxpKoyyq88+/s+JhWNin1CH+Kj76O0sh8HdNpUmIejW530gZje3hxXsJeJNLDCbCOgm
	GUy0wig16NBsrxhRr1ZzCeJxWLKyybp9REyjH39paQtnjuDwq3m2ge8vDDQkypS6vrI+u7yB2qX
	DUqkGD+unYUN3FOWyW7WJ5qOsFOr/PeFzaHhTtQ4O475xtD/uSyA5vtB2tEOkW2YFzGjAZWW+Fe
	a0YDwNTPSBHrj09HGaktJH8Ufz85sZP5mh3r+DBt0wHKtQciaM/9T+7jhXnepQJjxbI0kWNPWf7
	bWemJfju/y0LEjn25uq1qlQALRYAKyppvvb90hTO13pe3JHHGUAc3Uuev0TeBD3zTiMclG/SN/U
	hdtPS7BjyO03PDNoPg6YiD2kjj8wXuKaL2KYYrHIKGesj1Kp6X9FGYOojKSjtqVGhy0nLjjNfnc
	tyPeZsQe2GnE8pDYwtqmHB/Ftif3GRr8GRf67ioHMn/nbEBgI1KzMpuIdsj+NHYtMg==
X-Received: by 2002:a05:690e:4814:b0:680:57fb:609d with SMTP id 956f58d0204a3-6820eb2cc94mr2825211d50.50.1798317983163;
        Sat, 26 Dec 2026 12:46:23 -0800 (PST)
Received: from beelink ([187.13.208.246])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94be5desm10046712d50.10.2026.12.26.12.46.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:46:22 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Justin Sanders <justin@coraid.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] aoe: hold d->lock while aoedev_downdev() tears down the frame lists
Date: Sat, 26 Dec 2026 17:46:08 -0300
Message-ID: <20261226204609.1336984-2-qwe.aldo@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204609.1336984-1-qwe.aldo@gmail.com>
References: <20261226204609.1336984-1-qwe.aldo@gmail.com>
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

