Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234559;
	b=N+tO/9x7YLuwo93jgTElJU3HvgPsLMe0gk0m/dfgWIPmxdq/LERVFhfKcHJKTZbLej9p
	 xrlSK5cQEEl1woOBv9TrYtWbEy5S3c7nAVaK51CkXI4G+UG3QxzWWsJqM/vMwbwMenkUs
	 RmVr5dRLSUZQeE+YUcsJ5t3w02f7jXUkYUYYM1Ts6T3cZmoW8hXNE55I1eOzRfLRPoGQh
	 NVWgBWcinvxSUDVF1jeABWMpi6R7VZrmdPz/d8Ta0Zt0hx69QmXzN5sJLI8jDvZhCzDxt
	 kFGHupzJ8JfWWTHvMtWODTGLerux4ymjaAicx3fzshZcsS6wa/SW1yiTvNdYITe1eLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234559;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=4EwWM8uRwRF8w68aKpP+79ZVqFf/8cXUBEdReHNE/B8=;
	b=Rl2wIisOMoTl9PDx1KGKDUqSY1tqBI95kTI1Rj8wt5zSa7TF8fytxvVSLSjcmH2v5Pk+
	 xgHJpHmCAhnYfuOREYbb0AEMewQaEmxS7zOhFP5LKaM3fwazaLT9fbbPT57kwMeXad8DY
	 PKU0Bt2H8e9j1F3uD0m+AR6RmurRSvsnrAzIfuETR8ZytjypQfVI+1F/pmltiw/x9c3a4
	 va5o/txm4uEV5jYYGJ0r/rto/GHG6cHA2A9aI5lGaomUFARDgEAgy4pg9QlgujcT1g9Cm
	 ESi3+jPrkKU/SMGVR9tQGDzwOBiVV7naYOTWPwgZoDf0Yb4m13YkUi72l2E+fUkWnow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A5A606A322
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 18:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A5A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8626dd59f73so12458785a34.1
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 10:02:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234557; x=1796839357;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4EwWM8uRwRF8w68aKpP+79ZVqFf/8cXUBEdReHNE/B8=;
        b=F4JtOcLrHIVdiZzkTQA0rPwUvEmdDkhw0ERhtITmEBQteSTGKrD54AIU3TTqRP/Zz6
         L1IATzpL1MGe9+f3wnCDLuVDDfIU2PdjcbuSEl89hdvuVEcJHfYDHHCZv9NSS7M2YF71
         qrdbzvTB3DhGBcekEFubYzB+oJ2XRDtRl6yhxVRg9ac+1EotXP/V/z6oH9EcHaweeq/X
         4gzYrkF5q7S+p8PS+n8eica1L1iJoVcO4SA8boqRDH+qEDa+TApchYb0rKdwpBqIfRhQ
         2VGZqIAYb6eMpo4qRI+v8FhPda3wFKr9R1fX/OdiIWanbABSqPaslK9WB5DNibm+Vqbh
         XSwg==
X-Forwarded-Encrypted: i=1; AL+hErE0fP+NPCRF5xesvl5hORfYM8jT+yXAwSOR31HDyFCOz3+k/w7k4IPWqph3qXsmA6IeilBRg6PZLMgVQA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8o3v2RYoe95Quu2MkNM8n9ST27/tUG5WoLRArS/gGc6DVc+REP
	SMLYGJyUwtd7FQUEuagmoy5vyhqL6oUKRfpPtPGo86gCbsM4SHAMU2CR82kdHtLCrMoYTgbEG5o
	NT0DyfDvLBwVMnsFNueS60w3BX8bxpYlWFjuP8MEnv3ElIADoJMUVdD6FWmc=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:50a1:b0:55b:f8cc:aef1 with SMTP id
 5614622812f47-57a0a930345mr40491090b6e.15.1796234557667; Wed, 02 Dec 2026
 10:02:37 -0800 (PST)
