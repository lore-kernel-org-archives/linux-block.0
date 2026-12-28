Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427987;
	b=N1732pFS7rVo7KFeISbjSKkyZ+YeWYxVxcYE4/Pj+9T6lf3Jryzait4OpiBErHuLlNXm
	 EEqIdyc6qcN+aUNJLOC/fdh0RIoFKF6gXfohl+DqDS9meZi7BSue/G+PWHTmJeoxVi1nL
	 +co+nvzplm/urZjiuoNSJtVNpvcFvCoj7Rcw604k7/Iaxheha2Y8ekyn02MnAMWUhztMA
	 cXD7tq5p0nqscDQX360sDHyqO/jXXMUL/nx6u86mRPp0VumV0bgnChPYKqsTHpBR03q4o
	 qerX/ote8dfRPGPvlktngFZC5G6p5BpVVoSZ3hQ6z2o1kuQejrbRXRMJImiVpfIUkzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427987;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PLC7NFHqefR0pSo7t3ciebPghJBeMzhAG35LoW0Sa5I=;
	b=CLhdGYfNqKnqKae0aiQWMsRr83oz0kfpHz8aMSn7OwauxTX+ZsfatkwU68S/cYAM22/B
	 mYD5GQEa2rjZQvxhiQC/VFsFOdU2nj/Xp+GJKoWqJKDhGn/5e6UfvQO39s2esPNcTGgfY
	 FapGfIVcM6ioJrt5OTt+tGHM6Eh8pt8HSEEJ1jJfEUdBUu94sjXaK0ArD/eMrHI3cYC3A
	 NCHlIYsuMjEf8WIu7mA76az6dd5o46VTm3RRrhYTltXvUsQ039RTR/zKWgOdTKum2ITcT
	 XMGfaxbPLT6wiNJczX+rmIc25bS8Usivz/H7Oj1ClIXlmqENetntR3nR6xyjTWQfaew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C0E606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 03:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17C0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-58c765b527bso3042992b6e.0
        for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 19:19:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427986; x=1799032786;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PLC7NFHqefR0pSo7t3ciebPghJBeMzhAG35LoW0Sa5I=;
        b=FWXbaWPJiiJDmnwep7a4aJZQJaxAqxD1Cx8kZE8R2zMpshjzJOfwtMZ2h/yNwZRjU8
         MDxzesULwvngwQymTPK5gku6chU67Am83aC3ec5UHdhiCpkWfrvHz/woDcFiwwn+M8eg
         04KBk/QzqWfcrTFFSeBZF2sksgDTgyBWXkjcWznscsD4psw4dKSoDkZ5dJN8NudLscSk
         ofp5WfMMj0fAw4tfb84D+J1XqpkkT9MksQdLUSJRxFM6RZAtSKZdhLuZ0ry5qUTI2hVB
         0zsPDKwXQrlMfawNiq4AfcvNxfSKcCjznoVaieypofcDnbh/hC1IyRSnJrrTSQeXcaWq
         rE5Q==
X-Forwarded-Encrypted: i=1; AL+hErFrIzJINg3fUCBKW155U455RtdWk23j/OLr29SJE3fqwbW/TKzyGB6FZfRDdV6SOdW8VklZn1kEeTEbhQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGdEHbLPOU4slPeBxvRfJO/qn2KmJynflMExO7mxr6wcrEM34+H
	5r0K0P3VliKc2sOsuOtMdBHaAXAtSopTrFa/kSg0Pl9Go83JbxQ83w2ojfVqVKjotMUeQIMUSkC
	Z4MumPhPzw9rQwpQQ3dt9J+LPsIvxuCIpoLGppysZd5WxLYmoR5zY+VdGw6g=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c211:b0:594:17d:e9b3 with SMTP id
 5614622812f47-594017e254emr1421460b6e.5.1798427986160; Sun, 27 Dec 2026
 19:19:46 -0800 (PST)
Date: Sun, 27 Dec 2026 19:19:46 -0800
In-Reply-To: <6ae6846c.64e51036.15cf6a.0003.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b31d552.00b9346b.be1cf.075b.GAE@google.com>
Subject: Re: [syzbot] [block?] WARNING: lock held when returning to user space
 in elevator_change
From: syzbot <syzbot+48ca80a8587c1d97c433@syzkaller.appspotmail.com>
To: axboe@kernel.dk, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ming.lei@redhat.com, ngocthang2710.1999@gmail.com, syzbot@kernel.org, 
	syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com, 
	syzkaller-upstream-moderation@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    742bc5bf1c12 Add linux-next specific files for 20261221
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1553f8ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=f90d88f0a3d2d65f
dashboard link: https://syzkaller.appspot.com/bug?extid=48ca80a8587c1d97c433
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=14006511580000

The issue was bisected by AI to:

commit f6661b1d0525f3764596a1b65eeed9e75aecafa7
Author: Ming Lei <ming.lei@redhat.com>
Date:   Wed Nov 27 13:51:30 2024 +0000

    block: track queue dying state automatically for modeling queue freeze lockdep

reasoning:      https://syzkaller.appspot.com/ai_job?id=149e85a0-27a8-468a-949d-775da8764890

AI-generated root cause summary:
A race condition exists between concurrent DM_TABLE_LOAD and DM_DEV_REMOVE
operations on a device-mapper mapped device. In __dm_destroy(),
blk_mark_disk_dead() is invoked to mark the queue dying and start queue draining
before waiting for mapped_device holders to drain, allowing
blk_freeze_set_owner() to overwrite q->mq_freeze_queue_dying on the request
queue after another thread in table_load() freezes the queue via
elevator_change(). Consequently, blk_unfreeze_release_lock() observes
q->mq_freeze_queue_dying as true and skips releasing the lockdep map for
&q->q_usage_counter, triggering a lockdep warning upon returning to userspace.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=48ca80a8587c1d97c433

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+48ca80a8587c1d97c433@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: f6661b1d0525 ("block: track queue dying state automatically for modeling queue freeze lockdep")

device-mapper: ioctl: device has been removed from the dev hash table.
================================================
WARNING: lock held when returning to user space!
syzkaller #0 Not tainted
------------------------------------------------
syz-executor396/6252 is leaving the kernel with locks still held!
locks held by syz-executor396/6252: 1, on CPU#0:
 #0: ffff88802afa5468 (&q->q_usage_counter(queue)#56){+.+.}-{0:0}, at: blk_mq_freeze_queue include/linux/blk-mq.h:960 [inline]
 #0: ffff88802afa5468 (&q->q_usage_counter(queue)#56){+.+.}-{0:0}, at: elevator_change+0x33b/0x5e0 block/elevator.c:684
