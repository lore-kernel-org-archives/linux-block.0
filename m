Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391152;
	b=t6ya0RrCTaEfxnrYYh69PlL+p7rsW+lp51wo0LiY650cHZA1mnCnAgh0KdX+AemiZyM0
	 546Y+Ix1Zs+KMwcSV+DJilyrQYERx1/xaK+ruoQ7q0WOHuKH+5XQsvLbC6/9hYxHWWvPB
	 sXUAN/oG2E2cD4tgdmwPk7lZUhwvkM1t91v5u/2BqLy7yUaiIawinDnrC9vyAMZP7DBny
	 lGySO8h+vJVEGxSIUuDyaOniEScL1aIS1BJH4kIw5XkUzIpR+w6dZ1SfAKlkp/OCRlS7G
	 MCtigcoz4MgNs7l4mHLkhRskYJuTXQK1TwYRKjbdnCrfolHUkPzKsafyc3UNBdfPULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2ToKIczBMhlibgUQBAexFBrn93sh2OPBywyU/Z48pvo=;
	b=M4s1l+4OH1Ug1bn+I8Rt0h1vfNrzgnQ++SV5deX2AScU51cQDd56+IpSFeCy+E8krPzD
	 DqzcFAnNh1e3d+SLFd8riCSznkpSnqKIxS5PvPTmftmpXg1UzvgpA9IzMevpSgpVwa0jh
	 RJCBpDH1nLCAex5zavyTNx4g8rBHpIyEClOfwUaX8sd/3DzzjhEMxp8fQF2/KpZEpq2rQ
	 nOBtkg2qjNBDXVKg2PvJNPuW3htklTKtXU1VanRY3ZS5VYbT3qkPGo5EGdXcT0NQJakJW
	 yMyHFmAm4L4aFBU6JFJ4IUlT+rQT3K++kZ5fRb0VItCBs6BZ9PtsOvFLNahc5R74LuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JULckSn8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FC9606A329
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 03:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JULckSn8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46D261F00936;
	Wed, 16 Dec 2026 03:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391152;
	bh=2ToKIczBMhlibgUQBAexFBrn93sh2OPBywyU/Z48pvo=;
	h=From:To:Cc:Subject:Date;
	b=JULckSn8XlKDYGuY/HMpFqUOvbM0FBB7RUb5/tnlriAWDeTrsHdEEpWQbUR0dVLfc
	 Q5sIOBV/fWYBesxYIFmw0140m1T1x7QMXXLob9k5F9aVvRruMAX6O7g6HUmUn+ZQt0
	 mncdKQQxv1+NurJEigXBzJR1fBeN5gFZBPJRFNK/sawX2PNjmlWlXEN1yzRO1nEgxm
	 7hSUYezMq9xFNfxo6FiWPqEwlMiO5Z0eqV1Dymxv3j1omAn58QgYv7cSJbrrwHVrbe
	 mgAfznKP3EqOJH7NcUAf6VZXxRkT0Syqq9lKy1yG/OXnEkilSxYF4YLwLDjsUg3ySk
	 JruF5+wpuYE3A==
From: Yu Kuai <yukuai@kernel.org>
To: Jens Axboe <axboe@kernel.dk>,
	Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>
Cc: Yu Kuai <yukuai@fygo.io>,
	linux-block@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Tao Cui <cui.tao@linux.dev>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Song Liu <song@kernel.org>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Subject: [PATCH v6 0/3] blk-cgroup: store blkcg in bio before blkcg_mutex conversion
Date: Wed, 16 Dec 2026 11:18:52 +0800
Message-ID: <20261216031855.937946-1-yukuai@kernel.org>
X-Mailer: git-send-email 2.51.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Yu Kuai <yukuai@fygo.io>

This series prepares blk-cgroup for the blkcg_mutex conversion in [1].
Bios currently store queue-local blkg references, tying their cgroup
association to a request_queue and requiring it to be rebuilt on remap.
Replacing the pointer also requires a way to find a dying blkg while
the bio still holds a reference.

Wait for old blkgs to finish policy cleanup before rebinding a disk,
then replace the per-blkcg radix tree with a queue-owned rhashtable
that retains referenced, dying entries. Bios can then hold a
queue-independent blkcg reference and acquire a queue-local blkg when
accounting or a policy needs it. Non-root io.stat accounting remains
independent of policy activation.

This series is based on c46f7ecbbd38, after the per-bio overhead
reductions. The former async-punt conversion is not included: one work
item per blkcg would serialize submission across devices, where
submission can wait for queue resources. Keep the per-blkg workers
until a separate design preserves per-device and stacked-I/O forward
progress.

