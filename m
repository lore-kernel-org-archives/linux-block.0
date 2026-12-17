Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527558;
	b=pAvNR5KTJQqyZTEJ+G56uiw2/f0/OHE/y/u2cF6PxZO+6qv8Gf/ytAEn+PEzZnys3q+v
	 eurD9mJ0ALQhK/UdLJVqRl0Zqm5JTx3frbO4ygzA64oT6weGHp/2izRY0/snqkfSuYa+p
	 CrrWDUuQa0A0QBnvhPir6hFuBtgMTWRd8apqqQ3mj0Xz8WfTkZZ8DreP0VdAfRDepGxF5
	 zzbqOUryVQ5ArvkQqo4iXMhSWZTVfBWjoKVg51OLi9TYFW+OeB16h1Qz1qYniYfSjMV7h
	 q1qb+JiBTrKmtVZ4SUku4NPi2PSMPAfCYo6tOCpGcjzMyIuOerLiVJjYf5XtR0BexGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527558;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=tNEpfyEE91TeV7f/MtAfOLB5gno4vDilzkT8yf8xeus=;
	b=Lsa+qbJBT5p34Jtqn/cvls4irkE+rciHRrKEXjeEAxF8u4Ru8i6K4zEkbiq2LNCbAoBy
	 q4RxYrmWwmwoE0JvEDL2aeUxr6S0wzMBLgoyd86hvxSYK7eiDSXsGhYtziJ1xxv7fWKnN
	 JySwOw85Om7xcB2ReLLiviUFFa0OLyn1QYdZIkSwOoDHNgh/IjezFz/1rdfx/deJcn1jw
	 L6RvPGzMQdDOvdrMifjAjhWGJRGHe9Slq4rT06oYI/tNG/nI2He0PNhmgC/uNtiRp7q6i
	 jXEVTJKnd2tT+iklT1B31Fr6AXqmNFnJ7XghwW8JDz1AYwxDRSedXfsE+VrbZw9j35Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3841606A690
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 17:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3841606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-539edfadfa9so203790b6e.0
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 09:12:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527557; x=1798132357;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tNEpfyEE91TeV7f/MtAfOLB5gno4vDilzkT8yf8xeus=;
        b=i8Fdbdj997qvxkfHKji4CwXpTz+cXlrfYRXH8gJ9lJ57uGnrS68u7ecjzcH3faDbMq
         p5/f7T9EV60pNTAUlNiy2YnS3hlJiD+NIuH+PJZM0b4GUa9n3vqykzGrAZGlrKfiwZv/
         Uj9IcaMbCOA0b/wfrfT311PWBaULBN3xKx8LkWN21j1Tc8Nu5fTBoPyoQJctVDfYVF+Y
         fHbSA9br2vDsM4FMrA8/+lKaw2QLIGBLGh6Jjo/K/AZjXQnqaaGt1xdoKJdtAs2lEJuG
         EtICUA8IRjNNCXK1EoiJ3taxAxRTdRCS007/qtCW4QDwExao5DyqbObzpP4ymtNnbPXe
         P/nQ==
X-Forwarded-Encrypted: i=1; AL+hErFzInQAEmNg0WwiLLIbJH5UTo3pskSNwjhcsJaalGfyUWDOM67FM5rjmLbBlOQaJBiLEOmd3Oxsl2LWoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGOvbj4O65SFW7DpuAKkvyCOVAVvRZuJy14Or+66frYqoS5VLTk
	OTwSgxT2hAcEo3cagvNZ4HBWKMvWUunUcl4DYWxqg2TgM/ZLQnFQcoX1Ns11o597MzIzcY3bM0q
	4+d9N9qAbqegQE0lc8TFa/YpaIfTs4u4sh5iKlo7tC2jhgBzsD+nNWccnpI4=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:74a:20b0:583:50ec:bee1 with SMTP id
 5614622812f47-58350ecce1bmr463648b6e.21.1797527556927; Thu, 17 Dec 2026
 09:12:36 -0800 (PST)
