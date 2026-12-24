Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144425;
	b=fTnETVYBHRYr0P4X6G4aHxnYqwGB0/6uzEK9QL99ZG7a6CpDvKOkAtVADYXBzkIwmc53
	 4h+ZST+KbMEtuBTCALA1dun/rFIWaOpypS5BRSovQwyRp2WcyxPCw2mrDxmisAp8lWISi
	 Ah/enB6QEfgcA4+BZpXANrIcIIX95HC+Azmp9+HuggQNs+vis3/Dzg42lWl3+Frber4/7
	 qvfZBVImY/8BJgdmVLlgbtRLjVWGJTFRikGu5J9i/N/rWdP4v4fgdiUqs+b/C/qBQACHb
	 Y1Voxn2goOMXz4L5juBPOy46C7IqjwD7RWrFuJgOHKvUTEOZOb86QiImjpQVCrhg/yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144425;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=8b6hRigxZCjNgePLzjTn6nOOrII+l7RbRkp4sdW/7Bo=;
	b=r+Edq4FRRlowHCmkwJuiWVQVAhKVFEn6hzsTlO/FTRBxV8od9Q6p+n9F6nW200mSJEJ7
	 97HUqP8rwHwUffYz9K99+L8taSVZvjC4GK554pXuL4WvznJB32Svy5ALzOOeIqXU1z4fE
	 DgXCVgMDg4gavugeE3MRb91dEZIYtivPbxrIqfJneEWQROc2BOH9uhZfeLf8vW8a4BSR9
	 n/xt/zw1JOkmbjOk6a0+CHU82xYcPlutahLkFDfT23GmEM2wkxNHmQgE6JdGcdSAg4h85
	 dKHJFK8yowmTVayVCcCGWXihHJ8NBvcCaYig9spIBc6QW8bmirsWsUSDY0+aYq4jK4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392D4606A69D
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 20:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 392D4606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5804fb82ddeso3115753b6e.2
        for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 12:33:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144424; x=1798749224;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b6hRigxZCjNgePLzjTn6nOOrII+l7RbRkp4sdW/7Bo=;
        b=0W1XuDqj0rDLObHkZgEp6e0tuS/TD0UTHpB6F8HL9Tfycci+D2y9E3/9Pdjnx7/S0u
         zGJoIWblthnogvoyHl4L7eSmWJJl04OnUCgxZNEjg7erWrEiMGoOtjuUUCHcxKgvrtyl
         eMhRA1txAdY2T0LPMAI6ROXTmWMvB1TaEFzoQRfGlUJfRCXABPI9d2HqMLJpqIRjsPNS
         7INh7otz9j6vZoxLrqU3ws6KlskTBMYbN4gvyLEt/TLCNks3+Aql9kWSqQnOFmp9pPTb
         qQFkP81VsT0uu4Wo2e2ZQ5bMxa/UiJo7Ft8ADecK3q25DcVQEcyJ7u6BaUlHY3Jlf9Gb
         UFeA==
X-Forwarded-Encrypted: i=1; AL+hErGTAGEGsT7TwDDNfbYj5ndByNGsEddYc+dCdYayoeMFSn4Ph4cmbaY3Bka3gNZAc6jAFZEBX5nRHiyfFA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGTnNzf4NV/7ahbwTfeBt37FVvSxAN3iXGtYC/nuCjtgi7pEHuw
	7syIzpAtNAs23U3WGdavllCtMnVqS6fpVYkPiGC9vJh7P6zgWjk0k2qB6MP/Xw/q9ZkQR3CScXM
	y+8CTTYp1pIXfehPc4X9qwzPmCpsSTCWfQ6C6P1om9yT5N5Kxe4QmHEkLpTQ=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1907:b0:4f8:4a95:9969 with SMTP id
 5614622812f47-589a2729261mr9307755b6e.15.1798144424286; Thu, 24 Dec 2026
 12:33:44 -0800 (PST)
Date: Thu, 24 Dec 2026 12:33:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d81a8.0dd17b64.7f3a.0003.GAE@google.com>
Subject: [syzbot] [dm?] WARNING in mod_delayed_work_on (3)
From: syzbot <syzbot+bac178fcfc683634f829@syzkaller.appspotmail.com>
To: agk@redhat.com, axboe@kernel.dk, bart.vanassche@sandisk.com, 
	bmarzins@redhat.com, dm-devel@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mpatocka@redhat.com, snitzer@kernel.org, 
	snitzer@redhat.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    204d9a62039b Merge tag 'liveupdate-v7.5-rc1' of git://git...
