Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045703;
	b=Y516N/f4PlO6vIsygEcvc7y3iC07eHVh71WYrhAGRJc4XrRf5KyvXcp2ubGQMO5xPTy8
	 92DTdXqrrfEvOAO02X5XKpGn3l1ju0xKZQRPNzDEeG+FfeILHICBQlODaaxMPzzIDarw/
	 +xF84bAJyiEcTC2xMJ1Y/d7wZTNRyi0c/VLPsNfrIeO41fKjk4Ql0urF03ucFx589k0QH
	 6qF11Zp7oJNool/kQHoZLUdZd9jrW5g1mQ92jbC4oc8xWmV3EWWaY4Z0aG3aoEoWt3lys
	 zqJMUCJn/Bzt9a91EF2X+nXZ7TXxne5T2Ssqj1zR6uZOxZr72Oc3QTYyAUrAmK9BOfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045703;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=bF1pxBYWpk/dMoq+vvAPBPrXjQhGpaCH7pwr+TR7VBI=;
	b=U0TPxCrBSvBsM7KD0JKiPYnOSTkG4xXhMYMNIJVtRdPiTwunVgV1kL1yfFrHCLwGcIpv
	 gbNWN5y5cLF4HQgcAFhzRDh0me2z2vZ4aIPrGqFfSobq3GLJ1Iw3KgepJmYVQAJF0tTKO
	 zOEYN+QSz3P4gaPe/pAcsx+RccCxkRadNMZzTN0MB0IPdtPvmWN81Zo1LAEyn+7qF4bBp
	 JE3CRE0uhhO0WL40h3iZsxdGYXB36VjanlvXNTvXN9eVP28LtGpUTBNs2jytdKLyPqSx9
	 V2MoV3+PL2FqgVoYcMRase+prghguxnP6gFiWMQmg27VLhcjmygt16fk97ya9gSHztA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E05606A31D
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 03:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71c3a6df7e9so1218534eaf.0
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 19:21:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045702; x=1797650502;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bF1pxBYWpk/dMoq+vvAPBPrXjQhGpaCH7pwr+TR7VBI=;
        b=uq31KTtpExquSAjBsUnbLDwpAsb69ZS7wPFwzMf1x9BXEfp+bAXLdxeZznAta9fnuW
         orZvjmf14iGN7NwAgR4IJG1oJ3LoKJpkd+RSMewzUB7TbQtptxW09dorqUVvwvfUGQcx
         uqccN+HoSzJ/I4A1xi0e0AXDNh2/MBkT5Kf4bSjxVyxLA6vxJKw1m0IzXxoSarRliHAS
         pU9RLkBBk1I9jZ12UNGP7Xahr+So+9ZbYXmPm8XYe6OvORs1p07RYA90Lhvsd+e4PVjv
         GuyhMrRs3bNLeQkrVP07LQkLfVND4TbzLIIFGabc8Wa5bYEmg0Mm2WduRVeoVNa4+JBe
         z54g==
X-Forwarded-Encrypted: i=1; AL+hErEmrHeWzeAL2uHhs3hnV7goAI73pBj+EdwN87nCOnuAnvwYoUv6AXvV805WyiE1rpGnvWMnDK0/U/thUA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8m2f3gT6rP0KS+G8tOOIIZ9tWxiQ8rO7v/7DzYCcq/PIbNa/xp
	Ms1r04OQWWPXW3AsVEoRq0eAMNAPHZjli9EyaNAROORYIAjlCTRrReYk91K6J31yYrmqi5PJz7D
	VwWS2Ct9MbcOoANhcTMBRKPj2Ar/mM9WJCxnj+3qCOgy5Ym1B8knbBhrecak=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:821:b0:71b:7f8a:be6a with SMTP id
 006d021491bc7-71c5fbc1f13mr387019eaf.19.1797045701851; Fri, 11 Dec 2026
 19:21:41 -0800 (PST)
Date: Fri, 11 Dec 2026 19:21:41 -0800
In-Reply-To: <6aee13f5.02d3f859.2829d1.0014.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1cbdc5.52e61036.2cb50a.000a.GAE@google.com>
Subject: Re: [syzbot] [block?] WARNING in bd_unlink_disk_holder
From: syzbot <syzbot+0a8119ab801b078213ea@syzkaller.appspotmail.com>
To: akpm@osdl.org, axboe@kernel.dk, j-nomura@ce.jp.nec.com, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-raid@vger.kernel.org, magiclinan@didiglobal.com, 
	ngocthang2710.1999@gmail.com, song@kernel.org, 
	syzkaller-bugs@googlegroups.com, torvalds@osdl.org, xiao@kernel.org, 
	yukuai@fygo.io
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1530d489580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=17a56a55036ef4ac
dashboard link: https://syzkaller.appspot.com/bug?extid=0a8119ab801b078213ea
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=13ef0083580000

The issue was bisected by AI to:

commit 5463c7904c952aa6b6804dd902c72a5332fa5221
Author: Jun'ichi Nomura <j-nomura@ce.jp.nec.com>
Date:   Mon Mar 27 09:17:58 2006 +0000

    [PATCH] dm/md dependency tree in sysfs: md to use bd_claim_by_disk