Date: Thu, 17 Dec 2026 09:12:36 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b241804.4d0c2b3a.33b95a.003f.GAE@google.com>
Subject: [syzbot] [nbd?] [media?] possible deadlock in vb2_core_reqbufs (2)
From: syzbot <syzbot+047854ee2b08fe6ce742@syzkaller.appspotmail.com>
To: axboe@kernel.dk, edumazet@google.com, josef@toxicpanda.com, 
	kartikey406@gmail.com, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	m.szyprowski@samsung.com, mchehab@kernel.org, nbd@other.debian.org, 
	syzkaller-bugs@googlegroups.com, tfiga@chromium.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    741be8d29b7e Merge tag 'for_linus' of git://git.kernel.org..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=11dae5bb580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=241ed059340ca5cc
dashboard link: https://syzkaller.appspot.com/bug?extid=047854ee2b08fe6ce742
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/777de6b45600/disk-741be8d2.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/a2208a76a82b/vmlinux-741be8d2.xz
kernel image: https://storage.googleapis.com/syzbot-assets/9a742049638c/bzImage-741be8d2.xz

The issue was bisected by AI to:

commit 9280e6edf65662b6aafc8b704ad065b54c08b519
Author: Deepanshu Kartikey <kartikey406@gmail.com>
Date:   Sun Jun 21 23:52:55 2026 +0000

    nbd: don't warn when reclassifying a busy socket lock

reasoning:      https://syzkaller.appspot.com/ai_job?id=81ffc0af-ce7e-4ee4-872a-23828af2f7fb

AI-generated root cause summary:
Lockdep reports a circular locking dependency (`fs_reclaim -> &mm->mmap_lock ->
&q->mmap_lock -> fs_reclaim`) caused primarily by an invalid lock ordering in
the NBD driver (`drivers/block/nbd.c`) combined with `GFP_KERNEL` allocations
held under `q->mmap_lock` in videobuf2
(`drivers/media/common/videobuf2/videobuf2-core.c`). Because
`nbd_reclassify_socket()` silently returns without reclassifying or rejecting a
userspace-supplied socket when `sock_allow_reclassification(sk)` is false (e.g.,
when another thread concurrently holds `sk_lock`), NBD's I/O and disconnect
paths (`nbd_queue_rq` -> `nbd_handle_cmd` / `recv_work` -> `nbd_mark_nsock_dead`
-> `kernel_sock_shutdown`) acquire `sk_lock-AF_INET` beneath `fs_reclaim`,
linking `fs_reclaim` to `&mm->mmap_lock` via `tcp_sendmsg_locked` user-copy
faults. Meanwhile, `vb2_mmap()` acquires `&q->mmap_lock` under `&mm->mmap_lock`,
and `vb2_core_reqbufs()` (as well as `vb2_core_create_bufs()`) calls
`vb2_core_allocated_buffers_storage()` with `GFP_KERNEL` allocations while
holding `&q->mmap_lock`, closing the cycle.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=047854ee2b08fe6ce742

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+047854ee2b08fe6ce742@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket lock")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Tainted: G             L     
------------------------------------------------------
syz.0.2167/12187 is trying to acquire lock:
ffffffff90295a40 (fs_reclaim){+.+.}-{0:0}, at: might_alloc include/linux/sched/mm.h:316 [inline]
ffffffff90295a40 (fs_reclaim){+.+.}-{0:0}, at: slab_pre_alloc_hook mm/slub.c:4673 [inline]
ffffffff90295a40 (fs_reclaim){+.+.}-{0:0}, at: slab_alloc_node mm/slub.c:5011 [inline]
ffffffff90295a40 (fs_reclaim){+.+.}-{0:0}, at: __do_kmalloc_node mm/slub.c:5530 [inline]
ffffffff90295a40 (fs_reclaim){+.+.}-{0:0}, at: __kmalloc_noprof+0xbc/0x710 mm/slub.c:5556

