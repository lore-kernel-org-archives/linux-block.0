Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943623;
	b=TbVAc9IvnTgq6u82GlR5gLtBtoB3wlFiXZ2ae/pBJ/5Ia9kmUPZlaAgRRsg0z3XT6tcx
	 FidrrGymxjiot2dwSaKcN9VAgpYP31azHSe6t0g83olCBRVd07n42Oo6hlQwnpZdea9ed
	 ljG7pgwx7T7NWWR08llpM4d2ANQ9cbWg9bKuC5WASE7joACJcK0oF0wpZbvBD4WuxSm56
	 QxpBlWbCXglBgzniALE9Kj4xMlRW1HIDfc8wX5VmP6D6pe0IlrnUSAsJn4GuXz44Colte
	 cfh1mfbl8at5SZvMZQK4HMPQhW/PWZKeZYP0OdKbCKaNlP+klIyy9qJVP9zxyFaUUsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943623;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=7aEb9yQkq3mKbatSrEDjdwnrg15lj9zZaza3e08xbfs=;
	b=0KacIQWIdOnT/dj9ht9qrRUeS+jER+PzjOXHNheRJwureyKa6EwSSc6ZitQp+5QInpYQ
	 PH1T/Dg/piD5HjKrrFRiEq71h+sU8xtal+4le6hiBGCVaRFvRjnsqiprTs0347WgFWyOw
	 lSs+u6n6rMUY1aorz4YFt3d5EbQLC+xFRTtOOggLYSATEaxiQ201B7pmHRDS/8Q5QLXFi
	 DBPdgsWQsxqa3KpBwSdW6rkKo371NZuv1JIeBoiVKw9AgXAe1OXoWluHcuG4JBHxt0U1I
	 IfrOODfZmwluTddx8N17m7iRgxuKfuU9Ge9z1kqZfS3mbS/MmO4TVHv9M/sxlMXrBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAC4606A332
	for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 09:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FAC4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57e3f40cc16so3953457b6e.3
        for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 01:13:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943622; x=1796548422;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7aEb9yQkq3mKbatSrEDjdwnrg15lj9zZaza3e08xbfs=;
        b=QChNv8dDiMAvttLWnWWof5NEBWm04KS/pq/d/HnDX1HUQAlYz2jl35j7PMNdC+Jsvy
         aNbDNfSMANYa0BL1AQokLYjzLqhqUWi/zXvDBwVY4/DJUOa+qeznvko85IMi8mnJX4Bx
         ZGT0v8GKUydV7nYeTzRFxqmVvVUFqRu45P+mq6Y1wvpOb9wxyp4+9oDqe6S4jQQTGiex
         3GCjx8jsFECinEJMl63X/Eum/HF9WZUWFyTMNUNKLwNOTHqC0QTR3pGQCZvOtsjrjjvC
         cOGJOu9/PkocWeNAlAsI1cFzpDUQFcwA2PgZgigL9xGV8Bd4In+bAVmBHOKYK4Saz/xq
         NoSw==
X-Forwarded-Encrypted: i=1; AL+hErEVIcdu4ZLRaataTJIozfLG0qL5un2C8w53PZZfUhZhEsv7K+umUAwi4gRWuuS8O2yC5piY2gaD200pyA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9YPN+1DRI0gId/fw6jddJ2PBo+lFFwBxoClji80NrwhBrAg6go
	UrXTZYboAmeB6sTC32KhnhZ2Yz5+W6T1DcqzNPZceoU0cnNFMH4jVbdBpxk4SynVoUDtWydF7mr
	ymvWoi08t0h03hpUuDAT5XaUkqsPowUhJwRVQD51HDVPUuLbgvaZXhYQPRhc=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6d92:b0:574:93c0:5aea with SMTP id
 5614622812f47-57a0c6c050dmr27428358b6e.63.1795943622192; Sun, 29 Nov 2026
 01:13:42 -0800 (PST)
