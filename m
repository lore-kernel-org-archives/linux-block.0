Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475852;
	b=L1SJ4miPV/y5+TqfQRTOLJGC5JGoaFpIAJAjRyuVyX8vQyPUCdfWwD+UL4EjwTc3AW0J
	 927MTKk2dQdw6iaqQx6aVuibk1JOdDVi7bxKhRSD+c0L/I5R9HP1zvtION16Kc0P/HiXX
	 d8IkY+/jRgMHvmhMKZ1HPF2KstEyLZoyEhUnXRLUNOqr9kiqguRQPx2EW7VCxlcMY3UvD
	 cX/MErDqqM7FoUmUcRagdagrXXVwt+jSpt+z0jGPh/NfuLoscUHMwNanYXxiUHSs4V1XE
	 QGhMkcGc69EJkyQoEjkGN+GVQ9CzUSSW1BuBPpOKUlvFqmG1PkUVRMlD6dmtvzIAcew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475852;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=bbxJ0uL8z+0qhC6YArNKZpBjCJV3S3c1ULWauvXWXVU=;
	b=b7kvMfLsYgEDaj/b08AqkyyjabMpWoL2+oviAuMHo2Nmwy8O/zFgXswvyQHkyzEMN0f0
	 ZvBYYJB93xhWtiYK/oqLFwGPiMx/DxU3sEckSv1c5SU+p6tNcDQaQEBmqF7Ie80F2Uwqz
	 bej2Hdh+2d60Mw+Ris7kDcPQKVz5gWtGwHirpS6CZ9QheO+9Bb4QEh6a3PjU/Q880isU4
	 s1SaCx8pKLVKTLn2WqrnsbMPHgG81ROeTnzO64wyWYZ0DjRrd4GedurPnOI0MpqRkyj2u
	 p2qpXTedRBt5ZuJQy8qhQsz3LrIP4s6epxb1GJm1hoKUKELGTdSiYtZeH+QtdIpB8pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734B0606A682
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 16:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734B0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-866122ebdacso5578692a34.3
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 08:37:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798475851; x=1799080651;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bbxJ0uL8z+0qhC6YArNKZpBjCJV3S3c1ULWauvXWXVU=;
        b=w1+JAYX7uAkfpN/S1l+YBGyNoKI7GX/IAPJwr75Fdb/t3JswxrcxSg9hC/l8T4P7y4
         rfQY7k1IG9DdZnoGpVVQPjIsvUL7Hk9N85hQNTLW3vNy30OKVcnpGo9i0PcSjMzb5C2y
         7fGK/n4rNSvc5w5mVQvTUPIBmyAm9+Fs0VOL53bjpMYYwbOx5IRL+zl3v3G2PgSOLgPE
         eMGfSEMEvhj2amGr8TTCTYH8FqVU/vX7DdsKNMDf6HVGH4GexOmj7rh52QtLnNr/pxok
         62YQT4N3hXMhoDJYmu4fK22q+UURLyBBw5jc+TH474g6ZfRe5CcCBu07lWru3SWSMdIu
         kKyg==
X-Forwarded-Encrypted: i=1; AL+hErHoRd8oQYe44DsrGdFKbk0e/Ibelb/Y8dGS25+upb/cbgO29ZH218WORsf30SdLYxvRcukucD1ZC80F7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uF335kc0Jqf50JjqGzwrlSTl4DX/1blDqCqx3m6I5mn4mL/owr+
	TEFHaF8dNzYxCXPM817xNd1DDXJG/2XvBCngMaF/CcwZ7wcY/CxPhgadnGw4pBuLEAavyqwQFyN
	kUPAFUV9x4Mo8QNY8Z26Up34+VIfUYcQFgRPNpYGTYXb7k9QsUOKepPryGic=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:15a2:b0:4b9:e88f:89dd with SMTP id
 5614622812f47-589a334e79amr18139876b6e.43.1798475851481; Mon, 28 Dec 2026
 08:37:31 -0800 (PST)