Date: Wed, 02 Dec 2026 10:02:37 -0800
In-Reply-To: <6a4763e3.9dc7bc9d.3d5df4.0007.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b105d3d.8e3793c5.1bab8b.136e.GAE@google.com>
Subject: Re: [syzbot] [block?] INFO: task hung in read_cache_folio (6)
From: syzbot <syzbot+9db0864859224b833108@syzkaller.appspotmail.com>
To: axboe@kernel.dk, blum@kernel.org, dlemoal@kernel.org, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	objecting@objecting.org, rppt@kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git for-kernelci
console output: https://syzkaller.appspot.com/x/log.txt?x=17d61ce9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=8a2c451d0965145f
dashboard link: https://syzkaller.appspot.com/bug?extid=9db0864859224b833108
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=10361ce9580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/e97e17cd8440/disk-9c9253b2.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/442e2353ae11/vmlinux-9c9253b2.xz
kernel image: https://storage.googleapis.com/syzbot-assets/5a8c4c1dadee/Image-9c9253b2.gz.xz

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+9db0864859224b833108@syzkaller.appspotmail.com

INFO: task udevd:4760 blocked in I/O wait for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:udevd           state:D stack:0     pid:4760  tgid:4760  ppid:4343   task_flags:0x400140 flags:0x00800011
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x13c/0x20c kernel/sched/core.c:7529
 io_schedule+0x1c/0xe0 kernel/sched/core.c:8201
 folio_wait_bit_common+0x69c/0xb38 mm/filemap.c:1327
 folio_put_wait_locked mm/filemap.c:1508 [inline]
 do_read_cache_folio+0x23c/0x5a8 mm/filemap.c:4171
 read_cache_folio+0x68/0x88 mm/filemap.c:4221
 read_mapping_folio include/linux/pagemap.h:1012 [inline]
 read_part_sector+0xcc/0x708 block/partitions/core.c:724
 adfspart_check_POWERTEC+0x94/0x5b8 block/partitions/acorn.c:451
 check_partition block/partitions/core.c:143 [inline]
 blk_add_partitions block/partitions/core.c:591 [inline]
 bdev_disk_changed+0x6e4/0x117c block/partitions/core.c:695
 blkdev_get_whole+0x15c/0x240 block/bdev.c:793
 bdev_open+0x2b4/0x880 block/bdev.c:1002
 blkdev_open+0x2d4/0x408 block/fops.c:682
 do_dentry_open+0x5bc/0xfb4 fs/open.c:1000
 vfs_open_consume+0x54/0x2ec fs/open.c:1131
 do_open fs/namei.c:4851 [inline]
 path_openat+0x1098/0x1910 fs/namei.c:5016
 do_file_open+0x1c8/0x2e8 fs/namei.c:5045
 do_sys_openat2+0x114/0x1ec fs/open.c:1443
 do_sys_open+0xb0/0xe0 fs/open.c:1449
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __arm64_sys_openat+0xa8/0xc4 fs/open.c:1460
 __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
 invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
 el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
 do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
 el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606
INFO: task udevd:4865 blocked in I/O wait for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:udevd           state:D stack:0     pid:4865  tgid:4865  ppid:4343   task_flags:0x400140 flags:0x00800011
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x13c/0x20c kernel/sched/core.c:7529
 io_schedule+0x1c/0xe0 kernel/sched/core.c:8201
 folio_wait_bit_common+0x69c/0xb38 mm/filemap.c:1327
 folio_put_wait_locked mm/filemap.c:1508 [inline]
 do_read_cache_folio+0x23c/0x5a8 mm/filemap.c:4171
 read_cache_folio+0x68/0x88 mm/filemap.c:4221
 read_mapping_folio include/linux/pagemap.h:1012 [inline]
 read_part_sector+0xcc/0x708 block/partitions/core.c:724
 adfspart_check_POWERTEC+0x94/0x5b8 block/partitions/acorn.c:451
 check_partition block/partitions/core.c:143 [inline]
 blk_add_partitions block/partitions/core.c:591 [inline]
 bdev_disk_changed+0x6e4/0x117c block/partitions/core.c:695
 blkdev_get_whole+0x15c/0x240 block/bdev.c:793
 bdev_open+0x2b4/0x880 block/bdev.c:1002
 blkdev_open+0x2d4/0x408 block/fops.c:682
 do_dentry_open+0x5bc/0xfb4 fs/open.c:1000
 vfs_open_consume+0x54/0x2ec fs/open.c:1131
 do_open fs/namei.c:4851 [inline]
 path_openat+0x1098/0x1910 fs/namei.c:5016
 do_file_open+0x1c8/0x2e8 fs/namei.c:5045
 do_sys_openat2+0x114/0x1ec fs/open.c:1443
 do_sys_open+0xb0/0xe0 fs/open.c:1449
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __arm64_sys_openat+0xa8/0xc4 fs/open.c:1460
 __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
 invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
 el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
 do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
 el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606