git tree:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux
console output: https://syzkaller.appspot.com/x/log.txt?x=10786a87580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=93c288e2e019981d
dashboard link: https://syzkaller.appspot.com/bug?extid=bac178fcfc683634f829
compiler:       aarch64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
userspace arch: arm64
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=13fc3fd9580000

The issue was bisected by AI to:

commit 6936c12cf809850180b24947271b8f068fdb15e9
Author: Mike Snitzer <snitzer@redhat.com>
Date:   Wed Nov 23 18:51:09 2016 +0000

    dm table: fix 'all_blk_mq' inconsistency when an empty table is loaded

reasoning:      https://syzkaller.appspot.com/ai_job?id=8d80c7b4-27c4-404e-bc3a-3f143fc0ce4f

AI-generated root cause summary:
When loading a new multipath table with zero priority groups (no underlying
devices) onto an existing bio-based device-mapper device,
dm_table_determine_type() unconditionally overwrites the table's type from
DM_TYPE_REQUEST_BASED to the live table's DM_TYPE_BIO_BASED (or
DM_TYPE_DAX_BIO_BASED) type. This bypasses table_load()'s is_valid_type() check
while leaving struct multipath::queue_mode set to DM_TYPE_REQUEST_BASED and
md->queue uninitialized for blk-mq. When the device is later suspended or
removed, multipath_presuspend() -> process_queued_io_list() calls
dm_mq_kick_requeue_list() on the bio-based md->queue whose requeue_work
delayed_work struct is zero-initialized, triggering the three workqueue
warnings.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=bac178fcfc683634f829

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+bac178fcfc683634f829@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty table is loaded")