reasoning:      https://syzkaller.appspot.com/ai_job?id=8e7ecb6e-2be4-4a7c-8761-f694199dc59e

AI-generated root cause summary:
In drivers/md/md.c:bind_rdev_to_array(), an rdev is added to mddev->disks and
bd_link_disk_holder() is called to create the holder/slave relationship without
checking its return value. If bd_link_disk_holder() fails (for example,
returning -EINVAL when an array's own block device or partition is imported into
itself, or on memory/sysfs failures), no bd_holder_disk entry is added to
disk->slave_bdevs, yet the device remains bound to the array. When the array is
subsequently stopped via do_md_stop() -> export_array() ->
md_kick_rdev_from_array(), bd_unlink_disk_holder() is called and
bd_find_holder_disk() returns NULL, triggering WARN_ON_ONCE(holder == NULL) at
block/holder.c:147.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=0a8119ab801b078213ea

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+0a8119ab801b078213ea@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 5463c7904c95 ("[PATCH] dm/md dependency tree in sysfs: md to use bd_claim_by_disk")

md: md0 stopped.
------------[ cut here ]------------
WARNING: block/holder.c:147 at bd_find_holder_disk block/holder.c:18 [inline], CPU#1: syz.0.21/5413
WARNING: block/holder.c:147 at bd_unlink_disk_holder+0xd8/0x2d4 block/holder.c:146, CPU#1: syz.0.21/5413
Modules linked in:
CPU: 1 UID: 0 PID: 5413 Comm: syz.0.21 Not tainted syzkaller #0 PREEMPT 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
pstate: 83400005 (Nzcv daif +PAN -UAO +TCO +DIT -SSBS BTYPE=--)
pc : bd_unlink_disk_holder+0xd8/0x2d4 block/holder.c:18
lr : bd_find_holder_disk block/holder.c:18 [inline]
lr : bd_unlink_disk_holder+0xd8/0x2d4 block/holder.c:146
sp : ffff800095e077e0
x29: ffff800095e077e0 x28: 1fffe0001a96d206 x27: ffff0000d7a413d0
x26: 1fffe000182a0196 x25: 1fffe0001af48279 x24: ffff0000d7a413c8
x23: dfff800000000000 x22: ffff0000c1500cb0 x21: ffff0000c1500b80
x20: ffff0000d7a41000 x19: ffff0000d7a413d0 x18: 1fffe000359cae30
x17: 0000000000000003 x16: ffff8000898f7000 x15: ffff8000899ab5c0
x14: 00000000005bcd0d x13: 0000000000000001 x12: 0000000000000003
x11: 0000000000000000 x10: 0000000000000001 x9 : 0000000000000000
x8 : 0000000000000000 x7 : ffff800081911608 x6 : 0000000000000000
x5 : 0000000000000000 x4 : 0000000000000001 x3 : ffff80008046ec0c
x2 : 0000000000000001 x1 : ffff0000c4e85880 x0 : 0000000000000000
Call trace:
 bd_find_holder_disk block/holder.c:18 [inline] (P)
 bd_unlink_disk_holder+0xd8/0x2d4 block/holder.c:146 (P)
 md_kick_rdev_from_array+0x8c/0x324 drivers/md/md.c:2683
 export_array drivers/md/md.c:2714 [inline]
 do_md_stop+0x708/0xe6c drivers/md/md.c:7252
 md_ioctl+0x14ec/0x23e4 drivers/md/md.c:8462
 blkdev_ioctl+0x574/0x904 block/ioctl.c:795
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:598 [inline]
 __se_sys_ioctl fs/ioctl.c:584 [inline]
 __arm64_sys_ioctl+0x154/0x1cc fs/ioctl.c:584
 __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
 invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
 el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
 do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
 el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606
irq event stamp: 306
hardirqs last  enabled at (305): [<ffff8000804a6f44>] vprintk_store+0x924/0xb94 kernel/printk/printk.c:2385
hardirqs last disabled at (306): [<ffff80008698d5e0>] el1_brk64+0x20/0x54 arch/arm64/kernel/entry-common.c:484
softirqs last  enabled at (24): [<ffff8000801383b8>] local_bh_enable include/linux/bottom_half.h:33 [inline]
softirqs last  enabled at (24): [<ffff8000801383b8>] put_cpu_fpsimd_context arch/arm64/kernel/fpsimd.c:251 [inline]
softirqs last  enabled at (24): [<ffff8000801383b8>] do_sve_acc+0x3ac/0x56c arch/arm64/kernel/fpsimd.c:1332
softirqs last disabled at (22): [<ffff800080138110>] local_bh_disable include/linux/bottom_half.h:20 [inline]
softirqs last disabled at (22): [<ffff800080138110>] get_cpu_fpsimd_context arch/arm64/kernel/fpsimd.c:234 [inline]
softirqs last disabled at (22): [<ffff800080138110>] do_sve_acc+0x104/0x56c arch/arm64/kernel/fpsimd.c:1307
---[ end trace 0000000000000000 ]---
