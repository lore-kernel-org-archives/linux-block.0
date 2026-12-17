Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527558;
	b=J3Xdi+rSD0USiZIPRcI3y9XIRSf+sgzCzNtrtPQnnjPlpuBiOmhO95TDtxJEVcmTOTKc
	 k5L7UXieAst84SeZJI6qUkQMY+jVeO4ryEMhUGcH/bA9D3vEBNhgnkW1BrztU2Vm4Q2oD
	 JF0dx2UmAf9Oy/ejJrlAVhabF55I0LsCUt5wvSo6UhNFcTxY6OZKS0zz0/I+7IUE34lbP
	 6q0g9xyTOlCjhfa3T+HPXFzcviGvuLTNCBRVmlkB1KD1xZ14CxS8fJyuBrnyAEh9OtHDv
	 VJ241HSNYulykOJmTZp6n4gg0dta55CafK+IXXoRO9Ry8wx7BW7H+I0VEUFbKVmpO8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527558;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=2nabO1lkPHHFuBDcCXoajMH1hYedmRQ1RlUaX97InWs=;
	b=FFEwF/1fXzlMwbDx3Enfp8OBLqt4vA5iO68gbKIjRd9bk9s60/pq0Z1X8OATLytHTrSo
	 iXH5DsLTatJkdT1pqwICcR7u+iWxXdczwBC1qwNTxEgg1xgb7lHMEB9bxpO3hS6LQ/z8I
	 3BPktkzNh/hreO7jOrtf896HI2G1ISJWSjP1YJza2QlK74cjHfUnuWmIvafp0mLHQyIrv
	 7su+5wHIk74v3UbNw9rwNb8LxUm30tjiDyL8BKC561duIeyGvSVVoJuYlg1nHg2f95Hho
	 rQhx052sLN/HhGcikLWJ7/HsonM5+RjZT8Uo4DCnBP7STTI5hJPQZfrlpq1bvqUSiFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8A7606A331
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 17:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F8A7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57ec8937737so349754b6e.0
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 09:12:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527557; x=1798132357;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2nabO1lkPHHFuBDcCXoajMH1hYedmRQ1RlUaX97InWs=;
        b=TI2UV3Epi6h3kTDZPZXYEBXiQHsU27wWdaRYU83NmysUZDgTHv2ZNGTIHRLGPVayF3
         OgpxrdHTf7ckarzdxvQVsKDUt7It5L7gQmnqS4Liy1fVVYbYJE0UFBAIlNs9tjQM9mpC
         zTqkHuX+fjkwarjgivn9DVtfrwkr4VcTtx4qc1Ss/Eus+8/qm/NkTka+Nbz0yR9TLMYa
         mkdffchpNA3zjeExrg2T2ObT1FOmysvGiTEHORzc/+A1uDg387hENpYolQsUI0AiUZ7s
         JY9d2w6AnquXv/34adjDaOvWAgTFTM70WHV4Bjp47C1/ibjPIq/ABxyHYz3hbalwH3+K
         j/9Q==
X-Forwarded-Encrypted: i=1; AL+hErFDIO4hWMX2x0ITcLOuO7XnZCEmVtp0EkfKxaw+9SG9JY0bm+vs8x+X4biCPF2qtN9tTO66qiYD7HPl5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEYo1WIrCJX7ODgTLBw/2/YW6H0o8qURkBY5GdxXY+Ra9vXZOTn
	YLhVsbz7HvbV1JjM/QTyVgXmfwa0mQ48Ky0A1pOQPppQ5HDD8hRPG9HTpk8SadQtaDciQDtIYC5
	zGPbkPnyEUAy3DJR49GEMzZF5EpxpawqLOFORltsvzZNOLwr896RJ771ECHs=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1b0a:b0:577:16e2:791 with SMTP id
 5614622812f47-582730bdf4amr2026023b6e.38.1797527557192; Thu, 17 Dec 2026
 09:12:37 -0800 (PST)
Date: Thu, 17 Dec 2026 09:12:37 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b241805.4d0c2b3a.33b95a.0040.GAE@google.com>
Subject: [syzbot] [nbd?] possible deadlock in ext4_convert_inline_data (2)
From: syzbot <syzbot+62e14b6f203a80804088@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, axboe@kernel.dk, david@kernel.org, 
	edumazet@google.com, jgg@ziepe.ca, jhubbard@nvidia.com, josef@toxicpanda.com, 
	kartikey406@gmail.com, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, nbd@other.debian.org, 
	peterx@redhat.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    741be8d29b7e Merge tag 'for_linus' of git://git.kernel.org..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=100a17d9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=241ed059340ca5cc
dashboard link: https://syzkaller.appspot.com/bug?extid=62e14b6f203a80804088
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

reasoning:      https://syzkaller.appspot.com/ai_job?id=e0be817f-5e23-4592-9183-5d34dbe9b296

