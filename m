Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581994;
	b=qkq6ZQ73u2EFQKh9M0Fipbj16B1FXo0tbTo8QnmsFtXREwDfof3paKVhfnYOZC5uunZ4
	 pdOQ2r3sZ2RpJXeAdK6IlW9RRq7DDc+n+Fa5pfLGt/BftMJVcAjMzM7dTh2dqOaayGpOO
	 8l0dsNDbTQyr/3TEBMWipc7KFjuvEHoAYy6K40OTalzxpkdRqDQIKzSfaHxSinPetE5WH
	 uZf12ZGtE+B/PwvRyqRLQx3rXeaLbdZ4cvLARkRJTcQH7OMW+N4jRyDku7ge0BxEb69TA
	 SrWrEF9szHYXuzUwqLdj5LOIrV3ntC7cTky5wJ6Yd8FEUmbm8A4pVhoJHkhBi6vqONA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581994;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=V1MlxlPSAkn+gJwIo94O78K9GM3KpakAr0pqviXVZlw=;
	b=elPGLAv0XbW8LY49TU2Vkovdvx3SX0s5Eq+5fEXsv7gukU5JXCWy78jzNq+Wd2x2Vv5L
	 8b0n11eODT86EPrQVEde5+b790ZJq961V8PHE4nG/CgWkgWyz8SKBEY7sWWS/OS6h6t8O
	 LqvWy+Z4gNw28rPtgsqpfScToarGEUhmHJzUzwufupxL1atxR/YMfQmcrWWcLQnPa7HyH
	 0oVq1cCiOC2x0iKnk+lkEMpUEcWpU+0Z8QUkRHMmzkg/yQq2vC6TlDXgXv/UcpZn2pqYs
	 XY+wFMwxS3B/twXO9ZyoBMHOuu/pi4NSswCZRNXHXDgcpcyTtoVSN499hZx1fp6kTlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FC3606A32D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 08:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2FC3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4cbf700ddccso1632112b6e.0
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 00:19:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797581993; x=1798186793;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V1MlxlPSAkn+gJwIo94O78K9GM3KpakAr0pqviXVZlw=;
        b=xmY69SinZfqjiUO7lJ+PzUWSx2IIZ+VcJi3NAyvvH7/wWSm5vFRB9BIBNv8xinzkol
         I5WNjfC/my19lfmaYiFNUcrOgjvIxs+JUHRq8TPeAGkaYBs8JCyNSnALLzG3tbffqCxE
         BARdh/wUMLJm8gq7+9k1RFptwmmuH6t+UAS1mXVF7V6CR3OOvHFqszEpkEMorYzq8O3L
         tUDDK19Y1EsJGw2IyKb+g1rFTr2j6tDhASDBJU8tonW5o8rwu/SPMTFa/A8tfJ3NGs56
         WlsFdzNdKTo1JqTZqwhXXH98VE0kzCyqgtTGugMBSb0RtvdAOS+Gf2vI5/UX2xOb9kT+
         vq1w==
X-Forwarded-Encrypted: i=1; AL+hErE4rUB8Ftjrm5o7DGo98QhGk6N16iNfMRRA4Ly9yZJXOHWzs9TysqmdpuCEuBY05erIFYYwHvkkHyFeng==@vger.kernel.org
X-Gm-Message-State: AB4q+uHge7A+aqKU+UHO1HbZJxJdbDsmyg0DtnJpncuNL0arYnLQE6w9
	bN7U0iTIutMxJd01uSWlfHHmH6Vl9dlrTlBCJO6Tyf2kjJGAswvxNNbmC04iUGaARWptbgUPN2G
	L3HDOhjz8QX4HjBaLUFONBMkHLFAl+o0J3wXSI3lYh40uHYY4sdYwMm7xXoU=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fcb:b0:53b:1d13:dffd with SMTP id
 5614622812f47-5826f2a54admr3480240b6e.7.1797581992879; Fri, 18 Dec 2026
 00:19:52 -0800 (PST)
Date: Fri, 18 Dec 2026 00:19:52 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b24eca8.4d0c2b3a.33b95a.00bf.GAE@google.com>
Subject: [syzbot] [nbd?] possible deadlock in cgroup_attach_task_all
From: syzbot <syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com>
To: andrealmeid@igalia.com, axboe@kernel.dk, dave@stgolabs.net, 
	dvhart@infradead.org, edumazet@google.com, josef@toxicpanda.com, 
	kartikey406@gmail.com, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mingo@redhat.com, nbd@other.debian.org, 
	peterz@infradead.org, syzkaller-bugs@googlegroups.com, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    d0d767939b4e Merge tag 'vfs-7.4-rc8.fixes' of git://git.ke..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=11ba146b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=60a43c1395495820