Date: Sun, 29 Nov 2026 01:13:42 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0becc6.c4dd33ab.25911d.0027.GAE@google.com>
Subject: [syzbot] [nbd?] [rds?] possible deadlock in rds_tcp_recv_path (3)
From: syzbot <syzbot+c6bddbec1a368100eb25@syzkaller.appspotmail.com>
To: achender@kernel.org, axboe@kernel.dk, davem@davemloft.net, 
	edumazet@google.com, edumazet@kernel.org, horms@kernel.org, 
	josef@toxicpanda.com, kartikey406@gmail.com, kuba@kernel.org, 
	kuniyu@google.com, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rdma@vger.kernel.org, nbd@other.debian.org, ncardwell@google.com, 
	netdev@vger.kernel.org, pabeni@redhat.com, rds-devel@oss.oracle.com, 
	syzkaller-bugs@googlegroups.com, willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    28a371228d4e selftests: bridge_mdb: Test failed source lis..
git tree:       net
console output: https://syzkaller.appspot.com/x/log.txt?x=149248e9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b17c6161667d112d
dashboard link: https://syzkaller.appspot.com/bug?extid=c6bddbec1a368100eb25
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/066001d29ea3/disk-28a37122.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/e158c7ce539f/vmlinux-28a37122.xz
kernel image: https://storage.googleapis.com/syzbot-assets/8154a3d65bd1/bzImage-28a37122.xz

The issue was bisected by AI to:

commit 9280e6edf65662b6aafc8b704ad065b54c08b519
Author: Deepanshu Kartikey <kartikey406@gmail.com>
Date:   Sun Jun 21 23:52:55 2026 +0000

    nbd: don't warn when reclassifying a busy socket lock

reasoning:      https://syzkaller.appspot.com/ai_job?id=5151cf29-ebf6-4c4e-93bb-337afc0bd9de

AI-generated root cause summary:
Lockdep reports a circular locking dependency (`fs_reclaim -> sk_lock-AF_INET6
-> k-sk_lock-AF_INET6 -> fs_reclaim`) due to lockdep class aliasing across
unrelated AF_INET6 sockets. In `drivers/block/nbd.c`, `nbd_reclassify_socket()`
silently skips moving an NBD socket out of the generic `sk_lock-AF_INET6` class
if `sock_allow_reclassification(sk)` returns false (e.g., when the socket lock
or slock is concurrently held), causing NBD's block-reclaim lock ordering
(`fs_reclaim -> ... -> nsock->tx_lock -> sk_lock`) to be recorded on
`sk_lock-AF_INET6`. Combined with MPTCP nesting `sk_lock-AF_INET6 ->
k-sk_lock-AF_INET6` in `mptcp_setsockopt_first_sf_only()` and RDS-TCP performing
`GFP_KERNEL` allocations (`fs_reclaim`) while holding `lock_sock(sock->sk)`
(`k-sk_lock-AF_INET6`) in `rds_tcp_recv_path()`, lockdep detects a cycle.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=c6bddbec1a368100eb25

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+c6bddbec1a368100eb25@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket lock")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
kworker/u8:11/3383 is trying to acquire lock:
ffffffff902954c0 (fs_reclaim){+.+.}-{0:0}, at: might_alloc include/linux/sched/mm.h:316 [inline]
ffffffff902954c0 (fs_reclaim){+.+.}-{0:0}, at: slab_pre_alloc_hook mm/slub.c:4673 [inline]
ffffffff902954c0 (fs_reclaim){+.+.}-{0:0}, at: slab_alloc_node mm/slub.c:5011 [inline]
ffffffff902954c0 (fs_reclaim){+.+.}-{0:0}, at: kmem_cache_alloc_noprof+0x5f/0x600 mm/slub.c:5047