Changes since v5:

  - Rebase onto for-7.5/block after the per-bio overhead reductions;
  - In patch 1, wait for both root_blkg to become NULL and blkg_list to
    become empty. Keep root_blkg as the policy-teardown completion marker
    across destruction batch yields. Test the conditions and wake under
    blkcg_mutex, both when destruction finishes and when the root blkg
    leaves the list. This avoids lost wakeups without explicit memory
    barriers or changing the existing destruction batching.
  - In patch 2, keep hash parameters and hash lookup implementations in
    blk-cgroup.c. Keep root and hint hits inline and export __blkg_lookup()
    as the hash fallback for modular BFQ. Use a small initial hash and
    release/acquire ordering for policy initialization and blkg->online.
    Convert iocost_monitor.py to blkg_list. Include explicit RCU
    configuration lookups and recursive annotations in this patch.
  - In patch 3, preserve root and hint fast paths for both initial and
    pinned lookups, and allow pinned lookups to find dying blkgs.
    Create and pin a missing non-root blkg for io.stat regardless of
    policy activation, including the first I/O on an unconfigured queue.
  - In patch 3, preserve CSS lifetime references even after offlining.
    Keep BFQ ancestor selection local, without replacing the bio's blkcg
    or dropping a pin used by completion accounting. Prepare the blkg
    before bfqd->lock even when a merge has no io_context, and retain
    the missing-policy guard for legacy statistics.
  - In patch 3, preserve the static-key and root fallbacks from the new
    base and check disabled policies/root bios before lazy lookups.
    Keep the creation helper's own queue locking and single-RCU live
    reference acquisition. Drop the queue-local pin before entering a
    bio-based driver's submit_bio callback, retaining the blkcg reference.
  - Drop the old patch 4 because Sashiko find this can introduce
    possible deadlock in the case: a loop device from a btrfs file format
    as another btrfs, and both loop device and the other device both
    bind to the same cgroup.

Changes since v4:

  - Rebase the series onto for-7.5/block.
  - Add the disk-rebind fix [2] as patch 1. The three patches from v4
    are now patches 2-4.

Changes since v3:

  - In patch 2, have blk_cgroup_bio_start() look up an online blkg under
    RCU and hold a temporary reference for accounting.
  - In patch 2, dm may restore bi_flags without restoring that reference,
    instead of fix this problem in dm, drop the blkg pin after
    blk-throttle for bio-based drivers. This is safe because
    blk-throttle is the only policy and blkg is not longer needed.
  - Add Nilay Shroff's and Christoph Hellwig's Reviewed-by to patch 3.

Changes since v2:

  - Rebase onto the latest for-7.4/block branch.
  - In patch 2, release BIO_BLKG_REF after bio accounting and before
    entering a bio-based driver's ->submit_bio(), instead of filtering
    the flag in dm_bio_record(). Add Nilay Shroff's Reviewed-by.
  - In patch 3, replace scoped spinlock guards with explicit
    spin_lock()/spin_unlock(), drop the redundant teardown check, and
    rely on zero-initialization for async_bios before publication, as
    suggested by Nilay Shroff and Christoph Hellwig.

Changes since v1:

  - Rebase onto the latest block-7.3 branch.
  - In patch 2, require every blkg rhashtable lookup to run inside an
    explicit RCU read-side critical section. Annotate blkg_lookup_any(),
    blkg_lookup(), and recursive wrappers with __must_hold_shared(RCU)
    so Clang thread-safety analysis verifies the contract.
  - In patch 2, exclude BIO_BLKG_REF from the flags saved by
    dm_bio_record(), since restoring an ownership bit cannot recreate
    the associated blkg reference.
  - In patch 3, use scoped spinlock guards for async_bios and annotate
    the list with __guarded_by().
  - Add Nilay Shroff's Reviewed-by to patch 1.

Changes since RFC v3:

  - Drop the RFC prefix.
  - Add Christoph Hellwig's Reviewed-by to patch 1.
  - Add Tao Cui's Reviewed-by to patch 2.
  - In patch 2, relax blkg_lookup_any()/blkg_lookup() to also allow
    q->queue_lock as an alternative to the RCU read lock.

Changes since RFC v2:

  - Drop the old patch 1 and send it separately as a bugfix for 7.3 and
    -stable, as suggested by Christoph Hellwig.
  - Rebase onto the latest for-7.3/block branch.
  - In the new patch 1, note that the remaining q->blkg_list walkers are
    cgroupfs/sysfs slow paths and can move to rhashtable iteration after
    the queue_lock-to-blkcg_mutex conversion.
  - In the new patch 1, explain the list_empty case in blkg_release(), and
    add an RCU lockdep assertion plus documentation that blkg_lookup_any()
    does not acquire a reference.

