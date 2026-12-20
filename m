Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791668;
	b=piPooTXchBtinAHgmKGpeFByT/MH747GZEQD4QUwGYx/4BXUDcu7zxVSk5acwTAesYVY
	 l5Mu9p6as1MGOhpEls5QQF7tap47qVOPuFwDPN6C+llCsQW7dqMgXBXHqmM00tMaMgzR9
	 rR/1ClIQ/5QBdT/F7esGyeqBpxXNefLN8dQIbbx1zyXXyZLl4UjfkhrVki4um+tYQwy5D
	 wiyACkucZd7kIp0EXczJT4cexEfvRXvBeAQXBkQ1S1hp9qZAxxvUI95b9UAhwA39BOL2H
	 +Nyry/RIt+NKnd/3vhBn+ZYn3Iqqi2747oxZp7wHwXWeYf91LQBA4eQqvktrglSzByQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791668;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=l0tq4DrzhJWVEceq/yK1Xf4+N9rDTyOAG5T8EWTt9LA=;
	b=J6VO7gZgD5C9JtexxwA8kDgLup1RBmsxwIWQxaAd51VNMfm4S+yF7ms8NyBOk4+A10bh
	 wqvTWhBFDwUR76Rxg1r3lxbeq26cu0k0cxCGL1RfDm3/gRjB6h4+FeqzRxYDaCc8PIjVX
	 sMA7yJnLDe1PCY8KtpDwtH7/FTuVtrLG5C6mdezw688n1Yoq3wOFJ9NMn53Yc3T95nflL
	 DAh/8vtQdHf2wBUmpFtjyJazZvUDjPDcXJVLvPzmZGrb9wO3ZguLDNwPwZ5KGpj7aKXA9
	 Jk5McRxGd3hvGCHd6YbhtpzqPPQAGqYGv5ISngwD50MvfkVoXwJXH640dh3Nqq63NgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.208
Received: from mail-oi1-f208.google.com (mail-oi1-f208.google.com [209.85.167.208])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330D0606A31A
	for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 18:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f208.google.com with SMTP id 5614622812f47-4eb0b989f0eso3690046b6e.0
        for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 10:34:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791667; x=1798396467;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l0tq4DrzhJWVEceq/yK1Xf4+N9rDTyOAG5T8EWTt9LA=;
        b=sHvBteSyvpI+IQa39xNDk7/C+4/1AVY8FxyXi3LFiSWisd6OoaFNhx2KpwnF68cg9R
         QeSvYao0FdpPvmmmSFyu7fZ8ZIEJ4xWLPXQGpyf13leE3qYIlwBw2cHsP/NHG7bkv91C
         b34aFvrPm/JIh5ycWTlMz3oKKX56BEUhy2cbtqT00JebNMZfgTOrBiWPRjRCyr39SAEt
         fbpNY46R6FJzdy7460kWP7kuccy4Zg0/OONh9Mpndm2bQYixS/zKU9W/i0+o4VVZp4ss
         lzjtb+68HeR9tOg50YZ8qBrD8Y3z4jJPJjNy6fm3U5sj2Jid+PSy0CWpga0rtxQ3jPVK
         Vq/w==
X-Forwarded-Encrypted: i=1; AL+hErFAph3Egr2N4C4K6fdZeB7AgfCmVjRII3LLnFCcxpMDOyA4th+HBnz4UNl9+KQn+XCY7L8jsA7krU2LBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJjIipd4boId9/GGQu5YusEc1nQfljIVzIUMrKb0WVgayZOdc+
	tds5PNoLJxEuBHUNGAdCE1aFrA8KWKSTuCl13f8MXhOrsAKxKBjAn5rrRJyGGEju6zAwQ6Q2Xl+
	EQI7qgCWw+9x5NY6OTfq7HFFrcjeO+QnItFuTrFJs/o+qGNgaRNkEdBbeIF4=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1a0d:b0:571:76cb:b4d7 with SMTP id
 5614622812f47-584cda884b4mr4368120b6e.44.1797791667201; Sun, 20 Dec 2026
 10:34:27 -0800 (PST)
Date: Sun, 20 Dec 2026 10:34:27 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b281fb3.730ae3bf.1c51ce.000a.GAE@google.com>
Subject: [syzbot] [block?] INFO: trying to register non-static key in blk_mq_hctx_notify_dead
From: syzbot <syzbot+a98f71e26a278f9ed631@syzkaller.appspotmail.com>
To: axboe@kernel.dk, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ming.lei@redhat.com, rcheerla@redhat.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    4ec6bc80cce1 Add linux-next specific files for 20261217
git tree:       linux-next
console output: https://syzkaller.appspot.com/x/log.txt?x=15d1b7d9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=5878ef67da052dbd
dashboard link: https://syzkaller.appspot.com/bug?extid=a98f71e26a278f9ed631
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/efaf2435909a/disk-4ec6bc80.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/e41aae6977dc/vmlinux-4ec6bc80.xz
kernel image: https://storage.googleapis.com/syzbot-assets/54e3dfe2fea9/bzImage-4ec6bc80.xz

