Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391170;
	b=EH8+k9fTfXCwCVeWZXRjAu+ckiASJEY/msGspEI9f/VQxYyvzPO8IHW3CZmQjtryR0Az
	 N1rpRlcthr+LEqOxVDk8CJ5RlfSwuUsk+yaaGsEY6/JHFNUHHsuVCGdHprvv2F1yCCvrk
	 L0/XCaPILaDxA4uWQftmxnpqRTaq9qqVWODK6deegbcYX9GgSP/b6L1DqkbOrT7gtpOIa
	 qDuxz5p70PLaXT73iiV3wnHAZnICqwkckQyfqK8tcyv00Q805uHSfsG5FaSXRBgR3h5iW
	 p+th+4PcNl3pkdDei9PBE7JuusDt6VgfoGnazMKmWWuHxt6Jdt2Hp5vqs4dt9Pl/DkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iTVlYXlV305j9QsyYVKZ8DczjieYGw+WI6AgEbZWOtA=;
	b=dG+m4ZcQcuA7qbvdbfH074Iiq3E8SpyTnFkjBgkPQj/YIcAeca1Dhp7yPSFE1O8CAo3b
	 sFd7l6rx26s8TYEb1pCgFoWi5jgel9hQ4fh/7/dgRurA0Ok6rJJibQt1zAyEbUm9cQko+
	 Zes+stE7uztJmJ2YnYG0XBJa/3INvt/FlCeCwJoNUNveolmUCcat5udy3KtWH8eF4fK9K
	 9tS0DyL3x8U+j4poeU4A2XHXPAjSXbAfK95/Usho12kGiNiiSXnkUyCK5JyeFBDjUVNo9
	 IkLhWTsGbqa6Po8XF6N/tEutnC/x6qFsZYlKu3lYHKDOoggdyZY90ZBrPPbGMRoQOWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMwGDOff;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BFA606A327
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 03:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMwGDOff
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7B041F01562;
	Wed, 16 Dec 2026 03:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391170;
	bh=iTVlYXlV305j9QsyYVKZ8DczjieYGw+WI6AgEbZWOtA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FMwGDOff8wNxapVnq9NARcJ8nxK703WWhqmpX+Y6v3IWBjeFKZRtqcG2nqFJxzTXG
	 hWaXT3AOfi2eSrW0JKdcYz7osphZAvyj784/jSY/XKtqinh4B55hhwztY3IVtTZJfp
	 lBzjGZJbUlfXOTTFgt8VcX+XPKsvAEtmYDFivGR6sZcTC90kP0DttHoXQ8Vwcd8ORB
	 gnbN6j+9NpP935h6JQEhCLI3CYnL2zWZKeM8X65dQED2+/icDSVBWYHAqW+Z7ye7Dp
	 MV0b/5jmBSpXk4suLrdSZJK670GDU2efxtOwLBhx2NK3N1CvhCeUlo2jnMoMZcYzSm
	 9CXUUrj4878/A==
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
Subject: [PATCH v6 3/3] blk-cgroup: store blkcg in bio instead of blkg
Date: Wed, 16 Dec 2026 11:18:55 +0800
Message-ID: <20261216031855.937946-4-yukuai@kernel.org>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261216031855.937946-1-yukuai@kernel.org>
References: <20261216031855.937946-1-yukuai@kernel.org>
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

A bio stores a queue-local blkg, so associating it requires a blkg
lookup and remapping it requires replacing that association. This
couples the bio's cgroup identity to a particular request_queue.

Store a referenced, queue-independent blkcg instead. Acquire a
queue-local blkg when accounting or a policy needs it, and track the
pin with BIO_BLKG_REF. Completion paths only look up that pinned blkg;
device changes and cgroup reassociation release the pin first.

Preserve non-root io.stat accounting even with no active policy. When
blkg acquisition falls back to an ancestor, update the stored blkcg so
later lookups find the same pinned blkg.

Drop the queue-local pin before a bio-based driver's ->submit_bio().
Only blk-throttle needs it there, and dm can restore bi_flags without
restoring the reference. Retain the blkcg association across the call.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 Documentation/admin-guide/cgroup-v2.rst |   2 +-
 block/bfq-cgroup.c                      |  20 +-
 block/bfq-iosched.c                     |  18 +-
 block/bio.c                             |  25 +--
 block/blk-cgroup.c                      | 233 ++++++++++++++++--------
 block/blk-cgroup.h                      |  32 +++-
 block/blk-core.c                        |   8 +
 block/blk-crypto-fallback.c             |   2 +-
 block/blk-iocost.c                      |  25 ++-
 block/blk-iolatency.c                   |  17 +-
 block/blk-ioprio.c                      |   3 +-
 drivers/md/bcache/request.c             |   2 +-
 drivers/md/dm.c                         |   2 +-
 drivers/md/md.c                         |   2 +-
 fs/gfs2/lops.c                          |   2 +-
 include/linux/bio.h                     |  26 +--
 include/linux/blk_types.h               |   9 +-
 include/linux/writeback.h               |   2 +-
 mm/page_io.c                            |  13 +-
 19 files changed, 281 insertions(+), 162 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 4424f9cf583e..7718cf9a9f46 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -3368,11 +3368,11 @@ incompatible.
 wbc_init_bio() binds the specified bio to its cgroup.  Depending on
 the configuration, the bio may be executed at a lower priority and if
 the writeback session is holding shared resources, e.g. a journal
 entry, may lead to priority inversion.  There is no one easy solution
 for the problem.  Filesystems can try to work around specific problem
-cases by skipping wbc_init_bio() and using bio_associate_blkg()
+cases by skipping wbc_init_bio() and using bio_associate_blkcg()
 directly.
 
 
 Deprecated v1 Core Features
 ===========================
diff --git a/block/bfq-cgroup.c b/block/bfq-cgroup.c
index 68d983411a70..170c4a5bc462 100644
--- a/block/bfq-cgroup.c
+++ b/block/bfq-cgroup.c
@@ -361,15 +361,19 @@ void bfqg_and_blkg_put(struct bfq_group *bfqg)
 	bfqg_put(bfqg);
 }
 
 void bfqg_stats_update_legacy_io(struct request_queue *q, struct request *rq)
 {
-	struct bfq_group *bfqg = blkg_to_bfqg(rq->bio->bi_blkg ?: q->root_blkg);
+	struct blkcg_gq *blkg = bio_blkg_lookup(rq->bio) ?: q->root_blkg;
+	struct bfq_group *bfqg;
 
-	if (!bfqg)
+	if (!blkg)
 		return;
 
+	bfqg = blkg_to_bfqg(blkg);
+	if (!bfqg)
+		return;
 	blkg_rwstat_add(&bfqg->stats.bytes, rq->cmd_flags, blk_rq_bytes(rq));
 	blkg_rwstat_add(&bfqg->stats.ios, rq->cmd_flags, 1);
 }
 
 /* @stats = 0 */