Changes since RFC v1:

  - Add patch 1 to wait for every old blkg to leave q->blkg_list before a
    shared request_queue is rebound, instead of treating root_blkg == NULL
    as completion of asynchronous blkg teardown.
  - Add patch 2 to replace the per-blkcg radix tree and lookup hint with a
    request_queue rhashtable keyed by blkcg->css.id, as suggested by
    Christoph Hellwig. Keep dying pinned blkgs in the hash until
    blkg_release() so bio-owned references remain discoverable.
  - Fold the v1 helper-only patch into patch 3, as suggested by Jan Kara
    and Christoph Hellwig, and make bio_blkcg() naturally return NULL for
    an unassociated bio.
  - Rework patch 3 so blkg_lookup_create() acquires the bio-owned
    reference, falls back to a live parent when creation or tryget fails,
    and updates bi_blkcg when the returned blkg belongs to an ancestor.
  - Make bio_blkg_lookup() lookup-only: it returns NULL unless BIO_BLKG_REF
    is already set. Use bio_blkg() in the BFQ and IOCOST merge paths which
    may need to create a blkg, while keeping blk_cgroup_bio_start() and
    completion paths lookup-only.
  - Move CSS online-reference handling into
    bio_associate_blkcg_from_css(), including fallback to the root blkcg,
    so bio_associate_blkcg() does not take a redundant reference.
  - Keep the v1 async bio punt conversion as patch 4 and document that
    async_bio_lock protects async_bios.

Validation:

  - Applying the exported patches to the declared base reproduces HEAD
    exactly. The final export refresh leaves the tested source intact.
  - Strict checkpatch reports no errors. Patch 2 retains two existing
    memory-barrier-comment warnings; patches 1 and 3 are clean.
  - LLVM builds passed, including MEMCG, cgroup writeback and modular
    BFQ with cgroup debug enabled.
  - QEMU tests covered non-root io.stat with policies off/on, parallel
    I/O from 126 cgroups across SCSI and NVMe, SCSI disk rebind while an
    old disk reference was held, and Btrfs writeback from deleted
    cgroups. All eight Btrfs checksums passed after remount; no kernel
    warnings or lockdep reports, and guest taint remained 0.

Build and runtime tests were completed during the preceding local
review, not rerun for this export refresh. Those tests do not establish
every race interleaving or stacked-I/O forward-progress property.

Tool assistance:

  Sashiko's v5 feedback and the lore discussion were checked during the
  source review. The v5 lore thread was refreshed on December 16, 2026;
  it still ends with the December 13 replies. OpenAI Codex assisted
  with the review, source changes, validation and final message/export
  refresh. Existing human sign-offs are preserved; the human submitter
  remains responsible for reviewing the result and certifying the DCO
  before posting.

Previous versions:
  - v5: https://lore.kernel.org/r/20261210160412.1005619-1-yukuai@kernel.org
  - v4: https://lore.kernel.org/r/20260920092351.2434283-1-yukuai@kernel.org
  - v3: https://lore.kernel.org/r/20260918041744.1526924-1-yukuai@kernel.org
  - v2: https://lore.kernel.org/r/cover.1789237876.git.yukuai@fygo.io
  - v1: https://lore.kernel.org/r/20260823133045.970199-1-yukuai@kernel.org
  - RFC v3:
    https://lore.kernel.org/r/20260818070641.756747-1-yukuai@kernel.org
  - RFC v2:
    https://lore.kernel.org/r/20260811064744.1139446-1-yukuai@kernel.org
  - RFC v1:
    https://lore.kernel.org/r/20260804065313.2092022-1-yukuai@kernel.org

Related series:
  [1] RFC v2 blk-cgroup: protect blkgs with blkcg_mutex
      https://lore.kernel.org/r/20260724123037.3004560-1-yukuai@kernel.org
  [2] blk-cgroup: wait for old blkgs to leave queue before disk rebind
      https://lore.kernel.org/r/20260818065823.753357-1-yukuai@kernel.org




Yu Kuai (3):
  blk-cgroup: wait for old blkgs to leave queue before disk rebind
  blk-cgroup: use a request_queue rhashtable for blkg lookup
  blk-cgroup: store blkcg in bio instead of blkg

 Documentation/admin-guide/cgroup-v2.rst |   2 +-
 block/bfq-cgroup.c                      |  22 +-
 block/bfq-iosched.c                     |  18 +-
 block/bio.c                             |  25 +-
 block/blk-cgroup-rwstat.h               |   2 +-
 block/blk-cgroup.c                      | 375 ++++++++++++++++--------
 block/blk-cgroup.h                      |  66 +++--
 block/blk-core.c                        |  17 +-
 block/blk-crypto-fallback.c             |   2 +-
 block/blk-iocost.c                      |  25 +-
 block/blk-iolatency.c                   |  17 +-
 block/blk-ioprio.c                      |   3 +-
 block/blk-throttle.c                    |   1 +
 drivers/md/bcache/request.c             |   2 +-
 drivers/md/dm.c                         |   2 +-
 drivers/md/md.c                         |   2 +-
 fs/gfs2/lops.c                          |   2 +-
 include/linux/bio.h                     |  26 +-
 include/linux/blk_types.h               |   9 +-
 include/linux/blkdev.h                  |   2 +
 include/linux/writeback.h               |   2 +-
 mm/page_io.c                            |  13 +-
 tools/cgroup/iocost_monitor.py          |  16 +-
 23 files changed, 414 insertions(+), 237 deletions(-)


base-commit: c46f7ecbbd38d8d4b908b9764c8957619ba2efc6
-- 
2.51.0
