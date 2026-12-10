Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918705;
	b=DhqdzpBXe8CpiI0iIornlsoH433K4OaLHj9EsznGbsWPnWElewTStS5cciLK3GHrfMgs
	 WD4MN5P96nEn2DTRlnjKj1+IgryfKLv3LQ3CNvHzQ9Eu33wjt3VHIl1W3zVIL5OvApQoP
	 9hoAwHCNjGAAaG7Aq5C4trayDGAkktC0Ub/VfrFh79X/0/5/ic6bJW+WXC60vYW34D9sd
	 5HrlA6NIs/g862Qn9/DmzK5SGSrasfTrIopA1FBi8cXUJg7DkC/e52fvZsOvLNnKZmGxu
	 Lw3VUu6dFuTXgYlEmDRz8+Z1Db1V6hJN0m5CJjbCBmOmB3M9DuikYCsXBDHeEr69vPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MJOqtI/VfaGFmSPujQ/YtTsbffeMV+mgmHKIWs4I3qQ=;
	b=iaLJAUgBWvXaoxz4qcAy/+6rEKwtUVm4JcFVtZfnjTnYt90TkniJlA20hZGGipmlMbrl
	 3QiaCzc3ciy6263T25FEXzdBQjdLaUxwXKS9s+kHhix0tHFfBosILpKzpm9Khvy//7sH/
	 AaOSefwxf518HYg0aSTkj+tU4kvcz/2d/j7efodBl8LWVA11Zso8PkDD2I+v5SFRW5y9e
	 BDvmw+eCb5aod1vycO4TRiwpF39lHbaWaLs1zo8PD1qePjHkaoJvUyGmMd/CVwiALzxZ9
	 q4/tgLp1daUFl1OEPuhP/wcteqoGPwoeaNCKlbbIOzC/gwn6FzuM70/B0m4GOECl/rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/CIv4Ls";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F25A606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 16:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/CIv4Ls
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 095C81F0092B;
	Thu, 10 Dec 2026 16:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918705;
	bh=MJOqtI/VfaGFmSPujQ/YtTsbffeMV+mgmHKIWs4I3qQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F/CIv4LsRiNE5JQpKN8w+Ws/5bqumMjmojbU3n6V2gJ7C4f6wPkjLC394oSBvLzIz
	 OTlcSPfpJaVonoY0ELwQZqyGRYhsMjk3QOhmPfgPFIR2q9WMImLr+F2eyva9ief7jw
	 qjlVUzmcUVPw5gjvZJp+1vtERpV5kuNvw/FEcc5WaXffo0eEXlmYMOoRegmfgQZQch
	 x0FpoS0M/xavhdBxaZNNF5DIj6q/X2hMuQqVQMHpQvFujRawuyVldp30ef05zujMvu
	 Hmo2ptNJ2wrgenjESFPl+vlZeZG/imL2pxwJjNwbofSuaqdSt32nkeYw2DiKXjP3He
	 HKTGfAhm/8ufw==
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
Subject: [PATCH v5 4/4] blk-cgroup: move async bio punt state to blkcg
Date: Fri, 11 Dec 2026 00:04:12 +0800
Message-ID: <20261210160412.1005619-5-yukuai@kernel.org>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261210160412.1005619-1-yukuai@kernel.org>
References: <20261210160412.1005619-1-yukuai@kernel.org>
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

blkcg_punt_bio_submit() currently queues punted bios on blkg->async_bios,
so it has to call bio_blkg() to find or create a queue-local blkg.  Bios
now carry and pin the blkcg css, so punted bio lifetime no longer needs to
be anchored by a blkg.

Keeping the punt state in blkg can instantiate a blkg even when no blkcg
policy is enabled, just to bounce submission from a shared kthread.  Move
async_bio_lock, async_bios and async_bio_work to struct blkcg, and queue
punted bios on bio_blkcg() for non-root cgroups.  Root or unassociated bios
are submitted directly.

This preserves the priority-inversion avoidance while preventing
blkcg_punt_bio_submit() from creating blkgs that are not needed by any
policy.

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 block/blk-cgroup.c | 54 +++++++++++++++++++++-------------------------
 block/blk-cgroup.h | 10 ++++-----
 2 files changed, 29 insertions(+), 35 deletions(-)

diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 0a48e898f894..825ea46a8339 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -126,15 +126,10 @@ static void blkg_free_workfn(struct work_struct *work)
 	struct blkcg_gq *blkg = container_of(work, struct blkcg_gq,
 					     free_work);
 	struct request_queue *q = blkg->q;
 	int i;
 
-#ifdef CONFIG_BLK_CGROUP_PUNT_BIO
-	/* It may have been queued for bios which an earlier run has taken */
-	cancel_work_sync(&blkg->async_bio_work);
-#endif
-
 	/*
 	 * pd_free_fn() can also be called from blkcg_deactivate_policy(),
 	 * in order to make sure pd_free_fn() is called in order, the deletion
 	 * of the list blkg->q_node is delayed to here from blkg_destroy(), and
 	 * blkcg_mutex is used to synchronize blkg_free_workfn() and
@@ -185,14 +180,10 @@ static void blkg_free(struct blkcg_gq *blkg)
 
 static void __blkg_release(struct rcu_head *rcu)
 {
 	struct blkcg_gq *blkg = container_of(rcu, struct blkcg_gq, rcu_head);
 
-#ifdef CONFIG_BLK_CGROUP_PUNT_BIO
-	WARN_ON(!bio_list_empty(&blkg->async_bios));
-#endif
-
 	blkg_free(blkg);
 }
 
 /*
  * A group is RCU protected, but having an rcu lock does not mean that one
@@ -231,23 +222,22 @@ static void blkg_release(struct percpu_ref *ref)
 }
 
 #ifdef CONFIG_BLK_CGROUP_PUNT_BIO
 static struct workqueue_struct *blkcg_punt_bio_wq;
 
-static void blkg_async_bio_workfn(struct work_struct *work)
+static void blkcg_async_bio_workfn(struct work_struct *work)
 {
-	struct blkcg_gq *blkg = container_of(work, struct blkcg_gq,
-					     async_bio_work);
+	struct blkcg *blkcg = container_of(work, struct blkcg, async_bio_work);
 	struct bio_list bios = BIO_EMPTY_LIST;
 	struct bio *bio;
 	struct blk_plug plug;
 	bool need_plug = false;
 
-	/* blkg_free_workfn() waits for us */
-	spin_lock(&blkg->async_bio_lock);
-	bio_list_merge_init(&bios, &blkg->async_bios);
-	spin_unlock(&blkg->async_bio_lock);
+	/* blkcg_css_free() waits for us */
+	spin_lock(&blkcg->async_bio_lock);
+	bio_list_merge_init(&bios, &blkcg->async_bios);
+	spin_unlock(&blkcg->async_bio_lock);
 
 	/* start plug only when bio_list contains at least 2 bios */
 	if (bios.head && bios.head->bi_next) {
 		need_plug = true;
 		blk_start_plug(&plug);
@@ -264,25 +254,25 @@ static void blkg_async_bio_workfn(struct work_struct *work)
  * cgroup.  Use this helper instead of submit_bio to punt the actual issuing to
  * a dedicated per-blkcg work item to avoid such priority inversions.
  */
 void blkcg_punt_bio_submit(struct bio *bio)
 {
-	struct blkcg_gq *blkg = bio_blkg(bio);
+	struct blkcg *blkcg = bio_blkcg(bio);
 
-	if (blkg && blkg->parent) {
+	if (blkcg && cgroup_parent(blkcg->css.cgroup)) {
 		/*
 		 * Once it is on the list, a run which is under way can submit
 		 * @bio, and its reference goes when it completes.
 		 */
-		blkg_get(blkg);
-		spin_lock(&blkg->async_bio_lock);
-		bio_list_add(&blkg->async_bios, bio);
-		spin_unlock(&blkg->async_bio_lock);
-		queue_work(blkcg_punt_bio_wq, &blkg->async_bio_work);
-		blkg_put(blkg);
+		css_get(&blkcg->css);
+		spin_lock(&blkcg->async_bio_lock);
+		bio_list_add(&blkcg->async_bios, bio);
+		spin_unlock(&blkcg->async_bio_lock);
+		queue_work(blkcg_punt_bio_wq, &blkcg->async_bio_work);
+		css_put(&blkcg->css);
 	} else {
-		/* Never bounce if there is no non-root blkg to queue on. */
+		/* Never bounce if there is no non-root blkcg to queue on. */
 		submit_bio(bio);
 	}
 }
 EXPORT_SYMBOL_GPL(blkcg_punt_bio_submit);
 
@@ -361,15 +351,10 @@ static struct blkcg_gq *blkg_alloc(struct blkcg *blkcg, struct gendisk *disk,
 	blkg->q = disk->queue;
 	INIT_LIST_HEAD(&blkg->q_node);
 	blkg->blkcg = blkcg;
 	blkg->blkcg_id = blkcg->css.id;
 	blkg->iostat.blkg = blkg;
-#ifdef CONFIG_BLK_CGROUP_PUNT_BIO
-	spin_lock_init(&blkg->async_bio_lock);
-	bio_list_init(&blkg->async_bios);
-	INIT_WORK(&blkg->async_bio_work, blkg_async_bio_workfn);
-#endif
 
 	u64_stats_init(&blkg->iostat.sync);
 	for_each_possible_cpu(cpu) {
 		u64_stats_init(&per_cpu_ptr(blkg->iostat_cpu, cpu)->sync);
 		per_cpu_ptr(blkg->iostat_cpu, cpu)->blkg = blkg;
@@ -1401,10 +1386,15 @@ static void blkcg_css_offline(struct cgroup_subsys_state *css)
 static void blkcg_css_free(struct cgroup_subsys_state *css)
 {
 	struct blkcg *blkcg = css_to_blkcg(css);
 	int i;
 
+#ifdef CONFIG_BLK_CGROUP_PUNT_BIO
+	/* It may have been queued for bios which an earlier run has taken */
+	cancel_work_sync(&blkcg->async_bio_work);
+#endif
+
 	/*
 	 * Every blkg holds a reference on this css and drops any delay it
 	 * still has from pd_free_fn(), so this is expected to be zero.  Should
 	 * a policy ever leave one behind, drop it here rather than let it pin
 	 * blkcg_nr_congested and disable the fast path for the rest of the
@@ -1469,10 +1459,14 @@ blkcg_css_alloc(struct cgroup_subsys_state *parent_css)
 	}
 
 	spin_lock_init(&blkcg->lock);
 	refcount_set(&blkcg->online_pin, 1);
 	INIT_HLIST_HEAD(&blkcg->blkg_list);
+#ifdef CONFIG_BLK_CGROUP_PUNT_BIO
+	spin_lock_init(&blkcg->async_bio_lock);
+	INIT_WORK(&blkcg->async_bio_work, blkcg_async_bio_workfn);
+#endif
 #ifdef CONFIG_CGROUP_WRITEBACK
 	INIT_LIST_HEAD(&blkcg->cgwb_list);
 #endif
 	list_add_tail(&blkcg->all_blkcgs_node, &all_blkcgs);
 
diff --git a/block/blk-cgroup.h b/block/blk-cgroup.h
index 96cf176f30de..2f295bfbdac5 100644
--- a/block/blk-cgroup.h
+++ b/block/blk-cgroup.h
@@ -75,15 +75,10 @@ struct blkcg_gq {
 
 	struct blkg_iostat_set __percpu	*iostat_cpu;
 	struct blkg_iostat_set		iostat;
 
 	struct blkg_policy_data		*pd[BLKCG_MAX_POLS];
-#ifdef CONFIG_BLK_CGROUP_PUNT_BIO
-	spinlock_t			async_bio_lock;
-	struct bio_list			async_bios;
-	struct work_struct		async_bio_work;
-#endif
 	struct work_struct		free_work;
 
 	atomic_t			use_delay;
 	atomic64_t			delay_nsec;
 	atomic64_t			delay_start;
@@ -109,10 +104,15 @@ struct blkcg {
 	/*
 	 * List of updated percpu blkg_iostat_set's since the last flush.
 	 */
 	struct llist_head __percpu	*lhead;
 
+#ifdef CONFIG_BLK_CGROUP_PUNT_BIO
+	spinlock_t			async_bio_lock;
+	struct bio_list			async_bios __guarded_by(&async_bio_lock);
+	struct work_struct		async_bio_work;
+#endif
 #ifdef CONFIG_BLK_CGROUP_FC_APPID
 	char                            fc_app_id[FC_APPID_LEN];
 #endif
 #ifdef CONFIG_CGROUP_WRITEBACK
 	struct list_head		cgwb_list;
-- 
2.51.0

