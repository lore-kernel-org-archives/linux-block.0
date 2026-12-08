Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704414;
	b=ApDx/UpdQh3O6368V2n0lT822c90vE+H+uImk1iJnhqZtg3uYso7NA0Qu2B+BUZ8u31+
	 LrMI3QrLYNdH0jh67OMtIX77lxqV+8Gtz4TISPim8srjPMyBCSWqn0Dk8MlciYz3FZy1d
	 Q+gx8i2TFt2YMoSRKle3itr2dr9YAXC1QLWd/J2RZVCsEX/swlheAnjY/pIbgnyTfw2cX
	 z5pmd8AY1x8Sn7bTdraH5Xkih2Cn4+1gazZ1Xx36sQ23hAONglf+VtGq+RghnLknMQv/U
	 8GK6EHIN9pdsnpsr5urwa5qNJIsEMH4rEe9aaGPfobLlkhDXdJxZRU2cgOAmLERNa5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704414;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=IevxKyF83x0F//sh20bM5gKDS5mipUJ5TDuufFkM9rw=;
	b=hSAgc4WW4YqDmyv36/FBIDimwixfkIQSQhaoXgKwFcR/d7Vp4mYhrowNLY0iAVZh7kww
	 gcMCIhGzBYGe+9BLz4OrezpXuz7LNudaHKGGwMbUM8UNdlN+X3/ZuxsUHXhCVNdj9aiXS
	 9ubRCpL4he57hjFsE9cXGyXgJFJM/aVZNuzKTz5Sb1ZxHQfl2lrpVKbrVRHTPMJHiOw7Z
	 BiiezSyuGKVlyNjHZWB6vN6G5AS43BM1zEW72gGemIsV/hnzz7c1ScfKgQu/5uvskSQMG
	 7uDGqvg+BtNS02O6Ih046X6w0vhVk4ksygV3YpN9qVS4E0QdRhFO7dqDt1BKs1EGdMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16A4606A31D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 04:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E16A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8628955a085so5146629a34.3
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 20:33:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704413; x=1797309213;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IevxKyF83x0F//sh20bM5gKDS5mipUJ5TDuufFkM9rw=;
        b=MSr1BKxQ8r/XzIiWWyFiMaaKMM6it0z+MBZ8w2penrTyQCgwnixvLfh4uP/eBMQK+k
         idKMgTX6QeyPWvAQfa669IrVR2/7tOrT/1+uuuHEZwJt2/FG589999oFxfHIAOsLTaxF
         W54VQLjd5hYM6yPfFOyW9YdGBh6z7CqcBpkvlo+Eo6jUMS2HigoqqvAff14dT0/IGJwc
         xJ+CtzJo2S95ZA2jmtv128kGQWOuspbVTQPYhS+S9rfFTg/YAjAY77L1c7AeOSztx3v2
         l03ih3B5htrRxYEhEYX1pAdTzEclG15MAarfmkNKSzVUOYb/f2g5JRZV9iUE8YYwGfqz
         29lw==
X-Gm-Message-State: APuU4Z+vqewOq6GV2NrXpKEOpNQV3PD9m7GeYnqjEBenHeTsSf2IvCSK
	Xv+zvP/6yFtMxz44nsxL/DC57PeHRH8YS+NuRqKbqPqFlwm5ej2O6wawK30WG0KC571pWxOGGst
	6CecVExphGUZ9cJpWpRZbR0580iIiPkrVOcuIisTJ/4vBp0Rw2lRPsaK+AxQ=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:50a8:b0:57e:c959:7910 with SMTP id
 5614622812f47-57f205c5417mr12699238b6e.13.1796704412973; Mon, 07 Dec 2026
 20:33:32 -0800 (PST)
Date: Mon, 07 Dec 2026 20:33:32 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b17889c.fe9f304b.d2479.0204.GAE@google.com>
Subject: [syzbot] Monthly block report (Dec 2026)
From: syzbot <syzbot+listadd7133d013c2a681e01@syzkaller.appspotmail.com>
To: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello block maintainers/developers,

This is a 31-day syzbot report for the block subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/block

During the period, 0 new issues were detected and 0 were fixed.
In total, 21 issues are still open and 128 have already been fixed.
There are also 31 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 1749    Yes   INFO: task hung in blkdev_fallocate
                  https://syzkaller.appspot.com/bug?extid=39b75c02b8be0a061bfc
<2> 16      Yes   INFO: task hung in blkdev_read_iter
                  https://syzkaller.appspot.com/bug?extid=afa7aef0c237038586e7
<3> 6       Yes   WARNING: lock held when returning to user space in blk_throtl_init
                  https://syzkaller.appspot.com/bug?extid=1eb53c83ab8b0a0302a6
<4> 98      Yes   INFO: task hung in blkdev_flush_mapping
                  https://syzkaller.appspot.com/bug?extid=20e9a5e0dd424a875f55

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
