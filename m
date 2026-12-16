Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391164;
	b=WSkP1SEwwjDhgMnPXx8MzrDyF7+ARj+WhEln/B52aH06V25wUL4LkThnOhj28g4bYy4Y
	 YJd7cpMuv6jmTv5OlrESTVjWis1b+84Xmc4ElGlVlogJGkVGxjrQvQWAIEXDufnzijZBk
	 MwLxemAAGr3P+JDtHMkGqi5Hnw0+LXQ5Zydl1WF8lVh1pfYO7FCv9O8gezc5s3SBJfU4A
	 eeOq2CqJfFC9KREtNTwApe2Z7nV2TsXS4QDpAsVNb71xGAm+Xqfmbbk4AP4RHJTuwaN1O
	 12fS1LKRj/61pjV7WQJKIYo+LYHuayk+FCCu//W+iFChGoxwFg57OZ6DROr0GKaC2TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391164;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NG05nF9RdL7o0ngb+91yQrNBLPTbIzm+/z71sHCL0bg=;
	b=sL9Zh0JHZUUDQtKURybDYd52gGz2T4cFpcjCHtV7JgBQ8VdXZU7at1TyA6ytVZ2TerMK
	 nSLNot4tDi+B4JeD7l6fMq9HYMBb/wYaCuOL8iMu3cqU2EefIMOAHkJrwOtxrixIOj/Hy
	 h8/HYeuk133L+Z6ksRQehdwKBiHyG2D+2i9E0JJFysMekywv90TlQE1BDDHUKm0/JfgBV
	 XJUyl4K8L2gp2aXQL6+zghYTtY2elxbasCLTWCbsvpWf1w4tPuaNoPXoFhFHN5NoW44eI
	 025vlGa7Jev4FWWp8Anj4p1U2tJkYn5ariomtpbfndmUxkP4hRCXgGirUq7b+H0WvoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpj7a8Gj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9566E606A31F
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 03:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpj7a8Gj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83AC61F01565;
	Wed, 16 Dec 2026 03:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391164;
	bh=NG05nF9RdL7o0ngb+91yQrNBLPTbIzm+/z71sHCL0bg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mpj7a8GjZkTB4n5M7pkT++VSjv+74F+9lYtiHnjtQ3eXVGEVV1rlzS7eCKDITuwCK
	 fjaou8AKCyPVrwyLcOYVowDYqI2INqYbRuQD13pNW+i1e+GkfL69oTGstf6lPvYBfo
	 uCH3n8OZaWUhaPEe9ML8eIRipxge4jJdjodechVQrwHQt4wrrBITm7dYbH5HyapRZn
	 9VHesiPDEn6U+Jqq0l0FLDacUJuSTkaQ39o0uBEt/rc5hfhOS/829fH2dnqhIrCIkH
	 UhITm9c0dyfpgA5lugkaJZcdC0XE4QUWv7B4P4/tcqxGOBtWO1SmmsRRt1MEovDxq+
	 tXagZmDYnn3wQ==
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
Subject: [PATCH v6 2/3] blk-cgroup: use a request_queue rhashtable for blkg lookup
Date: Wed, 16 Dec 2026 11:18:54 +0800
Message-ID: <20261216031855.937946-3-yukuai@kernel.org>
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

The next patch needs to recover a bio's pinned blkg without storing its
pointer. The per-blkcg radix tree cannot provide that lookup because
blkg_destroy() removes entries before outstanding references drain.

Replace the radix tree with a request_queue rhashtable keyed by the
blkcg CSS ID. Keep entries until blkg_release() so dying, referenced
blkgs remain discoverable. Each blkg pins its CSS, preventing ID reuse
while the hash entry is present.

Use release/acquire ordering on blkg->online so hash lookups see
initialized policy data. Preserve the root and lookup-hint fast paths,
and update iocost_monitor.py to use blkcg->blkg_list.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 block/bfq-cgroup.c             |   2 +
 block/blk-cgroup-rwstat.h      |   2 +-
 block/blk-cgroup.c             | 122 +++++++++++++++++++++++----------
 block/blk-cgroup.h             |  34 ++++-----
 block/blk-core.c               |   9 ++-
 block/blk-throttle.c           |   1 +
 include/linux/blkdev.h         |   2 +
 tools/cgroup/iocost_monitor.py |  16 ++---
 8 files changed, 121 insertions(+), 67 deletions(-)

