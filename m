Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540832;
	b=qe29Yl2h0xo+UCj5qoZ0wgNmAzh/Kz0BBOPWDjReHyQFX1CxxALk9qmHALpzOk1GnF1q
	 7pbYfXqlLr3bCPq24TLPGTXEblwZBjN5k0LQRQwJ7cpr4zSyJiw/3N6Zvu3adRcsJjRVQ
	 zp6+zDbCBbGeNGjYMWqtvWeg13UG8r53N3r5bmxPx9DMP+WYNfdJ3qOnR9iDg8y4E5d0x
	 aDbVG/YgygvxuRvh8k/mJgk8kzUAiI0SDytwqg4eXRVE1E040dFXu+OagWGl++lvGKzYu
	 OT0VqIGN7nKeMcV5dtqIakAiKc80y+8uRerZqrMp0SJgXlG2pgukTZzMPXNlfevzkDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c6KmSHqZhcsyMpE+LG6KKYm4IyLdw8yBIduGDjNAmpQ=;
	b=5GOzt2PUkXtUJi4MQy/XNxXB0mSFjrQuegjwwTggjRgG60xvZRLvcHk7goatArOVHGVT
	 IWaQuYNlFsdxlEh6zvk+s9Eoo+mv1QW6/0MHwv8Ru3fmWVQMXJ7lYUAaMe2F6G/LeWo0I
	 Y+WPlqm/mApL2EM5lzfzZ08YRr8so6Gi3vQUbbHL6G1Fm1goQUy9BvN+aBNVhwGPzrkHh
	 OdDCYd5coYo3p/ur+OIHnN99YUkMJU7QYzsklPbVoX9+AL/NTisDbBBTuNvmVtYgulPef
	 VN8XqQNzXzn4fCz6jZROlTODOVfsdsb5Gj7RjML4TJU8hk3+kVs4ofbznw6B+Sfi1mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cURWFYQO;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E5D606A31D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cURWFYQO
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jr30v6rhzzlfhPv;
	Thu, 17 Dec 2026 20:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:x-mailer:message-id:date
	:date:subject:subject:from:from:received:received; s=mr01; t=
	1797540826; x=1800132827; bh=c6KmSHqZhcsyMpE+LG6KKYm4IyLdw8yBIdu
	GDjNAmpQ=; b=cURWFYQO1T5tATdidR1PSWnTZUIwctL249sIYlqTfzTWgFd3+gr
	K8rkhskdQgiLvGSU3OoRjUY4AJJQGtsHowEoqS4WfsTSOICBG73eSTAVMbw21/kM
	Uv93CfEv+T95qYrzH5D8CgAsEYV697kk4yGL8Q79gLrTdQFcvr5NaCt2E2BsZoXs
	dw3aCtkxydlVMuOtDG1UryuD5LlGtgXAiUGiGe+lsmM4LbBaKMIkDfYBEuuc5WHG
	874s6uNMfGmYuYXzxucmAJqaw9MYxeEKMEbYnlbg7KLCbCOv2uSyggeNwBThgbte
	LloxuJJ/jc+j55YWMfw8u1llywDGJSSwMOA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id SBZL5EMpPrg4; Thu, 17 Dec 2026 20:53:46 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jr30p4YD5zlfvpy;
	Thu, 17 Dec 2026 20:53:46 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 0/8] block: Fix blkcg_init_disk() hang across rebind
Date: Thu, 17 Dec 2026 12:53:12 -0800
Message-ID: <cover.1797540420.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hi Jens and Tejun,

This patch series fixes the unbounded hang in blkcg_init_disk()
reported by John Garry when unbinding and rebinding a SCSI device (sd)
while an opener still holds a reference to the previous gendisk [1].

Root cause
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Drivers whose gendisks share an existing request_queue across unbind
and rebind (SCSI sd and sr, which do not set GD_OWNS_QUEUE) keep
q->disk's old gendisk alive until the last opener closes it.  Because
the per-disk blkcg fields (blkcg_pols, root_blkg, blkg_list,
blkcg_mutex), throtl_data (q->td), and blkcg->blkg_tree key (q->id)
lived on struct request_queue, commits 3dbaacf6ab68 and 534982cd0d96 had
blkcg_init_disk() sleep uninterruptibly waiting for q->root_blkg to
become NULL and q->blkg_list to drain before initializing a newly bound
gendisk, hanging indefinitely under the SCSI device lock while an opener
holds the old gendisk.