but task is already holding lock:
ffff88807d634720 (k-sk_lock-AF_INET6){+.+.}-{0:0}, at: lock_sock include/net/sock.h:1717 [inline]
ffff88807d634720 (k-sk_lock-AF_INET6){+.+.}-{0:0}, at: rds_tcp_recv_path+0xfe/0x340 net/rds/tcp_recv.c:304

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #7 (k-sk_lock-AF_INET6){+.+.}-{0:0}:
       lock_sock_nested+0x41/0x100 net/core/sock.c:3909
       do_tcp_setsockopt+0x8ec/0x1f70 net/ipv4/tcp.c:3977
       mptcp_setsockopt_first_sf_only net/mptcp/sockopt.c:804 [inline]
       mptcp_setsockopt_sol_tcp net/mptcp/sockopt.c:852 [inline]
       mptcp_setsockopt+0x1165/0x3550 net/mptcp/sockopt.c:940
       do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2399
       __sys_setsockopt net/socket.c:2424 [inline]
       __do_sys_setsockopt net/socket.c:2430 [inline]
       __se_sys_setsockopt net/socket.c:2427 [inline]
       __x64_sys_setsockopt+0x13d/0x1b0 net/socket.c:2427
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #6 (sk_lock-AF_INET6){+.+.}-{0:0}:
       lock_sock_nested+0x41/0x100 net/core/sock.c:3909
       lock_sock include/net/sock.h:1717 [inline]
       inet_shutdown+0x6a/0x390 net/ipv4/af_inet.c:913
       nbd_mark_nsock_dead+0x2cb/0x550 drivers/block/nbd.c:319
       sock_shutdown+0x15e/0x260 drivers/block/nbd.c:420
       nbd_clear_sock+0x24/0x170 drivers/block/nbd.c:1464
       nbd_config_put+0x477/0x7e0 drivers/block/nbd.c:1493
       nbd_genl_connect+0x19b8/0x1cd0 drivers/block/nbd.c:2320
       genl_family_rcv_msg_doit+0x233/0x340 net/netlink/genetlink.c:1114
       genl_family_rcv_msg net/netlink/genetlink.c:1194 [inline]
       genl_rcv_msg+0x614/0x7a0 net/netlink/genetlink.c:1209
       netlink_rcv_skb+0x226/0x4a0 net/netlink/af_netlink.c:2585
       genl_rcv+0x28/0x40 net/netlink/genetlink.c:1218
       netlink_unicast_kernel net/netlink/af_netlink.c:1336 [inline]
       netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1362
       netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1921
       sock_sendmsg_nosec+0x14e/0x190 net/socket.c:800
       __sock_sendmsg net/socket.c:818 [inline]
       ____sys_sendmsg+0x49f/0x790 net/socket.c:2713
       ___sys_sendmsg+0x2f8/0x3d0 net/socket.c:2770
       __sys_sendmsg net/socket.c:2802 [inline]
       __do_sys_sendmsg net/socket.c:2807 [inline]
       __se_sys_sendmsg net/socket.c:2805 [inline]
       __x64_sys_sendmsg+0x1b1/0x290 net/socket.c:2805
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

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
       process_one_work kernel/workqueue.c:3497 [inline]
       process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3580
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3661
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
       process_one_work kernel/workqueue.c:3497 [inline]
       process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3580
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3661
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
       elevator_set_none+0xb5/0x140 block/elevator.c:769
       blk_mq_elv_switch_none block/blk-mq.c:5171 [inline]
       __blk_mq_update_nr_hw_queues block/blk-mq.c:5216 [inline]
       blk_mq_update_nr_hw_queues+0x60b/0x1b70 block/blk-mq.c:5284
       nbd_start_device+0x189/0xb30 drivers/block/nbd.c:1531
       nbd_genl_connect+0x167d/0x1cd0 drivers/block/nbd.c:2311
       genl_family_rcv_msg_doit+0x233/0x340 net/netlink/genetlink.c:1114
       genl_family_rcv_msg net/netlink/genetlink.c:1194 [inline]
       genl_rcv_msg+0x614/0x7a0 net/netlink/genetlink.c:1209
       netlink_rcv_skb+0x226/0x4a0 net/netlink/af_netlink.c:2585
       genl_rcv+0x28/0x40 net/netlink/genetlink.c:1218
       netlink_unicast_kernel net/netlink/af_netlink.c:1336 [inline]
       netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1362
       netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1921
       sock_sendmsg_nosec+0x14e/0x190 net/socket.c:800
       __sock_sendmsg net/socket.c:818 [inline]
       ____sys_sendmsg+0x49f/0x790 net/socket.c:2713
       ___sys_sendmsg+0x2f8/0x3d0 net/socket.c:2770
       __sys_sendmsg net/socket.c:2802 [inline]
       __do_sys_sendmsg net/socket.c:2807 [inline]
       __se_sys_sendmsg net/socket.c:2805 [inline]
       __x64_sys_sendmsg+0x1b1/0x290 net/socket.c:2805
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (&q->q_usage_counter(io)#51){++++}-{0:0}:
       blk_alloc_queue+0x544/0x690 block/blk-core.c:503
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
       kmem_cache_alloc_noprof+0x5f/0x600 mm/slub.c:5047
       rds_tcp_data_recv+0x174/0xa00 net/rds/tcp_recv.c:174
       __tcp_read_sock+0x18d/0x970 net/ipv4/tcp.c:1706
       rds_tcp_read_sock net/rds/tcp_recv.c:277 [inline]
       rds_tcp_recv_path+0x200/0x340 net/rds/tcp_recv.c:305
       rds_tcp_conn_path_shutdown+0x29b/0xac0 net/rds/tcp_connect.c:269
       rds_conn_shutdown+0x46d/0xb20 net/rds/connection.c:440
       process_one_work kernel/workqueue.c:3497 [inline]
       process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3580
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3661
       kthread+0x38b/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

other info that might help us debug this:

Chain exists of:
  fs_reclaim --> sk_lock-AF_INET6 --> k-sk_lock-AF_INET6

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(k-sk_lock-AF_INET6);
                               lock(sk_lock-AF_INET6);
                               lock(k-sk_lock-AF_INET6);
  lock(fs_reclaim);

 *** DEADLOCK ***

locks held by kworker/u8:11/3383: 3, on CPU#0:
 #0: ffff888079cbd948 ((wq_completion)krds_cp_wq#11/2){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff888079cbd948 ((wq_completion)krds_cp_wq#11/2){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff888079cbd948 ((wq_completion)krds_cp_wq#11/2){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3462 [inline]
 #0: ffff888079cbd948 ((wq_completion)krds_cp_wq#11/2){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x1650 kernel/workqueue.c:3580
 #1: ffffc9000ecf7c40 ((work_completion)(&cp->cp_down_w)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000ecf7c40 ((work_completion)(&cp->cp_down_w)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000ecf7c40 ((work_completion)(&cp->cp_down_w)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3462 [inline]
 #1: ffffc9000ecf7c40 ((work_completion)(&cp->cp_down_w)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x1650 kernel/workqueue.c:3580
 #2: ffff88807d634720 (k-sk_lock-AF_INET6){+.+.}-{0:0}, at: lock_sock include/net/sock.h:1717 [inline]
 #2: ffff88807d634720 (k-sk_lock-AF_INET6){+.+.}-{0:0}, at: rds_tcp_recv_path+0xfe/0x340 net/rds/tcp_recv.c:304

stack backtrace:
CPU: 0 UID: 0 PID: 3383 Comm: kworker/u8:11 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
Workqueue: krds_cp_wq#11/2 rds_shutdown_worker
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
 kmem_cache_alloc_noprof+0x5f/0x600 mm/slub.c:5047
 rds_tcp_data_recv+0x174/0xa00 net/rds/tcp_recv.c:174
 __tcp_read_sock+0x18d/0x970 net/ipv4/tcp.c:1706
 rds_tcp_read_sock net/rds/tcp_recv.c:277 [inline]
 rds_tcp_recv_path+0x200/0x340 net/rds/tcp_recv.c:305
 rds_tcp_conn_path_shutdown+0x29b/0xac0 net/rds/tcp_connect.c:269
 rds_conn_shutdown+0x46d/0xb20 net/rds/connection.c:440
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3580
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3661
 kthread+0x38b/0x480 kernel/kthread.c:436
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