diff --git a/block/bfq-cgroup.c b/block/bfq-cgroup.c
index 6039c6394689..68d983411a70 100644
--- a/block/bfq-cgroup.c
+++ b/block/bfq-cgroup.c
@@ -1130,10 +1130,11 @@ static int bfqg_print_rwstat(struct seq_file *sf, void *v)
 	return 0;
 }
 
 static u64 bfqg_prfill_rwstat_recursive(struct seq_file *sf,
 					struct blkg_policy_data *pd, int off)
+	__must_hold_shared(RCU)
 {
 	struct blkg_rwstat_sample sum;
 
 	blkg_rwstat_recursive_sum(pd_to_blkg(pd), &blkcg_policy_bfq, off, &sum);
 	return __blkg_prfill_rwstat(sf, pd, &sum);
@@ -1206,10 +1207,11 @@ static int bfqg_print_stat_sectors(struct seq_file *sf, void *v)
 	return 0;
 }
 
 static u64 bfqg_prfill_sectors_recursive(struct seq_file *sf,
 					 struct blkg_policy_data *pd, int off)
+	__must_hold_shared(RCU)
 {
 	struct blkg_rwstat_sample tmp;
 
 	blkg_rwstat_recursive_sum(pd->blkg, &blkcg_policy_bfq,
 			offsetof(struct bfq_group, stats.bytes), &tmp);
diff --git a/block/blk-cgroup-rwstat.h b/block/blk-cgroup-rwstat.h
index 703a16fe1404..a227fe41d59b 100644
--- a/block/blk-cgroup-rwstat.h
+++ b/block/blk-cgroup-rwstat.h
@@ -44,11 +44,11 @@ void blkg_rwstat_exit(struct blkg_rwstat *rwstat);
 u64 __blkg_prfill_rwstat(struct seq_file *sf, struct blkg_policy_data *pd,
 			 const struct blkg_rwstat_sample *rwstat);
 u64 blkg_prfill_rwstat(struct seq_file *sf, struct blkg_policy_data *pd,
 		       int off);
 void blkg_rwstat_recursive_sum(struct blkcg_gq *blkg, struct blkcg_policy *pol,
-		int off, struct blkg_rwstat_sample *sum);
+		int off, struct blkg_rwstat_sample *sum) __must_hold_shared(RCU);
 
 
 /**
  * blkg_rwstat_add - add a value to a blkg_rwstat
  * @rwstat: target blkg_rwstat
diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 7c84c42a0fd4..cfdd7e491adf 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -67,10 +67,61 @@ bool blkcg_debug_stats = false;
 
 static DEFINE_RAW_SPINLOCK(blkg_stat_lock);
 
 #define BLKG_DESTROY_BATCH_SIZE  64
 
+static const struct rhashtable_params blkg_hash_params = {
+	.nelem_hint		= 3,
+	.key_len		= sizeof_field(struct blkcg_gq, blkcg_id),
+	.key_offset		= offsetof(struct blkcg_gq, blkcg_id),
+	.head_offset		= offsetof(struct blkcg_gq, q_hash_node),
+	.automatic_shrinking	= true,
+};
+
+/**
+ * blkg_lookup_any - lookup any blkg for the specified blkcg - q pair
+ * @blkcg: blkcg of interest
+ * @q: request_queue of interest
+ *
+ * Lookup a blkg for the @blkcg - @q pair, whether it is online or dying.
+ *
+ * Must be called in a RCU critical section.
+ *
+ * This does not acquire a reference.  The caller must already hold one, or
+ * have the blkg pinned by I/O.
+ */
+static struct blkcg_gq *
+blkg_lookup_any(struct blkcg *blkcg, struct request_queue *q)
+	__must_hold_shared(RCU)
+{
+	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
+			 "blkg_lookup_any() requires an RCU read lock");
+
+	return rhashtable_lookup(&q->blkg_hash, &blkcg->css.id,
+				 blkg_hash_params);
+}
+
+/**
+ * __blkg_lookup - lookup an online blkg for the specified blkcg - q pair
+ * @blkcg: blkcg of interest
+ * @q: request_queue of interest
+ *
+ * Lookup an online blkg for the @blkcg - @q pair.
+ *
+ * Must be called in a RCU critical section.
+ */
+struct blkcg_gq *__blkg_lookup(struct blkcg *blkcg, struct request_queue *q)
+{
+	struct blkcg_gq *blkg;
+
+	blkg = blkg_lookup_any(blkcg, q);
+	if (blkg && !smp_load_acquire(&blkg->online))
+		blkg = NULL;
+	return blkg;
+}
+EXPORT_SYMBOL_GPL(__blkg_lookup);
+
 /*
  * Lockless lists for tracking IO stats update
  *
  * New IO stats are stored in the percpu iostat_cpu within blkcg_gq (blkg).
  * There are multiple blkg's (one for each block device) attached to each
@@ -202,10 +253,20 @@ static void blkg_release(struct percpu_ref *ref)
 {
 	struct blkcg_gq *blkg = container_of(ref, struct blkcg_gq, refcnt);
 	struct blkcg *blkcg = blkg->blkcg;
 	int cpu;
 
+	/*
+	 * A blkg that was never inserted into q->blkg_list has no hash
+	 * entry.  This happens when allocation or creation fails before
+	 * rhashtable_insert_fast() succeeds.
+	 */
+	if (!list_empty(&blkg->q_node))
+		WARN_ON_ONCE(rhashtable_remove_fast(&blkg->q->blkg_hash,
+						    &blkg->q_hash_node,
+						    blkg_hash_params));
+
 	/*
 	 * Flush all the non-empty percpu lockless lists before releasing
 	 * us, given these stat belongs to us.
 	 *
 	 * blkg_stat_lock is for serializing blkg stat update
@@ -346,10 +407,11 @@ static struct blkcg_gq *blkg_alloc(struct blkcg *blkcg, struct gendisk *disk,
 		goto out_put_queue;
 
 	blkg->q = disk->queue;
 	INIT_LIST_HEAD(&blkg->q_node);
 	blkg->blkcg = blkcg;
+	blkg->blkcg_id = blkcg->css.id;
 	blkg->iostat.blkg = blkg;
 #ifdef CONFIG_BLK_CGROUP_PUNT_BIO
 	spin_lock_init(&blkg->async_bio_lock);
 	bio_list_init(&blkg->async_bios);
 	INIT_WORK(&blkg->async_bio_work, blkg_async_bio_workfn);
@@ -424,16 +486,19 @@ static struct blkcg_gq *blkg_create(struct blkcg *blkcg, struct gendisk *disk,
 	}
 	blkg = new_blkg;
 
 	/* link parent */
 	if (blkcg_parent(blkcg)) {
+		rcu_read_lock();
 		blkg->parent = blkg_lookup(blkcg_parent(blkcg), disk->queue);
 		if (WARN_ON_ONCE(!blkg->parent)) {
+			rcu_read_unlock();
 			ret = -ENODEV;
 			goto err_free_blkg;
 		}
 		blkg_get(blkg->parent);
+		rcu_read_unlock();
 	}
 
 	/* invoke per-policy init */
 	for (i = 0; i < BLKCG_MAX_POLS; i++) {
 		struct blkcg_policy *pol = blkcg_policy[i];
@@ -442,11 +507,12 @@ static struct blkcg_gq *blkg_create(struct blkcg *blkcg, struct gendisk *disk,
 			pol->pd_init_fn(blkg->pd[i]);
 	}
 
 	/* insert */
 	spin_lock(&blkcg->lock);
-	ret = radix_tree_insert(&blkcg->blkg_tree, disk->queue->id, blkg);
+	ret = rhashtable_insert_fast(&disk->queue->blkg_hash,
+				     &blkg->q_hash_node, blkg_hash_params);
 	if (likely(!ret)) {
 		hlist_add_head_rcu(&blkg->blkcg_node, &blkcg->blkg_list);
 		list_add(&blkg->q_node, &disk->queue->blkg_list);
 
 		for (i = 0; i < BLKCG_MAX_POLS; i++) {
@@ -456,11 +522,11 @@ static struct blkcg_gq *blkg_create(struct blkcg *blkcg, struct gendisk *disk,
 				if (pol->pd_online_fn)
 					pol->pd_online_fn(blkg->pd[i]);
 				blkg->pd[i]->online = true;
 			}
 		}
-		blkg->online = true;
+		smp_store_release(&blkg->online, true);
 	}
 	spin_unlock(&blkcg->lock);
 
 	if (!ret)
 		return blkg;
@@ -566,20 +632,14 @@ static void blkg_destroy(struct blkcg_gq *blkg)
 			if (pol->pd_offline_fn)
 				pol->pd_offline_fn(blkg->pd[i]);
 		}
 	}
 
