Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801106;
	b=tC+6i8Jlt26DDPtehLJT7X4r+EgHGp8/iuTJ7d/bcnoB79J2bQsph1ZI1tLZnHaVbaBW
	 9sPHH+JWVd3Fx9dieBBBfjBvxMuyqKcESuWpDrZreXSx0a/fPG5ijXLcBywvspFcuiDRk
	 v5f/J8pjAfc2oESU5FQJ+OIkmVPuTt18l96yyobMjaTh01cqydCmPD/9DOlRaGmjBZTW6
	 cKtFxNse//THuIe9O5O5wH5oJ4FNZykFUlaqT6BDvxCokWdsgVosyM54ItG//biexye9G
	 PXi5Hry7ZMa9U/kliZ3Pfj9odShFNsjOR0K3VTXawyi2iAKwIGqFl/hoZj1hIclP5Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801106;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=WBT0hYZPtwF7T/gSuMvVydqSSan3VU9fhptssGxIgWA=;
	b=1+BgcI7EzdYFSQ5NsDS7OL61CjBqMHRG1YSboIe2c3DRnXSZCEx3yJwecw9XgRHF8t3f
	 Cbv4zRbDDgutHijSLGE+DmOT6tMN22fyB9/i85TYbYuT6NEnEIbFSiBCkDKBHxQjrTlOZ
	 1KRpFfIK9YWfqZZthz7jJyIJpap1lvh8u+/BZ/GEWhCijeiYixIsyY5n6APwaz1tUqfGq
	 OGU4JDm+K3VPCn8aGknQoa+4g26XrpNUGU7vk1TMEMAsVM304KnRBnFmbHA3pY9Rfl1s3
	 /u36E9mZhns4QaT/fdx8AuSYjjCL3WYl1y8Wp8mFnGmDVd+3c/OV0hEeOnqZ5y1yzNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14DC606A32F
	for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 21:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F14DC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-580350eb90aso1647903b6e.1
        for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 13:11:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801105; x=1798405905;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WBT0hYZPtwF7T/gSuMvVydqSSan3VU9fhptssGxIgWA=;
        b=d0v1H+kY0tqh6pb2Mf/dBR+W9fFeBeotiJI2zklviTuo6Zp9fXCNIfFC7wLPfvrurY
         5ujtfTbZtMT4DqvJtWAsnjX4up4d15NrmWg0HUH0DyMP36WF57gLn/2drFd7BYdmf/WY
         XOeacjVW8+FslsSoxYzLkSrdXsIKx7ugNThTqJa7TO18XgAqlz7jn/WiakJ6qcOEb3H+
         cWMhs5Pn89Aypsbeb9AD0PCOSyFJJHkPdTJwXjwQEvcwDEeMu90AenM2gyZpEbYlBIQa
         DJi9Ces+8gPXD0PdTArBWCXdVHInaZ4iXna9V6zqMdp8Un/jw+H6IIQ0cTPXq76IXGg5
         wE+g==
X-Forwarded-Encrypted: i=1; AL+hErHpB1tmXkppa99+5QJiT1Ur+DuzC64vhpbkPnIFGLWkUUpt6zhd/krdP6Yio4bE0Ao+nu7PnR2O3SAhTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhd/z1wOMaQdAUX9GsdFHx8250yGvJ627o8pYAGJVRaMIbTUI5
	wPmaOaP7uN4lBs7r0p5i0OSDDOXe/AShhGXMth+hBjDo85KrsmQ6NikKVPGYV5aMU6f/zWx3nwC
	sAp2mn+7kTreFV/s+xFCerOctukyvPA2bJZvPtvk81ONyojlya8WR32+dNos=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:150a:b0:4f5:6c14:7978 with SMTP id
 5614622812f47-585428f3917mr4802548b6e.24.1797801104887; Sun, 20 Dec 2026
 13:11:44 -0800 (PST)
