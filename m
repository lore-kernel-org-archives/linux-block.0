Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540853;
	b=Ih0iCQ8GBlO8MwZJyOrpdzEVkiplildaiIgx4QcFKqrOX7qbfnf423EjWvLeI2nWlVFr
	 6+riPOrMu9PoynLzkR6IcwQ2vB6+kVNDrF58RO0p1SM9Nun+SNYFgTZaIgPxvQLWuBV0z
	 6CbfD2SqXp+OyzaYEuEO6AhPvVHiDF0Up65JsFghprrDlocI6oTfj/kiECUDi176hGbbN
	 DvHTQDQfaTFJOQ7whfY01c2oJiO1MY73IZ+5SjV7CI2fieatcZKNfWeFpwhacnAwmvJCF
	 r8nn5byHHb2E6O/DwdDt2WmNP6hqa6G0/2P2ScfQ/D2p7puq4fW3EHmhvtbIX7xkR3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=XVhDZDP6Eyy7/PEkqobAMAkW3c3lO7RVuQBW26Rj5Fg=;
	b=UOJbWnKStuCuM8hFay7D77URnqTk4LTiZAmlJxPQ3g8MA62BHbQegKgaKfRM36PHGU+X
	 9X78DLRZJtnedovtGSndLRqaxDtqYasEzFvf+gdLgPt7VocQ7PsN1aFQudvyJttsNThyk
	 Sw9T1GPHpvQXY28ppDa9e7Hu75D5Q3QvDQmF5PqtaGQ/v3AN8ZB4r75DxCM5skDwlopJk
	 YYUWBUoOMwcqp3gEh++38sajgt7SfOYtcIWdhwXfUHuj7hDbYjmUhtTNASaDCxvmX6iuo
	 Qaz4Dudz+PE8rtDSHkUb3RRHnx7vvK32Bn/lpb6c8ECTfiU/nq+dlITeJT5DgvMc3dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=uCESzZCa;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799B2606A31D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=uCESzZCa
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jr31K0QBXzlfhPN;
	Thu, 17 Dec 2026 20:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797540843; x=1800132844; bh=XVhDZ
	DP6Eyy7/PEkqobAMAkW3c3lO7RVuQBW26Rj5Fg=; b=uCESzZCaCwQg78p+1XTBs
	BQBkwvI8yYzpmbk2EZxocfjF/THYXy85sWXXhlPugpQLXw4b+/VV8kQs70TRPEmX
	yrHQPJvA5XYImUsvPf8+m0oppMdBHluOyejs3BFUkublLGDAbu7IVuvSSJjWkdBq
	MgO09wmHAtWbwYfM/XfIbeUBRx02AbQ1630k2A743DxbgEAuIf1pKwnfEygCc3JP
	2N+mbpAZEGArn52hp12SDNzvlVK1zJknG/G2qdUaJhEIWbAvpY+YdMBP4oflPmA7
	tDCSLSdxXLpSzadngUytwHtnowdzctBPOeg57YktH2o6Yr0YktAxOw8Qoj/hiMRJ
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id BBZjd-F4p3-0; Thu, 17 Dec 2026 20:54:03 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jr31067BVzlfcq1;
	Thu, 17 Dec 2026 20:53:56 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	Josef Bacik <josef@bacik.io>
Subject: [PATCH 6/8] blk-cgroup: Store gendisk pointer in blkcg_gq
Date: Thu, 17 Dec 2026 12:53:18 -0800
Message-ID: <833b255ac020b3285b9d2616da3e951fc63405ce.1797540420.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <cover.1797540420.git.bvanassche@acm.org>
References: <cover.1797540420.git.bvanassche@acm.org>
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

Add a struct gendisk *disk pointer to struct blkcg_gq and pin the
whole-disk block_device inode with a new bdev_hold() helper (paired with
bdev_drop() in __blkg_free()) so that blkg->disk and blkg->disk->bdi
remain valid until asynchronous blkg teardown finishes.

Unlike get_device(disk_to_dev(disk)), pinning disk->part0 via ihold()
does not hold a device reference and therefore does not prevent
disk_release() -> blkcg_exit_disk() from running.  Because bdev_drop()
releases the gendisk and its backing_dev_info in bdev_free_inode() after
an RCU grace period, blkg_dev_name() and asynchronous blkg_free_workfn()
can safely dereference blkg->disk without racing against disk_release()
or shared-queue q->disk reassignment.  Because blkg_dev_name() now
always returns a non-NULL string via bdi_dev_name(), remove the
unreachable NULL checks at its callers.