-	blkg->online = false;
+	WRITE_ONCE(blkg->online, false);
 
-	radix_tree_delete(&blkcg->blkg_tree, blkg->q->id);
 	hlist_del_init_rcu(&blkg->blkcg_node);
 
-	/*
-	 * Both setting lookup hint to and clearing it from @blkg are done
-	 * under queue_lock.  If it's not pointing to @blkg now, it never
-	 * will.  Hint assignment itself can race safely.
-	 */
 	if (rcu_access_pointer(blkcg->blkg_hint) == blkg)
 		rcu_assign_pointer(blkcg->blkg_hint, NULL);
 
 	/*
 	 * Put the reference taken at the time of creation so that when all
@@ -875,11 +935,13 @@ int blkg_conf_prep(struct blkcg *blkcg, const struct blkcg_policy *pol,
 	if (!blkcg_policy_enabled(q, pol)) {
 		ret = -EOPNOTSUPP;
 		goto fail_unlock;
 	}
 
+	rcu_read_lock();
 	blkg = blkg_lookup(blkcg, q);
+	rcu_read_unlock();
 	if (blkg)
 		goto success;
 
 	/*
 	 * Create blkgs walking down from blkcg_root to @blkcg, so that all
@@ -889,14 +951,16 @@ int blkg_conf_prep(struct blkcg *blkcg, const struct blkcg_policy *pol,
 		struct blkcg *pos = blkcg;
 		struct blkcg *parent;
 		struct blkcg_gq *new_blkg;
 
 		parent = blkcg_parent(blkcg);
+		rcu_read_lock();
 		while (parent && !blkg_lookup(parent, q)) {
 			pos = parent;
 			parent = blkcg_parent(parent);
 		}
+		rcu_read_unlock();
 
 		/*
 		 * Drop the spinlock to allocate the new blkg. rq_qos_mutex and
 		 * blkcg_mutex stay held, and both are taken with the queue
 		 * frozen elsewhere: GFP_NOIO.
@@ -907,47 +971,39 @@ int blkg_conf_prep(struct blkcg *blkcg, const struct blkcg_policy *pol,
 		if (unlikely(!new_blkg)) {
 			ret = -ENOMEM;
 			goto fail_exit;
 		}
 
-		if (radix_tree_preload(GFP_NOIO)) {
-			blkg_free(new_blkg);
-			ret = -ENOMEM;
-			goto fail_exit;
-		}
-
 		spin_lock_irq(&q->queue_lock);
 
 		if (!blkcg_policy_enabled(q, pol)) {
 			blkg_free(new_blkg);
 			ret = -EOPNOTSUPP;
-			goto fail_preloaded;
+			goto fail_unlock;
 		}
 
+		rcu_read_lock();
 		blkg = blkg_lookup(pos, q);
+		rcu_read_unlock();
 		if (blkg) {
 			blkg_free(new_blkg);
 		} else {
 			blkg = blkg_create(pos, disk, new_blkg);
 			if (IS_ERR(blkg)) {
 				ret = PTR_ERR(blkg);
-				goto fail_preloaded;
+				goto fail_unlock;
 			}
 		}
 
-		radix_tree_preload_end();
-
 		if (pos == blkcg)
 			goto success;
 	}
 success:
 	mutex_unlock(&q->blkcg_mutex);
 	ctx->blkg = blkg;
 	return 0;
 
-fail_preloaded:
-	radix_tree_preload_end();
 fail_unlock:
 	spin_unlock_irq(&q->queue_lock);
 fail_exit:
 	mutex_unlock(&q->blkcg_mutex);
 	/*
@@ -1452,11 +1508,10 @@ blkcg_css_alloc(struct cgroup_subsys_state *parent_css)
 		cpd->plid = i;
 	}
 
 	spin_lock_init(&blkcg->lock);
 	refcount_set(&blkcg->online_pin, 1);
-	INIT_RADIX_TREE(&blkcg->blkg_tree, GFP_NOWAIT);
 	INIT_HLIST_HEAD(&blkcg->blkg_list);
 #ifdef CONFIG_CGROUP_WRITEBACK
 	INIT_LIST_HEAD(&blkcg->cgwb_list);
 #endif
 	list_add_tail(&blkcg->all_blkcgs_node, &all_blkcgs);
@@ -1492,21 +1547,26 @@ static int blkcg_css_online(struct cgroup_subsys_state *css)
 			static_branch_enable(&blkcg_active_key);
 	}
 	return 0;
 }
 
-void blkg_init_queue(struct request_queue *q)
+int blkg_init_queue(struct request_queue *q)
 {
 	INIT_LIST_HEAD(&q->blkg_list);
 	mutex_init(&q->blkcg_mutex);
+	return rhashtable_init(&q->blkg_hash, &blkg_hash_params);
+}
+
+void blkg_exit_queue(struct request_queue *q)
+{
+	rhashtable_destroy(&q->blkg_hash);
 }
 
 int blkcg_init_disk(struct gendisk *disk)
 {
 	struct request_queue *q = disk->queue;
 	struct blkcg_gq *new_blkg, *blkg;
-	bool preloaded;
 
 	/*
 	 * If the queue is shared across disk rebind (e.g., SCSI), the
 	 * previous disk's blkcg state is cleaned up asynchronously via
 	 * disk_release() -> blkcg_exit_disk(). Wait for root_blkg to be cleared
@@ -1523,30 +1583,23 @@ int blkcg_init_disk(struct gendisk *disk)
 
 	new_blkg = blkg_alloc(&blkcg_root, disk, GFP_KERNEL);
 	if (!new_blkg)
 		return -ENOMEM;
 
-	preloaded = !radix_tree_preload(GFP_KERNEL);
-
 	/* Make sure the root blkg exists. */
 	/* spin_lock_irq can serve as RCU read-side critical section. */
 	spin_lock_irq(&q->queue_lock);
 	blkg = blkg_create(&blkcg_root, disk, new_blkg);
 	if (IS_ERR(blkg))
 		goto err_unlock;
 	q->root_blkg = blkg;
 	spin_unlock_irq(&q->queue_lock);
 