INFO: task udevd:4939 blocked in I/O wait for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:udevd           state:D stack:0     pid:4939  tgid:4939  ppid:4343   task_flags:0x400140 flags:0x00800011
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x13c/0x20c kernel/sched/core.c:7529
 io_schedule+0x1c/0xe0 kernel/sched/core.c:8201
 folio_wait_bit_common+0x69c/0xb38 mm/filemap.c:1327
 folio_put_wait_locked mm/filemap.c:1508 [inline]
 do_read_cache_folio+0x23c/0x5a8 mm/filemap.c:4171
 read_cache_folio+0x68/0x88 mm/filemap.c:4221
 read_mapping_folio include/linux/pagemap.h:1012 [inline]
 read_part_sector+0xcc/0x708 block/partitions/core.c:724
 adfspart_check_POWERTEC+0x94/0x5b8 block/partitions/acorn.c:451
 check_partition block/partitions/core.c:143 [inline]
 blk_add_partitions block/partitions/core.c:591 [inline]
 bdev_disk_changed+0x6e4/0x117c block/partitions/core.c:695
 blkdev_get_whole+0x15c/0x240 block/bdev.c:793
 bdev_open+0x2b4/0x880 block/bdev.c:1002
 blkdev_open+0x2d4/0x408 block/fops.c:682
 do_dentry_open+0x5bc/0xfb4 fs/open.c:1000
 vfs_open_consume+0x54/0x2ec fs/open.c:1131
 do_open fs/namei.c:4851 [inline]
 path_openat+0x1098/0x1910 fs/namei.c:5016
 do_file_open+0x1c8/0x2e8 fs/namei.c:5045
 do_sys_openat2+0x114/0x1ec fs/open.c:1443
 do_sys_open+0xb0/0xe0 fs/open.c:1449
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __arm64_sys_openat+0xa8/0xc4 fs/open.c:1460
 __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
 invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
 el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
 do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
 el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606

Showing all locks held in the system:
locks held by pool_workqueue_/3: 1, on CPU#1:
 #0: ffff800089aeb1e8 (rcu_state.exp_mutex){+.+.}-{4:4}, at: exp_funnel_lock kernel/rcu/tree_exp.h:311 [inline]
 #0: ffff800089aeb1e8 (rcu_state.exp_mutex){+.+.}-{4:4}, at: synchronize_rcu_expedited+0x340/0x66c kernel/rcu/tree_exp.h:966
locks held by khungtaskd/32: 1, on CPU#1:
 #0: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: debug_show_all_locks+0x4c/0x188 kernel/locking/lockdep.c:6871
locks held by kworker/0:2/875: 3, last CPU#0:
 #0: ffff0000c002ad48 ((wq_completion)events){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3472 [inline]
 #0: ffff0000c002ad48 ((wq_completion)events){+.+.}-{0:0}, at: process_scheduled_works+0x8d4/0x125c kernel/workqueue.c:3580
 #1: ffff800093ea7c20 ((work_completion)(&data->fib_event_work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3472 [inline]
 #1: ffff800093ea7c20 ((work_completion)(&data->fib_event_work)){+.+.}-{0:0}, at: process_scheduled_works+0x8dc/0x125c kernel/workqueue.c:3580
 #2: ffff0000cf53a258 (&data->fib_lock){+.+.}-{4:4}, at: nsim_fib_event_work+0x198/0x320 drivers/net/netdevsim/fib.c:1490