AI-generated root cause summary:
In drivers/block/nbd.c, nbd_add_socket() and nbd_genl_reconnect_sock_cb() accept
a userspace socket file descriptor and call nbd_reclassify_socket() to move
sk->sk_lock to an NBD-specific lockdep class (sk_lock-AF_INET-NBD). However,
nbd_reclassify_socket() silently returns without reclassifying or failing when
sock_allow_reclassification(sk) is false (i.e., when another thread concurrently
holds sk->sk_lock or sk->sk_lock.slock), leaving the NBD socket in the generic
sk_lock-AF_INET class. Lockdep therefore conflates NBD's socket locking
(nbd_mark_nsock_dead() -> inet_shutdown()) with userspace tcp_sendmsg_locked()
(which holds sk_lock-AF_INET across page faults), forming a circular dependency
through mm->mmap_lock, mapping->invalidate_lock, ext4 ei->xattr_sem, and
block-layer locks. Moreover, because userspace retains the socket fd,
concurrently using the NBD socket fd for write()/sendmsg() over memory mapped
from the NBD-backed filesystem can cause a real deadlock on sk->sk_lock.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=62e14b6f203a80804088

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+62e14b6f203a80804088@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket lock")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Tainted: G             L     
------------------------------------------------------
syz.3.2532/13616 is trying to acquire lock:
ffff888054427690 (&ei->xattr_sem){++++}-{4:4}, at: ext4_write_lock_xattr fs/ext4/xattr.h:152 [inline]
ffff888054427690 (&ei->xattr_sem){++++}-{4:4}, at: ext4_convert_inline_data+0x378/0x5c0 fs/ext4/inline.c:2038