Date: Mon, 28 Dec 2026 08:37:31 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b32904b.cb0b2b3a.6cf20.0076.GAE@google.com>
Subject: [syzbot] [xfs?] KMSAN: kernel-infoleak in filemap_read (2)
From: syzbot <syzbot+2fdbe744a0798c3d3a14@syzkaller.appspotmail.com>
To: axboe@kernel.dk, bpm@sgi.com, cem@kernel.org, dchinner@redhat.com, 
	hch@lst.de, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-xfs@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=14295723580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=91dc2afa3484dd
dashboard link: https://syzkaller.appspot.com/bug?extid=2fdbe744a0798c3d3a14
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=12295723580000

The issue was bisected by AI to:

commit ee1a47ab0e77600fcbdf1c87d461bd8f3f63150d
Author: Christoph Hellwig <hch@lst.de>
Date:   Sun Apr 21 19:53:46 2013 +0000

    xfs: add support for large btree blocks

reasoning:      https://syzkaller.appspot.com/ai_job?id=e79c38ee-f093-4134-9741-4751f5e51a25

AI-generated root cause summary:
When initializing a CRC-enabled btree block header, __xfs_btree_init_block() in
fs/xfs/libxfs/xfs_btree.c omits initializing bb_u.l.bb_crc (and bb_u.s.bb_crc
for short-format blocks), even though it explicitly zeroes adjacent fields such
as bb_pad. For on-disk xfs_buf-backed blocks this field is later filled by the
write verifier, but in-core inode fork btree roots (ifp->if_broot) allocated
without __GFP_ZERO in xfs_broot_realloc() and xfs_broot_alloc()
(fs/xfs/libxfs/xfs_inode_fork.c) never pass through a buffer verifier. During
xfs_bmap_extents_to_btree(), the newly allocated 1-record attr fork root retains
4 uninitialized slab bytes in bb_u.l.bb_crc (offsets 64-67 of struct
xfs_btree_block). xfs_inode_item_format_attr_fork() then copies the entire
if_broot_bytes via xlog_format_copy() into the XFS log, which xlog_write_iovec()
writes out to the underlying block device (a shmem-backed loop device), leaking
those 4 bytes of stale kernel heap memory to userspace readers of the block
device.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=2fdbe744a0798c3d3a14

AI patch candidate, your feedback is welcome:
xfs: initialize bb_crc in __xfs_btree_init_block()
https://lore.kernel.org/all/469524f6-1387-4ecb-9c28-5a29bd96fa6e@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+2fdbe744a0798c3d3a14@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: ee1a47ab0e77 ("xfs: add support for large btree blocks")

