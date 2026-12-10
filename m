Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918670;
	b=yQ7nVSi2IBcmIgcn15DClXE3RyDmjKFN7lrXARrbv5UgPV67o11GSKknVhWOniXA0gff
	 gvotBdZsVxi3qkJfevyMuiVhvl1T0IMnix/1QJQYsXKNwKcfaUz0DCH5u7WSTot1JQovD
	 /ZGCE2AH+mjHp8OiPQ+R5IZXpI2/kz/6BQU3QNiJ1ieDFOYCiRilcV8Ijq/s26nLo1Z2n
	 +1KJlpEEKPUPHQBL0hxumlmloiADjKHzBQy6zdrI4Vt83n+iiqWrvtvZF/TWGclbMbl8L
	 lh8PZSkT77RdXDA2146KLtQj2JSIVIVzHpWvnvF189qk3EmdtZUrUYkUOkiOWc3lsnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918670;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WLHgLyD0dYMFYkjsWp/uIuc1KvS/U3p924IwuNcTioM=;
	b=mkuj/Tvb+sGc4XaPqZspcOZ4td5aQtna20vKaP8v9+VCwolMBwxENOGy4eaoplEC8RLy
	 0z2f4f3l6xXuVwFwwRkwifMkX7KIdddZBbbQcNpSiNueMXtyYH+OZInldBorgIRnrNbzz
	 0wOLOMIZutgrxPl302NUvQD4CV0YOXIxJ67GuqjcKNUIrzSuQju3IUJPndG1LCiE0riTh
	 s+ekBSTxKFqwdjESCtsFxp0+x1AXyVS7l9E+uegJwXtMSWz6Wab/fCPV6BxVSK2N+iUUR
	 pYvCNyGwlVOefZFTNpolSdSuNSjuFe7njP1+UlEZpSk8kPfgm76EkmfrAe6B/SpQk3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVy8kDmZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE57606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 16:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVy8kDmZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A31C11F00A06;
	Thu, 10 Dec 2026 16:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918670;
	bh=WLHgLyD0dYMFYkjsWp/uIuc1KvS/U3p924IwuNcTioM=;
	h=From:To:Cc:Subject:Date;
	b=BVy8kDmZbWZ49EWUFnFM20kSUkZM3tnj/ZRFharR0Dfep5jH9Yyy4mRd3ReWTB6Xj
	 HMJtfQlmI0mhmucs0/vTxCqSKpheNUSo4x7TuoR6gKacMypauGiTrodm7arh8+Ip2a
	 BBN64+zdEPjuq9RQ6A8VMSshWcRVBRnRKOIBJKZM10Jz57PpUS2KvDTt0iak0Qt9qK
	 fVOg53CheSho9jiCuxEyzsytXB5rgJzWeg0kUIUhF4TjVtLx/oA2fB8mJ3zaQni8/O
	 VrG+PCi0HCOx2Gb7Cb5Y1PtqsEDu/P9S9e6qSZms2bqPcCFUsIMg4GVozJ2fjvgKAB
	 vrLvE4/gV+inQ==
From: Yu Kuai <yukuai@kernel.org>
To: Jens Axboe <axboe@kernel.dk>,
	Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>
Cc: Yu Kuai <yukuai@fygo.io>,
	linux-block@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Ming Lei <ming.lei@redhat.com>,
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
Subject: [PATCH v5 0/4] blk-cgroup: store blkcg in bio before blkcg_mutex conversion
Date: Fri, 11 Dec 2026 00:04:08 +0800
Message-ID: <20261210160412.1005619-1-yukuai@kernel.org>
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

This is v5 of the preparatory series for the blkcg_mutex conversion
proposed in the related series [1]. That conversion moves queue-local
blkg topology synchronization from q->queue_lock to q->blkcg_mutex,
which is awkward while bios directly store queue-local blkg references.

Storing a blkg also ties a bio to one request_queue. A remapped bio must
drop that reference and recreate the association for the new queue even
when no blkcg policy needs it. Dying blkgs add another complication:
they disappear from the per-blkcg lookup tree before all pinned bio
references drain.

Patch 1 fixes disk rebind to wait until all old blkgs leave q->blkg_list
before setting up new blkcg state, rather than only waiting for
q->root_blkg to be cleared.

Patch 2 makes request_queue the authoritative lookup owner. A
queue-owned rhashtable keyed by the blkcg CSS ID keeps dying blkgs
discoverable until their references drain, while q->blkg_list remains
available for ordered walks.

Patch 3 stores and pins the queue-independent blkcg CSS in each bio.
Queue-local blkgs are created lazily by policy users, then pinned until
the bio changes devices or releases its cgroup state. Completion and
accounting paths which do not create a blkg remain lookup-only.

Patch 4 moves async bio punt state from blkg to blkcg, so punting alone
does not instantiate a queue-local blkg. A temporary CSS reference
protects enqueueing against concurrent submission and completion, and
CSS teardown waits for the punt work before freeing the blkcg.

Known limitation: lookup-only accounting still skips non-root I/O if no
policy has instantiated a blkg. This can leave io.stat empty on an
unconfigured device.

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

Previous versions:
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

Yu Kuai (4):
  blk-cgroup: wait for old blkgs to leave queue before disk rebind
  blk-cgroup: use a request_queue rhashtable for blkg lookup
  blk-cgroup: store blkcg in bio instead of blkg
  blk-cgroup: move async bio punt state to blkcg

 Documentation/admin-guide/cgroup-v2.rst |   2 +-
 block/bfq-cgroup.c                      |  18 +-
 block/bfq-iosched.c                     |  19 +-
 block/bio.c                             |  25 +-
 block/blk-cgroup-fc-appid.c             |  10 +-
 block/blk-cgroup-rwstat.h               |   2 +-
 block/blk-cgroup.c                      | 384 ++++++++++++++----------
 block/blk-cgroup.h                      |  89 ++++--
 block/blk-core.c                        |  17 +-
 block/blk-crypto-fallback.c             |   2 +-
 block/blk-iocost.c                      |  12 +-
 block/blk-iolatency.c                   |  11 +-
 block/blk-ioprio.c                      |   2 +-
 block/blk-throttle.c                    |   3 +-
 block/blk-throttle.h                    |   2 +-
 drivers/md/bcache/request.c             |   2 +-
 drivers/md/dm.c                         |   2 +-
 drivers/md/md.c                         |   2 +-
 fs/gfs2/lops.c                          |   3 +-
 include/linux/bio.h                     |  26 +-
 include/linux/blk_types.h               |   9 +-
 include/linux/blkdev.h                  |   2 +
 include/linux/writeback.h               |   2 +-
 mm/page_io.c                            |  13 +-
 24 files changed, 407 insertions(+), 252 deletions(-)


base-commit: 5efde7da12992ad3b1196a9e850e0fba71fdfdda
-- 
2.51.0