dashboard link: https://syzkaller.appspot.com/bug?extid=95c9d8eea222a3da64f8
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=173f6b9b580000

The issue was bisected by AI to:

commit 9280e6edf65662b6aafc8b704ad065b54c08b519
Author: Deepanshu Kartikey <kartikey406@gmail.com>
Date:   Sun Jun 21 23:52:55 2026 +0000

    nbd: don't warn when reclassifying a busy socket lock

reasoning:      https://syzkaller.appspot.com/ai_job?id=613df856-c153-48fb-bd42-c551f6ce1fc8

AI-generated root cause summary:
In drivers/block/nbd.c, nbd_reclassify_socket() silently skips reclassifying a
user-supplied socket's lockdep class (leaving it in the generic sk_lock-AF_INET6
class instead of sk_lock-AF_INET6-NBD) whenever sock_allow_reclassification(sk)
returns false due to concurrent socket lock activity. Because nbd_add_socket()
still attaches the unreclassified socket to the NBD device, NBD's block-reclaim
lock chain (cgroup_threadgroup_rwsem -> fs_reclaim -> q_usage_counter ->
elevator_lock -> set->srcu -> cmd->lock -> nsock->tx_lock -> sk_lock-AF_INET6)
becomes linked in lockdep with the generic sk_lock-AF_INET6 -> cpu_hotplug_lock
dependency from ipv6_flowlabel_opt(), forming a cycle with cpu_hotplug_lock ->
cgroup_threadgroup_rwsem in cgroup_attach_lock().

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=95c9d8eea222a3da64f8

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket lock")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
vhost-6037/6076 is trying to acquire lock:
ffffffff8f602870 (cgroup_threadgroup_rwsem){++++}-{0:0}, at: cgroup_attach_task_all+0x2f/0xe0 kernel/cgroup/cgroup-v1.c:72