XFS (loop0): Ending clean mount
xfs filesystem being mounted at /tmp/mnt_xfs supports timestamps until 2038-01-19 (0x7fffffff)
=====================================================
BUG: KMSAN: kernel-infoleak in instrument_copy_to_user include/linux/instrumented.h:131 [inline]
BUG: KMSAN: kernel-infoleak in copy_to_user_iter lib/iov_iter.c:25 [inline]
BUG: KMSAN: kernel-infoleak in iterate_ubuf include/linux/iov_iter.h:30 [inline]
BUG: KMSAN: kernel-infoleak in iterate_and_advance2 include/linux/iov_iter.h:314 [inline]
BUG: KMSAN: kernel-infoleak in iterate_and_advance include/linux/iov_iter.h:344 [inline]
BUG: KMSAN: kernel-infoleak in _copy_to_iter+0xed7/0x36f0 lib/iov_iter.c:198
 instrument_copy_to_user include/linux/instrumented.h:131 [inline]
 copy_to_user_iter lib/iov_iter.c:25 [inline]
 iterate_ubuf include/linux/iov_iter.h:30 [inline]
 iterate_and_advance2 include/linux/iov_iter.h:314 [inline]
 iterate_and_advance include/linux/iov_iter.h:344 [inline]
 _copy_to_iter+0xed7/0x36f0 lib/iov_iter.c:198
 copy_page_to_iter+0x3e7/0x6e0 lib/iov_iter.c:370
 copy_folio_to_iter include/linux/uio.h:211 [inline]
 filemap_read+0xcbd/0x2410 mm/filemap.c:2925
 blkdev_read_iter+0xbda/0xef0 block/fops.c:897
 new_sync_read fs/read_write.c:478 [inline]
 vfs_read+0x8ea/0xf90 fs/read_write.c:559
 ksys_pread64 fs/read_write.c:749 [inline]
 __do_sys_pread64 fs/read_write.c:757 [inline]
 __se_sys_pread64 fs/read_write.c:754 [inline]
 __x64_sys_pread64+0x31d/0x450 fs/read_write.c:754
 x64_sys_call+0xfa0/0x3350 arch/x86/include/generated/asm/syscalls_64.h:18
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Uninit was stored to memory at:
 memcpy_to_iter lib/iov_iter.c:78 [inline]
 iterate_bvec include/linux/iov_iter.h:123 [inline]
 iterate_and_advance2 include/linux/iov_iter.h:318 [inline]
 iterate_and_advance include/linux/iov_iter.h:344 [inline]
 _copy_to_iter+0x12de/0x36f0 lib/iov_iter.c:198
 copy_page_to_iter+0x3e7/0x6e0 lib/iov_iter.c:370
 copy_folio_to_iter include/linux/uio.h:211 [inline]
 shmem_file_read_iter+0x818/0xff0 mm/shmem.c:3820
 lo_rw_aio+0x1411/0x1a20 drivers/block/loop.c:492
 do_req_filebacked drivers/block/loop.c:-1 [inline]
 loop_handle_cmd drivers/block/loop.c:1960 [inline]
 loop_process_work+0xbb6/0x1830 drivers/block/loop.c:1995
 loop_rootcg_workfn+0x2b/0x40 drivers/block/loop.c:2026
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Uninit was stored to memory at:
 memcpy_from_iter lib/iov_iter.c:86 [inline]
 iterate_bvec include/linux/iov_iter.h:123 [inline]
 iterate_and_advance2 include/linux/iov_iter.h:318 [inline]
 iterate_and_advance include/linux/iov_iter.h:344 [inline]
 __copy_from_iter lib/iov_iter.c:257 [inline]
 copy_folio_from_iter_atomic+0xdde/0x3a50 lib/iov_iter.c:487
 generic_perform_write+0xa5c/0x1250 mm/filemap.c:4444
 shmem_file_write_iter+0x2b7/0x2f0 mm/shmem.c:3872
 kiocb_write_iter include/linux/fs.h:2928 [inline]
 lo_rw_aio+0x134c/0x1a20 drivers/block/loop.c:490
 do_req_filebacked drivers/block/loop.c:-1 [inline]
 loop_handle_cmd drivers/block/loop.c:1960 [inline]
 loop_process_work+0xbb6/0x1830 drivers/block/loop.c:1995
 loop_rootcg_workfn+0x2b/0x40 drivers/block/loop.c:2026
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Uninit was stored to memory at:
 xlog_write_iovec fs/xfs/xfs_log.c:2002 [inline]
 xlog_write_full fs/xfs/xfs_log.c:2029 [inline]
 xlog_write+0x1a94/0x2110 fs/xfs/xfs_log.c:2269
 xlog_cil_write_chain fs/xfs/xfs_log_cil.c:1176 [inline]
 xlog_cil_push_work+0x3502/0x5040 fs/xfs/xfs_log_cil.c:1519
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Uninit was stored to memory at:
 xlog_format_copy fs/xfs/xfs_log.h:78 [inline]
 xfs_inode_item_format_attr_fork+0x6e7/0xa70 fs/xfs/xfs_inode_item.c:459
 xfs_inode_item_format+0x17f2/0x2410 fs/xfs/xfs_inode_item.c:680
 xlog_cil_insert_format_items fs/xfs/xfs_log_cil.c:603 [inline]
 xlog_cil_insert_items fs/xfs/xfs_log_cil.c:654 [inline]
 xlog_cil_commit+0x19cd/0x49e0 fs/xfs/xfs_log_cil.c:1846
 __xfs_trans_commit+0x54d/0xf30 fs/xfs/xfs_trans.c:872
 xfs_trans_commit+0x229/0x270 fs/xfs/xfs_trans.c:930
 xfs_attr_set+0x1ef4/0x2070 fs/xfs/libxfs/xfs_attr.c:1243
 xfs_attr_change+0x400/0x5a0 fs/xfs/xfs_xattr.c:128
 xfs_xattr_set+0x1d4/0x2f0 fs/xfs/xfs_xattr.c:186
 __vfs_setxattr+0x8ca/0x9c0 fs/xattr.c:245
 __vfs_setxattr_noperm+0x22a/0xae0 fs/xattr.c:279
 __vfs_setxattr_locked+0x1f8/0x580 fs/xattr.c:340
 vfs_setxattr+0x243/0x6e0 fs/xattr.c:366
 do_setxattr fs/xattr.c:698 [inline]
 filename_setxattr+0x396/0xcb0 fs/xattr.c:726
 path_setxattrat+0x702/0x800 fs/xattr.c:770
 __do_sys_setxattr fs/xattr.c:804 [inline]
 __se_sys_setxattr fs/xattr.c:800 [inline]
 __x64_sys_setxattr+0x100/0x1b0 fs/xattr.c:800
 x64_sys_call+0x125f/0x3350 arch/x86/include/generated/asm/syscalls_64.h:189
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Uninit was created at:
 slab_post_alloc_hook mm/slub.c:4785 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 __do_kmalloc_node mm/slub.c:5600 [inline]
 __kmalloc_node_track_caller_noprof+0x79d/0x1590 mm/slub.c:5732
 __do_krealloc mm/slub.c:7139 [inline]
 krealloc_node_align_noprof+0x4e0/0xf40 mm/slub.c:7160
 xfs_broot_realloc+0x361/0x480 fs/xfs/libxfs/xfs_inode_fork.c:431
 xfs_bmap_broot_realloc+0x527/0x650 fs/xfs/libxfs/xfs_bmap_btree.c:574
 xfs_bmap_extents_to_btree+0x204/0x1460 fs/xfs/libxfs/xfs_bmap.c:660
 xfs_bmap_add_extent_hole_real+0x2275/0x2da0 fs/xfs/libxfs/xfs_bmap.c:2721
 xfs_bmapi_allocate+0x4b78/0x4fb0 fs/xfs/libxfs/xfs_bmap.c:3910
 xfs_bmapi_write+0x10e4/0x26d0 fs/xfs/libxfs/xfs_bmap.c:4207
 xfs_attr_rmtval_set_blk+0x16a/0x380 fs/xfs/libxfs/xfs_attr_remote.c:644
 xfs_attr_rmtval_alloc fs/xfs/libxfs/xfs_attr.c:632 [inline]
 xfs_attr_set_iter+0x36e/0x7c80 fs/xfs/libxfs/xfs_attr.c:861
 xfs_attr_finish_item+0x16c/0x540 fs/xfs/xfs_attr_item.c:503
 xfs_defer_finish_one+0x540/0x1410 fs/xfs/libxfs/xfs_defer.c:595
 xfs_defer_finish_noroll+0x10e6/0x20f0 fs/xfs/libxfs/xfs_defer.c:709
 xfs_trans_commit+0x165/0x270 fs/xfs/xfs_trans.c:923
 xfs_attr_set+0x1ef4/0x2070 fs/xfs/libxfs/xfs_attr.c:1243
 xfs_attr_change+0x400/0x5a0 fs/xfs/xfs_xattr.c:128
 xfs_xattr_set+0x1d4/0x2f0 fs/xfs/xfs_xattr.c:186
 __vfs_setxattr+0x8ca/0x9c0 fs/xattr.c:245
 __vfs_setxattr_noperm+0x22a/0xae0 fs/xattr.c:279
 __vfs_setxattr_locked+0x1f8/0x580 fs/xattr.c:340
 vfs_setxattr+0x243/0x6e0 fs/xattr.c:366
 do_setxattr fs/xattr.c:698 [inline]
 filename_setxattr+0x396/0xcb0 fs/xattr.c:726
 path_setxattrat+0x702/0x800 fs/xattr.c:770
 __do_sys_setxattr fs/xattr.c:804 [inline]
 __se_sys_setxattr fs/xattr.c:800 [inline]
 __x64_sys_setxattr+0x100/0x1b0 fs/xattr.c:800
 x64_sys_call+0x125f/0x3350 arch/x86/include/generated/asm/syscalls_64.h:189
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Bytes 3168-3171 of 4096 are uninitialized
Memory access of size 4096 starts at ffff888050900000
Data copied to user address 00007ffd7056b220

CPU: 0 UID: 0 PID: 6096 Comm: syz-executor262 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================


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