------------[ cut here ]------------
WARNING: kernel/workqueue.c:2726 at __queue_delayed_work+0x12c/0x144 kernel/workqueue.c:2727, CPU#1: syz-executor335/3797
Modules linked in:
CPU: 1 UID: 0 PID: 3797 Comm: syz-executor335 Not tainted syzkaller #0 PREEMPT 
Hardware name: linux,dummy-virt (DT)
pstate: 014020c9 (nzcv daIF +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
pc : __queue_delayed_work+0x12c/0x144 kernel/workqueue.c:2726
lr : mod_delayed_work_on+0xc0/0xc8 kernel/workqueue.c:2825
sp : ffff800086a4b9e0
x29: ffff800086a4b9e0 x28: f9f00000071633c0 x27: 0000000000000131
x26: 0000000000000000 x25: f2f0000014400e00 x24: f7f0000014412c08
x23: 0000000000000000 x22: fdf0000004323c00 x21: 0000000000000008
x20: f5f00000067c9820 x19: 0000000000000008 x18: 00000000ffffffff
x17: 0000000000000000 x16: 003d687361685f65 x15: fbf000000727729c
x14: 0000000000000040 x13: fbf0000007277a1c x12: 615f656369766564
x11: 0000000000000040 x10: ffff8000838d18c0 x9 : 0000000000000001
x8 : ffffffffffffffff x7 : 0000000000000004 x6 : ffffffffffffffff
x5 : fff07ffffc1ff000 x4 : ffff8000801154a0 x3 : 0000000000000000
x2 : f5f00000067c9800 x1 : fdf0000004323c00 x0 : 0000000000000000
Call trace:
 __queue_delayed_work+0x12c/0x144 kernel/workqueue.c:2727 (P)
 mod_delayed_work_on+0xc0/0xc8 kernel/workqueue.c:2825
 kblockd_mod_delayed_work_on+0x20/0x30 block/blk-core.c:1168
 blk_mq_delay_kick_requeue_list+0x2c/0x40 block/blk-mq.c:1661
 __dm_mq_kick_requeue_list drivers/md/dm-rq.c:180 [inline]
 dm_mq_kick_requeue_list+0x18/0x24 drivers/md/dm-rq.c:185
 process_queued_io_list drivers/md/dm-mpath.c:680 [inline]
 queue_if_no_path.isra.0+0x1e8/0x218 drivers/md/dm-mpath.c:774
 multipath_presuspend+0x3c/0x4c drivers/md/dm-mpath.c:1752
 suspend_targets drivers/md/dm-table.c:2157 [inline]
 dm_table_presuspend_targets+0x48/0x80 drivers/md/dm-table.c:2176
 __dm_destroy+0x1c8/0x240 drivers/md/dm.c:2756
 dm_destroy+0x14/0x20 drivers/md/dm.c:2784
 dev_remove+0x180/0x1c0 drivers/md/dm-ioctl.c:1121
 ctl_ioctl+0x290/0x5b4 drivers/md/dm-ioctl.c:2221
 dm_ctl_ioctl+0x10/0x20 drivers/md/dm-ioctl.c:2243
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl fs/ioctl.c:590 [inline]
 __arm64_sys_ioctl+0xa8/0x100 fs/ioctl.c:590
 __invoke_syscall arch/arm64/kernel/syscall.c:36 [inline]
 invoke_syscall.constprop.0+0x50/0x104 arch/arm64/kernel/syscall.c:50
 el0_svc_common arch/arm64/kernel/syscall.c:123 [inline]
 do_el0_svc+0x54/0x31c arch/arm64/kernel/syscall.c:130
 el0_svc+0x38/0x1fc arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0xd0/0x140 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x1a4/0x1a8 arch/arm64/kernel/entry.S:606
---[ end trace 0000000000000000 ]---
------------[ cut here ]------------
WARNING: kernel/workqueue.c:2728 at __queue_delayed_work+0x11c/0x144 kernel/workqueue.c:2758, CPU#1: syz-executor335/3797
Modules linked in:
CPU: 1 UID: 0 PID: 3797 Comm: syz-executor335 Tainted: G        W            syzkaller #0 PREEMPT 
Tainted: [W]=WARN
Hardware name: linux,dummy-virt (DT)
pstate: 014020c9 (nzcv daIF +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
pc : __queue_delayed_work+0x11c/0x144 kernel/workqueue.c:2728
lr : mod_delayed_work_on+0xc0/0xc8 kernel/workqueue.c:2825
sp : ffff800086a4b9e0
x29: ffff800086a4b9e0 x28: f9f00000071633c0 x27: 0000000000000131
x26: 0000000000000000 x25: f2f0000014400e00 x24: f7f0000014412c08
x23: 0000000000000000 x22: fdf0000004323c00 x21: 0000000000000008
x20: f5f00000067c9820 x19: 0000000000000008 x18: 00000000ffffffff
x17: 0000000000000000 x16: 003d687361685f65 x15: fbf000000727729c
x14: 0000000000000040 x13: fbf0000007277a1c x12: 615f656369766564
x11: 0000000000000040 x10: ffff8000838d18c0 x9 : 0000000000000001
x8 : ffffffffffffffff x7 : 0000000000000004 x6 : ffffffffffffffff
x5 : fff07ffffc1ff000 x4 : 0000000000000000 x3 : 0000000000000000
x2 : f5f00000067c9800 x1 : fdf0000004323c00 x0 : f5f00000067c9808
Call trace:
 __queue_delayed_work+0x11c/0x144 kernel/workqueue.c:2758 (P)
 mod_delayed_work_on+0xc0/0xc8 kernel/workqueue.c:2825
 kblockd_mod_delayed_work_on+0x20/0x30 block/blk-core.c:1168
 blk_mq_delay_kick_requeue_list+0x2c/0x40 block/blk-mq.c:1661
 __dm_mq_kick_requeue_list drivers/md/dm-rq.c:180 [inline]
 dm_mq_kick_requeue_list+0x18/0x24 drivers/md/dm-rq.c:185
 process_queued_io_list drivers/md/dm-mpath.c:680 [inline]
 queue_if_no_path.isra.0+0x1e8/0x218 drivers/md/dm-mpath.c:774
 multipath_presuspend+0x3c/0x4c drivers/md/dm-mpath.c:1752
 suspend_targets drivers/md/dm-table.c:2157 [inline]
 dm_table_presuspend_targets+0x48/0x80 drivers/md/dm-table.c:2176
 __dm_destroy+0x1c8/0x240 drivers/md/dm.c:2756
 dm_destroy+0x14/0x20 drivers/md/dm.c:2784
 dev_remove+0x180/0x1c0 drivers/md/dm-ioctl.c:1121
 ctl_ioctl+0x290/0x5b4 drivers/md/dm-ioctl.c:2221
 dm_ctl_ioctl+0x10/0x20 drivers/md/dm-ioctl.c:2243
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl fs/ioctl.c:590 [inline]
 __arm64_sys_ioctl+0xa8/0x100 fs/ioctl.c:590
 __invoke_syscall arch/arm64/kernel/syscall.c:36 [inline]
 invoke_syscall.constprop.0+0x50/0x104 arch/arm64/kernel/syscall.c:50
 el0_svc_common arch/arm64/kernel/syscall.c:123 [inline]
 do_el0_svc+0x54/0x31c arch/arm64/kernel/syscall.c:130
 el0_svc+0x38/0x1fc arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0xd0/0x140 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x1a4/0x1a8 arch/arm64/kernel/entry.S:606
---[ end trace 0000000000000000 ]---
------------[ cut here ]------------
WARNING: kernel/workqueue.c:2538 at __queue_work+0x46c/0x620 kernel/workqueue.c:2453, CPU#1: syz-executor335/3797
Modules linked in:
CPU: 1 UID: 0 PID: 3797 Comm: syz-executor335 Tainted: G        W            syzkaller #0 PREEMPT 
Tainted: [W]=WARN
Hardware name: linux,dummy-virt (DT)
pstate: a14020c9 (NzCv daIF +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
pc : __queue_work+0x46c/0x620 kernel/workqueue.c:2538
lr : __queue_work+0x22c/0x620 kernel/workqueue.c:2511
sp : ffff800086a4b960
x29: ffff800086a4b980 x28: f9f00000071633c0 x27: 0000000000000131
x26: 0000000000000001 x25: fff000007f8c1340 x24: ffff8000837014a0
x23: f5f00000067c9808 x22: fff000007f8dcca0 x21: fdf0000004323c00
x20: f5f00000067c9800 x19: fcf00000040ddc00 x18: 00000000ffffffff
x17: 0000000000000000 x16: 003d687361685f65 x15: fbf000000727729c
x14: 0000000000000040 x13: fbf0000007277a1c x12: 615f656369766564
x11: 0000000000000040 x10: ffff800083723d58 x9 : ffff800083723d50
x8 : f4f0000004404278 x7 : 0000000000000000 x6 : 0000000000000000
x5 : f4f0000004404250 x4 : 0000000000000000 x3 : 0000000000000000
x2 : 0000000000000001 x1 : 0000000000000000 x0 : 0000000000000000
Call trace:
 __queue_work+0x46c/0x620 kernel/workqueue.c:2453 (P)
 __queue_delayed_work+0x10c/0x144 kernel/workqueue.c:2737
 mod_delayed_work_on+0xc0/0xc8 kernel/workqueue.c:2825
 kblockd_mod_delayed_work_on+0x20/0x30 block/blk-core.c:1168
 blk_mq_delay_kick_requeue_list+0x2c/0x40 block/blk-mq.c:1661
 __dm_mq_kick_requeue_list drivers/md/dm-rq.c:180 [inline]
 dm_mq_kick_requeue_list+0x18/0x24 drivers/md/dm-rq.c:185
 process_queued_io_list drivers/md/dm-mpath.c:680 [inline]
 queue_if_no_path.isra.0+0x1e8/0x218 drivers/md/dm-mpath.c:774
 multipath_presuspend+0x3c/0x4c drivers/md/dm-mpath.c:1752
 suspend_targets drivers/md/dm-table.c:2157 [inline]
 dm_table_presuspend_targets+0x48/0x80 drivers/md/dm-table.c:2176
 __dm_destroy+0x1c8/0x240 drivers/md/dm.c:2756
 dm_destroy+0x14/0x20 drivers/md/dm.c:2784
 dev_remove+0x180/0x1c0 drivers/md/dm-ioctl.c:1121
 ctl_ioctl+0x290/0x5b4 drivers/md/dm-ioctl.c:2221
 dm_ctl_ioctl+0x10/0x20 drivers/md/dm-ioctl.c:2243
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl fs/ioctl.c:590 [inline]
 __arm64_sys_ioctl+0xa8/0x100 fs/ioctl.c:590
 __invoke_syscall arch/arm64/kernel/syscall.c:36 [inline]
 invoke_syscall.constprop.0+0x50/0x104 arch/arm64/kernel/syscall.c:50
 el0_svc_common arch/arm64/kernel/syscall.c:123 [inline]
 do_el0_svc+0x54/0x31c arch/arm64/kernel/syscall.c:130
 el0_svc+0x38/0x1fc arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0xd0/0x140 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x1a4/0x1a8 arch/arm64/kernel/entry.S:606
---[ end trace 0000000000000000 ]---


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