but task is already holding lock:
ffffffff8f44e730 (cpu_hotplug_lock){++++}-{0:0}, at: cgroup_attach_lock+0x15/0xa0 kernel/cgroup/cgroup.c:2575

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #8 (cpu_hotplug_lock){++++}-{0:0}:
       percpu_down_read_internal include/linux/percpu-rwsem.h:53 [inline]
       percpu_down_read include/linux/percpu-rwsem.h:77 [inline]
       cpus_read_lock+0x3d/0x160 kernel/cpu.c:490
       static_key_enable+0x12/0x20 kernel/jump_label.c:222
       tcp_enable_tx_delay+0x273/0x3c0 net/ipv4/tcp.c:3629
       do_tcp_setsockopt+0x1357/0x1f70 net/ipv4/tcp.c:4181
       do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2397
       __sys_setsockopt net/socket.c:2422 [inline]
       __do_sys_setsockopt net/socket.c:2428 [inline]
       __se_sys_setsockopt net/socket.c:2425 [inline]
       __x64_sys_setsockopt+0x15d/0x1c0 net/socket.c:2425
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #7 (sk_lock-AF_INET6-NBD){+.+.}-{0:0}:
       lock_sock_nested+0x41/0x120 net/core/sock.c:3914
       lock_sock include/net/sock.h:1717 [inline]
       inet_shutdown+0x6a/0x390 net/ipv4/af_inet.c:913
       nbd_mark_nsock_dead+0x2cb/0x550 drivers/block/nbd.c:319
       sock_shutdown+0x15e/0x260 drivers/block/nbd.c:420
       nbd_clear_sock+0x24/0x170 drivers/block/nbd.c:1464
       nbd_clear_sock_ioctl drivers/block/nbd.c:1617 [inline]
       __nbd_ioctl drivers/block/nbd.c:1645 [inline]
       nbd_ioctl+0x33c/0xe60 drivers/block/nbd.c:1705
       blkdev_ioctl+0x5e6/0x750 block/ioctl.c:795
       vfs_ioctl fs/ioctl.c:52 [inline]
       __do_sys_ioctl fs/ioctl.c:598 [inline]
       __se_sys_ioctl+0xff/0x170 fs/ioctl.c:584
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #6 (&nsock->tx_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/rtmutex_api.c:561 [inline]
       mutex_lock_nested+0x55/0x1d0 kernel/locking/rtmutex_api.c:580
       nbd_handle_cmd drivers/block/nbd.c:1143 [inline]
       nbd_queue_rq+0x373/0xff0 drivers/block/nbd.c:1207
       __blk_mq_issue_directly block/blk-mq.c:2718 [inline]
       blk_mq_try_issue_directly+0x3f7/0x890 block/blk-mq.c:2778
       blk_mq_submit_bio+0x2192/0x2f30 block/blk-mq.c:3242
       __submit_bio_noacct_mq block/blk-core.c:755 [inline]
       submit_bio_noacct_nocheck+0x2fe/0xb80 block/blk-core.c:789
       bh_submit fs/buffer.c:1162 [inline]
       block_read_full_folio+0x83a/0x8c0 fs/buffer.c:2386
       filemap_read_folio+0x12c/0x3a0 mm/filemap.c:2549
       do_read_cache_folio+0x2bf/0x560 mm/filemap.c:4189
       read_mapping_folio include/linux/pagemap.h:1012 [inline]
       read_part_sector+0xb8/0x2b0 block/partitions/core.c:724
       adfspart_check_ICS+0xb1/0x960 block/partitions/acorn.c:357
       check_partition block/partitions/core.c:143 [inline]
       blk_add_partitions block/partitions/core.c:591 [inline]
       bdev_disk_changed+0x83a/0x1b40 block/partitions/core.c:695
       blkdev_get_whole+0x2fb/0x490 block/bdev.c:793
       bdev_open+0x324/0xd00 block/bdev.c:1002
       blkdev_open+0x47f/0x630 block/fops.c:682
       do_dentry_open+0x841/0x1410 fs/open.c:1006
       vfs_open_consume+0x4a/0x360 fs/open.c:1137
       do_open fs/namei.c:4862 [inline]
       path_openat+0x1701/0x2100 fs/namei.c:5027
       do_file_open+0x23e/0x4a0 fs/namei.c:5056
       do_sys_openat2+0x115/0x200 fs/open.c:1449
       do_sys_open fs/open.c:1455 [inline]
       __do_sys_openat fs/open.c:1471 [inline]
       __se_sys_openat fs/open.c:1466 [inline]
       __x64_sys_openat+0x138/0x170 fs/open.c:1466
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #5 (&cmd->lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/rtmutex_api.c:561 [inline]
       mutex_lock_nested+0x55/0x1d0 kernel/locking/rtmutex_api.c:580
       nbd_queue_rq+0xc1/0xff0 drivers/block/nbd.c:1199
       __blk_mq_issue_directly block/blk-mq.c:2718 [inline]
       blk_mq_try_issue_directly+0x3f7/0x890 block/blk-mq.c:2778
       blk_mq_submit_bio+0x2192/0x2f30 block/blk-mq.c:3242
       __submit_bio_noacct_mq block/blk-core.c:755 [inline]
       submit_bio_noacct_nocheck+0x2fe/0xb80 block/blk-core.c:789
       bh_submit fs/buffer.c:1162 [inline]
       block_read_full_folio+0x83a/0x8c0 fs/buffer.c:2386
       filemap_read_folio+0x12c/0x3a0 mm/filemap.c:2549
       do_read_cache_folio+0x2bf/0x560 mm/filemap.c:4189
       read_mapping_folio include/linux/pagemap.h:1012 [inline]
       read_part_sector+0xb8/0x2b0 block/partitions/core.c:724
       adfspart_check_ICS+0xb1/0x960 block/partitions/acorn.c:357
       check_partition block/partitions/core.c:143 [inline]
       blk_add_partitions block/partitions/core.c:591 [inline]
       bdev_disk_changed+0x83a/0x1b40 block/partitions/core.c:695
       blkdev_get_whole+0x2fb/0x490 block/bdev.c:793
       bdev_open+0x324/0xd00 block/bdev.c:1002
       blkdev_open+0x47f/0x630 block/fops.c:682
       do_dentry_open+0x841/0x1410 fs/open.c:1006
       vfs_open_consume+0x4a/0x360 fs/open.c:1137
       do_open fs/namei.c:4862 [inline]
       path_openat+0x1701/0x2100 fs/namei.c:5027
       do_file_open+0x23e/0x4a0 fs/namei.c:5056
       do_sys_openat2+0x115/0x200 fs/open.c:1449
       do_sys_open fs/open.c:1455 [inline]
       __do_sys_openat fs/open.c:1471 [inline]
       __se_sys_openat fs/open.c:1466 [inline]
       __x64_sys_openat+0x138/0x170 fs/open.c:1466
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #4 (set->srcu){.+.+}-{0:0}:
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