Date: Sun, 20 Dec 2026 13:11:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b284490.17e21be8.380889.01d4.GAE@google.com>
Subject: [syzbot] [nbd?] possible deadlock in hugetlb_vma_lock_write (2)
From: syzbot <syzbot+a7f64db9092e1cdb1bf9@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, axboe@kernel.dk, david@kernel.org, 
	edumazet@google.com, jannh@google.com, josef@toxicpanda.com, 
	kartikey406@gmail.com, liam@infradead.org, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, ljs@kernel.org, 
	nbd@other.debian.org, pfalcato@suse.de, shakeel.butt@linux.dev, 
	surenb@google.com, syzkaller-bugs@googlegroups.com, vbabka@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    93204efc930b Merge tag 'loongarch-fixes-7.4-2' of git://gi..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=11203965580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=ff415f413a452da2
dashboard link: https://syzkaller.appspot.com/bug?extid=a7f64db9092e1cdb1bf9
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/c9c0d3c9dacb/disk-93204efc.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/0e35e4ff70fd/vmlinux-93204efc.xz
kernel image: https://storage.googleapis.com/syzbot-assets/110a00461744/bzImage-93204efc.xz

The issue was bisected by AI to:

commit 9280e6edf65662b6aafc8b704ad065b54c08b519
Author: Deepanshu Kartikey <kartikey406@gmail.com>
Date:   Sun Jun 21 23:52:55 2026 +0000

    nbd: don't warn when reclassifying a busy socket lock

reasoning:      https://syzkaller.appspot.com/ai_job?id=e41910cb-e424-4b5a-ae79-8d2c4e079b6a

AI-generated root cause summary:
In drivers/block/nbd.c, nbd_add_socket() calls nbd_reclassify_socket() to assign
NBD-specific lockdep classes (e.g., sk_lock-AF_INET6-NBD) to user-supplied
sockets, but nbd_reclassify_socket() silently returns without reclassifying if
sock_allow_reclassification(sk) is false (such as when sk->sk_lock or
sk->sk_lock.slock is concurrently held). Because nbd_add_socket() ignores this
and attaches the unreclassified socket anyway, subsequent sock_shutdown() ->
nbd_mark_nsock_dead() -> inet_shutdown() acquires the generic sk_lock-AF_INET6
under &nsock->tx_lock. This aliases NBD's block/reclaim path (fs_reclaim ->
&q->q_usage_counter(io) -> &q->elevator_lock -> set->srcu -> &cmd->lock ->
&nsock->tx_lock) with unrelated userspace AF_INET6 sockets (rawv6_sendmsg() ->
__might_fault() -> &mm->mmap_lock -> vm_lock). When
do_madvise(MADV_DONTNEED_LOCKED) later acquires vm_lock via try_vma_read_lock()
on a private hugetlb VMA and then &resv_map->rw_sema via
hugetlb_vma_lock_write(), lockdep closes the cycle against hugetlb_fault()
(&resv_map->rw_sema -> fs_reclaim) and emits the circular locking dependency
warning.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=a7f64db9092e1cdb1bf9

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+a7f64db9092e1cdb1bf9@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket lock")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Tainted: G             L     
------------------------------------------------------
syz.2.4464/21345 is trying to acquire lock:
ffff88807b66a4e0 (&resv_map->rw_sema){++++}-{4:4}, at: hugetlb_vma_lock_write mm/hugetlb.c:344 [inline]
ffff88807b66a4e0 (&resv_map->rw_sema){++++}-{4:4}, at: hugetlb_vma_lock_write+0xef/0x120 mm/hugetlb.c:335