but task is already holding lock:
ffff888054427ae8 (mapping.invalidate_lock#2){++++}-{4:4}, at: filemap_invalidate_lock_shared include/linux/fs.h:1094 [inline]
ffff888054427ae8 (mapping.invalidate_lock#2){++++}-{4:4}, at: ext4_page_mkwrite+0x235/0x1470 fs/ext4/inode.c:7994

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #8 (mapping.invalidate_lock#2){++++}-{4:4}:
       down_read+0x45/0x320 kernel/locking/rwsem.c:1574
       filemap_invalidate_lock_shared include/linux/fs.h:1094 [inline]
       filemap_fault+0x69e/0x12c0 mm/filemap.c:3608
       __do_fault+0x138/0x2a0 mm/memory.c:5688
       do_read_fault mm/memory.c:6139 [inline]
       do_fault mm/memory.c:6273 [inline]
       do_pte_missing+0x21d2/0x3570 mm/memory.c:4800
       handle_pte_fault mm/memory.c:6692 [inline]
       __handle_mm_fault mm/memory.c:6844 [inline]
       handle_mm_fault+0x1807/0x2f80 mm/memory.c:7011
       faultin_page mm/gup.c:1140 [inline]
       __get_user_pages+0x102b/0x1e90 mm/gup.c:1442
       populate_vma_page_range+0x311/0x3f0 mm/gup.c:1878
       __mm_populate+0x25f/0x390 mm/gup.c:1981
       mm_populate include/linux/mm.h:4513 [inline]
       vm_mmap_pgoff+0x36e/0x520 mm/util.c:586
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
       bio_queue_enter block/blk.h:95 [inline]
       blk_mq_submit_bio+0x7c6/0x2eb0 block/blk-mq.c:3149
       __submit_bio_noacct_mq block/blk-core.c:755 [inline]
       submit_bio_noacct_nocheck+0x2fe/0xb80 block/blk-core.c:789
       ext4_read_block_bitmap_nowait+0x709/0x9a0 fs/ext4/balloc.c:556
       ext4_mb_prefetch+0x28e/0x400 fs/ext4/mballoc.c:2876
       ext4_mb_might_prefetch fs/ext4/mballoc.c:2917 [inline]
       ext4_mb_scan_group+0x2cb/0x18e0 fs/ext4/mballoc.c:2962
       ext4_mb_scan_groups_linear+0xf4/0x360 fs/ext4/mballoc.c:1174
       ext4_mb_scan_groups fs/ext4/mballoc.c:1206 [inline]
       ext4_mb_regular_allocator+0x887/0x2ba0 fs/ext4/mballoc.c:3061
       ext4_mb_new_blocks+0xc9d/0x4520 fs/ext4/mballoc.c:6318
       ext4_new_meta_blocks+0x18c/0x410 fs/ext4/balloc.c:758
       ext4_xattr_block_set+0x1e55/0x2a60 fs/ext4/xattr.c:2178
       ext4_xattr_set_handle+0xed9/0x15f0 fs/ext4/xattr.c:2518
       ext4_xattr_set+0x257/0x340 fs/ext4/xattr.c:2622
       __vfs_setxattr+0x442/0x480 fs/xattr.c:223
       __vfs_setxattr_noperm+0x12a/0x660 fs/xattr.c:257
       vfs_setxattr+0x151/0x370 fs/xattr.c:344
       do_setxattr fs/xattr.c:662 [inline]
       filename_setxattr+0x296/0x630 fs/xattr.c:690
       path_setxattrat+0x408/0x450 fs/xattr.c:734
       __do_sys_lsetxattr fs/xattr.c:775 [inline]
       __se_sys_lsetxattr fs/xattr.c:771 [inline]
       __x64_sys_lsetxattr+0xbf/0xe0 fs/xattr.c:771
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (&ei->xattr_sem){++++}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
       down_write+0x91/0x200 kernel/locking/rwsem.c:1631
       ext4_write_lock_xattr fs/ext4/xattr.h:152 [inline]
       ext4_convert_inline_data+0x378/0x5c0 fs/ext4/inline.c:2038
       ext4_page_mkwrite+0x242/0x1470 fs/ext4/inode.c:7996
       do_page_mkwrite+0x147/0x310 mm/memory.c:3908
       wp_page_shared mm/memory.c:4317 [inline]
       do_wp_page+0x1a7c/0x4c40 mm/memory.c:4540
       handle_pte_fault mm/memory.c:6719 [inline]
       __handle_mm_fault mm/memory.c:6844 [inline]
       handle_mm_fault+0x19c9/0x2f80 mm/memory.c:7011
       do_user_addr_fault+0xb35/0x1480 arch/x86/mm/fault.c:1343
       handle_page_fault arch/x86/mm/fault.c:1483 [inline]
       exc_page_fault+0x6a/0xc0 arch/x86/mm/fault.c:1536
       asm_exc_page_fault+0x26/0x30 arch/x86/include/asm/idtentry.h:595

other info that might help us debug this:

Chain exists of:
  &ei->xattr_sem --> &mm->mmap_lock --> mapping.invalidate_lock#2

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(mapping.invalidate_lock#2);
                               lock(&mm->mmap_lock);
                               lock(mapping.invalidate_lock#2);
  lock(&ei->xattr_sem);

 *** DEADLOCK ***

locks held by syz.3.2532/13616: 3, on CPU#1:
 #0: ffff888075892a88 (vm_lock){++++}-{0:0}, at: lock_vma_under_rcu+0x1d1/0x500 mm/mmap_lock.c:338
 #1: ffff88801dbce570 (sb_pagefaults){.+.+}-{0:0}, at: sb_start_pagefault include/linux/fs/super.h:159 [inline]
 #1: ffff88801dbce570 (sb_pagefaults){.+.+}-{0:0}, at: ext4_page_mkwrite+0x1fe/0x1470 fs/ext4/inode.c:7991
 #2: ffff888054427ae8 (mapping.invalidate_lock#2){++++}-{4:4}, at: filemap_invalidate_lock_shared include/linux/fs.h:1094 [inline]
 #2: ffff888054427ae8 (mapping.invalidate_lock#2){++++}-{4:4}, at: ext4_page_mkwrite+0x235/0x1470 fs/ext4/inode.c:7994

stack backtrace:
CPU: 1 UID: 0 PID: 13616 Comm: syz.3.2532 Tainted: G             L      syzkaller #0 PREEMPT(full) 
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
 down_write+0x91/0x200 kernel/locking/rwsem.c:1631
 ext4_write_lock_xattr fs/ext4/xattr.h:152 [inline]
 ext4_convert_inline_data+0x378/0x5c0 fs/ext4/inline.c:2038
 ext4_page_mkwrite+0x242/0x1470 fs/ext4/inode.c:7996
 do_page_mkwrite+0x147/0x310 mm/memory.c:3908
 wp_page_shared mm/memory.c:4317 [inline]
 do_wp_page+0x1a7c/0x4c40 mm/memory.c:4540
 handle_pte_fault mm/memory.c:6719 [inline]
 __handle_mm_fault mm/memory.c:6844 [inline]
 handle_mm_fault+0x19c9/0x2f80 mm/memory.c:7011
 do_user_addr_fault+0xb35/0x1480 arch/x86/mm/fault.c:1343
 handle_page_fault arch/x86/mm/fault.c:1483 [inline]
 exc_page_fault+0x6a/0xc0 arch/x86/mm/fault.c:1536
 asm_exc_page_fault+0x26/0x30 arch/x86/include/asm/idtentry.h:595
RIP: 0033:0x7f0d91d783c8
Code: fc 89 37 c3 c5 fa 6f 06 c5 fa 6f 4c 16 f0 c5 fa 7f 07 c5 fa 7f 4c 17 f0 c3 66 0f 1f 84 00 00 00 00 00 48 8b 4c 16 f8 48 8b 36 <48> 89 37 48 89 4c 17 f8 c3 c5 fe 6f 54 16 e0 c5 fe 6f 5c 16 c0 c5
RSP: 002b:00007ffca3836658 EFLAGS: 00010246
RAX: 0000200000000940 RBX: 0000000000000004 RCX: 0031656c69662f2e
RDX: 0000000000000008 RSI: 0031656c69662f2e RDI: 0000200000000940
RBP: fffffffffffffffe R08: 0000001b33b20000 R09: 0000000000000001
R10: 7ffffffffffffff7 R11: 0000000000000009 R12: 00007f0d92035fac
R13: 00007ffca3836780 R14: 0000000000064bfa R15: 00007f0d92035fa0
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