Detaching blkcg in del_gendisk() is insufficient because open handles or
holders across unbind can still allocate bios before submit_bio() /
GD_DEAD checks run (e.g., via sync_blockdev() or blkdev_issue_flush()),
expecting disk->root_blkg and disk->queue to stay valid, and because
asynchronous blkg_free_workfn() outlives del_gendisk().  Instead, as
anticipated in commit 1059699f87eb ("block: move blkcg
initialization/destroy into disk allocation/release handler"), moving
the per-disk blkcg and throtl_data state onto struct gendisk isolates
overlapping gendisk lifetimes until disk_release() and bdev_free_inode()
complete.

Patch overview
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Patches 1-5 protect shared-queue readers and teardown across
overlapping gendisk lifetimes during unbind and rebind:

 - Patch 1 protects core block/blk-mq/blktrace/blk-map q->disk readers
   with RCU and defers kfree(disk->random) to bdev_free_inode().
 - Patch 2 protects concurrent req->q->disk readers in SCSI completions,
   logging, and scmd_dbg() with RCU.
 - Patch 3 offlines GD_DEAD path disks on dm-multipath request cloning
   and path activation.
 - Patch 4 rejects blktrace ioctl and sysfs operations on dead disks and
   validates q->blk_trace on setup abort.
 - Patch 5 detaches !GD_OWNS_QUEUE q->disk in __del_gendisk(), rejects
   GD_DEAD bios across queue entry, protects queue_limits and freeze
   readers, and serializes q->disk clearing and blk_trace removal in
   disk_release() via blk_trace_remove_disk().

Patches 6-8 move per-disk blkcg and blk-throttle state to struct
gendisk:

 - Patch 6 adds blkg->disk, pinning disk->part0 with bdev_hold() /
   bdev_drop() until __blkg_free() finishes, and makes blkcg_init_disk()
   unwind synchronously on error.
 - Patch 7 moves struct throtl_data *td from request_queue to gendisk.
 - Patch 8 moves blkcg_pols, root_blkg, blkg_list, and blkcg_mutex from
   request_queue to gendisk, keys blkcg->blkg_tree by a per-disk
   blkcg_id freed after RCU in bdev_free_inode(), removes the
   blkcg_init_disk() wait, and updates tools/cgroup/iocost_monitor.py.

Prerequisites and testing
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

This series applies on top of axboe-block/for-next plus 11 prerequisite
hardening patches (fixing rq_qos_mutex/teardown races, NOIO blktrace
probe release, blk_queue_release() part0 lifetime, q->disk release
publication, and bsg/usb-storage disk refcounting).

Testing performed on x86_64:
 - Booted under QEMU with KASAN, PROVE_LOCKING, DEBUG_KMEMLEAK,
   DEBUG_OBJECTS, and DEBUG_KOBJECT_RELEASE and ran regression tests
   covering unbind/rebind with open handles, blk-throttle (including
   nested cgroup timers), blk-iolatency, BFQ, blk-iocost, blktrace,
   dm-multipath, bsg, SG_IO passthrough, and NVMe metadata passthrough.
 - Built cleanly for each patch with W=3D1 -Werror using GCC 15.2.0,
   Clang 21.1.8, and Clang 24 (WARN_CONTEXT_ANALYSIS=3Dy), and checked
   the full series across disabled and modular Kconfig builds as well
   as sparse, smatch, kernel-doc, and checkpatch.pl --strict.
 - Ran blktests.

An AI coding assistant has been used to prepare these patches and also
this cover letter. I have reviewed all output of that coding assistant.

Please consider this patch series for the next merge window.

Thanks,

Bart.

[1] https://lore.kernel.org/linux-block/fb203299-8103-4b81-8703-9ea8a1287=
a54@linux.dev/

Bart Van Assche (8):
  block: Protect core q->disk readers and defer freeing disk->random
  scsi: core: Protect concurrent q->disk readers with RCU
  dm mpath: Offline GD_DEAD path disks on clone and activation
  blktrace: Guard blk_trace operations on dead disks
  block: Guard q->disk teardown and GD_DEAD bio entry across rebind
  blk-cgroup: Store gendisk pointer in blkcg_gq
  blk-throttle: Move throtl_data from request_queue to gendisk
  blk-cgroup: Move per-disk blkcg state from request_queue to gendisk

 block/bdev.c                   |  16 ++-
 block/bfq-cgroup.c             |  14 ++-
 block/blk-cgroup-rwstat.c      |   3 -
 block/blk-cgroup.c             | 215 ++++++++++++++++++---------------
 block/blk-cgroup.h             |  42 ++++---
 block/blk-core.c               |  14 ++-
 block/blk-iocost.c             |  12 +-
 block/blk-iolatency.c          |   8 +-
 block/blk-map.c                |  11 +-
 block/blk-mq.c                 |  41 ++++++-
 block/blk-settings.c           |   8 +-
 block/blk-throttle.c           |  70 ++++++-----
 block/blk-throttle.h           |  14 +--
 block/blk.h                    |   6 +
 block/genhd.c                  |  15 +--
 drivers/md/dm-mpath.c          |  25 ++--
 drivers/scsi/scsi_lib.c        |   7 +-
 drivers/scsi/scsi_logging.c    |  45 +++++--
 include/linux/blkdev.h         |  31 +++--
 include/linux/blktrace_api.h   |   8 ++
 include/scsi/scsi_device.h     |  25 +++-
 include/trace/events/block.h   |  12 +-
 kernel/trace/blktrace.c        |  63 +++++++++-
 tools/cgroup/iocost_monitor.py |  24 ++--
 24 files changed, 471 insertions(+), 258 deletions(-)