locks held by kworker/u8:6/1191: 3, last CPU#0:
 #0: ffff0000c3ab7948 ((wq_completion)ipv6_addrconf){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3472 [inline]
 #0: ffff0000c3ab7948 ((wq_completion)ipv6_addrconf){+.+.}-{0:0}, at: process_scheduled_works+0x8d4/0x125c kernel/workqueue.c:3580
 #1: ffff800094877c20 ((work_completion)(&(&ifa->dad_work)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3472 [inline]
 #1: ffff800094877c20 ((work_completion)(&(&ifa->dad_work)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x8dc/0x125c kernel/workqueue.c:3580
 #2: ffff80008ac11be0 (rtnl_mutex){+.+.}-{4:4}, at: rtnl_lock+0x20/0x2c net/core/rtnetlink.c:80
locks held by klogd/4332: 1, on CPU#0:
 #0: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: sock_def_readable+0xdc/0x5d0 net/core/sock.c:3737
locks held by getty/4491: 2, last CPU#0:
 #0: ffff0000d0cb10a0 (&tty->ldisc_sem){++++}-{0:0}, at: ldsem_down_read+0x3c/0x4c drivers/tty/tty_ldsem.c:340
 #1: ffff80009331b2e8 (&ldata->atomic_read_lock){+.+.}-{4:4}, at: n_tty_read+0x350/0xffc drivers/tty/n_tty.c:2211
locks held by udevd/4760: 1, last CPU#0:
 #0: ffff0000c7eaa350 (&disk->open_mutex){+.+.}-{4:4}, at: bdev_open+0xc4/0x880 block/bdev.c:990
locks held by kworker/u8:2/4778: 5, last CPU#1:
 #0: ffff0000c004e148 ((wq_completion)netns){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3472 [inline]
 #0: ffff0000c004e148 ((wq_completion)netns){+.+.}-{0:0}, at: process_scheduled_works+0x8d4/0x125c kernel/workqueue.c:3580
 #1: ffff800099e07c20 (net_cleanup_work){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3472 [inline]
 #1: ffff800099e07c20 (net_cleanup_work){+.+.}-{0:0}, at: process_scheduled_works+0x8dc/0x125c kernel/workqueue.c:3580
 #2: ffff80008ac04868 (pernet_ops_rwsem){++++}-{4:4}, at: cleanup_net+0x108/0x6c4 net/core/net_namespace.c:684
 #3: ffff0000d5e79650 (&wg->device_update_lock){+.+.}-{4:4}, at: wg_destruct+0x10c/0x2d8 drivers/net/wireguard/device.c:249
 #4: ffff800089aeb0b8 (rcu_state.barrier_mutex){+.+.}-{4:4}, at: rcu_barrier+0xe0/0x578 kernel/rcu/tree.c:4002
locks held by udevd/4865: 1, last CPU#0:
 #0: ffff0000c7e22350 (&disk->open_mutex){+.+.}-{4:4}, at: bdev_open+0xc4/0x880 block/bdev.c:990
locks held by kworker/u8:3/4928: 2, on CPU#0:
 #0: ffff0000cbc6f148 ((wq_completion)bat_events){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3472 [inline]
 #0: ffff0000cbc6f148 ((wq_completion)bat_events){+.+.}-{0:0}, at: process_scheduled_works+0x8d4/0x125c kernel/workqueue.c:3580
 #1: ffff800099e77c20 ((work_completion)(&(&bat_priv->tt.work)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3472 [inline]
 #1: ffff800099e77c20 ((work_completion)(&(&bat_priv->tt.work)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x8dc/0x125c kernel/workqueue.c:3580
locks held by udevd/4939: 1, last CPU#1:
 #0: ffff0000c7eae350 (&disk->open_mutex){+.+.}-{4:4}, at: bdev_open+0xc4/0x880 block/bdev.c:990