but task is already holding lock:
ffff888147ec9470 (&q->mmap_lock){+.+.}-{4:4}, at: vb2_core_reqbufs+0x8c7/0x1470 drivers/media/common/videobuf2/videobuf2-core.c:969

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #8 (&q->mmap_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       vb2_mmap+0x168/0x7f0 drivers/media/common/videobuf2/videobuf2-core.c:2583
       v4l2_mmap+0x17a/0x290 drivers/media/v4l2-core/v4l2-dev.c:403
       vfs_mmap include/linux/fs.h:2073 [inline]
       mmap_file mm/internal.h:257 [inline]
       __mmap_new_file_vma mm/vma.c:2688 [inline]
       __mmap_new_vma mm/vma.c:2785 [inline]
       __mmap_region mm/vma.c:3119 [inline]
       mmap_region+0x1d47/0x2820 mm/vma.c:3201
       do_mmap+0xe0a/0x1300 mm/mmap.c:573
       vm_mmap_pgoff+0x27a/0x520 mm/util.c:581
       ksys_mmap_pgoff+0x4dc/0x760 mm/mmap.c:619
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #7 (&mm->mmap_lock){++++}-{4:4}:
       __might_fault+0xcb/0x130 mm/memory.c:7602
       _copy_from_iter+0x100/0x1680 lib/iov_iter.c:271
       copy_from_iter include/linux/uio.h:236 [inline]
       copy_from_iter_full include/linux/uio.h:253 [inline]
       skb_do_copy_data_nocache include/net/sock.h:2346 [inline]
       skb_copy_to_page_nocache include/net/sock.h:2372 [inline]
       tcp_sendmsg_locked+0x244e/0x57c0 net/ipv4/tcp.c:1324
       tcp_sendmsg+0x2f/0x50 net/ipv4/tcp.c:1467
       sock_sendmsg_nosec+0x10f/0x190 net/socket.c:799
       __sock_sendmsg net/socket.c:816 [inline]
       sock_write_iter+0x2de/0x3e0 net/socket.c:1267
       new_sync_write fs/read_write.c:575 [inline]
       vfs_write+0x612/0xba0 fs/read_write.c:667
       ksys_write+0x150/0x270 fs/read_write.c:719
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #6 (sk_lock-AF_INET){+.+.}-{0:0}:
       lock_sock_nested+0x41/0x100 net/core/sock.c:3914
       lock_sock include/net/sock.h:1717 [inline]
       inet_shutdown+0x6a/0x390 net/ipv4/af_inet.c:913
       nbd_mark_nsock_dead+0x2cb/0x550 drivers/block/nbd.c:319
       recv_work+0x1d14/0x1e30 drivers/block/nbd.c:1030
       process_one_work kernel/workqueue.c:3512 [inline]
       process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
       kthread+0x38b/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #5 (&nsock->tx_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       nbd_handle_cmd drivers/block/nbd.c:1143 [inline]
       nbd_queue_rq+0x373/0xff0 drivers/block/nbd.c:1207
       blk_mq_dispatch_rq_list+0x499/0x1990 block/blk-mq.c:2141
       __blk_mq_do_dispatch_sched block/blk-mq-sched.c:168 [inline]
       blk_mq_do_dispatch_sched block/blk-mq-sched.c:182 [inline]
       __blk_mq_sched_dispatch_requests+0xd36/0x1580 block/blk-mq-sched.c:307
       blk_mq_sched_dispatch_requests+0xd7/0x190 block/blk-mq-sched.c:329
       blk_mq_run_work_fn+0x167/0x2f0 block/blk-mq.c:2556
       process_one_work kernel/workqueue.c:3512 [inline]
       process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
       kthread+0x38b/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #4 (&cmd->lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       nbd_queue_rq+0xc1/0xff0 drivers/block/nbd.c:1199
       blk_mq_dispatch_rq_list+0x499/0x1990 block/blk-mq.c:2141
       __blk_mq_do_dispatch_sched block/blk-mq-sched.c:168 [inline]
       blk_mq_do_dispatch_sched block/blk-mq-sched.c:182 [inline]
       __blk_mq_sched_dispatch_requests+0xd36/0x1580 block/blk-mq-sched.c:307
       blk_mq_sched_dispatch_requests+0xd7/0x190 block/blk-mq-sched.c:329
       blk_mq_run_work_fn+0x167/0x2f0 block/blk-mq.c:2556
       process_one_work kernel/workqueue.c:3512 [inline]
       process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
       kthread+0x38b/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #3 (set->srcu){.+.+}-{0:0}:
       srcu_lock_sync include/linux/srcu.h:261 [inline]
       __synchronize_srcu+0xca/0x2f0 kernel/rcu/srcutree.c:1662
       elevator_switch+0x1e8/0x7b0 block/elevator.c:576
       elevator_change+0x2fa/0x480 block/elevator.c:681
       elevator_set_default+0x375/0x440 block/elevator.c:754
       blk_register_queue+0x404/0x4f0 block/blk-sysfs.c:992
       __add_disk+0x6b8/0xdb0 block/genhd.c:531
       add_disk_fwnode+0x100/0x3a0 block/genhd.c:600
       add_disk include/linux/blkdev.h:799 [inline]
       nbd_dev_add+0x733/0xb60 drivers/block/nbd.c:2027
       nbd_init+0x168/0x1f0 drivers/block/nbd.c:2744
       do_one_initcall+0x250/0x870 init/main.c:1432
       do_initcall_level+0x10a/0x1a0 init/main.c:1494
       do_initcalls+0x59/0xa0 init/main.c:1510
       kernel_init_freeable+0x29d/0x3e0 init/main.c:1745
       kernel_init+0x22/0x1d0 init/main.c:1635
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #2 (&q->elevator_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       elevator_change+0x1af/0x480 block/elevator.c:679
       elv_iosched_store+0x50e/0x630 block/elevator.c:831
       queue_attr_store+0x207/0x2b0 block/blk-sysfs.c:906
       kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
       new_sync_write fs/read_write.c:575 [inline]
       vfs_write+0x612/0xba0 fs/read_write.c:667
       ksys_write+0x150/0x270 fs/read_write.c:719
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (&q->q_usage_counter(io)#17){++++}-{0:0}:
       blk_alloc_queue+0x544/0x690 block/blk-core.c:503
       blk_mq_alloc_queue block/blk-mq.c:4471 [inline]
       __blk_mq_alloc_disk+0x194/0x390 block/blk-mq.c:4518
       loop_add+0x480/0xb40 drivers/block/loop.c:1971
       loop_init+0xd7/0x160 drivers/block/loop.c:2210
       do_one_initcall+0x250/0x870 init/main.c:1432
       do_initcall_level+0x10a/0x1a0 init/main.c:1494
       do_initcalls+0x59/0xa0 init/main.c:1510
       kernel_init_freeable+0x29d/0x3e0 init/main.c:1745
       kernel_init+0x22/0x1d0 init/main.c:1635
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #0 (fs_reclaim){+.+.}-{0:0}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
       __fs_reclaim_acquire mm/page_alloc.c:4388 [inline]
       fs_reclaim_acquire+0x71/0x100 mm/page_alloc.c:4402
       might_alloc include/linux/sched/mm.h:316 [inline]
       slab_pre_alloc_hook mm/slub.c:4673 [inline]
       slab_alloc_node mm/slub.c:5011 [inline]
       __do_kmalloc_node mm/slub.c:5530 [inline]
       __kmalloc_noprof+0xbc/0x710 mm/slub.c:5556
       _kmalloc_noprof include/linux/slab.h:995 [inline]
       _kzalloc_noprof include/linux/slab.h:1312 [inline]
       vb2_core_allocated_buffers_storage drivers/media/common/videobuf2/videobuf2-core.c:886 [inline]
       vb2_core_reqbufs+0x931/0x1470 drivers/media/common/videobuf2/videobuf2-core.c:970
       __vb2_init_fileio+0x310/0x1040 drivers/media/common/videobuf2/videobuf2-core.c:2948
       vb2_core_poll+0x4b0/0x830 drivers/media/common/videobuf2/videobuf2-core.c:2782
       vb2_poll drivers/media/common/videobuf2/videobuf2-v4l2.c:966 [inline]
       vb2_fop_poll+0x196/0x310 drivers/media/common/videobuf2/videobuf2-v4l2.c:1232
       v4l2_poll+0x147/0x2c0 drivers/media/v4l2-core/v4l2-dev.c:350
       vfs_poll include/linux/poll.h:82 [inline]
       __io_arm_poll_handler+0x37e/0xd00 io_uring/poll.c:610
       io_poll_add+0x1a0/0x2c0 io_uring/poll.c:985
       __io_issue_sqe+0x180/0x450 io_uring/io_uring.c:1514
       io_issue_sqe+0x177/0x1320 io_uring/io_uring.c:1537
       io_queue_sqe io_uring/io_uring.c:1796 [inline]
       io_submit_sqe io_uring/io_uring.c:2067 [inline]
       io_submit_sqes+0xeb6/0x2550 io_uring/io_uring.c:2190
       __do_sys_io_uring_enter io_uring/io_uring.c:2900 [inline]
       __se_sys_io_uring_enter+0x35b/0x1bb0 io_uring/io_uring.c:2849
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  fs_reclaim --> &mm->mmap_lock --> &q->mmap_lock

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(&q->mmap_lock);
                               lock(&mm->mmap_lock);
                               lock(&q->mmap_lock);
  lock(fs_reclaim);

 *** DEADLOCK ***

locks held by syz.0.2167/12187: 3, on CPU#0:
 #0: ffff88802d31e0a0 (&ctx->uring_lock){+.+.}-{4:4}, at: __do_sys_io_uring_enter io_uring/io_uring.c:2899 [inline]
 #0: ffff88802d31e0a0 (&ctx->uring_lock){+.+.}-{4:4}, at: __se_sys_io_uring_enter+0x350/0x1bb0 io_uring/io_uring.c:2849
 #1: ffff888147ec5e10 (&dev->mutex#3){+.+.}-{4:4}, at: vb2_fop_poll+0xce/0x310 drivers/media/common/videobuf2/videobuf2-v4l2.c:1227
 #2: ffff888147ec9470 (&q->mmap_lock){+.+.}-{4:4}, at: vb2_core_reqbufs+0x8c7/0x1470 drivers/media/common/videobuf2/videobuf2-core.c:969

stack backtrace:
CPU: 0 UID: 0 PID: 12187 Comm: syz.0.2167 Tainted: G             L      syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_circular_bug+0x2e2/0x300 kernel/locking/lockdep.c:2087
 check_noncircular+0x12f/0x150 kernel/locking/lockdep.c:2219
 check_prev_add kernel/locking/lockdep.c:3209 [inline]
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
 __fs_reclaim_acquire mm/page_alloc.c:4388 [inline]
 fs_reclaim_acquire+0x71/0x100 mm/page_alloc.c:4402
 might_alloc include/linux/sched/mm.h:316 [inline]
 slab_pre_alloc_hook mm/slub.c:4673 [inline]
 slab_alloc_node mm/slub.c:5011 [inline]
 __do_kmalloc_node mm/slub.c:5530 [inline]
 __kmalloc_noprof+0xbc/0x710 mm/slub.c:5556
 _kmalloc_noprof include/linux/slab.h:995 [inline]
 _kzalloc_noprof include/linux/slab.h:1312 [inline]
 vb2_core_allocated_buffers_storage drivers/media/common/videobuf2/videobuf2-core.c:886 [inline]
 vb2_core_reqbufs+0x931/0x1470 drivers/media/common/videobuf2/videobuf2-core.c:970
 __vb2_init_fileio+0x310/0x1040 drivers/media/common/videobuf2/videobuf2-core.c:2948
 vb2_core_poll+0x4b0/0x830 drivers/media/common/videobuf2/videobuf2-core.c:2782
 vb2_poll drivers/media/common/videobuf2/videobuf2-v4l2.c:966 [inline]
 vb2_fop_poll+0x196/0x310 drivers/media/common/videobuf2/videobuf2-v4l2.c:1232
 v4l2_poll+0x147/0x2c0 drivers/media/v4l2-core/v4l2-dev.c:350
 vfs_poll include/linux/poll.h:82 [inline]
 __io_arm_poll_handler+0x37e/0xd00 io_uring/poll.c:610
 io_poll_add+0x1a0/0x2c0 io_uring/poll.c:985
 __io_issue_sqe+0x180/0x450 io_uring/io_uring.c:1514
 io_issue_sqe+0x177/0x1320 io_uring/io_uring.c:1537
 io_queue_sqe io_uring/io_uring.c:1796 [inline]
 io_submit_sqe io_uring/io_uring.c:2067 [inline]
 io_submit_sqes+0xeb6/0x2550 io_uring/io_uring.c:2190
 __do_sys_io_uring_enter io_uring/io_uring.c:2900 [inline]
 __se_sys_io_uring_enter+0x35b/0x1bb0 io_uring/io_uring.c:2849
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f2dba5a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f2dbb4ce028 EFLAGS: 00000246 ORIG_RAX: 00000000000001aa
RAX: ffffffffffffffda RBX: 00007f2dba835fa0 RCX: 00007f2dba5a9c99
RDX: 00000000fffffffd RSI: 0000000001000001 RDI: 0000000000000004
RBP: 00007f2dba63b203 R08: 0000000000000000 R09: 0000000000000000
R10: 000000000000004b R11: 0000000000000246 R12: 0000000000000000
R13: 00007f2dba836038 R14: 00007f2dba835fa0 R15: 00007fff129775e8
 </TASK>
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed
vivid-000: kernel_thread() failed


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