but task is already holding lock:
ffff88802f60d588 (vm_lock){++++}-{0:0}, at: lock_vma_under_rcu+0x11d/0x590 mm/mmap_lock.c:338

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #9 (vm_lock){++++}-{0:0}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __vma_start_exclude_readers+0x2b4/0x870 mm/mmap_lock.c:124
       __vma_start_write+0x11c/0x280 mm/mmap_lock.c:147
       vma_start_write include/linux/mmap_lock.h:324 [inline]
       mprotect_fixup+0x3f1/0x1340 mm/mprotect.c:835
       setup_arg_pages+0x676/0xd60 fs/exec.c:675
       load_elf_binary+0x670/0x51d0 fs/binfmt_elf.c:1028
       search_binary_handler fs/exec.c:1777 [inline]
       exec_binprm fs/exec.c:1809 [inline]
       bprm_execve fs/exec.c:1865 [inline]
       bprm_execve+0x8cd/0x1940 fs/exec.c:1841
       kernel_execve+0x31e/0x3a0 fs/exec.c:2009
       try_to_run_init_process+0x14/0x60 init/main.c:1561
       kernel_init+0x141/0x1e0 init/main.c:1691
       ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #8 (&mm->mmap_lock){++++}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __might_fault+0xde/0x140 mm/memory.c:7602
       _inline_copy_from_user include/linux/uaccess.h:169 [inline]
       _copy_from_user+0x29/0xd0 lib/usercopy.c:18
       copy_from_user include/linux/uaccess.h:222 [inline]
       csum_and_copy_from_user include/net/checksum.h:31 [inline]
       copy_from_user_iter_csum net/core/skbuff.c:7806 [inline]
       iterate_ubuf include/linux/iov_iter.h:30 [inline]
       iterate_and_advance2 include/linux/iov_iter.h:302 [inline]
       csum_and_copy_from_iter_full+0x21a/0x1fe0 net/core/skbuff.c:7818
       ip_generic_getfrag+0x172/0x270 net/ipv4/ip_output.c:957
       raw6_getfrag+0x22c/0x290 net/ipv6/raw.c:743
       __ip6_append_data+0x3f85/0x4ad0 net/ipv6/ip6_output.c:1751
       ip6_append_data net/ipv6/ip6_output.c:1904 [inline]
       ip6_append_data+0x10b/0x410 net/ipv6/ip6_output.c:1873
       rawv6_sendmsg+0x1696/0x4680 net/ipv6/raw.c:922
       inet_sendmsg+0x11c/0x140 net/ipv4/af_inet.c:866
       sock_sendmsg_nosec net/socket.c:798 [inline]
       __sock_sendmsg net/socket.c:816 [inline]
       ____sys_sendmsg+0x9a0/0xb90 net/socket.c:2711
       ___sys_sendmsg+0x208/0x270 net/socket.c:2768
       __sys_sendmsg+0x166/0x220 net/socket.c:2800
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #7 (sk_lock-AF_INET6){+.+.}-{0:0}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       lock_sock_nested+0x41/0xf0 net/core/sock.c:3914
       lock_sock include/net/sock.h:1717 [inline]
       inet_shutdown+0x67/0x410 net/ipv4/af_inet.c:913
       nbd_mark_nsock_dead+0xae/0x5c0 drivers/block/nbd.c:319
       sock_shutdown+0x16b/0x200 drivers/block/nbd.c:420
       nbd_clear_sock drivers/block/nbd.c:1464 [inline]
       nbd_config_put+0x3d5/0x9b0 drivers/block/nbd.c:1493
       nbd_genl_connect+0xd72/0x1770 drivers/block/nbd.c:2320
       genl_family_rcv_msg_doit+0x214/0x300 net/netlink/genetlink.c:1116
       genl_family_rcv_msg net/netlink/genetlink.c:1196 [inline]
       genl_rcv_msg+0x560/0x800 net/netlink/genetlink.c:1211
       netlink_rcv_skb+0x159/0x420 net/netlink/af_netlink.c:2591
       genl_rcv+0x28/0x40 net/netlink/genetlink.c:1220
       netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
       netlink_unicast+0x668/0x950 net/netlink/af_netlink.c:1368
       netlink_sendmsg+0x9ac/0x10c0 net/netlink/af_netlink.c:1927
       sock_sendmsg_nosec net/socket.c:798 [inline]
       __sock_sendmsg net/socket.c:816 [inline]
       ____sys_sendmsg+0xa13/0xb90 net/socket.c:2711
       ___sys_sendmsg+0x208/0x270 net/socket.c:2768
       __sys_sendmsg+0x166/0x220 net/socket.c:2800
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #6 (&nsock->tx_lock){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       nbd_handle_cmd drivers/block/nbd.c:1143 [inline]
       nbd_queue_rq+0x42d/0xfa0 drivers/block/nbd.c:1207
       blk_mq_dispatch_rq_list+0x428/0x1e60 block/blk-mq.c:2141
       __blk_mq_do_dispatch_sched block/blk-mq-sched.c:168 [inline]
       blk_mq_do_dispatch_sched block/blk-mq-sched.c:182 [inline]
       __blk_mq_sched_dispatch_requests+0xcea/0x1620 block/blk-mq-sched.c:307
       blk_mq_sched_dispatch_requests+0xd7/0x1c0 block/blk-mq-sched.c:329
       blk_mq_run_work_fn+0x130/0x380 block/blk-mq.c:2555
       process_one_work+0xaeb/0x1b40 kernel/workqueue.c:3512
       process_scheduled_works kernel/workqueue.c:3595 [inline]
       worker_thread+0x5ef/0xe50 kernel/workqueue.c:3676
       kthread+0x373/0x450 kernel/kthread.c:436
       ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #5 (&cmd->lock){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       nbd_queue_rq+0xba/0xfa0 drivers/block/nbd.c:1199
       blk_mq_dispatch_rq_list+0x428/0x1e60 block/blk-mq.c:2141
       __blk_mq_do_dispatch_sched block/blk-mq-sched.c:168 [inline]
       blk_mq_do_dispatch_sched block/blk-mq-sched.c:182 [inline]
       __blk_mq_sched_dispatch_requests+0xcea/0x1620 block/blk-mq-sched.c:307
       blk_mq_sched_dispatch_requests+0xd7/0x1c0 block/blk-mq-sched.c:329
       blk_mq_run_work_fn+0x130/0x380 block/blk-mq.c:2555
       process_one_work+0xaeb/0x1b40 kernel/workqueue.c:3512
       process_scheduled_works kernel/workqueue.c:3595 [inline]
       worker_thread+0x5ef/0xe50 kernel/workqueue.c:3676
       kthread+0x373/0x450 kernel/kthread.c:436
       ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #4 (set->srcu){.+.+}-{0:0}:
       lock_sync kernel/locking/lockdep.c:5991 [inline]
       lock_sync+0xb5/0x120 kernel/locking/lockdep.c:5979
       srcu_lock_sync include/linux/srcu.h:261 [inline]
       __synchronize_srcu+0xa2/0x310 kernel/rcu/srcutree.c:1662
       blk_mq_wait_quiesce_done block/blk-mq.c:284 [inline]
       blk_mq_wait_quiesce_done block/blk-mq.c:281 [inline]
       blk_mq_quiesce_queue block/blk-mq.c:304 [inline]
       blk_mq_quiesce_queue+0x149/0x1c0 block/blk-mq.c:299
       elevator_switch+0x17b/0x7e0 block/elevator.c:576
       elevator_change+0x352/0x530 block/elevator.c:681
       elevator_set_default+0x29e/0x360 block/elevator.c:754
       blk_register_queue+0x49e/0x640 block/blk-sysfs.c:992
       __add_disk+0x7dd/0xf10 block/genhd.c:531
       add_disk_fwnode+0x118/0x480 block/genhd.c:600
       add_disk include/linux/blkdev.h:799 [inline]
       nbd_dev_add+0x779/0xb10 drivers/block/nbd.c:2027
       nbd_init+0x2c5/0x2e0 drivers/block/nbd.c:2744
       do_one_initcall+0x11c/0x6f0 init/main.c:1432
       do_initcall_level init/main.c:1494 [inline]
       do_initcalls init/main.c:1510 [inline]
       do_basic_setup init/main.c:1530 [inline]
       kernel_init_freeable+0x6ea/0x7b0 init/main.c:1745
       kernel_init+0x21/0x1e0 init/main.c:1635
       ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #3 (&q->elevator_lock){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       elevator_change+0x1bc/0x530 block/elevator.c:679
       elv_iosched_store+0x38e/0x440 block/elevator.c:831
       queue_attr_store+0x25f/0x2f0 block/blk-sysfs.c:906
       sysfs_kf_write+0xf2/0x150 fs/sysfs/file.c:145
       kernfs_fop_write_iter+0x42a/0x680 fs/kernfs/file.c:352
       new_sync_write fs/read_write.c:575 [inline]
       vfs_write+0x6af/0x1040 fs/read_write.c:667
       ksys_write+0x12a/0x250 fs/read_write.c:719
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #2 (&q->q_usage_counter(io)#66){++++}-{0:0}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       blk_alloc_queue+0x610/0x790 block/blk-core.c:503
       blk_mq_alloc_queue+0x174/0x290 block/blk-mq.c:4471
       __blk_mq_alloc_disk+0x29/0x120 block/blk-mq.c:4518
       null_add_dev+0xe19/0x1e10 drivers/block/null_blk/main.c:2018
       null_create_dev drivers/block/null_blk/main.c:2115 [inline]
       null_init+0x36b/0x460 drivers/block/null_blk/main.c:2179
       do_one_initcall+0x11c/0x6f0 init/main.c:1432
       do_initcall_level init/main.c:1494 [inline]
       do_initcalls init/main.c:1510 [inline]
       do_basic_setup init/main.c:1530 [inline]
       kernel_init_freeable+0x6ea/0x7b0 init/main.c:1745
       kernel_init+0x21/0x1e0 init/main.c:1635
       ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #1 (fs_reclaim){+.+.}-{0:0}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __fs_reclaim_acquire mm/page_alloc.c:4388 [inline]
       fs_reclaim_acquire+0xc4/0x100 mm/page_alloc.c:4402
       might_alloc include/linux/sched/mm.h:316 [inline]
       prepare_alloc_pages+0x166/0x5b0 mm/page_alloc.c:5165
       __alloc_frozen_pages_noprof+0x1b9/0x31e0 mm/page_alloc.c:5490
       alloc_pages_mpol+0x201/0x560 mm/mempolicy.c:2520
       alloc_pages_noprof+0x1a/0x160 mm/mempolicy.c:2611
       pagetable_alloc_noprof include/linux/mm.h:4014 [inline]
       __pud_alloc_one_noprof include/asm-generic/pgalloc.h:181 [inline]
       pud_alloc_one_noprof include/asm-generic/pgalloc.h:206 [inline]
       __pud_alloc+0x3b/0x580 mm/memory.c:7077
       pud_alloc include/linux/mm.h:3924 [inline]
       huge_pte_alloc+0x55c/0x740 mm/hugetlb.c:7306
       hugetlb_fault+0x30f/0x1470 mm/hugetlb.c:6191
       handle_mm_fault+0x6c5/0xa30 mm/memory.c:7009
       faultin_page mm/gup.c:1140 [inline]
       __get_user_pages+0x7ca/0x1d60 mm/gup.c:1442
       populate_vma_page_range+0x2bb/0x450 mm/gup.c:1878
       __mm_populate+0x107/0x3a0 mm/gup.c:1981
       mm_populate include/linux/mm.h:4513 [inline]
       vm_mmap_pgoff+0x44a/0x490 mm/util.c:586
       ksys_mmap_pgoff+0x285/0x610 mm/mmap.c:619
       __do_sys_mmap arch/x86/kernel/sys_x86_64.c:96 [inline]
       __se_sys_mmap arch/x86/kernel/sys_x86_64.c:89 [inline]
       __x64_sys_mmap+0x125/0x190 arch/x86/kernel/sys_x86_64.c:89
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (&resv_map->rw_sema){++++}-{4:4}:
       check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x1528/0x1f40 kernel/locking/lockdep.c:5288
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       down_write+0x86/0x1f0 kernel/locking/rwsem.c:1631
       hugetlb_vma_lock_write mm/hugetlb.c:344 [inline]
       hugetlb_vma_lock_write+0xef/0x120 mm/hugetlb.c:335
       __hugetlb_zap_begin+0x51/0x1b0 mm/hugetlb.c:5494
       hugetlb_zap_begin include/linux/hugetlb.h:255 [inline]
       zap_vma_range_batched+0x497/0x660 mm/memory.c:2327
       madvise_dontneed_single_vma mm/madvise.c:883 [inline]
       madvise_dontneed_free mm/madvise.c:974 [inline]
       madvise_vma_behavior+0x1473/0x2170 mm/madvise.c:1391
       madvise_walk_vmas+0x886/0xf00 mm/madvise.c:1711
       madvise_do_behavior+0x1ea/0x510 mm/madvise.c:1940
       do_madvise+0x238/0x290 mm/madvise.c:2038
       __do_sys_madvise mm/madvise.c:2047 [inline]
       __se_sys_madvise mm/madvise.c:2045 [inline]
       __x64_sys_madvise+0xa9/0x110 mm/madvise.c:2045
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  &resv_map->rw_sema --> &mm->mmap_lock --> vm_lock

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(vm_lock);
                               lock(&mm->mmap_lock);
                               lock(vm_lock);
  lock(&resv_map->rw_sema);

 *** DEADLOCK ***