-	if (preloaded)
-		radix_tree_preload_end();
-
 	return 0;
 
 err_unlock:
 	spin_unlock_irq(&q->queue_lock);
-	if (preloaded)
-		radix_tree_preload_end();
 	return PTR_ERR(blkg);
 }
 
 void blkcg_exit_disk(struct gendisk *disk)
 {
@@ -2103,16 +2156,10 @@ void blkcg_add_delay(struct blkcg_gq *blkg, u64 now, u64 delta)
 		return;
 	blkcg_scale_delay(blkg, now);
 	atomic64_add(delta, &blkg->delay_nsec);
 }
 
-/*
- * blkg_destroy() clears blkcg->blkg_hint under queue_lock, so only set it
- * under queue_lock while @blkg is online.  Called from the I/O path (possibly
- * under bfqd->lock), so use trylock and rate-limit updates to avoid bouncing
- * the hint and lock when a cgroup interleaves across multiple disks.
- */
 static noinline void blkg_update_hint(struct blkcg_gq *blkg)
 {
 	struct blkcg *blkcg = blkg->blkcg;
 	unsigned long last = READ_ONCE(blkcg->blkg_hint_jiffies);
 	unsigned long flags;
@@ -2139,10 +2186,11 @@ static noinline void blkg_update_hint(struct blkcg_gq *blkg)
  * it or the closest live ancestor.  Must be called under rcu_read_lock().
  * Returns the blkg that it ended up taking a reference on or %NULL.
  */
 static __always_inline struct blkcg_gq *
 blkg_tryget_closest(struct bio *bio, struct blkcg *blkcg)
+	__must_hold_shared(RCU)
 {
 	struct request_queue *q = bio->bi_bdev->bd_queue;
 	struct blkcg_gq *blkg;
 
 	blkg = blkg_lookup(blkcg, q);
diff --git a/block/blk-cgroup.h b/block/blk-cgroup.h
index ffb3ce56d59c..91f97931c10a 100644
--- a/block/blk-cgroup.h
+++ b/block/blk-cgroup.h
@@ -17,10 +17,12 @@
 #include <linux/blk-cgroup.h>
 #include <linux/cgroup.h>
 #include <linux/kthread.h>
 #include <linux/blk-mq.h>
 #include <linux/llist.h>
+#include <linux/rhashtable.h>
+#include <linux/rcupdate.h>
 #include "blk.h"
 
 struct blkcg_gq;
 struct blkg_policy_data;
 
@@ -54,13 +56,15 @@ struct blkg_iostat_set {
 
 /* association between a blk cgroup and a request queue */
 struct blkcg_gq {
 	/* Pointer to the associated request_queue */
 	struct request_queue		*q;
+	struct rhash_head		q_hash_node;
 	struct list_head		q_node;
 	struct hlist_node		blkcg_node;
 	struct blkcg			*blkcg;
+	int				blkcg_id;
 
 	/* all non-root blkcg_gq's are guaranteed to have access to parent */
 	struct blkcg_gq			*parent;
 
 	/* reference count */
@@ -94,11 +98,10 @@ struct blkcg {
 	spinlock_t			lock;
 	refcount_t			online_pin;
 	/* If there is block congestion on this cgroup. */
 	atomic_t			congestion_count;
 
-	struct radix_tree_root		blkg_tree;
 	struct blkcg_gq	__rcu		*blkg_hint;
 	unsigned long			blkg_hint_jiffies;
 	struct hlist_head		blkg_list;
 
 	struct blkcg_policy_data	*cpd[BLKCG_MAX_POLS];
@@ -190,11 +193,12 @@ struct blkcg_policy {
 };
 
 extern struct blkcg blkcg_root;
 extern bool blkcg_debug_stats;
 
-void blkg_init_queue(struct request_queue *q);
+int blkg_init_queue(struct request_queue *q);
+void blkg_exit_queue(struct request_queue *q);
 int blkcg_init_disk(struct gendisk *disk);
 void blkcg_exit_disk(struct gendisk *disk);
 
 /* Blkio controller policy registration */
 int blkcg_policy_register(struct blkcg_policy *pol);
@@ -245,36 +249,27 @@ void blkg_conf_close_bdev(struct blkg_conf_ctx *ctx)
 static inline bool bio_issue_as_root_blkg(struct bio *bio)
 {
 	return (bio->bi_opf & (REQ_META | REQ_SWAP)) != 0;
 }
 
-/**
- * blkg_lookup - lookup blkg for the specified blkcg - q pair
- * @blkcg: blkcg of interest
- * @q: request_queue of interest
- *
- * Lookup blkg for the @blkcg - @q pair.
- *
- * Must be called in a RCU critical section.
- */
+struct blkcg_gq *__blkg_lookup(struct blkcg *blkcg, struct request_queue *q)
+	__must_hold_shared(RCU);
+
 static inline struct blkcg_gq *blkg_lookup(struct blkcg *blkcg,
 					   struct request_queue *q)
+	__must_hold_shared(RCU)
 {
 	struct blkcg_gq *blkg;
 
 	if (blkcg == &blkcg_root)
 		return q->root_blkg;
 
-	blkg = rcu_dereference_check(blkcg->blkg_hint,
-			lockdep_is_held(&q->queue_lock));
+	blkg = rcu_dereference(blkcg->blkg_hint);
 	if (blkg && blkg->q == q)
-		return blkg;
+		return READ_ONCE(blkg->online) ? blkg : NULL;
 
-	blkg = radix_tree_lookup(&blkcg->blkg_tree, q->id);
-	if (blkg && blkg->q != q)
-		blkg = NULL;
-	return blkg;
+	return __blkg_lookup(blkcg, q);
 }
 
 /**
  * blkg_to_pd - get policy private data
  * @blkg: blkg of interest
@@ -506,11 +501,12 @@ struct blkcg_policy {
 
 struct blkcg {
 };
 
 static inline struct blkcg_gq *blkg_lookup(struct blkcg *blkcg, void *key) { return NULL; }
-static inline void blkg_init_queue(struct request_queue *q) { }
+static inline int blkg_init_queue(struct request_queue *q) { return 0; }
+static inline void blkg_exit_queue(struct request_queue *q) { }
 static inline int blkcg_init_disk(struct gendisk *disk) { return 0; }
 static inline void blkcg_exit_disk(struct gendisk *disk) { }
 static inline int blkcg_policy_register(struct blkcg_policy *pol) { return 0; }
 static inline void blkcg_policy_unregister(struct blkcg_policy *pol) { }
 static inline int blkcg_activate_policy(struct gendisk *disk,
diff --git a/block/blk-core.c b/block/blk-core.c
index e5d1a5a85099..2d6629f6d879 100644
--- a/block/blk-core.c
+++ b/block/blk-core.c
@@ -303,10 +303,11 @@ static void blk_free_queue(struct request_queue *q)
 {
 	blk_free_queue_stats(q->stats);
 	if (queue_is_mq(q))
 		blk_mq_release(q);
 
+	blkg_exit_queue(q);
 	ida_free(&blk_queue_ida, q->id);
 	lockdep_unregister_key(&q->io_lock_cls_key);
 	lockdep_unregister_key(&q->q_lock_cls_key);
 	call_rcu(&q->rcu_head, blk_free_queue_rcu);
 }
@@ -481,21 +482,23 @@ struct request_queue *blk_alloc_queue(struct queue_limits *lim, int node_id)
 	spin_lock_init(&q->queue_lock);
 
 	init_waitqueue_head(&q->mq_freeze_wq);
 	mutex_init(&q->mq_freeze_lock);
 
-	blkg_init_queue(q);
+	error = blkg_init_queue(q);
+	if (error)
+		goto fail_stats;
 
 	/*
 	 * Init percpu_ref in atomic mode so that it's faster to shutdown.
 	 * See blk_register_queue() for details.
 	 */
 	error = percpu_ref_init(&q->q_usage_counter,
 				blk_queue_usage_counter_release,
 				PERCPU_REF_INIT_ATOMIC, GFP_KERNEL);
 	if (error)
-		goto fail_stats;
+		goto fail_blkg;
 	lockdep_register_key(&q->io_lock_cls_key);
 	lockdep_register_key(&q->q_lock_cls_key);
 	lockdep_init_map(&q->io_lockdep_map, "&q->q_usage_counter(io)",
 			 &q->io_lock_cls_key, 0);
 	lockdep_init_map(&q->q_lockdep_map, "&q->q_usage_counter(queue)",
@@ -510,10 +513,12 @@ struct request_queue *blk_alloc_queue(struct queue_limits *lim, int node_id)
 	q->nr_requests = BLKDEV_DEFAULT_RQ;
 	q->async_depth = BLKDEV_DEFAULT_RQ;
 
 	return q;
 
+fail_blkg:
+	blkg_exit_queue(q);
 fail_stats:
 	blk_free_queue_stats(q->stats);
 fail_id:
 	ida_free(&blk_queue_ida, q->id);
 fail_q:
diff --git a/block/blk-throttle.c b/block/blk-throttle.c
index 78a2c6aca5f3..59bd529b2690 100644
--- a/block/blk-throttle.c
+++ b/block/blk-throttle.c
@@ -1422,10 +1422,11 @@ static int tg_print_rwstat(struct seq_file *sf, void *v)
 	return 0;
 }
 
 static u64 tg_prfill_rwstat_recursive(struct seq_file *sf,
 				      struct blkg_policy_data *pd, int off)
+	__must_hold_shared(RCU)
 {
 	struct blkg_rwstat_sample sum;
 
 	blkg_rwstat_recursive_sum(pd_to_blkg(pd), &blkcg_policy_throtl, off,
 				  &sum);
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index a0aa17a59cd2..30fb20942123 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -25,10 +25,11 @@
 #include <linux/sbitmap.h>
 #include <linux/uuid.h>
 #include <linux/xarray.h>
 #include <linux/file.h>
 #include <linux/lockdep.h>
+#include <linux/rhashtable-types.h>
 
 struct module;
 struct request_queue;
 struct elevator_queue;
 struct blk_trace;
@@ -585,10 +586,11 @@ struct request_queue {
 
 	struct list_head	icq_list;
 #ifdef CONFIG_BLK_CGROUP
 	DECLARE_BITMAP		(blkcg_pols, BLKCG_MAX_POLS);
 	struct blkcg_gq		*root_blkg;
+	struct rhashtable	blkg_hash;
 	struct list_head	blkg_list;
 	struct mutex		blkcg_mutex;
 #endif
 
 	int			node;
diff --git a/tools/cgroup/iocost_monitor.py b/tools/cgroup/iocost_monitor.py
index 8a4f844c98d4..619488a1ed5f 100644
--- a/tools/cgroup/iocost_monitor.py
+++ b/tools/cgroup/iocost_monitor.py
@@ -27,14 +27,12 @@ parser.add_argument('--interval', '-i', metavar='SECONDS', type=float, default=1
                     'after checking requirements)')
 parser.add_argument('--json', action='store_true',
                     help='Output in json')
 args = parser.parse_args()
 
-import drgn
 from drgn import container_of
-from drgn.helpers.linux.list import list_for_each_entry,list_empty
-from drgn.helpers.linux.radixtree import radix_tree_for_each,radix_tree_lookup
+from drgn.helpers.linux.list import hlist_for_each_entry,list_for_each_entry,list_empty
 
 def err(s):
     print(s, file=sys.stderr, flush=True)
     sys.exit(1)
 
@@ -74,13 +72,15 @@ class BlkgIterator:
            not (blkcg.css.flags.value_() & prog['CSS_ONLINE'].value_()):
             return
 
         name = BlkgIterator.blkcg_name(blkcg)
         path = parent_path + '/' + name if parent_path else name
-        blkg = drgn.Object(prog, 'struct blkcg_gq',
-                           address=radix_tree_lookup(blkcg.blkg_tree.address_of_(), q_id))
-        if not blkg.address_:
+        for blkg in hlist_for_each_entry('struct blkcg_gq',
+                                         blkcg.blkg_list.address_of_(), 'blkcg_node'):
+            if blkg.q.id.value_() == q_id:
+                break
+        else:
             return
 
         self.blkgs.append((path if path else '/', blkg))
 
         for c in list_for_each_entry('struct blkcg',
@@ -226,12 +226,12 @@ filter_re = re.compile(re_str) if re_str else None
 # Locate the roots
 q_id = None
 root_iocg = None
 ioc = None
 
-for i, ptr in radix_tree_for_each(blkcg_root.blkg_tree.address_of_()):
-    blkg = drgn.Object(prog, 'struct blkcg_gq', address=ptr)
+for blkg in hlist_for_each_entry('struct blkcg_gq',
+                                blkcg_root.blkg_list.address_of_(), 'blkcg_node'):
     try:
         if devname == blkg.q.mq_kobj.parent.name.string_().decode('utf-8'):
             q_id = blkg.q.id.value_()
             if blkg.pd[plid]:
                 root_iocg = container_of(blkg.pd[plid], 'struct ioc_gq', 'pd')
-- 
2.51.0