-> #3 (&q->elevator_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/rtmutex_api.c:561 [inline]
       mutex_lock_nested+0x55/0x1d0 kernel/locking/rtmutex_api.c:580
       elevator_change+0x1af/0x480 block/elevator.c:679
       elv_iosched_store+0x50e/0x630 block/elevator.c:831
       queue_attr_store+0x207/0x2b0 block/blk-sysfs.c:906
       kernfs_fop_write_iter+0x420/0x610 fs/kernfs/file.c:352
       new_sync_write fs/read_write.c:575 [inline]
       vfs_write+0x61e/0xbb0 fs/read_write.c:667
       ksys_write+0x156/0x270 fs/read_write.c:719
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #2 (&q->q_usage_counter(io)#49){++++}-{0:0}:
       blk_alloc_queue+0x54c/0x690 block/blk-core.c:503
       blk_mq_alloc_queue block/blk-mq.c:4471 [inline]
       __blk_mq_alloc_disk+0x194/0x390 block/blk-mq.c:4518
       nbd_dev_add+0x494/0xb60 drivers/block/nbd.c:1997
       nbd_init+0x168/0x1f0 drivers/block/nbd.c:2744
       do_one_initcall+0x250/0x870 init/main.c:1432
       do_initcall_level+0x10a/0x1a0 init/main.c:1494
       do_initcalls+0x59/0xa0 init/main.c:1510
       kernel_init_freeable+0x29d/0x3e0 init/main.c:1745
       kernel_init+0x22/0x1d0 init/main.c:1635
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #1 (fs_reclaim){+.+.}-{0:0}:
       __fs_reclaim_acquire mm/page_alloc.c:4388 [inline]
       fs_reclaim_acquire+0x71/0x100 mm/page_alloc.c:4402
       might_alloc include/linux/sched/mm.h:316 [inline]
       slab_pre_alloc_hook mm/slub.c:4673 [inline]
       slab_alloc_node mm/slub.c:5011 [inline]
       __do_kmalloc_node mm/slub.c:5530 [inline]
       __kvmalloc_node_noprof+0x134/0x8b0 mm/slub.c:7143
       futex_hash_allocate+0x49d/0xea0 kernel/futex/core.c:1885
       copy_process+0x285c/0x4390 kernel/fork.c:2442
       kernel_clone+0x2d2/0x8d0 kernel/fork.c:2803
       __ia32_sys_vfork+0xda/0x140 kernel/fork.c:2907
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (cgroup_threadgroup_rwsem){++++}-{0:0}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
       percpu_down_write+0x4f/0x330 kernel/locking/percpu-rwsem.c:232
       cgroup_attach_task_all+0x2f/0xe0 kernel/cgroup/cgroup-v1.c:72
       vhost_attach_cgroups_work+0x42/0x80 drivers/vhost/vhost.c:655
       vhost_run_work_kthread_list+0x220/0x340 drivers/vhost/vhost.c:440
       kthread+0x38b/0x470 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

other info that might help us debug this:

Chain exists of:
  cgroup_threadgroup_rwsem --> sk_lock-AF_INET6-NBD --> cpu_hotplug_lock

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(cpu_hotplug_lock);
                               lock(sk_lock-AF_INET6-NBD);
                               lock(cpu_hotplug_lock);
  lock(cgroup_threadgroup_rwsem);

 *** DEADLOCK ***

locks held by vhost-6037/6076: 2, on CPU#0:
 #0: ffffffff8f602418 (cgroup_mutex){+.+.}-{4:4}, at: cgroup_lock include/linux/cgroup.h:490 [inline]
 #0: ffffffff8f602418 (cgroup_mutex){+.+.}-{4:4}, at: cgroup_attach_task_all+0x26/0xe0 kernel/cgroup/cgroup-v1.c:71
 #1: ffffffff8f44e730 (cpu_hotplug_lock){++++}-{0:0}, at: cgroup_attach_lock+0x15/0xa0 kernel/cgroup/cgroup.c:2575

stack backtrace:
CPU: 0 UID: 0 PID: 6076 Comm: vhost-6037 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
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
 percpu_down_write+0x4f/0x330 kernel/locking/percpu-rwsem.c:232
 cgroup_attach_task_all+0x2f/0xe0 kernel/cgroup/cgroup-v1.c:72
 vhost_attach_cgroups_work+0x42/0x80 drivers/vhost/vhost.c:655
 vhost_run_work_kthread_list+0x220/0x340 drivers/vhost/vhost.c:440
 kthread+0x38b/0x470 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>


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