@@ -604,27 +608,25 @@ static void bfq_link_bfqg(struct bfq_data *bfqd, struct bfq_group *bfqg)
 	}
 }
 
 struct bfq_group *bfq_bio_bfqg(struct bfq_data *bfqd, struct bio *bio)
 {
-	struct blkcg_gq *blkg = bio->bi_blkg;
+	struct blkcg_gq *blkg = bio_blkg_lookup(bio);
 	struct bfq_group *bfqg;
 
 	while (blkg) {
-		if (!data_race(blkg->online)) {
+		if (!READ_ONCE(blkg->online)) {
 			blkg = blkg->parent;
 			continue;
 		}
+
 		bfqg = blkg_to_bfqg(blkg);
-		if (bfqg->pd.online) {
-			bio_associate_blkg_from_css(bio, &blkg->blkcg->css);
+		if (bfqg && bfqg->pd.online)
 			return bfqg;
-		}
 		blkg = blkg->parent;
 	}
-	bio_associate_blkg_from_css(bio,
-				&bfqg_to_blkg(bfqd->root_group)->blkcg->css);
+
 	return bfqd->root_group;
 }
 
 /**
  * bfq_bfqq_move - migrate @bfqq to @bfqg.
diff --git a/block/bfq-iosched.c b/block/bfq-iosched.c
index b21ddba30df1..c9d5e74d3547 100644
--- a/block/bfq-iosched.c
+++ b/block/bfq-iosched.c
@@ -126,10 +126,11 @@
 
 #include <trace/events/block.h>
 
 #include "elevator.h"
 #include "blk.h"
+#include "blk-cgroup.h"
 #include "blk-mq.h"
 #include "blk-mq-sched.h"
 #include "bfq-iosched.h"
 #include "blk-wbt.h"
 
@@ -2450,19 +2451,19 @@ static bool bfq_bio_merge(struct request_queue *q, struct bio *bio,
 	struct bfq_data *bfqd = q->elevator->elevator_data;
 	struct bfq_io_cq *bic = bfq_bic_lookup(q);
 	struct request *free = NULL;
 	bool ret;
 
+#ifdef CONFIG_BFQ_GROUP_IOSCHED
+	/* blkg creation takes q->queue_lock, so do it before bfqd->lock. */
+	bio_blkg(bio);
+#endif
+
 	spin_lock_irq(&bfqd->lock);
 
 	if (bic) {
-		/*
-		 * Make sure cgroup info is uptodate for current process before
-		 * considering the merge.
-		 */
 		bfq_bic_update_cgroup(bic, bio);
-
 		bfqd->bio_bfqq = bic_to_bfqq(bic, op_is_sync(bio->bi_opf),
 					     bfq_actuator_index(bfqd, bio));
 	} else {
 		bfqd->bio_bfqq = NULL;
 	}
@@ -6243,10 +6244,17 @@ static void bfq_insert_request(struct blk_mq_hw_ctx *hctx, struct request *rq,
 	bool idle_timer_disabled = false;
 	blk_opf_t cmd_flags;
 	LIST_HEAD(free);
 
 #ifdef CONFIG_BFQ_GROUP_IOSCHED
+	/*
+	 * Pin the blkg used to look up bfqg.  If this is the first IO for
+	 * the blkcg on this queue, create the bfqg before holding bfqd->lock.
+	 */
+	if (rq->bio && !bio_flagged(rq->bio, BIO_BLKG_REF))
+		bio_blkg(rq->bio);
+
 	if (!cgroup_subsys_on_dfl(io_cgrp_subsys) && rq->bio)
 		bfqg_stats_update_legacy_io(q, rq);
 #endif
 	spin_lock_irq(&bfqd->lock);
 	bfqq = bfq_init_rq(rq);
diff --git a/block/bio.c b/block/bio.c
index b0fcc69de653..818219048887 100644
--- a/block/bio.c
+++ b/block/bio.c
@@ -177,16 +177,11 @@ static inline gfp_t try_alloc_gfp(gfp_t gfp)
 		__GFP_NOMEMALLOC | __GFP_NORETRY | __GFP_NOWARN;
 }
 
 void bio_uninit(struct bio *bio)
 {
-#ifdef CONFIG_BLK_CGROUP
-	if (bio->bi_blkg) {
-		blkg_put(bio->bi_blkg);
-		bio->bi_blkg = NULL;
-	}
-#endif
+	bio_clear_blkcg(bio);
 	if (bio_integrity(bio))
 		bio_integrity_free(bio);
 
 	bio_crypt_free_ctx(bio);
 }
@@ -231,14 +226,14 @@ void bio_init(struct bio *bio, struct block_device *bdev, struct bio_vec *table,
 	bio->bi_iter.bi_idx = 0;
 	bio->bi_iter.bi_offset = 0;
 	bio->bi_end_io = NULL;
 	bio->bi_private = NULL;
 #ifdef CONFIG_BLK_CGROUP
-	bio->bi_blkg = NULL;
+	bio->bi_blkcg = NULL;
 	bio->issue_time_ns = 0;
 	if (bdev)
-		bio_associate_blkg(bio);
+		bio_associate_blkcg(bio);
 #ifdef CONFIG_BLK_CGROUP_IOCOST
 	bio->bi_iocost_cost = 0;
 #endif
 #endif
 #ifdef CONFIG_BLK_INLINE_ENCRYPTION
@@ -279,11 +274,11 @@ void bio_reset(struct bio *bio, struct block_device *bdev, blk_opf_t opf)
 	memset(bio, 0, BIO_RESET_BYTES);
 	atomic_set(&bio->__bi_remaining, 1);
 	bio->bi_io_vec = bv;
 	bio->bi_bdev = bdev;
 	if (bio->bi_bdev)
-		bio_associate_blkg(bio);
+		bio_associate_blkcg(bio);
 	bio->bi_opf = opf;
 }
 EXPORT_SYMBOL(bio_reset);
 
 /**
@@ -328,12 +323,13 @@ EXPORT_SYMBOL_GPL(bio_reuse);
  * Prepare @bio to be resubmitted to retry the original operation.
  * The caller must reset bio->bi_iter to the original state.
  */
 void bio_prepare_reissue(struct bio *bio, struct block_device *bdev)
 {
+	bio_put_blkg_ref(bio);
 	bio->bi_bdev = bdev;
-	bio_associate_blkg(bio);
+	bio_associate_blkcg(bio);
 	bio->bi_flags &=
 		(BIO_PAGE_PINNED | BIO_CLONED | BIO_QUIET | BIO_REFFED);
 	bio->bi_status = BLK_STS_OK;
 	bio->bi_bvec_gap_bit = 0;
 	atomic_set(&bio->__bi_remaining, 1);
@@ -889,11 +885,11 @@ static int __bio_clone(struct bio *bio, struct bio *bio_src, gfp_t gfp)
 
 	if (bio->bi_bdev) {
 		if (bio->bi_bdev == bio_src->bi_bdev &&
 		    bio_flagged(bio_src, BIO_REMAPPED))
 			bio_set_flag(bio, BIO_REMAPPED);
-		bio_clone_blkg_association(bio, bio_src);
+		bio_clone_blkcg_association(bio, bio_src);
 	}
 
 	if (bio_crypt_clone(bio, bio_src, gfp) < 0)
 		return -ENOMEM;
 	if (bio_integrity(bio_src) &&
@@ -1888,21 +1884,16 @@ void bio_endio(struct bio *bio)
 	if (bio->bi_end_io == bio_chain_endio) {
 		bio = __bio_chain_endio(bio);
 		goto again;
 	}
 
-#ifdef CONFIG_BLK_CGROUP
 	/*
 	 * Release cgroup info.  We shouldn't have to do this here, but quite
 	 * a few callers of bio_init fail to call bio_uninit, so we cover up
 	 * for that here at least for now.
 	 */
-	if (bio->bi_blkg) {
-		blkg_put(bio->bi_blkg);
-		bio->bi_blkg = NULL;
-	}
-#endif
+	bio_clear_blkcg(bio);
 
 	if (bio_flagged(bio, BIO_COMPLETE_IN_TASK) && bio_in_atomic())
 		__bio_complete_in_task(bio);
 	else if (bio->bi_end_io)
 		bio->bi_end_io(bio);
diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index cfdd7e491adf..12cfce7afb43 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -311,11 +311,11 @@ static void blkg_async_bio_workfn(struct work_struct *work)
  * cgroup.  Use this helper instead of submit_bio to punt the actual issuing to
  * a dedicated per-blkcg work item to avoid such priority inversions.
  */
 void blkcg_punt_bio_submit(struct bio *bio)
 {
-	struct blkcg_gq *blkg = bio->bi_blkg;
+	struct blkcg_gq *blkg = bio_blkg(bio);
 
 	if (blkg && blkg->parent) {
 		/*
 		 * Once it is on the list, a run which is under way can submit
 		 * @bio, and its reference goes when it completes.
@@ -325,11 +325,11 @@ void blkcg_punt_bio_submit(struct bio *bio)
 		bio_list_add(&blkg->async_bios, bio);
 		spin_unlock(&blkg->async_bio_lock);
 		queue_work(blkcg_punt_bio_wq, &blkg->async_bio_work);
 		blkg_put(blkg);
 	} else {
-		/* never bounce for the root cgroup */
+		/* Never bounce if there is no non-root blkg to queue on. */
 		submit_bio(bio);
 	}
 }
 EXPORT_SYMBOL_GPL(blkcg_punt_bio_submit);
 
@@ -354,14 +354,18 @@ subsys_initcall(blkcg_punt_bio_init);
  * or %NULL otherwise. Callers are expected to either handle %NULL or know
  * association has been done prior to calling this.
  */
 struct cgroup_subsys_state *bio_blkcg_css(struct bio *bio)
 {
+	struct blkcg *blkcg;
+
 	if (!bio)
 		return NULL;
-	if (bio->bi_blkg)
-		return &bio->bi_blkg->blkcg->css;
+
+	blkcg = bio_blkcg(bio);
+	if (blkcg)
+		return &blkcg->css;
 	if (bio->bi_bdev && !blk_op_is_passthrough(bio->bi_opf))
 		return blkcg_root_css;
 	return NULL;
 }
 EXPORT_SYMBOL_GPL(bio_blkcg_css);
@@ -2175,125 +2179,195 @@ static noinline void blkg_update_hint(struct blkcg_gq *blkg)
 		WRITE_ONCE(blkcg->blkg_hint_jiffies, jiffies);
 	}
 	spin_unlock_irqrestore(&blkg->q->queue_lock, flags);
 }
 
+/*
+ * Return the blkg pinned by @bio through BIO_BLKG_REF.  The returned blkg is
+ * already owned by @bio and no extra reference is acquired.
+ */
+static struct blkcg_gq *bio_pinned_blkg(struct bio *bio)
+{
+	struct request_queue *q = bdev_get_queue(bio->bi_bdev);
+	struct blkcg *blkcg = bio_blkcg(bio);
+	struct blkcg_gq *blkg;
+
+	rcu_read_lock();
+	if (blkcg == &blkcg_root)
+		blkg = READ_ONCE(q->root_blkg);
+	else
+		blkg = rcu_dereference(blkcg->blkg_hint);
+	if (!blkg || blkg->q != q)
+		blkg = blkg_lookup_any(blkcg, q);
+	rcu_read_unlock();
+
+	WARN_ON_ONCE(!blkg);
+	return blkg;
+}
+
+static void bio_set_blkg_ref(struct bio *bio, struct blkcg_gq *blkg)
+{
+	if (bio_blkcg(bio) != blkg->blkcg) {
+		css_get(&blkg->blkcg->css);
+		bio_clear_blkcg(bio);
+		bio->bi_blkcg = blkg->blkcg;
+	}
+	bio_set_flag(bio, BIO_BLKG_REF);
+}
+
 /**
- * blkg_tryget_closest - try and get a blkg ref on the closest blkg
+ * bio_blkg_lookup - look up a blkg associated with a bio
  * @bio: target bio
- * @blkcg: target blkcg
  *
- * Look up (or create) the blkg for (@blkcg, @bio) and take a live reference on
- * it or the closest live ancestor.  Must be called under rcu_read_lock().
- * Returns the blkg that it ended up taking a reference on or %NULL.
+ * Return the blkg already pinned by @bio, or %NULL if @bio doesn't own a blkg
+ * reference.  Call bio_blkg() instead when a missing blkg should be created.
  */
-static __always_inline struct blkcg_gq *
-blkg_tryget_closest(struct bio *bio, struct blkcg *blkcg)
-	__must_hold_shared(RCU)
+struct blkcg_gq *bio_blkg_lookup(struct bio *bio)
 {
-	struct request_queue *q = bio->bi_bdev->bd_queue;
+	if (!bio_flagged(bio, BIO_BLKG_REF))
+		return NULL;
+	return bio_pinned_blkg(bio);
+}
+EXPORT_SYMBOL_GPL(bio_blkg_lookup);
+
+/**
+ * bio_put_blkg_ref - drop the blkg reference pinned by a bio
+ * @bio: target bio
+ *
+ * Drop the bio-owned blkg reference acquired by bio_blkg(), if any.
+ */
+void bio_put_blkg_ref(struct bio *bio)
+{
+	if (bio_flagged(bio, BIO_BLKG_REF)) {
+		struct blkcg_gq *blkg = bio_pinned_blkg(bio);
+
+		if (blkg)
+			blkg_put(blkg);
+		bio_clear_flag(bio, BIO_BLKG_REF);
+	}
+}
+EXPORT_SYMBOL_GPL(bio_put_blkg_ref);
+
+/**
+ * bio_blkg - look up the blkg associated with a bio
+ * @bio: target bio
+ *
+ * Look up the queue-local blkg for @bio's current device and blkcg.  If this
+ * is the first accounting or policy use of @bio, create the missing hierarchy if
+ * necessary, pin the closest available blkg, and update @bio's blkcg
+ * association if allocation falls back to an ancestor. Unassociated bios
+ * use the root blkg without taking a reference.
+ */
+struct blkcg_gq *bio_blkg(struct bio *bio)
+{
+	struct blkcg *blkcg = bio_blkcg(bio);
+	struct gendisk *disk;
+	struct request_queue *q;
 	struct blkcg_gq *blkg;
 
+	if (!bio->bi_bdev)
+		return NULL;
+
+	disk = bio->bi_bdev->bd_disk;
+	q = disk->queue;
+	if (!blkcg)
+		return q->root_blkg;
+
+	if (bio_flagged(bio, BIO_BLKG_REF))
+		return bio_pinned_blkg(bio);
+
+	rcu_read_lock();
 	blkg = blkg_lookup(blkcg, q);
-	if (unlikely(!blkg)) {
-		if (blkcg == &blkcg_root)
-			return NULL;
-		blkg = blkg_lookup_create(blkcg, bio->bi_bdev->bd_disk);
-	} else if (blkcg != &blkcg_root &&
-		   unlikely(blkg != rcu_access_pointer(blkcg->blkg_hint))) {
+	if (unlikely(!blkg) && blkcg != &blkcg_root)
+		blkg = blkg_lookup_create(blkcg, disk);
+	else if (blkg && blkcg != &blkcg_root &&
+		 unlikely(blkg != rcu_access_pointer(blkcg->blkg_hint)))
 		blkg_update_hint(blkg);
-	}
 	while (blkg && !percpu_ref_tryget_live_rcu(&blkg->refcnt))
 		blkg = blkg->parent;
+	rcu_read_unlock();
 
+	if (blkg)
+		bio_set_blkg_ref(bio, blkg);
 	return blkg;
 }
+EXPORT_SYMBOL_GPL(bio_blkg);
 
 /**
- * bio_associate_blkg_from_css - associate a bio with a specified css
+ * bio_associate_blkcg_from_css - associate a bio with a specified css
  * @bio: target bio
  * @css: target css (%NULL means the root blkcg)
  *
- * Associate @bio with the blkg found by combining the css's blkg and the
- * request_queue of the @bio.  An association failure is handled by walking up
- * the blkg tree.  Therefore, the blkg associated can be anything between @blkg
- * and q->root_blkg.  This situation only happens when a cgroup is dying and
- * then the remaining bios will spill to the closest alive blkg.
+ * Associate @bio with the blkcg found from @css.  The queue-local blkg is
+ * created and pinned by bio_blkg() when blkcg policies need it.  If @css
+ * can't be referenced, associate @bio with the root blkcg instead.
  *
- * Does nothing while blkcg_active_key is disabled (no non-root blkcg has been
- * created yet), leaving bio->bi_blkg %NULL to stand for root_blkg.  Once
- * active, a reference is taken on the blkg and released when @bio is freed.
+ * Does nothing while blkcg_active_key is disabled, leaving an unassociated
+ * bio to use the root blkg. Otherwise, a reference is taken on the blkcg
+ * and released when @bio is freed.
  */
-void bio_associate_blkg_from_css(struct bio *bio,
-				 struct cgroup_subsys_state *css)
+void bio_associate_blkcg_from_css(struct bio *bio,
+				  struct cgroup_subsys_state *css)
 {
-	struct blkcg_gq *old_blkg;
 	struct blkcg *blkcg;
 
 	if (!static_branch_likely(&blkcg_active_key))
 		return;
+	if (css && bio_blkcg(bio) == css_to_blkcg(css))
+		return;
 
-	old_blkg = bio->bi_blkg;
-	blkcg = css ? css_to_blkcg(css) : &blkcg_root;
+	if (!css || !css_tryget(css)) {
+		css = &blkcg_root.css;
+		css_get(css);
+	}
 
-	rcu_read_lock();
-	bio->bi_blkg = blkg_tryget_closest(bio, blkcg);
-	rcu_read_unlock();
+	blkcg = css_to_blkcg(css);
+	if (bio_blkcg(bio) == blkcg) {
+		css_put(css);
+		return;
+	}
 
-	/* @old_blkg may be the only thing which pins @css */
-	if (old_blkg)
-		blkg_put(old_blkg);
+	bio_clear_blkcg(bio);
+	bio->bi_blkcg = blkcg;
 }
-EXPORT_SYMBOL_GPL(bio_associate_blkg_from_css);
+EXPORT_SYMBOL_GPL(bio_associate_blkcg_from_css);
 
 /**
- * bio_associate_blkg - associate a bio with a blkg
+ * bio_associate_blkcg - associate a bio with a blkcg
  * @bio: target bio
  *
- * Associate @bio with the blkg found from the bio's css and request_queue.
- * If one is not found, blkg_lookup_create() creates the blkg.  If a blkg is
- * already associated, the css is reused and association redone as the
- * request_queue may have changed.
+ * Associate @bio with the blkcg found from the bio's css.  If a blkcg is
+ * already associated, keep it as blkcg association is not queue-local.
  */
-void bio_associate_blkg(struct bio *bio)
+void bio_associate_blkcg(struct bio *bio)
 {
 	if (!static_branch_likely(&blkcg_active_key) ||
 	    blk_op_is_passthrough(bio->bi_opf))
 		return;
 
-	if (unlikely(bio->bi_blkg)) {
-		bio_associate_blkg_from_css(bio, bio_blkcg_css(bio));
-	} else {
-		struct blkcg *blkcg;
+	if (bio_blkcg(bio))
+		return;
 
-		rcu_read_lock();
-		blkcg = css_to_blkcg(blkcg_css());
-		if (blkcg != &blkcg_root && unlikely(css_is_dying(&blkcg->css)))
-			blkcg = &blkcg_root;
-		bio->bi_blkg = blkg_tryget_closest(bio, blkcg);
-		rcu_read_unlock();
-	}
+	rcu_read_lock();
+	bio_associate_blkcg_from_css(bio, blkcg_css());
+	rcu_read_unlock();
 }
-EXPORT_SYMBOL_GPL(bio_associate_blkg);
+EXPORT_SYMBOL_GPL(bio_associate_blkcg);
 
 /**
- * bio_clone_blkg_association - clone blkg association from src to dst bio
+ * bio_clone_blkcg_association - clone blkcg association from src to dst bio
  * @dst: destination bio
  * @src: source bio
  */
-void bio_clone_blkg_association(struct bio *dst, struct bio *src)
+void bio_clone_blkcg_association(struct bio *dst, struct bio *src)
 {
-	struct cgroup_subsys_state *css;
-
-	if (!static_branch_likely(&blkcg_active_key))
-		return;
+	struct cgroup_subsys_state *css = bio_blkcg_css(src);
 
-	css = bio_blkcg_css(src);
 	if (css)
-		bio_associate_blkg_from_css(dst, css);
+		bio_associate_blkcg_from_css(dst, css);
 }
-EXPORT_SYMBOL_GPL(bio_clone_blkg_association);
+EXPORT_SYMBOL_GPL(bio_clone_blkcg_association);
 
 static int blk_cgroup_io_type(struct bio *bio)
 {
 	if (op_is_discard(bio->bi_opf))
 		return BLKG_IOSTAT_DISCARD;
@@ -2302,29 +2376,30 @@ static int blk_cgroup_io_type(struct bio *bio)
 	return BLKG_IOSTAT_READ;
 }
 
 void blk_cgroup_bio_start(struct bio *bio)
 {
-	struct blkcg *blkcg;
-	int rwd, cpu;
+	struct blkcg *blkcg = bio_blkcg(bio);
+	struct blkcg_gq *blkg;
+	int rwd = blk_cgroup_io_type(bio), cpu;
 	struct blkg_iostat_set *bis;
 	unsigned long flags;
 
-	/* %NULL bi_blkg is root, whose stats come from system-wide IO stats */
-	if (!bio->bi_blkg || !cgroup_subsys_on_dfl(io_cgrp_subsys))
-		return;
-
-	blkcg = bio->bi_blkg->blkcg;
-
 	/* Root-level stats are sourced from system-wide IO stats */
-	if (!cgroup_parent(blkcg->css.cgroup))
+	if (!blkcg || blkcg == &blkcg_root ||
+	    !cgroup_subsys_on_dfl(io_cgrp_subsys))
 		return;
 
-	rwd = blk_cgroup_io_type(bio);
+	blkg = bio_blkg(bio);
+	if (!blkg)
+		return;
+	blkcg = blkg->blkcg;
+	if (blkcg == &blkcg_root)
+		return;
 
 	cpu = get_cpu();
-	bis = per_cpu_ptr(bio->bi_blkg->iostat_cpu, cpu);
+	bis = per_cpu_ptr(blkg->iostat_cpu, cpu);
 	flags = u64_stats_update_begin_irqsave(&bis->sync);
 
 	/*
 	 * If the bio is flagged with BIO_CGROUP_ACCT it means this is a split
 	 * bio and we would have already accounted for the size of the bio.
diff --git a/block/blk-cgroup.h b/block/blk-cgroup.h
index 91f97931c10a..03d48f5a0d41 100644
--- a/block/blk-cgroup.h
+++ b/block/blk-cgroup.h
@@ -124,10 +124,15 @@ struct blkcg {
 static inline struct blkcg *css_to_blkcg(struct cgroup_subsys_state *css)
 {
 	return css ? container_of(css, struct blkcg, css) : NULL;
 }
 
+static inline struct blkcg *bio_blkcg(struct bio *bio)
+{
+	return bio->bi_blkcg;
+}
+
 /*
  * A blkcg_gq (blkg) is association between a block cgroup (blkcg) and a
  * request_queue (q).  This is used by blkcg policies which need to track
  * information per blkcg - q pair.
  *
@@ -268,10 +273,13 @@ static inline struct blkcg_gq *blkg_lookup(struct blkcg *blkcg,
 		return READ_ONCE(blkg->online) ? blkg : NULL;
 
 	return __blkg_lookup(blkcg, q);
 }
 
+struct blkcg_gq *bio_blkg_lookup(struct bio *bio);
+struct blkcg_gq *bio_blkg(struct bio *bio);
+
 /**
  * blkg_to_pd - get policy private data
  * @blkg: blkg of interest
  * @pol: policy of interest
  *
@@ -335,10 +343,22 @@ static inline bool blkg_tryget(struct blkcg_gq *blkg)
 static inline void blkg_put(struct blkcg_gq *blkg)
 {
 	percpu_ref_put(&blkg->refcnt);
 }
 
+static inline void bio_clear_blkcg(struct bio *bio)
+{
+	struct blkcg *blkcg = bio_blkcg(bio);
+
+	bio_put_blkg_ref(bio);
+
+	if (blkcg) {
+		css_put(&blkcg->css);
+		bio->bi_blkcg = NULL;
+	}
+}
+
 /**
  * blkg_for_each_descendant_pre - pre-order walk of a blkg's descendants
  * @d_blkg: loop cursor pointing to the current descendant
  * @pos_css: used for iteration
  * @p_blkg: target blkg to walk descendants of
@@ -457,16 +477,10 @@ static inline void blkcg_clear_delay(struct blkcg_gq *blkg)
 	/* We only want 1 person clearing the congestion count for this blkg. */
 	if (old && atomic_try_cmpxchg(&blkg->use_delay, &old, 0))
 		blkcg_dec_congestion_count(blkg->blkcg);
 }
 
-/* %NULL ->bi_blkg stands for the root blkg, see blkcg_active_key */
-static inline struct blkcg_gq *bio_blkg(struct bio *bio)
-{
-	return bio->bi_blkg ?: bdev_get_queue(bio->bi_bdev)->root_blkg;
-}
-
 /**
  * blk_cgroup_mergeable - Determine whether to allow or disallow merges
  * @rq: request to merge into
  * @bio: bio to merge
  *
@@ -474,11 +488,11 @@ static inline struct blkcg_gq *bio_blkg(struct bio *bio)
  * match. The latter is necessary as we don't want to throttle e.g. a metadata
  * update because it happens to be next to a regular IO.
  */
 static inline bool blk_cgroup_mergeable(struct request *rq, struct bio *bio)
 {
-	return rq->bio->bi_blkg == bio->bi_blkg &&
+	return bio_blkcg(rq->bio) == bio_blkcg(bio) &&
 		bio_issue_as_root_blkg(rq->bio) == bio_issue_as_root_blkg(bio);
 }
 
 static inline bool blkcg_policy_enabled(struct request_queue *q,
 				const struct blkcg_policy *pol)
@@ -500,10 +514,13 @@ struct blkcg_policy {
 };
 
 struct blkcg {
 };
 
+static inline struct blkcg *bio_blkcg(struct bio *bio) { return NULL; }
+static inline struct blkcg_gq *bio_blkg_lookup(struct bio *bio) { return NULL; }
+static inline struct blkcg_gq *bio_blkg(struct bio *bio) { return NULL; }
 static inline struct blkcg_gq *blkg_lookup(struct blkcg *blkcg, void *key) { return NULL; }
 static inline int blkg_init_queue(struct request_queue *q) { return 0; }
 static inline void blkg_exit_queue(struct request_queue *q) { }
 static inline int blkcg_init_disk(struct gendisk *disk) { return 0; }
 static inline void blkcg_exit_disk(struct gendisk *disk) { }
@@ -517,10 +534,11 @@ static inline void blkcg_deactivate_policy(struct gendisk *disk,
 static inline struct blkg_policy_data *blkg_to_pd(struct blkcg_gq *blkg,
 						  const struct blkcg_policy *pol) { return NULL; }
 static inline struct blkcg_gq *pd_to_blkg(struct blkg_policy_data *pd) { return NULL; }
 static inline void blkg_get(struct blkcg_gq *blkg) { }
 static inline void blkg_put(struct blkcg_gq *blkg) { }
+static inline void bio_clear_blkcg(struct bio *bio) { }
 static inline void blk_cgroup_bio_start(struct bio *bio) { }
 static inline bool blk_cgroup_mergeable(struct request *rq, struct bio *bio) { return true; }
 
 #define blk_queue_for_each_rl(rl, q)	\
 	for ((rl) = &(q)->root_rl; (rl); (rl) = NULL)
diff --git a/block/blk-core.c b/block/blk-core.c
index 2d6629f6d879..0ce654fe7562 100644
--- a/block/blk-core.c
+++ b/block/blk-core.c
@@ -771,10 +771,18 @@ void submit_bio_noacct_nocheck(struct bio *bio, bool split)
 	if (unlikely(blk_error_inject(bio)))
 		return;
 
 	blk_cgroup_bio_start(bio);
 
+	/*
+	 * Bio-based queues only support blk-throttle, which is done with the
+	 * blkg by now. Release the pin before the driver sees the bio, since dm
+	 * may save and restore bi_flags without restoring the blkg reference.
+	 */
+	if (bdev_test_flag(bio->bi_bdev, BD_HAS_SUBMIT_BIO))
+		bio_put_blkg_ref(bio);
+
 	if (!bio_flagged(bio, BIO_TRACE_COMPLETION)) {
 		trace_block_bio_queue(bio);
 		/*
 		 * Now that enqueuing has been traced, we need to trace
 		 * completion as well.
diff --git a/block/blk-crypto-fallback.c b/block/blk-crypto-fallback.c
index be6aee3d1e9d..aff43fc8df96 100644
--- a/block/blk-crypto-fallback.c
+++ b/block/blk-crypto-fallback.c
@@ -187,11 +187,11 @@ static struct bio *blk_crypto_alloc_enc_bio(struct bio *bio_src,
 	bio->bi_end_io		= blk_crypto_fallback_encrypt_endio;
 	bio->bi_ioprio		= bio_src->bi_ioprio;
 	bio->bi_write_hint	= bio_src->bi_write_hint;
 	bio->bi_write_stream	= bio_src->bi_write_stream;
 	bio->bi_iter.bi_sector	= bio_src->bi_iter.bi_sector;
-	bio_clone_blkg_association(bio, bio_src);
+	bio_clone_blkcg_association(bio, bio_src);
 
 	/*
 	 * Move page array up in the allocated memory for the bio vecs as far as
 	 * possible so that we can start filling biovecs from the beginning
 	 * without overwriting the temporary page array.
diff --git a/block/blk-iocost.c b/block/blk-iocost.c
index 1c1025157d8e..535ee0ab3f31 100644
--- a/block/blk-iocost.c
+++ b/block/blk-iocost.c
@@ -2768,22 +2768,25 @@ iocg_handle_over_budget(struct rq_qos *rqos, struct ioc_gq *iocg,
 	return action_wait;
 }
 
 static void ioc_rqos_throttle(struct rq_qos *rqos, struct bio *bio)
 {
-	struct blkcg_gq *blkg = bio->bi_blkg;
 	struct ioc *ioc = rqos_to_ioc(rqos);
-	struct ioc_gq *iocg = blkg_to_iocg(blkg);
+	struct ioc_gq *iocg;
 	struct ioc_now now;
 	struct iocg_wait wait;
 	u64 abs_cost, cost, vtime;
 	bool use_debt, ioc_locked;
 	enum over_budget_action action;
 	unsigned long flags;
 
 	/* bypass IOs if disabled, still initializing, or for root cgroup */
-	if (!ioc->enabled || !iocg || !iocg->level)
+	if (!ioc->enabled || !bio_blkcg(bio) || bio_blkcg(bio) == &blkcg_root)
+		return;
+
+	iocg = blkg_to_iocg(bio_blkg(bio));
+	if (!iocg || !iocg->level)
 		return;
 
 	/* calculate the absolute vtime cost */
 	abs_cost = calc_vtime_cost(bio, iocg, false);
 	if (!abs_cost)
@@ -2860,19 +2863,23 @@ static void ioc_rqos_throttle(struct rq_qos *rqos, struct bio *bio)
 }
 
 static void ioc_rqos_merge(struct rq_qos *rqos, struct request *rq,
 			   struct bio *bio)
 {
-	struct ioc_gq *iocg = blkg_to_iocg(bio->bi_blkg);
+	struct ioc_gq *iocg;
 	struct ioc *ioc = rqos_to_ioc(rqos);
 	sector_t bio_end = bio_end_sector(bio);
 	struct ioc_now now;
 	u64 vtime, abs_cost, cost;
 	unsigned long flags;
 
 	/* bypass if disabled, still initializing, or for root cgroup */
-	if (!ioc->enabled || !iocg || !iocg->level)
+	if (!ioc->enabled || !bio_blkcg(bio) || bio_blkcg(bio) == &blkcg_root)
+		return;
+
+	iocg = blkg_to_iocg(bio_blkg(bio));
+	if (!iocg || !iocg->level)
 		return;
 
 	abs_cost = calc_vtime_cost(bio, iocg, true);
 	if (!abs_cost)
 		return;
@@ -2918,13 +2925,17 @@ static void ioc_rqos_merge(struct rq_qos *rqos, struct request *rq,
 	spin_unlock_irqrestore(&ioc->lock, flags);
 }
 
 static void ioc_rqos_done_bio(struct rq_qos *rqos, struct bio *bio)
 {
-	struct ioc_gq *iocg = blkg_to_iocg(bio->bi_blkg);
+	struct ioc_gq *iocg;
+
+	if (!bio->bi_iocost_cost)
+		return;
 
-	if (iocg && bio->bi_iocost_cost)
+	iocg = blkg_to_iocg(bio_blkg_lookup(bio));
+	if (iocg)
 		atomic64_add(bio->bi_iocost_cost, &iocg->done_vtime);
 }
 
 static void ioc_rqos_done(struct rq_qos *rqos, struct request *rq)
 {
diff --git a/block/blk-iolatency.c b/block/blk-iolatency.c
index a3bd153c67be..6e8d463b5ae9 100644
--- a/block/blk-iolatency.c
+++ b/block/blk-iolatency.c
@@ -461,16 +461,18 @@ static void check_scale_change(struct iolatency_grp *iolat)
 }
 
 static void blkcg_iolatency_throttle(struct rq_qos *rqos, struct bio *bio)
 {
 	struct blk_iolatency *blkiolat = BLKIOLATENCY(rqos);
-	struct blkcg_gq *blkg = bio->bi_blkg;
+	struct blkcg_gq *blkg;
 	bool issue_as_root = bio_issue_as_root_blkg(bio);
 
-	if (!blkiolat->enabled)
+	if (!blkiolat->enabled || !bio_blkcg(bio) ||
+	    bio_blkcg(bio) == &blkcg_root)
 		return;
 
+	blkg = bio_blkg(bio);
 	while (blkg && blkg->parent) {
 		struct iolatency_grp *iolat = blkg_to_lat(blkg);
 		if (!iolat) {
 			blkg = blkg->parent;
 			continue;
@@ -588,19 +590,20 @@ static void blkcg_iolatency_done_bio(struct rq_qos *rqos, struct bio *bio)
 	u64 window_start;
 	u64 now;
 	bool issue_as_root = bio_issue_as_root_blkg(bio);
 	int inflight = 0;
 
-	blkg = bio->bi_blkg;
-	if (!blkg || !bio_flagged(bio, BIO_QOS_THROTTLED))
+	if (!bio_flagged(bio, BIO_QOS_THROTTLED) ||
+	    !BLKIOLATENCY(rqos)->enabled)
 		return;
 
-	iolat = blkg_to_lat(bio->bi_blkg);
-	if (!iolat)
+	blkg = bio_blkg_lookup(bio);
+	if (!blkg)
 		return;
 
-	if (!iolat->blkiolat->enabled)
+	iolat = blkg_to_lat(blkg);
+	if (!iolat)
 		return;
 
 	now = blk_time_get_ns();
 	while (blkg && blkg->parent) {
 		iolat = blkg_to_lat(blkg);
diff --git a/block/blk-ioprio.c b/block/blk-ioprio.c
index 65dcc7e18e36..b0ba48eabbb7 100644
--- a/block/blk-ioprio.c
+++ b/block/blk-ioprio.c
@@ -137,12 +137,11 @@ static struct blkcg_policy ioprio_policy = {
 };
 
 void blkcg_set_ioprio(struct bio *bio)
 {
 	struct ioprio_blkcg *blkcg =
-		blkcg_to_ioprio_blkcg(bio->bi_blkg ? bio->bi_blkg->blkcg :
-						     &blkcg_root);
+		blkcg_to_ioprio_blkcg(bio_blkcg(bio) ?: &blkcg_root);
 	u16 prio;
 
 	if (!blkcg || blkcg->prio_policy == POLICY_NO_CHANGE)
 		return;
 
diff --git a/drivers/md/bcache/request.c b/drivers/md/bcache/request.c
index 3fa3b13a410f..c0f945b8d941 100644
--- a/drivers/md/bcache/request.c
+++ b/drivers/md/bcache/request.c
@@ -846,11 +846,11 @@ static CLOSURE_CALLBACK(cached_dev_read_done)
 	if (s->iop.bio) {
 		bio_reset(s->iop.bio, s->cache_miss->bi_bdev, REQ_OP_READ);
 		s->iop.bio->bi_iter.bi_sector =
 			s->cache_miss->bi_iter.bi_sector;
 		s->iop.bio->bi_iter.bi_size = s->insert_bio_sectors << 9;
-		bio_clone_blkg_association(s->iop.bio, s->cache_miss);
+		bio_clone_blkcg_association(s->iop.bio, s->cache_miss);
 		bch_bio_map(s->iop.bio, NULL);
 
 		bio_copy_data(s->cache_miss, s->iop.bio);
 
 		bio_put(s->cache_miss);
diff --git a/drivers/md/dm.c b/drivers/md/dm.c
index 1881d86111fb..fd13abb83ddb 100644
--- a/drivers/md/dm.c
+++ b/drivers/md/dm.c
@@ -1371,11 +1371,11 @@ void dm_submit_bio_remap(struct bio *clone, struct bio *tgt_clone)
 
 	/* establish bio that will get submitted */
 	if (!tgt_clone)
 		tgt_clone = clone;
 
-	bio_clone_blkg_association(tgt_clone, io->orig_bio);
+	bio_clone_blkcg_association(tgt_clone, io->orig_bio);
 
 	/*
 	 * Account io->origin_bio to DM dev on behalf of target
 	 * that took ownership of IO with DM_MAPIO_SUBMITTED.
 	 */
diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a802..755d162bbf72 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -9410,11 +9410,11 @@ void md_submit_discard_bio(struct mddev *mddev, struct md_rdev *rdev,
 	__blkdev_issue_discard(rdev->bdev, start, size, GFP_NOIO, &discard_bio);
 	if (!discard_bio)
 		return;
 
 	bio_chain(discard_bio, bio);
-	bio_clone_blkg_association(discard_bio, bio);
+	bio_clone_blkcg_association(discard_bio, bio);
 	mddev_trace_remap(mddev, discard_bio, bio->bi_iter.bi_sector);
 	submit_bio_noacct(discard_bio);
 }
 EXPORT_SYMBOL_GPL(md_submit_discard_bio);
 
diff --git a/fs/gfs2/lops.c b/fs/gfs2/lops.c
index 341f5bb844bb..a3e3cfda9bde 100644
--- a/fs/gfs2/lops.c
+++ b/fs/gfs2/lops.c
@@ -484,11 +484,11 @@ static struct bio *gfs2_chain_bio(struct bio *prev, unsigned int nr_iovecs,
 				  sector_t sector, blk_opf_t opf)
 {
 	struct bio *new;
 
 	new = bio_alloc(prev->bi_bdev, nr_iovecs, opf, GFP_NOIO);
-	bio_clone_blkg_association(new, prev);
+	bio_clone_blkcg_association(new, prev);
 	new->bi_iter.bi_sector = sector;
 	bio_chain(new, prev);
 	submit_bio(prev);
 	return new;
 }
diff --git a/include/linux/bio.h b/include/linux/bio.h
index 7a794ce723b8..104e5203b856 100644
--- a/include/linux/bio.h
+++ b/include/linux/bio.h
@@ -548,35 +548,39 @@ static inline void bio_release_pages(struct bio *bio, bool mark_dirty)
 
 #define bio_dev(bio) \
 	disk_devt((bio)->bi_bdev->bd_disk)
 
 #ifdef CONFIG_BLK_CGROUP
-void bio_associate_blkg(struct bio *bio);
-void bio_associate_blkg_from_css(struct bio *bio,
-				 struct cgroup_subsys_state *css);
-void bio_clone_blkg_association(struct bio *dst, struct bio *src);
+void bio_associate_blkcg(struct bio *bio);
+void bio_associate_blkcg_from_css(struct bio *bio,
+				  struct cgroup_subsys_state *css);
+void bio_clone_blkcg_association(struct bio *dst, struct bio *src);
+void bio_put_blkg_ref(struct bio *bio);
 void blkcg_punt_bio_submit(struct bio *bio);
 #else	/* CONFIG_BLK_CGROUP */
-static inline void bio_associate_blkg(struct bio *bio) { }
-static inline void bio_associate_blkg_from_css(struct bio *bio,
-					       struct cgroup_subsys_state *css)
+static inline void bio_associate_blkcg(struct bio *bio) { }
+static inline void bio_associate_blkcg_from_css(struct bio *bio,
+						struct cgroup_subsys_state *css)
 { }
-static inline void bio_clone_blkg_association(struct bio *dst,
-					      struct bio *src) { }
+static inline void bio_clone_blkcg_association(struct bio *dst,
+					       struct bio *src) { }
+static inline void bio_put_blkg_ref(struct bio *bio) { }
 static inline void blkcg_punt_bio_submit(struct bio *bio)
 {
 	submit_bio(bio);
 }
 #endif	/* CONFIG_BLK_CGROUP */
 
 static inline void bio_set_dev(struct bio *bio, struct block_device *bdev)
 {
 	bio_clear_flag(bio, BIO_REMAPPED);
-	if (bio->bi_bdev != bdev)
+	if (bio->bi_bdev != bdev) {
+		bio_put_blkg_ref(bio);
 		bio_clear_flag(bio, BIO_BPS_THROTTLED);
+	}
 	bio->bi_bdev = bdev;
-	bio_associate_blkg(bio);
+	bio_associate_blkcg(bio);
 }
 
 /*
  * BIO list management for use by remapping drivers (e.g. DM or MD) and loop.
  *
diff --git a/include/linux/blk_types.h b/include/linux/blk_types.h
index 0cc09b975d8f..e7e685ae5816 100644
--- a/include/linux/blk_types.h
+++ b/include/linux/blk_types.h
@@ -249,16 +249,14 @@ struct bio {
 	};
 	bio_end_io_t		*bi_end_io;
 	void			*bi_private;
 #ifdef CONFIG_BLK_CGROUP
 	/*
-	 * Represents the association of the css and request_queue for the bio.
-	 * If a bio goes direct to device, it will not have a blkg as it will
-	 * not have a request_queue associated with it.  The reference is put
-	 * on release of the bio.
+	 * Represents the blkcg css association for the bio.  The reference is
+	 * put on release of the bio.
 	 */
-	struct blkcg_gq		*bi_blkg;
+	struct blkcg		*bi_blkcg;
 	/* Time that this bio was issued. */
 	u64			issue_time_ns;
 #ifdef CONFIG_BLK_CGROUP_IOCOST
 	u64			bi_iocost_cost;
 #endif
@@ -312,10 +310,11 @@ enum {
 	BIO_BPS_THROTTLED,	/* This bio has already been subjected to
 				 * throttling rules. Don't do it again. */
 	BIO_TRACE_COMPLETION,	/* bio_endio() should trace the final completion
 				 * of this bio. */
 	BIO_CGROUP_ACCT,	/* has been accounted to a cgroup */
+	BIO_BLKG_REF,		/* bio pins the associated blkg */
 	BIO_QOS_THROTTLED,	/* bio went through rq_qos throttle path */
 	/*
 	 * This bio has completed bps throttling at the single tg granularity,
 	 * which is different from BIO_BPS_THROTTLED. When the bio is enqueued
 	 * into the sq->queued of the upper tg, or is about to be dispatched,
diff --git a/include/linux/writeback.h b/include/linux/writeback.h
index b749a9a5a5ee..99eff6a5c43a 100644
--- a/include/linux/writeback.h
+++ b/include/linux/writeback.h
@@ -260,11 +260,11 @@ static inline void wbc_init_bio(struct writeback_control *wbc, struct bio *bio)
 	 * out.  This is intentional as we don't want the function to block
 	 * behind a slow cgroup.  Ultimately, we want pageout() to kick off
 	 * regular writeback instead of writing things out itself.
 	 */
 	if (wbc->wb)
-		bio_associate_blkg_from_css(bio, wbc->wb->blkcg_css);
+		bio_associate_blkcg_from_css(bio, wbc->wb->blkcg_css);
 }
 
 void inode_switch_wbs_work_fn(struct work_struct *work);
 
 #else	/* CONFIG_CGROUP_WRITEBACK */
diff --git a/mm/page_io.c b/mm/page_io.c
index c6824fcd483e..b0fd73a2894d 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -276,12 +276,12 @@ static bool folio_blkg_can_merge(const struct folio *folio,
 		rcu_read_unlock();
 	}
 	return can_merge;
 }
 
-static void bio_associate_blkg_from_folio(struct bio *bio,
-					  const struct folio *folio)
+static void bio_associate_blkcg_from_folio(struct bio *bio,
+					   const struct folio *folio)
 {
 	struct cgroup_subsys_state *css;
 
 	if (!folio_memcg_charged(folio))
 		return;
@@ -289,22 +289,23 @@ static void bio_associate_blkg_from_folio(struct bio *bio,
 	css = folio_memcg_blkg_css(folio);
 	if (css && !css_tryget(css))
 		css = NULL;
 	rcu_read_unlock();
 
-	bio_associate_blkg_from_css(bio, css);
+	bio_associate_blkcg_from_css(bio, css);
 	if (css)
 		css_put(css);
 }
 #else
 static bool folio_blkg_can_merge(const struct folio *folio,
 				 const struct folio *prev_folio)
 {
 	return true;
 }
-static void bio_associate_blkg_from_folio(struct bio *bio,
-					  const struct folio *folio)
+
+static void bio_associate_blkcg_from_folio(struct bio *bio,
+					   const struct folio *folio)
 {
 }
 #endif /* CONFIG_MEMCG && CONFIG_BLK_CGROUP */
 
 static mempool_t *sio_pool;
@@ -600,11 +601,11 @@ static void swap_bdev_submit_write(struct swap_io_ctx *ctx)
 
 	bio_init(bio, ctx->sis->bdev, sio->bvecs, ARRAY_SIZE(sio->bvecs),
 			REQ_OP_WRITE | REQ_SWAP);
 	bio->bi_iter.bi_size = sio->len;
 	bio->bi_iter.bi_sector = swap_folio_sector(bio_first_folio_all(bio));
-	bio_associate_blkg_from_folio(bio, bio_first_folio_all(bio));
+	bio_associate_blkcg_from_folio(bio, bio_first_folio_all(bio));
 
 	if (ctx->sis->flags & SWP_SYNCHRONOUS_IO) {
 		submit_bio_wait(bio);
 		end_swap_bio_write(bio);
 	} else {
-- 
2.51.0