locks held by syz.2.4464/21345: 1, on CPU#0:
 #0: ffff88802f60d588 (vm_lock){++++}-{0:0}, at: lock_vma_under_rcu+0x11d/0x590 mm/mmap_lock.c:338

stack backtrace:
CPU: 0 UID: 0 PID: 21345 Comm: syz.2.4464 Tainted: G             L      syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 print_circular_bug.cold+0x178/0x1be kernel/locking/lockdep.c:2087
 check_noncircular+0x146/0x160 kernel/locking/lockdep.c:2219
 check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x1528/0x1f40 kernel/locking/lockdep.c:5288
 lock_acquire kernel/locking/lockdep.c:5942 [inline]
 lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
 down_write+0x86/0x1f0 kernel/locking/rwsem.c:1631
 hugetlb_vma_lock_write mm/hugetlb.c:344 [inline]
 hugetlb_vma_lock_write+0xef/0x120 mm/hugetlb.c:335
 __hugetlb_zap_begin+0x51/0x1b0 mm/hugetlb.c:5494
 hugetlb_zap_begin include/linux/hugetlb.h:255 [inline]
 zap_vma_range_batched+0x497/0x660 mm/memory.c:2327
 madvise_dontneed_single_vma mm/madvise.c:883 [inline]
 madvise_dontneed_free mm/madvise.c:974 [inline]
 madvise_vma_behavior+0x1473/0x2170 mm/madvise.c:1391
 madvise_walk_vmas+0x886/0xf00 mm/madvise.c:1711
 madvise_do_behavior+0x1ea/0x510 mm/madvise.c:1940
 do_madvise+0x238/0x290 mm/madvise.c:2038
 __do_sys_madvise mm/madvise.c:2047 [inline]
 __se_sys_madvise mm/madvise.c:2045 [inline]
 __x64_sys_madvise+0xa9/0x110 mm/madvise.c:2045
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f7d0cfa9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f7d0df37028 EFLAGS: 00000246 ORIG_RAX: 000000000000001c
RAX: ffffffffffffffda RBX: 00007f7d0d235fa0 RCX: 00007f7d0cfa9c99
RDX: 0000000000000018 RSI: 000000000040001e RDI: 0000200000000000
RBP: 00007f7d0d03c203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f7d0d236038 R14: 00007f7d0d235fa0 R15: 00007ffff87a79b8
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
