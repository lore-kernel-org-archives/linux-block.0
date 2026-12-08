Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727012;
	b=4tSB08VfWvceBL8Wne1gDWMibXlqwSCpP0knAul+SRXTc6xT9mjH1LfvdwFVCe+A6E8n
	 ujJynvWEpZlARqpSi/NvcfiGAacqLhmnfpnFR0XircVKPqVuzQOxet9zqnqZt6A3WFk4W
	 btTwRGh30sSQpkwnXaNfY9uhuxXkG9bGWFX/+DonnrhcERhWHh+v2ftncJAk1OzHiDIKa
	 9bfo4ndQ9nKfqLy9gHmgbl0Wx9kqlC+W6/3XlB/7q6WDYHYR+MPglOQSJ4BzKWvDmXH/8
	 umfG0Uxzko3kkZ7/d6ALZBNxClA0s8F9gzQYUGErgIm6y4Vn9YSn1UBmEwp52rsXGZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727012;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=eSQSnfQHQMMwDPs4DXNZcz8rX3CDfoj+cF+utIUqAs0=;
	b=d8wSoRJKs61o8m8s6UGfz8bBA1zctT2WlZfsP8Kw7CPFuzEf7VSPBFSWiVfU4P9RGq+s
	 2Xo2fEuGm57g6tntHk3N8vdoVM6gOtqQSCDPp08gNL0Kb7FRPxpPprnxEPFgwh+oIK40n
	 UtxnSs64cW6XMHugnKVtg1McGdAJmwKHxgQGT2OU7dyRCPLDSh6VQymSRbmOlz60TdDCo
	 nzSlNXks50g2EXvUJNs/HmmRyq6+z1Ii7BDLa9mHjJD12V/H/qf0APwnlrlthn6ZeLQq/
	 pcKAWuHfpi2MCx/fikfbCqC6Zu5k2VB6R3mLzsDQFB+qnVLF81XYJC3WO19sA0bfsMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45360606A32D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 10:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45360606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8628955a085so5476323a34.3
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 02:50:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727010; x=1797331810;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eSQSnfQHQMMwDPs4DXNZcz8rX3CDfoj+cF+utIUqAs0=;
        b=yj45QdQGhQ6crVfMj92blKg2rRbw/b5wHmURXrhgBOKFvOZwwH2y2ARwJdTY/UQiM+
         AoZQYU92h0kORXkut+Dwy9DW9CFdW/17lFHOfbKCrv2ch11BEe2tmhriKvBOajPvjXs6
         0RqCnEXTdIdnQ/K2Wu7X54MF5EtJXPLgOr9Jf+EZ/cqSn+gVj5DF2Mgt42cjws2bcyHl
         Ncv4Zi+cVYBPWdxSVt5Phpey7hu7vQSGVfGeN2qVQPhzckiqPyXFhyfItkkQsED5iMXe
         agV6FJNMs78NytRr1rej45tt6tuNfDPqQPIIDQxJleOcJCEFGfRcGn5/RGYt/1rwzbpy
         6JKA==
X-Forwarded-Encrypted: i=1; AL+hErFxiz/V9J2DslElJnqEVfkau+lAZJVwfbCRbTBvQiZ7FpctRAs3UU4LuaS5fRXYb/w1cZFghnlCK8JQgA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+2/psqw+8vb2o7u0IlaOLq4oQo807Cw1whO+P6XAf6q+TyuMQ5
	cfAmdLMZJ0Dp2dnfdQOGikJ2wPa5ijUxNdHOQNy3ZiloNd6k8KAppf9ZZIjlYOH0gEI47//6Xo8
	WtDI5Xjb/WGcDcHplwDUKTcwwH5etfDFm7KGfYKXZy4FXwAhTLtjV6+fRTI8=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1307:b0:57f:d85:2393 with SMTP id
 5614622812f47-57f203ed49cmr13909131b6e.8.1796727010371; Tue, 08 Dec 2026
 02:50:10 -0800 (PST)
Date: Tue, 08 Dec 2026 02:50:10 -0800
In-Reply-To: <20261201204920.2835539-1-ville@vmb-tech.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b17e0e2.5bcce40b.3b9993.009e.GAE@google.com>
Subject: [syzbot ci] Re: loop: retry short writes
From: syzbot ci <syzbot+cib4aae16b171b55b8@syzkaller.appspotmail.com>
To: axboe@kernel.dk, bvanassche@acm.org, christian@brauner.io, 
	hch@infradead.org, linux-block@vger.kernel.org, ville@vmb-tech.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v3] loop: retry short writes
https://lore.kernel.org/all/20261201204920.2835539-1-ville@vmb-tech.com
* [PATCH v3] loop: retry short writes

and found the following issue:
WARNING in lo_complete_rq

Full report is available here:
https://ci.syzbot.org/series/1a1857f9-8b9e-456f-81c9-74349d0cb105

***

WARNING in lo_complete_rq

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux.git
base:      e85a061b9d58c0d3b4d00d15362e07882475d19d
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/860e42ea-6464-489c-aae1-1e76b01148e9/config
syz repro: https://ci.syzbot.org/findings/7270bfb5-8a5b-465d-aa34-06fefb182ae1/syz_repro

------------[ cut here ]------------
!IS_ALIGNED(cmd->ret, SECTOR_SIZE)
WARNING: drivers/block/loop.c:297 at lo_handle_short_io drivers/block/loop.c:297 [inline], CPU#1: ksoftirqd/1/24
WARNING: drivers/block/loop.c:297 at lo_complete_rq+0x24a/0x2c0 drivers/block/loop.c:328, CPU#1: ksoftirqd/1/24
Modules linked in:
CPU: 1 UID: 0 PID: 24 Comm: ksoftirqd/1 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:lo_handle_short_io drivers/block/loop.c:297 [inline]
RIP: 0010:lo_complete_rq+0x24a/0x2c0 drivers/block/loop.c:328
Code: 85 f6 75 d5 e8 47 e8 76 fb 48 89 df be 0a 00 00 00 e9 a0 fe ff ff e8 35 e8 76 fb 90 0f 0b 90 e9 57 ff ff ff e8 27 e8 76 fb 90 <0f> 0b 90 e9 49 ff ff ff 44 89 e1 80 e1 07 80 c1 03 38 c1 0f 8c 05
RSP: 0018:ffffc900001e7c70 EFLAGS: 00010246
RAX: ffffffff86523909 RBX: ffff888109279000 RCX: ffff888160475a00
RDX: 8000000000000100 RSI: 0000000000000100 RDI: 0000000000000000
RBP: ffff888109279128 R08: 0000000000000100 R09: 1ffff110478c6e84
R10: dffffc0000000000 R11: ffffffff865236c0 R12: 0000000000001000
R13: 0000000000000002 R14: 1ffff1102124f225 R15: 1ffff1102124f203
FS:  0000000000000000(0000) GS:ffff8882a780a000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000561ca6ab8950 CR3: 000000017326c000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 blk_complete_reqs block/blk-mq.c:1242 [inline]
 blk_done_softirq+0x10a/0x160 block/blk-mq.c:1247
 handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
 run_ksoftirqd+0x36/0x60 kernel/softirq.c:1133
 smpboot_thread_fn+0x5f8/0xb30 kernel/smpboot.c:162
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