Take the bdev_hold() reference at the end of blkg_alloc() so atomic
GFP_NOWAIT allocation failures never invoke bdev_drop()/iput().  In
blkcg_init_disk(), insert the root blkg directly and free it
synchronously via __blkg_free() on error so __alloc_disk_node()'s error
path cannot free the gendisk while an asynchronous free work item is
still pending.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/bdev.c              |  5 +++
 block/blk-cgroup-rwstat.c |  3 --
 block/blk-cgroup.c        | 70 +++++++++++++++++++++++++--------------
 block/blk-cgroup.h        |  5 +--
 block/blk-iocost.c        | 12 ++-----
 block/blk-iolatency.c     |  6 ++--
 block/blk-throttle.c      |  3 --
 block/blk.h               |  1 +
 8 files changed, 60 insertions(+), 45 deletions(-)

diff --git a/block/bdev.c b/block/bdev.c
index d711972b0102..d3527525e38c 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -556,6 +556,11 @@ void bdev_unhash(struct block_device *bdev)
 	remove_inode_hash(BD_INODE(bdev));
 }
=20
+void bdev_hold(struct block_device *bdev)
+{
+	ihold(BD_INODE(bdev));
+}
+
 void bdev_drop(struct block_device *bdev)
 {
 	iput(BD_INODE(bdev));
diff --git a/block/blk-cgroup-rwstat.c b/block/blk-cgroup-rwstat.c
index 2e9bf081cce2..7c34f9c06fb9 100644
--- a/block/blk-cgroup-rwstat.c
+++ b/block/blk-cgroup-rwstat.c
@@ -47,9 +47,6 @@ u64 __blkg_prfill_rwstat(struct seq_file *sf, struct bl=
kg_policy_data *pd,
 	u64 v;
 	int i;
=20
-	if (!dname)
-		return 0;
-
 	for (i =3D 0; i < BLKG_RWSTAT_NR; i++)
 		seq_printf(sf, "%s %s %llu\n", dname, rwstr[i],
 			   rwstat->cnt[i]);
diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 94bce108351c..d27923290e17 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -117,10 +117,9 @@ static struct cgroup_subsys_state *blkcg_css(void)
 	return task_css(current, io_cgrp_id);
 }
=20
-static void blkg_free_workfn(struct work_struct *work)
+static void __blkg_free(struct blkcg_gq *blkg)
 {
-	struct blkcg_gq *blkg =3D container_of(work, struct blkcg_gq,
-					     free_work);
+	struct gendisk *disk =3D blkg->disk;
 	struct request_queue *q =3D blkg->q;
 	int i;
=20
@@ -155,11 +154,20 @@ static void blkg_free_workfn(struct work_struct *wo=
rk)
 	 */
 	css_put(&blkg->blkcg->css);
 	blk_put_queue(q);
+	bdev_drop(disk->part0);
 	free_percpu(blkg->iostat_cpu);
 	percpu_ref_exit(&blkg->refcnt);
 	kfree(blkg);
 }
=20
+static void blkg_free_workfn(struct work_struct *work)
+{
+	struct blkcg_gq *blkg =3D container_of(work, struct blkcg_gq,
+					     free_work);
+
+	__blkg_free(blkg);
+}
+
 /**
  * blkg_free - free a blkg
  * @blkg: blkg to free
@@ -345,6 +353,7 @@ static struct blkcg_gq *blkg_alloc(struct blkcg *blkc=
g, struct gendisk *disk,
 	if (!css_tryget_online(&blkcg->css))
 		goto out_put_queue;
=20
+	blkg->disk =3D disk;
 	blkg->q =3D disk->queue;
 	INIT_LIST_HEAD(&blkg->q_node);
 	blkg->blkcg =3D blkcg;
@@ -378,6 +387,14 @@ static struct blkcg_gq *blkg_alloc(struct blkcg *blk=
cg, struct gendisk *disk,
 		pd->online =3D false;
 	}
=20
+	/*
+	 * Pin the whole-disk bdev inode so @disk and @disk->bdi stay alive
+	 * until __blkg_free() finishes.  Taking a device reference via
+	 * get_device() would create a circular reference because
+	 * disk_release() is what tears down blkgs.  Take this reference last
+	 * so GFP_NOWAIT failure paths never call bdev_drop()/iput().
+	 */
+	bdev_hold(disk->part0);
 	return blkg;
=20
 out_free_pds:
@@ -705,9 +722,7 @@ static int blkcg_reset_stats(struct cgroup_subsys_sta=
te *css,
=20
 const char *blkg_dev_name(struct blkcg_gq *blkg)
 {
-	if (!blkg->q->disk)
-		return NULL;
-	return bdi_dev_name(blkg->q->disk->bdi);
+	return bdi_dev_name(blkg->disk->bdi);
 }
=20
 /**
@@ -765,12 +780,8 @@ EXPORT_SYMBOL_GPL(blkcg_print_blkgs);
  */
 u64 __blkg_prfill_u64(struct seq_file *sf, struct blkg_policy_data *pd, =
u64 v)
 {
-	const char *dname =3D blkg_dev_name(pd->blkg);
-
-	if (!dname)
-		return 0;
-
-	seq_printf(sf, "%s %llu\n", dname, (unsigned long long)v);
+	seq_printf(sf, "%s %llu\n", blkg_dev_name(pd->blkg),
+		   (unsigned long long)v);
 	return v;
 }
 EXPORT_SYMBOL_GPL(__blkg_prfill_u64);
@@ -1164,18 +1175,13 @@ static void blkcg_print_one_stat(struct blkcg_gq =
*blkg, struct seq_file *s)
 {
 	struct blkg_iostat_set *bis =3D &blkg->iostat;
 	u64 rbytes, wbytes, rios, wios, dbytes, dios;
-	const char *dname;
 	unsigned seq;
 	int i;
=20
 	if (!blkg->online)
 		return;
=20
-	dname =3D blkg_dev_name(blkg);
-	if (!dname)
-		return;
-
-	seq_printf(s, "%s ", dname);
+	seq_printf(s, "%s ", blkg_dev_name(blkg));
=20
 	do {
 		seq =3D u64_stats_fetch_begin(&bis->sync);
@@ -1504,8 +1510,9 @@ void blkg_init_queue(struct request_queue *q)
 int blkcg_init_disk(struct gendisk *disk)
 {
 	struct request_queue *q =3D disk->queue;
-	struct blkcg_gq *new_blkg, *blkg;
+	struct blkcg_gq *blkg;
 	bool preloaded;
+	int ret;
=20
 	/*
 	 * If the queue is shared across disk rebind (e.g., SCSI), the
@@ -1522,18 +1529,30 @@ int blkcg_init_disk(struct gendisk *disk)
 			     &q->blkcg_mutex);
 	mutex_unlock(&q->blkcg_mutex);
=20
-	new_blkg =3D blkg_alloc(&blkcg_root, disk, GFP_KERNEL);
-	if (!new_blkg)
+	blkg =3D blkg_alloc(&blkcg_root, disk, GFP_KERNEL);
+	if (!blkg)
 		return -ENOMEM;
=20
 	preloaded =3D !radix_tree_preload(GFP_KERNEL);
=20
 	/* Make sure the root blkg exists. */
-	/* spin_lock_irq can serve as RCU read-side critical section. */
 	spin_lock_irq(&q->queue_lock);
-	blkg =3D blkg_create(&blkcg_root, disk, new_blkg);
-	if (IS_ERR(blkg))
+	if (blk_queue_dying(q)) {
+		ret =3D -ENODEV;
 		goto err_unlock;
+	}
+
+	spin_lock(&blkcg_root.lock);
+	ret =3D radix_tree_insert(&blkcg_root.blkg_tree, q->id, blkg);
+	if (likely(!ret)) {
+		hlist_add_head_rcu(&blkg->blkcg_node, &blkcg_root.blkg_list);
+		list_add(&blkg->q_node, &q->blkg_list);
+		blkg->online =3D true;
+	}
+	spin_unlock(&blkcg_root.lock);
+	if (ret)
+		goto err_unlock;
+
 	q->root_blkg =3D blkg;
 	spin_unlock_irq(&q->queue_lock);
=20
@@ -1546,7 +1565,8 @@ int blkcg_init_disk(struct gendisk *disk)
 	spin_unlock_irq(&q->queue_lock);
 	if (preloaded)
 		radix_tree_preload_end();
-	return PTR_ERR(blkg);
+	__blkg_free(blkg);
+	return ret;
 }
=20
 void blkcg_exit_disk(struct gendisk *disk)
diff --git a/block/blk-cgroup.h b/block/blk-cgroup.h
index 2041330af81c..6b992cb4a170 100644
--- a/block/blk-cgroup.h
+++ b/block/blk-cgroup.h
@@ -52,9 +52,10 @@ struct blkg_iostat_set {
 	struct blkg_iostat		last;
 };
=20
-/* association between a blk cgroup and a request queue */
+/* association between a blk cgroup and a gendisk */
 struct blkcg_gq {
-	/* Pointer to the associated request_queue */
+	/* Pointer to the associated gendisk and request_queue */
+	struct gendisk			*disk;
 	struct request_queue		*q;
 	struct list_head		q_node;
 	struct hlist_node		blkcg_node;
diff --git a/block/blk-iocost.c b/block/blk-iocost.c
index cc7e4acac4fc..20b428d74408 100644
--- a/block/blk-iocost.c
+++ b/block/blk-iocost.c
@@ -3220,11 +3220,11 @@ static void ioc_pd_stat(struct blkg_policy_data *=
pd, struct seq_file *s)
 static u64 ioc_weight_prfill(struct seq_file *sf, struct blkg_policy_dat=
a *pd,
 			     int off)
 {
-	const char *dname =3D blkg_dev_name(pd->blkg);
 	struct ioc_gq *iocg =3D pd_to_iocg(pd);
=20
-	if (dname && iocg->cfg_weight)
-		seq_printf(sf, "%s %u\n", dname, iocg->cfg_weight / WEIGHT_ONE);
+	if (iocg->cfg_weight)
+		seq_printf(sf, "%s %u\n", blkg_dev_name(pd->blkg),
+			   iocg->cfg_weight / WEIGHT_ONE);
 	return 0;
 }
=20
@@ -3323,9 +3323,6 @@ static u64 ioc_qos_prfill(struct seq_file *sf, stru=
ct blkg_policy_data *pd,
 	const char *dname =3D blkg_dev_name(pd->blkg);
 	struct ioc *ioc =3D pd_to_iocg(pd)->ioc;
=20
-	if (!dname)
-		return 0;
-
 	spin_lock_irq(&ioc->lock);
 	seq_printf(sf, "%s enable=3D%d ctrl=3D%s rpct=3D%u.%02u rlat=3D%u wpct=3D=
%u.%02u wlat=3D%u min=3D%u.%02u max=3D%u.%02u\n",
 		   dname, ioc->enabled, ioc->user_qos_params ? "user" : "auto",
@@ -3539,9 +3536,6 @@ static u64 ioc_cost_model_prfill(struct seq_file *s=
f,
 	struct ioc *ioc =3D pd_to_iocg(pd)->ioc;
 	u64 *u =3D ioc->params.i_lcoefs;
=20
-	if (!dname)
-		return 0;
-
 	spin_lock_irq(&ioc->lock);
 	seq_printf(sf, "%s ctrl=3D%s model=3Dlinear "
 		   "rbps=3D%llu rseqiops=3D%llu rrandiops=3D%llu "
diff --git a/block/blk-iolatency.c b/block/blk-iolatency.c
index a3bd153c67be..a096aebff0c6 100644
--- a/block/blk-iolatency.c
+++ b/block/blk-iolatency.c
@@ -903,12 +903,12 @@ static u64 iolatency_prfill_limit(struct seq_file *=
sf,
 				  struct blkg_policy_data *pd, int off)
 {
 	struct iolatency_grp *iolat =3D pd_to_lat(pd);
-	const char *dname =3D blkg_dev_name(pd->blkg);
=20
-	if (!dname || !iolat->min_lat_nsec)
+	if (!iolat->min_lat_nsec)
 		return 0;
 	seq_printf(sf, "%s target=3D%llu\n",
-		   dname, div_u64(iolat->min_lat_nsec, NSEC_PER_USEC));
+		   blkg_dev_name(pd->blkg),
+		   div_u64(iolat->min_lat_nsec, NSEC_PER_USEC));
 	return 0;
 }
=20
diff --git a/block/blk-throttle.c b/block/blk-throttle.c
index 7a44f456b85a..af183dd74e0d 100644
--- a/block/blk-throttle.c
+++ b/block/blk-throttle.c
@@ -1498,9 +1498,6 @@ static u64 tg_prfill_limit(struct seq_file *sf, str=
uct blkg_policy_data *pd,
 	u64 bps_dft;
 	unsigned int iops_dft;
=20
-	if (!dname)
-		return 0;
-
 	bps_dft =3D U64_MAX;
 	iops_dft =3D UINT_MAX;
=20
diff --git a/block/blk.h b/block/blk.h
index cd68f515f28c..5fc8a62d5fc0 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -664,6 +664,7 @@ static inline int blk_ioctl_zone_storage_elements(str=
uct block_device *bdev,
 struct block_device *bdev_alloc(struct gendisk *disk, u8 partno);
 void bdev_add(struct block_device *bdev, dev_t dev);
 void bdev_unhash(struct block_device *bdev);
+void bdev_hold(struct block_device *bdev);
 void bdev_drop(struct block_device *bdev);
=20
 int blk_alloc_ext_minor(void);