The issue was bisected by AI to:

commit 7b815817aa58d2e2101feb2fcf64c60cae0b2695
Author: Ming Lei <ming.lei@redhat.com>
Date:   Fri May 17 02:05:14 2024 +0000

    blk-mq: add helper for checking if one CPU is mapped to specified hctx

reasoning:      https://syzkaller.appspot.com/ai_job?id=6072f1b3-bcab-4dd0-90c4-01d689fc5404

AI-generated root cause summary:
In blk_mq_init_allocated_queue() (block/blk-mq.c), blk_mq_realloc_hw_ctxs()
registers the newly allocated hardware queues (hctx) with the CPU hotplug dead
notifier (CPUHP_BLK_MQ_DEAD) via blk_mq_add_hw_queues_cpuhp() before
blk_mq_init_cpu_queues() initializes the per-CPU software queues (struct
blk_mq_ctx). Because blk_mq_init_allocated_queue() does not hold
cpus_read_lock() across these steps, a concurrent CPU offline operation
(_cpu_down) can invoke blk_mq_hctx_notify_dead() for an hctx whose per-CPU ctx
is still zero-initialized from alloc_percpu(). Consequently,
blk_mq_hctx_notify_dead() acquires an uninitialized ctx->lock (triggering
lockdep's non-static key warning) and calls list_splice_init() on a zeroed
ctx->rq_lists[type] (where next == NULL), causing a NULL-pointer dereference at
address 0x8.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=a98f71e26a278f9ed631

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+a98f71e26a278f9ed631@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 7b815817aa58 ("blk-mq: add helper for checking if one CPU is mapped to specified hctx")

smpboot: CPU 1 is now offline
INFO: trying to register non-static key.
The code is fine but needs lockdep annotation, or maybe
you didn't initialize this object before use?
turning off the locking correctness validator.
CPU: 0 UID: 0 PID: 15000 Comm: syz.0.2454 Tainted: G             L       syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 assign_lock_key+0x133/0x150 kernel/locking/lockdep.c:1028
 register_lock_class+0xcc/0x2e0 kernel/locking/lockdep.c:1343
 __lock_acquire+0x10c/0x2de0 kernel/locking/lockdep.c:5158
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5941
 __raw_spin_lock include/linux/spinlock_api_smp.h:190 [inline]
 _raw_spin_lock+0x2e/0x40 kernel/locking/spinlock.c:173
 spin_lock include/linux/spinlock.h:347 [inline]
 blk_mq_hctx_notify_dead+0x29a/0x990 block/blk-mq.c:3902
 cpuhp_invoke_callback+0x32c/0x810 kernel/cpu.c:216
 __cpuhp_invoke_callback_range kernel/cpu.c:972 [inline]
 cpuhp_invoke_callback_range kernel/cpu.c:996 [inline]
 cpuhp_down_callbacks kernel/cpu.c:1386 [inline]
 _cpu_down+0x2f8/0x7b0 kernel/cpu.c:1456
 cpu_down_maps_locked kernel/cpu.c:1482 [inline]
 cpuhp_smt_disable+0xe4/0x1b0 kernel/cpu.c:2670
 __store_smt_control kernel/cpu.c:2941 [inline]
 control_store+0x1eb/0x320 kernel/cpu.c:2986
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:352
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f90d9ba9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f90daaa1028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007f90d9e35fa0 RCX: 00007f90d9ba9c99
RDX: 0000000000000003 RSI: 0000200000000100 RDI: 0000000000000005
RBP: 00007f90d9c3c203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f90d9e36038 R14: 00007f90d9e35fa0 R15: 00007fff0f774208
 </TASK>
Oops: general protection fault, probably for non-canonical address 0xdffffc0000000001: 0000 [#1] SMP KASAN PTI
KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
CPU: 0 UID: 0 PID: 15000 Comm: syz.0.2454 Tainted: G             L       syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
RIP: 0010:__list_splice include/linux/list.h:582 [inline]
RIP: 0010:list_splice_init include/linux/list.h:624 [inline]
RIP: 0010:blk_mq_hctx_notify_dead+0x371/0x990 block/blk-mq.c:3904
Code: 3c 08 00 74 08 4c 89 ff e8 ac 8d 63 fd 4c 89 7c 24 10 4d 8b 3f 49 8d 7d 08 48 89 f8 48 c1 e8 03 48 b9 00 00 00 00 00 fc ff df <80> 3c 08 00 74 05 e8 74 8e 63 fd 48 8d 84 24 80 00 00 00 49 89 45
RSP: 0018:ffffc900041ef960 EFLAGS: 00010202
RAX: 0000000000000001 RBX: 1ffffd1ffffb0630 RCX: dffffc0000000000
RDX: 000000000007ffff RSI: 0000000000080000 RDI: 0000000000000008
RBP: ffffc900041efa48 R08: 0000000000000003 R09: 0000000000000004
R10: dffffc0000000000 R11: fffff5200083df1c R12: ffffc900041ef9e0
R13: 0000000000000000 R14: ffffe8ffffd83180 R15: 0000000000000000
FS:  00007f90daaa16c0(0000) GS:ffff888123134000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000001b2d61bff8 CR3: 0000000052c0c000 CR4: 00000000003526f0
DR0: 0000000000000000 DR1: 0000000000008000 DR2: 0000000000000000
DR3: 0000000000000000 DR6: 00000000ffff0ff0 DR7: 0000000000000400
Call Trace:
 <TASK>
 cpuhp_invoke_callback+0x32c/0x810 kernel/cpu.c:216
 __cpuhp_invoke_callback_range kernel/cpu.c:972 [inline]
 cpuhp_invoke_callback_range kernel/cpu.c:996 [inline]
 cpuhp_down_callbacks kernel/cpu.c:1386 [inline]
 _cpu_down+0x2f8/0x7b0 kernel/cpu.c:1456
 cpu_down_maps_locked kernel/cpu.c:1482 [inline]
 cpuhp_smt_disable+0xe4/0x1b0 kernel/cpu.c:2670
 __store_smt_control kernel/cpu.c:2941 [inline]
 control_store+0x1eb/0x320 kernel/cpu.c:2986
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:352
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f90d9ba9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f90daaa1028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007f90d9e35fa0 RCX: 00007f90d9ba9c99
RDX: 0000000000000003 RSI: 0000200000000100 RDI: 0000000000000005
RBP: 00007f90d9c3c203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f90d9e36038 R14: 00007f90d9e35fa0 R15: 00007fff0f774208
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:__list_splice include/linux/list.h:582 [inline]
RIP: 0010:list_splice_init include/linux/list.h:624 [inline]
RIP: 0010:blk_mq_hctx_notify_dead+0x371/0x990 block/blk-mq.c:3904
Code: 3c 08 00 74 08 4c 89 ff e8 ac 8d 63 fd 4c 89 7c 24 10 4d 8b 3f 49 8d 7d 08 48 89 f8 48 c1 e8 03 48 b9 00 00 00 00 00 fc ff df <80> 3c 08 00 74 05 e8 74 8e 63 fd 48 8d 84 24 80 00 00 00 49 89 45
RSP: 0018:ffffc900041ef960 EFLAGS: 00010202
RAX: 0000000000000001 RBX: 1ffffd1ffffb0630 RCX: dffffc0000000000
RDX: 000000000007ffff RSI: 0000000000080000 RDI: 0000000000000008
RBP: ffffc900041efa48 R08: 0000000000000003 R09: 0000000000000004
R10: dffffc0000000000 R11: fffff5200083df1c R12: ffffc900041ef9e0
R13: 0000000000000000 R14: ffffe8ffffd83180 R15: 0000000000000000
FS:  00007f90daaa16c0(0000) GS:ffff888123134000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000001b2d61bff8 CR3: 0000000052c0c000 CR4: 00000000003526f0
DR0: 0000000000000000 DR1: 0000000000008000 DR2: 0000000000000000
DR3: 0000000000000000 DR6: 00000000ffff0ff0 DR7: 0000000000000400
----------------
Code disassembly (best guess):
   0:	3c 08                	cmp    $0x8,%al
   2:	00 74 08 4c          	add    %dh,0x4c(%rax,%rcx,1)
   6:	89 ff                	mov    %edi,%edi
   8:	e8 ac 8d 63 fd       	call   0xfd638db9
   d:	4c 89 7c 24 10       	mov    %r15,0x10(%rsp)
  12:	4d 8b 3f             	mov    (%r15),%r15
  15:	49 8d 7d 08          	lea    0x8(%r13),%rdi
  19:	48 89 f8             	mov    %rdi,%rax
  1c:	48 c1 e8 03          	shr    $0x3,%rax
  20:	48 b9 00 00 00 00 00 	movabs $0xdffffc0000000000,%rcx
  27:	fc ff df
* 2a:	80 3c 08 00          	cmpb   $0x0,(%rax,%rcx,1) <-- trapping instruction
  2e:	74 05                	je     0x35
  30:	e8 74 8e 63 fd       	call   0xfd638ea9
  35:	48 8d 84 24 80 00 00 	lea    0x80(%rsp),%rax
  3c:	00
  3d:	49                   	rex.WB
  3e:	89                   	.byte 0x89
  3f:	45                   	rex.RB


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