locks held by kworker/0:5/5028: 4, last CPU#0:
 #0: ffff0000c002ad48 ((wq_completion)events){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3472 [inline]
 #0: ffff0000c002ad48 ((wq_completion)events){+.+.}-{0:0}, at: process_scheduled_works+0x8d4/0x125c kernel/workqueue.c:3580
 #1: ffff800094727c20 ((work_completion)(&helper->damage_work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3472 [inline]
 #1: ffff800094727c20 ((work_completion)(&helper->damage_work)){+.+.}-{0:0}, at: process_scheduled_works+0x8dc/0x125c kernel/workqueue.c:3580
 #2: ffff0000c702e270 (&helper->lock){+.+.}-{4:4}, at: drm_fb_helper_fb_dirty drivers/gpu/drm/clients/drm_fbdev_helper.c:295 [inline]
 #2: ffff0000c702e270 (&helper->lock){+.+.}-{4:4}, at: drm_fb_helper_damage_work+0x120/0xbc0 drivers/gpu/drm/clients/drm_fbdev_helper.c:336
 #3: ffff0000c7240128 (&dev->master_mutex){+.+.}-{4:4}, at: drm_master_internal_acquire+0x24/0x78 drivers/gpu/drm/drm_auth.c:435
locks held by syz-executor/17798: 8, on CPU#1:
 #0: ffff0000d024e478 (sb_writers#6){.+.+}-{0:0}, at: file_start_write include/linux/fs.h:2765 [inline]
 #0: ffff0000d024e478 (sb_writers#6){.+.+}-{0:0}, at: vfs_write+0x248/0xa0c fs/read_write.c:663
 #1: ffff0000ec30ac80 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0x1b0/0x3b8 fs/kernfs/file.c:336
 #2: ffff0000ca954788 (kn->active#56){.+.+}-{0:0}, at: kernfs_get_active_of fs/kernfs/file.c:73 [inline]
 #2: ffff0000ca954788 (kn->active#56){.+.+}-{0:0}, at: kernfs_fop_write_iter+0x1f0/0x3b8 fs/kernfs/file.c:337
 #3: ffff80008a3ee860 (nsim_bus_dev_list_lock){+.+.}-{4:4}, at: new_device_store+0x138/0x58c drivers/net/netdevsim/bus.c:184
 #4: ffff0000f2480128 (&dev->mutex){....}-{4:4}, at: device_lock include/linux/device.h:1109 [inline]
 #4: ffff0000f2480128 (&dev->mutex){....}-{4:4}, at: __device_attach+0x88/0x378 drivers/base/dd.c:1106
 #5: ffff0000cc610258 (&devlink->lock_key#90){+.+.}-{4:4}, at: devl_lock+0x24/0x34 net/devlink/core.c:314
 #6: ffff80008ac11be0 (rtnl_mutex){+.+.}-{4:4}, at: rtnl_lock+0x20/0x2c net/core/rtnetlink.c:80
 #7: ffff0000ee8427c0 (&sb->s_type->i_mutex_key#3/1){+.+.}-{4:4}, at: inode_lock_nested include/linux/fs.h:1072 [inline]
 #7: ffff0000ee8427c0 (&sb->s_type->i_mutex_key#3/1){+.+.}-{4:4}, at: __start_dirop+0xa0/0xf4 fs/namei.c:2924
locks held by dhcpcd-run-hook/18205: 4, on CPU#0:
 #0: ffff0000d11b1bc8 (vm_lock){++++}-{0:0}, at: lock_vma_under_rcu+0x1c4/0x498 mm/mmap_lock.c:339
 #1: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: do_fault_around mm/memory.c:6101 [inline]
 #1: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: do_read_fault mm/memory.c:6135 [inline]
 #1: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: do_fault mm/memory.c:6278 [inline]
 #1: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: do_pte_missing+0x8b8/0x2970 mm/memory.c:4800
 #2: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #2: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #2: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: filemap_map_pages+0x180/0x1d34 mm/filemap.c:3947
 #3: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #3: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #3: ffff800089ae59a0 (rcu_read_lock){....}-{1:3}, at: __pte_offset_map+0x4c/0x224 mm/pgtable-generic.c:302
locks held by syz-executor/18211: 2, on CPU#0:
 #0: ffff80008f813118 (&obj_hash[i].lock){-.-.}-{2:2}, at: __might_fault+0xb8/0x114 mm/memory.c:7607
 #1: ffff0000f00b8270 (&lockref->lock){+.+.}-{3:3}, at: fs_reclaim_acquire+0xb0/0x110 mm/page_alloc.c:4405

=============================================

