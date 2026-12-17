Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540886;
	b=iE2xVGjp1hu5SRDNi+ynf90/A5YV9hMsbVKmQBBRrbJUNvT7s2Z5OLzIr/QgP/z6cBI6
	 ObExsM6MG3QeYhbDyNbsxZTqF0+i+i2E4PAmoQKB54tdp2oe7LiKT5YnNS+yr8OktuH+Q
	 950wUu+62p5Abza5JgkpIRpsI76sK5m8ZiXzQvkD785pUTT1XVn85v1QUoXd9tuervgJZ
	 sTpTjqPSnsPZN/va3p9n0of/aukY78QOMlxqj9UndyJiJJ1Pzr7KinODiLuDpbHSJGUY3
	 Uicqsz2BhJyUIXtPLAEHelWmpx3dyORqVaUDNTDpDKRv8uQORCLUCLNyGsc8FdB+Otg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=0QRImVTVb509EsDTCAVcASzHsLxYphwpvAJsBIIbpys=;
	b=tci7MFP6vBgkBfw1/zcYHD6OHxp0wi33pO7avSfqmwn8eFPNyX4la5nvveqFTUMcfsOv
	 E64AP1+U6pNMbWX3OCXyQibrKD+0K38Vmsv+sIsosCIkfPh3SK7h02C8ltYDXHvuC+Hqa
	 twfqPRw/Fq8CTVeB6AGv83iaA8DZ41VyYE4qSrmR6hvEhJk9y/3M4NJrJCAgX5Ht8u0je
	 C5iWTvJP7SnUkjocLChi26/c4isiPMQ1/DdzH4pcDG3w2gYq9b8o6zb9AuQ3Dja8hamfT
	 x9ETG24k5VpO/pU1Sg/cOHD5bYvYKrx5ihiadUz5LDruMrEE2xj/uAAoazTZUsUW99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=D0UePCPi;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD93606A32C
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD93606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=D0UePCPi
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jr31x2NCCzlfhPv;
	Thu, 17 Dec 2026 20:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797540844; x=1800132845; bh=0QRIm
	VTVb509EsDTCAVcASzHsLxYphwpvAJsBIIbpys=; b=D0UePCPihMpfAM4WlSjzW
	YvhektKgax5pOzpnajOprMDnkXb8AZxtyKCQwRlvB2kNXGJnwmGejolK549+fiNT
	EMlGvty94xaBuAlxbogAR/cUeA7y0Pq/6AbRiT113NppC1V/Av8gfHD3vCNCE1y8
	pkxgjoATBTQoHMqPCrZSZ69vwubo6hwZx8wv+3cNWnYkb6RU/6pHvbsK9m1Zyl+3
	DNI3+emeaRqdxX8YBRXgPrnAD0NfJDliqszDe+AdEdsXQx5/bekBabDmt/LZyhC0
	AdULm2HyiBQtYD29QkWT2KWufmlhGDCozV34kPk+9vZmvaaf/pi2QLD+PR8PuBJa
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 5Ttl9R4BR0aK; Thu, 17 Dec 2026 20:54:04 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jr3171nxvzlgqql;
	Thu, 17 Dec 2026 20:54:03 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	Yu Kuai <yukuai@fygo.io>,
	Josef Bacik <josef@bacik.io>,
	Tao Cui <cuitao@kylinos.cn>,
	Yousef Alhouseen <alhouseenyousef@gmail.com>,
	Kunhai Dai <daikunhai@didiglobal.com>,
	Ming Lei <ming.lei@redhat.com>,
	Chaitanya Kulkarni <kch@nvidia.com>
Subject: [PATCH 8/8] blk-cgroup: Move per-disk blkcg state from request_queue to gendisk
Date: Thu, 17 Dec 2026 12:53:20 -0800
Message-ID: <1bad86eb68572cc125c81c2e4f20a9209a091af6.1797540420.git.bvanassche@acm.org>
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

Commit 1059699f87eb ("block: move blkcg initialization/destroy into disk
allocation/release handler") moved blkcg_init_disk() and
blkcg_exit_disk() to gendisk allocation and disk_release(), while
leaving the per-disk blkcg fields (blkcg_pols, root_blkg, blkg_list,
blkcg_mutex) and the blkcg->blkg_tree radix-tree key (q->id) on struct
request_queue.

For drivers whose gendisks share an existing request_queue across
unbind/rebind (such as SCSI sd and sr), an open handle on the old
gendisk delays disk_release() -> blkcg_exit_disk() indefinitely.
Commit 3dbaacf6ab68 ("blk-cgroup: wait for blkcg cleanup before
initializing new disk") avoided the resulting -EEXIST collision in
blkcg->blkg_tree by waiting in blkcg_init_disk() for q->root_blkg to
become NULL, and commit 534982cd0d96 ("blk-cgroup: wait for old blkgs to
leave queue before disk rebind") extended that wait until q->blkg_list
is empty.  Both turn unbind + rebind with an open disk handle into an
unbounded uninterruptible hang while holding the SCSI device lock.

Move blkcg_pols, root_blkg, blkg_list, and blkcg_mutex from struct
request_queue to struct gendisk, and allocate a per-disk blkcg_id from a
new blkcg_disk_ida in blkcg_init_disk().  Key blkcg->blkg_tree by
disk->blkcg_id, free disk->blkcg_id in bdev_free_inode() after all
blkg_free_workfn() references to disk->part0 and an RCU grace period
have completed, and assert that disk->root_blkg is NULL and
disk->blkg_list is empty in blkcg_free_disk_id().  Remove
blkg_init_queue() and the wait_var_event_mutex() / wake_up_var_locked()
synchronization between blkcg_init_disk(), blkg_destroy_all(), and
__blkg_free(), make bio_blkg() and bfqg_stats_update_legacy_io() fall
back to the root blkg of the bio's gendisk, update the !CONFIG_BLK_CGROUP
blkg_lookup() stub to match, assert disk->blkcg_mutex and queue_lock in
blkcg_policy_teardown_pds(), and update tools/cgroup/iocost_monitor.py
to match blkg->disk->disk_name and key blkg_tree lookups by
disk->blkcg_id.

This allows a newly bound gendisk on a shared request_queue to
initialize its own independent blkcg state immediately without waiting
for the previous gendisk's disk_release().

Fixes: 534982cd0d96 ("blk-cgroup: wait for old blkgs to leave queue befor=
e disk rebind")
Fixes: 3dbaacf6ab68 ("blk-cgroup: wait for blkcg cleanup before initializ=
ing new disk")
Fixes: 1059699f87eb ("block: move blkcg initialization/destroy into disk =
allocation/release handler")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/bdev.c                   |   2 +
 block/bfq-cgroup.c             |  14 ++--
 block/blk-cgroup.c             | 149 ++++++++++++++++-----------------
 block/blk-cgroup.h             |  37 ++++----
 block/blk-core.c               |   2 -
 block/blk-iolatency.c          |   2 +-
 block/blk-throttle.c           |   8 +-
 block/blk-throttle.h           |   2 +-
 include/linux/blkdev.h         |  13 +--
 tools/cgroup/iocost_monitor.py |  24 +++---
 10 files changed, 128 insertions(+), 125 deletions(-)

diff --git a/block/bdev.c b/block/bdev.c
index d3527525e38c..f79dc477c508 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -29,6 +29,7 @@
 #include <linux/stat.h>
 #include "../fs/internal.h"
 #include "blk.h"
+#include "blk-cgroup.h"
=20
 /* Should we allow writing to mounted block devices? */
 static bool bdev_allow_write_mounted =3D IS_ENABLED(CONFIG_BLK_DEV_WRITE=
_MOUNTED);
@@ -442,6 +443,7 @@ static void bdev_free_inode(struct inode *inode)
=20
 	if (!bdev_is_partition(bdev)) {
 		if (bdev->bd_disk) {
+			blkcg_free_disk_id(bdev->bd_disk);
 			if (bdev->bd_disk->bdi)
 				bdi_put(bdev->bd_disk->bdi);
 			kfree(bdev->bd_disk->random);
diff --git a/block/bfq-cgroup.c b/block/bfq-cgroup.c
index 6039c6394689..069cfb6a0260 100644
--- a/block/bfq-cgroup.c
+++ b/block/bfq-cgroup.c
@@ -363,7 +363,7 @@ void bfqg_and_blkg_put(struct bfq_group *bfqg)
=20
 void bfqg_stats_update_legacy_io(struct request_queue *q, struct request=
 *rq)
 {
-	struct bfq_group *bfqg =3D blkg_to_bfqg(rq->bio->bi_blkg ?: q->root_blk=
g);
+	struct bfq_group *bfqg =3D blkg_to_bfqg(bio_blkg(rq->bio));
=20
 	if (!bfqg)
 		return;
@@ -944,13 +944,14 @@ static void bfq_pd_offline(struct blkg_policy_data =
*pd)
 void bfq_end_wr_async(struct bfq_data *bfqd)
 {
 	struct request_queue *q =3D bfqd->queue;
+	struct gendisk *disk =3D q->disk;
 	struct blkcg_gq *blkg;
=20
-	mutex_lock(&q->blkcg_mutex);
+	mutex_lock(&disk->blkcg_mutex);
 	spin_lock_irq(&q->queue_lock);
 	spin_lock(&bfqd->lock);
=20
-	list_for_each_entry(blkg, &q->blkg_list, q_node) {
+	list_for_each_entry(blkg, &disk->blkg_list, q_node) {
 		struct bfq_group *bfqg =3D blkg_to_bfqg(blkg);
=20
 		bfq_end_wr_async_queues(bfqd, bfqg);
@@ -959,7 +960,7 @@ void bfq_end_wr_async(struct bfq_data *bfqd)
=20
 	spin_unlock(&bfqd->lock);
 	spin_unlock_irq(&q->queue_lock);
-	mutex_unlock(&q->blkcg_mutex);
+	mutex_unlock(&disk->blkcg_mutex);
 }
=20
 static int bfq_io_show_weight_legacy(struct seq_file *sf, void *v)
@@ -1253,13 +1254,14 @@ static int bfqg_print_avg_queue_size(struct seq_f=
ile *sf, void *v)
=20
 struct bfq_group *bfq_create_group_hierarchy(struct bfq_data *bfqd, int =
node)
 {
+	struct gendisk *disk =3D bfqd->queue->disk;
 	int ret;
=20
-	ret =3D blkcg_activate_policy(bfqd->queue->disk, &blkcg_policy_bfq);
+	ret =3D blkcg_activate_policy(disk, &blkcg_policy_bfq);
 	if (ret)
 		return NULL;
=20
-	return blkg_to_bfqg(bfqd->queue->root_blkg);
+	return blkg_to_bfqg(disk->root_blkg);
 }
=20
 struct blkcg_policy blkcg_policy_bfq =3D {
diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index d27923290e17..57ad6da8791e 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -24,7 +24,7 @@
 #include <linux/backing-dev.h>
 #include <linux/slab.h>
 #include <linux/delay.h>
-#include <linux/wait_bit.h>
+#include <linux/idr.h>
 #include <linux/atomic.h>
 #include <linux/ctype.h>
 #include <linux/resume_user_mode.h>
@@ -37,6 +37,8 @@
=20
 static void __blkcg_rstat_flush(struct blkcg *blkcg, int cpu);
=20
+static DEFINE_IDA(blkcg_disk_ida);
+
 /*
  * blkcg_pol_mutex protects blkcg_policy[] and policy [de]activation.
  * blkcg_pol_register_mutex nests outside of it and synchronizes entire
@@ -135,7 +137,7 @@ static void __blkg_free(struct blkcg_gq *blkg)
 	 * blkcg_mutex is used to synchronize blkg_free_workfn() and
 	 * blkcg_deactivate_policy().
 	 */
-	mutex_lock(&q->blkcg_mutex);
+	mutex_lock(&disk->blkcg_mutex);
 	for (i =3D 0; i < BLKCG_MAX_POLS; i++)
 		if (blkg->pd[i])
 			blkcg_policy[i]->pd_free_fn(blkg->pd[i]);
@@ -144,13 +146,12 @@ static void __blkg_free(struct blkcg_gq *blkg)
 	spin_lock_irq(&q->queue_lock);
 	list_del_init(&blkg->q_node);
 	spin_unlock_irq(&q->queue_lock);
-	if (blkg->blkcg =3D=3D &blkcg_root)
-		wake_up_var_locked(&q->blkg_list, &q->blkcg_mutex);
-	mutex_unlock(&q->blkcg_mutex);
+	mutex_unlock(&disk->blkcg_mutex);
=20
 	/*
-	 * Release blkcg css ref only after blkg is removed from q->blkg_list,
-	 * so concurrent iterators won't see a blkg with a freed blkcg.
+	 * Release blkcg css ref only after blkg is removed from
+	 * disk->blkg_list, so concurrent iterators won't see a blkg with a
+	 * freed blkcg.
 	 */
 	css_put(&blkg->blkcg->css);
 	blk_put_queue(q);
@@ -374,7 +375,7 @@ static struct blkcg_gq *blkg_alloc(struct blkcg *blkc=
g, struct gendisk *disk,
 		struct blkcg_policy *pol =3D blkcg_policy[i];
 		struct blkg_policy_data *pd;
=20
-		if (!blkcg_policy_enabled(disk->queue, pol))
+		if (!blkcg_policy_enabled(disk, pol))
 			continue;
=20
 		/* alloc per-policy data and attach it to blkg */
@@ -443,7 +444,7 @@ static struct blkcg_gq *blkg_create(struct blkcg *blk=
cg, struct gendisk *disk,
=20
 	/* link parent */
 	if (blkcg_parent(blkcg)) {
-		blkg->parent =3D blkg_lookup(blkcg_parent(blkcg), disk->queue);
+		blkg->parent =3D blkg_lookup(blkcg_parent(blkcg), disk);
 		if (WARN_ON_ONCE(!blkg->parent)) {
 			ret =3D -ENODEV;
 			goto err_free_blkg;
@@ -461,10 +462,10 @@ static struct blkcg_gq *blkg_create(struct blkcg *b=
lkcg, struct gendisk *disk,
=20
 	/* insert */
 	spin_lock(&blkcg->lock);
-	ret =3D radix_tree_insert(&blkcg->blkg_tree, disk->queue->id, blkg);
+	ret =3D radix_tree_insert(&blkcg->blkg_tree, disk->blkcg_id, blkg);
 	if (likely(!ret)) {
 		hlist_add_head_rcu(&blkg->blkcg_node, &blkcg->blkg_list);
-		list_add(&blkg->q_node, &disk->queue->blkg_list);
+		list_add(&blkg->q_node, &disk->blkg_list);
=20
 		for (i =3D 0; i < BLKCG_MAX_POLS; i++) {
 			struct blkcg_policy *pol =3D blkcg_policy[i];
@@ -515,7 +516,7 @@ blkg_lookup_create(struct blkcg *blkcg, struct gendis=
k *disk)
 	lockdep_assert_in_rcu_read_lock();
=20
 	spin_lock_irqsave(&q->queue_lock, flags);
-	blkg =3D blkg_lookup(blkcg, q);
+	blkg =3D blkg_lookup(blkcg, disk);
 	if (blkg) {
 		if (blkcg !=3D &blkcg_root &&
 		    blkg !=3D rcu_access_pointer(blkcg->blkg_hint))
@@ -531,10 +532,10 @@ blkg_lookup_create(struct blkcg *blkcg, struct gend=
isk *disk)
 	while (true) {
 		struct blkcg *pos =3D blkcg;
 		struct blkcg *parent =3D blkcg_parent(blkcg);
-		struct blkcg_gq *ret_blkg =3D q->root_blkg;
+		struct blkcg_gq *ret_blkg =3D disk->root_blkg;
=20
 		while (parent) {
-			blkg =3D blkg_lookup(parent, q);
+			blkg =3D blkg_lookup(parent, disk);
 			if (blkg) {
 				/* remember closest blkg */
 				ret_blkg =3D blkg;
@@ -587,7 +588,7 @@ static void blkg_destroy(struct blkcg_gq *blkg)
=20
 	blkg->online =3D false;
=20
-	radix_tree_delete(&blkcg->blkg_tree, blkg->q->id);
+	radix_tree_delete(&blkcg->blkg_tree, blkg->disk->blkcg_id);
 	hlist_del_init_rcu(&blkg->blkcg_node);
=20
 	/*
@@ -613,9 +614,9 @@ static void blkg_destroy_all(struct gendisk *disk)
 	int i;
=20
 restart:
-	mutex_lock(&q->blkcg_mutex);
+	mutex_lock(&disk->blkcg_mutex);
 	spin_lock_irq(&q->queue_lock);
-	list_for_each_entry(blkg, &q->blkg_list, q_node) {
+	list_for_each_entry(blkg, &disk->blkg_list, q_node) {
 		struct blkcg *blkcg =3D blkg->blkcg;
=20
 		if (hlist_unhashed(&blkg->blkcg_node))
@@ -632,7 +633,7 @@ static void blkg_destroy_all(struct gendisk *disk)
 		if (!(--count)) {
 			count =3D BLKG_DESTROY_BATCH_SIZE;
 			spin_unlock_irq(&q->queue_lock);
-			mutex_unlock(&q->blkcg_mutex);
+			mutex_unlock(&disk->blkcg_mutex);
 			cond_resched();
 			goto restart;
 		}
@@ -647,13 +648,12 @@ static void blkg_destroy_all(struct gendisk *disk)
 		struct blkcg_policy *pol =3D blkcg_policy[i];
=20
 		if (pol)
-			clear_bit(pol->plid, q->blkcg_pols);
+			clear_bit(pol->plid, disk->blkcg_pols);
 	}
=20
-	q->root_blkg =3D NULL;
+	disk->root_blkg =3D NULL;
 	spin_unlock_irq(&q->queue_lock);
-	wake_up_var_locked(&q->blkg_list, &q->blkcg_mutex);
-	mutex_unlock(&q->blkcg_mutex);
+	mutex_unlock(&disk->blkcg_mutex);
 }
=20
 static void blkg_iostat_set(struct blkg_iostat *dst, struct blkg_iostat =
*src)
@@ -756,7 +756,7 @@ void blkcg_print_blkgs(struct seq_file *sf, struct bl=
kcg *blkcg,
 	hlist_for_each_entry_rcu(blkg, &blkcg->blkg_list, blkcg_node) {
 		struct blkg_policy_data *pd;
=20
-		if (!blkcg_policy_enabled(blkg->q, pol))
+		if (!blkcg_policy_enabled(blkg->disk, pol))
 			continue;
=20
 		pd =3D blkg_to_pd(blkg, pol);
@@ -881,15 +881,15 @@ int blkg_conf_prep(struct blkcg *blkcg, const struc=
t blkcg_policy *pol,
 	q =3D disk->queue;
=20
 	/* Prevent concurrent with blkcg_deactivate_policy() */
-	mutex_lock(&q->blkcg_mutex);
+	mutex_lock(&disk->blkcg_mutex);
 	spin_lock_irq(&q->queue_lock);
=20
-	if (!blkcg_policy_enabled(q, pol)) {
+	if (!blkcg_policy_enabled(disk, pol)) {
 		ret =3D -EOPNOTSUPP;
 		goto fail_unlock;
 	}
=20
-	blkg =3D blkg_lookup(blkcg, q);
+	blkg =3D blkg_lookup(blkcg, disk);
 	if (blkg)
 		goto success;
=20
@@ -903,7 +903,7 @@ int blkg_conf_prep(struct blkcg *blkcg, const struct =
blkcg_policy *pol,
 		struct blkcg_gq *new_blkg;
=20
 		parent =3D blkcg_parent(blkcg);
-		while (parent && !blkg_lookup(parent, q)) {
+		while (parent && !blkg_lookup(parent, disk)) {
 			pos =3D parent;
 			parent =3D blkcg_parent(parent);
 		}
@@ -929,13 +929,13 @@ int blkg_conf_prep(struct blkcg *blkcg, const struc=
t blkcg_policy *pol,
=20
 		spin_lock_irq(&q->queue_lock);
=20
-		if (!blkcg_policy_enabled(q, pol)) {
+		if (!blkcg_policy_enabled(disk, pol)) {
 			blkg_free(new_blkg);
 			ret =3D -EOPNOTSUPP;
 			goto fail_preloaded;
 		}
=20
-		blkg =3D blkg_lookup(pos, q);
+		blkg =3D blkg_lookup(pos, disk);
 		if (blkg) {
 			blkg_free(new_blkg);
 		} else {
@@ -952,7 +952,7 @@ int blkg_conf_prep(struct blkcg *blkcg, const struct =
blkcg_policy *pol,
 			goto success;
 	}
 success:
-	mutex_unlock(&q->blkcg_mutex);
+	mutex_unlock(&disk->blkcg_mutex);
 	ctx->blkg =3D blkg;
 	return 0;
=20
@@ -961,7 +961,7 @@ int blkg_conf_prep(struct blkcg *blkcg, const struct =
blkcg_policy *pol,
 fail_unlock:
 	spin_unlock_irq(&q->queue_lock);
 fail_exit:
-	mutex_unlock(&q->blkcg_mutex);
+	mutex_unlock(&disk->blkcg_mutex);
 	/*
 	 * If queue was bypassing, we should retry.  Do so after a
 	 * short msleep().  It isn't strictly necessary but queue
@@ -1139,7 +1139,7 @@ static void blkcg_fill_root_iostats(void)
 	class_dev_iter_init(&iter, &block_class, NULL, &disk_type);
 	while ((dev =3D class_dev_iter_next(&iter))) {
 		struct block_device *bdev =3D dev_to_bdev(dev);
-		struct blkcg_gq *blkg =3D bdev->bd_disk->queue->root_blkg;
+		struct blkcg_gq *blkg =3D bdev->bd_disk->root_blkg;
 		struct blkg_iostat tmp;
 		int cpu;
 		unsigned long flags;
@@ -1501,10 +1501,11 @@ static int blkcg_css_online(struct cgroup_subsys_=
state *css)
 	return 0;
 }
=20
-void blkg_init_queue(struct request_queue *q)
+void blkcg_free_disk_id(struct gendisk *disk)
 {
-	INIT_LIST_HEAD(&q->blkg_list);
-	mutex_init(&q->blkcg_mutex);
+	WARN_ON_ONCE(disk->root_blkg || !list_empty(&disk->blkg_list));
+	ida_free(&blkcg_disk_ida, disk->blkcg_id);
+	disk->blkcg_id =3D -1;
 }
=20
 int blkcg_init_disk(struct gendisk *disk)
@@ -1514,24 +1515,17 @@ int blkcg_init_disk(struct gendisk *disk)
 	bool preloaded;
 	int ret;
=20
-	/*
-	 * If the queue is shared across disk rebind (e.g., SCSI), the
-	 * previous disk's blkcg state is cleaned up asynchronously via
-	 * disk_release() -> blkcg_exit_disk(). Wait for root_blkg to be cleare=
d
-	 * after blkcg_pols so the new root blkg does not allocate policy data
-	 * for the previous disk's policies. Also wait for all old blkgs to
-	 * finish policy cleanup and leave blkg_list before initializing new
-	 * per-disk state on the queue.
-	 */
-	mutex_lock(&q->blkcg_mutex);
-	wait_var_event_mutex(&q->blkg_list,
-			     !q->root_blkg && list_empty(&q->blkg_list),
-			     &q->blkcg_mutex);
-	mutex_unlock(&q->blkcg_mutex);
+	INIT_LIST_HEAD(&disk->blkg_list);
+	mutex_init(&disk->blkcg_mutex);
+	disk->blkcg_id =3D ida_alloc(&blkcg_disk_ida, GFP_KERNEL);
+	if (disk->blkcg_id < 0)
+		return disk->blkcg_id;
=20
 	blkg =3D blkg_alloc(&blkcg_root, disk, GFP_KERNEL);
-	if (!blkg)
-		return -ENOMEM;
+	if (!blkg) {
+		ret =3D -ENOMEM;
+		goto err_free_id;
+	}
=20
 	preloaded =3D !radix_tree_preload(GFP_KERNEL);
=20
@@ -1543,17 +1537,17 @@ int blkcg_init_disk(struct gendisk *disk)
 	}
=20
 	spin_lock(&blkcg_root.lock);
-	ret =3D radix_tree_insert(&blkcg_root.blkg_tree, q->id, blkg);
+	ret =3D radix_tree_insert(&blkcg_root.blkg_tree, disk->blkcg_id, blkg);
 	if (likely(!ret)) {
 		hlist_add_head_rcu(&blkg->blkcg_node, &blkcg_root.blkg_list);
-		list_add(&blkg->q_node, &q->blkg_list);
+		list_add(&blkg->q_node, &disk->blkg_list);
 		blkg->online =3D true;
 	}
 	spin_unlock(&blkcg_root.lock);
 	if (ret)
 		goto err_unlock;
=20
-	q->root_blkg =3D blkg;
+	disk->root_blkg =3D blkg;
 	spin_unlock_irq(&q->queue_lock);
=20
 	if (preloaded)
@@ -1566,6 +1560,8 @@ int blkcg_init_disk(struct gendisk *disk)
 	if (preloaded)
 		radix_tree_preload_end();
 	__blkg_free(blkg);
+err_free_id:
+	blkcg_free_disk_id(disk);
 	return ret;
 }
=20
@@ -1604,14 +1600,17 @@ struct cgroup_subsys io_cgrp_subsys =3D {
 EXPORT_SYMBOL_GPL(io_cgrp_subsys);
=20
 /*
- * Tear down per-blkg policy data for @pol on @q.
+ * Tear down per-blkg policy data for @pol on @disk.
  */
-static void blkcg_policy_teardown_pds(struct request_queue *q,
+static void blkcg_policy_teardown_pds(struct gendisk *disk,
 				      const struct blkcg_policy *pol)
 {
 	struct blkcg_gq *blkg;
=20
-	list_for_each_entry(blkg, &q->blkg_list, q_node) {
+	lockdep_assert_held(&disk->blkcg_mutex);
+	lockdep_assert_held(&disk->queue->queue_lock);
+
+	list_for_each_entry(blkg, &disk->blkg_list, q_node) {
 		struct blkcg *blkcg =3D blkg->blkcg;
 		struct blkg_policy_data *pd;
=20
@@ -1652,7 +1651,7 @@ int blkcg_activate_policy(struct gendisk *disk, con=
st struct blkcg_policy *pol)
 	unsigned int memflags;
 	int ret;
=20
-	if (blkcg_policy_enabled(q, pol))
+	if (blkcg_policy_enabled(disk, pol))
 		return 0;
=20
 	/*
@@ -1666,12 +1665,12 @@ int blkcg_activate_policy(struct gendisk *disk, c=
onst struct blkcg_policy *pol)
 	if (queue_is_mq(q))
 		memflags =3D blk_mq_freeze_queue(q);
=20
-	mutex_lock(&q->blkcg_mutex);
+	mutex_lock(&disk->blkcg_mutex);
 retry:
 	spin_lock_irq(&q->queue_lock);
=20
 	/* blkg_list is pushed at the head, reverse walk to initialize parents =
first */
-	list_for_each_entry_reverse(blkg, &q->blkg_list, q_node) {
+	list_for_each_entry_reverse(blkg, &disk->blkg_list, q_node) {
 		struct blkg_policy_data *pd;
=20
 		if (blkg->pd[pol->plid])
@@ -1728,16 +1727,16 @@ int blkcg_activate_policy(struct gendisk *disk, c=
onst struct blkcg_policy *pol)
 	}
=20
 	/*
-	 * Order q->td, blkg->pd[], and policy data initialization before
+	 * Order disk->td, blkg->pd[], and policy data initialization before
 	 * exposing the policy bit to lockless/RCU readers.
 	 */
 	smp_mb__before_atomic();
-	set_bit(pol->plid, q->blkcg_pols);
+	set_bit(pol->plid, disk->blkcg_pols);
 	ret =3D 0;
=20
 	spin_unlock_irq(&q->queue_lock);
 out:
-	mutex_unlock(&q->blkcg_mutex);
+	mutex_unlock(&disk->blkcg_mutex);
 	if (queue_is_mq(q))
 		blk_mq_unfreeze_queue(q, memflags);
 	if (pinned_blkg)
@@ -1749,7 +1748,7 @@ int blkcg_activate_policy(struct gendisk *disk, con=
st struct blkcg_policy *pol)
 enomem:
 	/* alloc failed, take down everything */
 	spin_lock_irq(&q->queue_lock);
-	blkcg_policy_teardown_pds(q, pol);
+	blkcg_policy_teardown_pds(disk, pol);
 	spin_unlock_irq(&q->queue_lock);
 	ret =3D -ENOMEM;
 	goto out;
@@ -1770,19 +1769,19 @@ void blkcg_deactivate_policy(struct gendisk *disk=
,
 	struct request_queue *q =3D disk->queue;
 	unsigned int memflags;
=20
-	if (!blkcg_policy_enabled(q, pol))
+	if (!blkcg_policy_enabled(disk, pol))
 		return;
=20
 	if (queue_is_mq(q))
 		memflags =3D blk_mq_freeze_queue(q);
=20
-	mutex_lock(&q->blkcg_mutex);
+	mutex_lock(&disk->blkcg_mutex);
 	spin_lock_irq(&q->queue_lock);
=20
-	clear_bit(pol->plid, q->blkcg_pols);
-	blkcg_policy_teardown_pds(q, pol);
+	clear_bit(pol->plid, disk->blkcg_pols);
+	blkcg_policy_teardown_pds(disk, pol);
 	spin_unlock_irq(&q->queue_lock);
-	mutex_unlock(&q->blkcg_mutex);
+	mutex_unlock(&disk->blkcg_mutex);
=20
 	if (queue_is_mq(q))
 		blk_mq_unfreeze_queue(q, memflags);
@@ -2061,7 +2060,7 @@ void blkcg_maybe_throttle_current(void)
 	blkcg =3D css_to_blkcg(blkcg_css());
 	if (!blkcg)
 		goto out;
-	blkg =3D blkg_lookup(blkcg, disk->queue);
+	blkg =3D blkg_lookup(blkcg, disk);
 	if (!blkg)
 		goto out;
 	if (!blkg_tryget(blkg))
@@ -2168,14 +2167,14 @@ static noinline void blkg_update_hint(struct blkc=
g_gq *blkg)
 static __always_inline struct blkcg_gq *
 blkg_tryget_closest(struct bio *bio, struct blkcg *blkcg)
 {
-	struct request_queue *q =3D bio->bi_bdev->bd_queue;
+	struct gendisk *disk =3D bio->bi_bdev->bd_disk;
 	struct blkcg_gq *blkg;
=20
-	blkg =3D blkg_lookup(blkcg, q);
+	blkg =3D blkg_lookup(blkcg, disk);
 	if (unlikely(!blkg)) {
 		if (blkcg =3D=3D &blkcg_root)
 			return NULL;
-		blkg =3D blkg_lookup_create(blkcg, bio->bi_bdev->bd_disk);
+		blkg =3D blkg_lookup_create(blkcg, disk);
 	} else if (blkcg !=3D &blkcg_root &&
 		   unlikely(blkg !=3D rcu_access_pointer(blkcg->blkg_hint))) {
 		blkg_update_hint(blkg);
@@ -2192,9 +2191,9 @@ blkg_tryget_closest(struct bio *bio, struct blkcg *=
blkcg)
  * @css: target css (%NULL means the root blkcg)
  *
  * Associate @bio with the blkg found by combining the css's blkg and th=
e
- * request_queue of the @bio.  An association failure is handled by walk=
ing up
+ * gendisk of the @bio.  An association failure is handled by walking up
  * the blkg tree.  Therefore, the blkg associated can be anything betwee=
n @blkg
- * and q->root_blkg.  This situation only happens when a cgroup is dying=
 and
+ * and disk->root_blkg.  This situation only happens when a cgroup is dy=
ing and
  * then the remaining bios will spill to the closest alive blkg.
  *
  * Does nothing while blkcg_active_key is disabled (no non-root blkcg ha=
s been
diff --git a/block/blk-cgroup.h b/block/blk-cgroup.h
index 6b992cb4a170..8c089c019a0a 100644
--- a/block/blk-cgroup.h
+++ b/block/blk-cgroup.h
@@ -193,9 +193,9 @@ struct blkcg_policy {
 extern struct blkcg blkcg_root;
 extern bool blkcg_debug_stats;
=20
-void blkg_init_queue(struct request_queue *q);
 int blkcg_init_disk(struct gendisk *disk);
 void blkcg_exit_disk(struct gendisk *disk);
+void blkcg_free_disk_id(struct gendisk *disk);
=20
 /* Blkio controller policy registration */
 int blkcg_policy_register(struct blkcg_policy *pol);
@@ -249,29 +249,29 @@ static inline bool bio_issue_as_root_blkg(struct bi=
o *bio)
 }
=20
 /**
- * blkg_lookup - lookup blkg for the specified blkcg - q pair
+ * blkg_lookup - lookup blkg for the specified blkcg - disk pair
  * @blkcg: blkcg of interest
- * @q: request_queue of interest
+ * @disk: gendisk of interest
  *
- * Lookup blkg for the @blkcg - @q pair.
+ * Lookup blkg for the @blkcg - @disk pair.
  *
  * Must be called in a RCU critical section.
  */
 static inline struct blkcg_gq *blkg_lookup(struct blkcg *blkcg,
-					   struct request_queue *q)
+					   struct gendisk *disk)
 {
 	struct blkcg_gq *blkg;
=20
 	if (blkcg =3D=3D &blkcg_root)
-		return q->root_blkg;
+		return disk->root_blkg;
=20
 	blkg =3D rcu_dereference_check(blkcg->blkg_hint,
-			lockdep_is_held(&q->queue_lock));
-	if (blkg && blkg->q =3D=3D q)
+			lockdep_is_held(&disk->queue->queue_lock));
+	if (blkg && blkg->disk =3D=3D disk)
 		return blkg;
=20
-	blkg =3D radix_tree_lookup(&blkcg->blkg_tree, q->id);
-	if (blkg && blkg->q !=3D q)
+	blkg =3D radix_tree_lookup(&blkcg->blkg_tree, disk->blkcg_id);
+	if (blkg && blkg->disk !=3D disk)
 		blkg =3D NULL;
 	return blkg;
 }
@@ -358,7 +358,7 @@ static inline void blkg_put(struct blkcg_gq *blkg)
 #define blkg_for_each_descendant_pre(d_blkg, pos_css, p_blkg)		\
 	css_for_each_descendant_pre((pos_css), &(p_blkg)->blkcg->css)	\
 		if (((d_blkg) =3D blkg_lookup(css_to_blkcg(pos_css),	\
-					    (p_blkg)->q)))
+					    (p_blkg)->disk)))
=20
 /**
  * blkg_for_each_descendant_post - post-order walk of a blkg's descendan=
ts
@@ -373,7 +373,7 @@ static inline void blkg_put(struct blkcg_gq *blkg)
 #define blkg_for_each_descendant_post(d_blkg, pos_css, p_blkg)		\
 	css_for_each_descendant_post((pos_css), &(p_blkg)->blkcg->css)	\
 		if (((d_blkg) =3D blkg_lookup(css_to_blkcg(pos_css),	\
-					    (p_blkg)->q)))
+					    (p_blkg)->disk)))
=20
 /*
  * blkcg_nr_congested gates the hierarchy walk in blk_cgroup_congested()=
.
@@ -468,7 +468,7 @@ static inline void blkcg_clear_delay(struct blkcg_gq =
*blkg)
 /* %NULL ->bi_blkg stands for the root blkg, see blkcg_active_key */
 static inline struct blkcg_gq *bio_blkg(struct bio *bio)
 {
-	return bio->bi_blkg ?: bdev_get_queue(bio->bi_bdev)->root_blkg;
+	return bio->bi_blkg ?: bio->bi_bdev->bd_disk->root_blkg;
 }
=20
 /**
@@ -486,10 +486,10 @@ static inline bool blk_cgroup_mergeable(struct requ=
est *rq, struct bio *bio)
 		bio_issue_as_root_blkg(rq->bio) =3D=3D bio_issue_as_root_blkg(bio);
 }
=20
-static inline bool blkcg_policy_enabled(struct request_queue *q,
-				const struct blkcg_policy *pol)
+static inline bool blkcg_policy_enabled(struct gendisk *disk,
+					const struct blkcg_policy *pol)
 {
-	return pol && test_bit_acquire(pol->plid, q->blkcg_pols);
+	return pol && test_bit_acquire(pol->plid, disk->blkcg_pols);
 }
=20
 void blk_cgroup_bio_start(struct bio *bio);
@@ -508,10 +508,11 @@ struct blkcg_policy {
 struct blkcg {
 };
=20
-static inline struct blkcg_gq *blkg_lookup(struct blkcg *blkcg, void *ke=
y) { return NULL; }
-static inline void blkg_init_queue(struct request_queue *q) { }
+static inline struct blkcg_gq *blkg_lookup(struct blkcg *blkcg,
+					   struct gendisk *disk) { return NULL; }
 static inline int blkcg_init_disk(struct gendisk *disk) { return 0; }
 static inline void blkcg_exit_disk(struct gendisk *disk) { }
+static inline void blkcg_free_disk_id(struct gendisk *disk) { }
 static inline int blkcg_policy_register(struct blkcg_policy *pol) { retu=
rn 0; }
 static inline void blkcg_policy_unregister(struct blkcg_policy *pol) { }
 static inline int blkcg_activate_policy(struct gendisk *disk,
diff --git a/block/blk-core.c b/block/blk-core.c
index 1804517c314b..151daab5ba7c 100644
--- a/block/blk-core.c
+++ b/block/blk-core.c
@@ -486,8 +486,6 @@ struct request_queue *blk_alloc_queue(struct queue_li=
mits *lim, int node_id)
 	init_waitqueue_head(&q->mq_freeze_wq);
 	mutex_init(&q->mq_freeze_lock);
=20
-	blkg_init_queue(q);
-
 	/*
 	 * Init percpu_ref in atomic mode so that it's faster to shutdown.
 	 * See blk_register_queue() for details.
diff --git a/block/blk-iolatency.c b/block/blk-iolatency.c
index a096aebff0c6..2eddfc28e089 100644
--- a/block/blk-iolatency.c
+++ b/block/blk-iolatency.c
@@ -659,7 +659,7 @@ static void blkiolatency_timer_fn(struct timer_list *=
t)
=20
 	rcu_read_lock();
 	blkg_for_each_descendant_pre(blkg, pos_css,
-				     blkiolat->rqos.disk->queue->root_blkg) {
+				     blkiolat->rqos.disk->root_blkg) {
 		struct iolatency_grp *iolat;
 		struct child_latency_info *lat_info;
 		unsigned long flags;
diff --git a/block/blk-throttle.c b/block/blk-throttle.c
index 018cb31a988d..f56ab901e48a 100644
--- a/block/blk-throttle.c
+++ b/block/blk-throttle.c
@@ -1148,7 +1148,7 @@ static void throtl_pending_timer_fn(struct timer_li=
st *t)
=20
 	spin_lock_irq(&q->queue_lock);
=20
-	if (!disk->td || !q->root_blkg)
+	if (!disk->td || !disk->root_blkg)
 		goto out_unlock;
=20
 again:
@@ -1175,7 +1175,7 @@ static void throtl_pending_timer_fn(struct timer_li=
st *t)
 		spin_unlock_irq(&q->queue_lock);
 		cpu_relax();
 		spin_lock_irq(&q->queue_lock);
-		if (!disk->td || !q->root_blkg)
+		if (!disk->td || !disk->root_blkg)
 			goto out_unlock;
 	}
=20
@@ -1298,7 +1298,7 @@ static void tg_conf_updated(struct throtl_grp *tg, =
bool global)
 	 * blk-throttle.
 	 */
 	blkg_for_each_descendant_pre(blkg, pos_css,
-			global ? tg->td->disk->queue->root_blkg : tg_to_blkg(tg)) {
+			global ? tg->td->disk->root_blkg : tg_to_blkg(tg)) {
 		struct throtl_grp *this_tg =3D blkg_to_tg(blkg);
=20
 		tg_update_has_rules(this_tg);
@@ -1770,7 +1770,7 @@ void blk_throtl_cancel_bios(struct gendisk *disk)
 	 * path need RCU protection and to prevent warning from lockdep.
 	 */
 	rcu_read_lock();
-	blkg_for_each_descendant_post(blkg, pos_css, q->root_blkg) {
+	blkg_for_each_descendant_post(blkg, pos_css, disk->root_blkg) {
 		/*
 		 * disk_release will call pd_offline_fn to cancel bios.
 		 * However, disk_release can't be called if someone get
diff --git a/block/blk-throttle.h b/block/blk-throttle.h
index 9c98c86cf07d..79f82abbd28d 100644
--- a/block/blk-throttle.h
+++ b/block/blk-throttle.h
@@ -161,7 +161,7 @@ static inline bool blk_throtl_activated(struct gendis=
k *disk)
 	 * on the gendisk.
 	 */
 	return READ_ONCE(disk->td) &&
-		blkcg_policy_enabled(disk->queue, &blkcg_policy_throtl);
+		blkcg_policy_enabled(disk, &blkcg_policy_throtl);
 }
=20
 static inline bool blk_should_throtl(struct bio *bio)
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 6ef9f2c13f69..1a86950e43ac 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -240,6 +240,13 @@ struct gendisk {
 	struct list_head	error_injection_list;
 #endif
=20
+#ifdef CONFIG_BLK_CGROUP
+	DECLARE_BITMAP(blkcg_pols, BLKCG_MAX_POLS);
+	struct blkcg_gq		*root_blkg;
+	struct list_head	blkg_list;
+	struct mutex		blkcg_mutex;	/* serializes policy deactivation and blkg f=
ree */
+	int			blkcg_id;
+#endif
 #ifdef CONFIG_BLK_DEV_THROTTLING
 	/* Throttle data */
 	struct throtl_data *td;
@@ -589,12 +596,6 @@ struct request_queue {
 	struct blk_mq_tags	*sched_shared_tags;
=20
 	struct list_head	icq_list;
-#ifdef CONFIG_BLK_CGROUP
-	DECLARE_BITMAP		(blkcg_pols, BLKCG_MAX_POLS);
-	struct blkcg_gq		*root_blkg;
-	struct list_head	blkg_list;
-	struct mutex		blkcg_mutex;
-#endif
=20
 	int			node;
=20
diff --git a/tools/cgroup/iocost_monitor.py b/tools/cgroup/iocost_monitor=
.py
index 8a4f844c98d4..d1e38c626f60 100644
--- a/tools/cgroup/iocost_monitor.py
+++ b/tools/cgroup/iocost_monitor.py
@@ -61,15 +61,15 @@ autop_names =3D {
 }
=20
 class BlkgIterator:
-    def __init__(self, root_blkcg, q_id, include_dying=3DFalse):
+    def __init__(self, root_blkcg, disk_id, include_dying=3DFalse):
         self.include_dying =3D include_dying
         self.blkgs =3D []
-        self.walk(root_blkcg, q_id, '')
+        self.walk(root_blkcg, disk_id, '')
=20
     def blkcg_name(blkcg):
         return blkcg.css.cgroup.kn.name.string_().decode('utf-8')
=20
-    def walk(self, blkcg, q_id, parent_path):
+    def walk(self, blkcg, disk_id, parent_path):
         if not self.include_dying and \
            not (blkcg.css.flags.value_() & prog['CSS_ONLINE'].value_()):
             return
@@ -77,7 +77,7 @@ class BlkgIterator:
         name =3D BlkgIterator.blkcg_name(blkcg)
         path =3D parent_path + '/' + name if parent_path else name
         blkg =3D drgn.Object(prog, 'struct blkcg_gq',
-                           address=3Dradix_tree_lookup(blkcg.blkg_tree.a=
ddress_of_(), q_id))
+                           address=3Dradix_tree_lookup(blkcg.blkg_tree.a=
ddress_of_(), disk_id))
         if not blkg.address_:
             return
=20
@@ -85,7 +85,7 @@ class BlkgIterator:
=20
         for c in list_for_each_entry('struct blkcg',
                                      blkcg.css.children.address_of_(), '=
css.sibling'):
-            self.walk(c, q_id, path)
+            self.walk(c, disk_id, path)
=20
     def __iter__(self):
         return iter(self.blkgs)
@@ -224,18 +224,18 @@ if args.cgroup:
 filter_re =3D re.compile(re_str) if re_str else None
=20
 # Locate the roots
-q_id =3D None
+disk_id =3D None
 root_iocg =3D None
 ioc =3D None
=20
 for i, ptr in radix_tree_for_each(blkcg_root.blkg_tree.address_of_()):
     blkg =3D drgn.Object(prog, 'struct blkcg_gq', address=3Dptr)
     try:
-        if devname =3D=3D blkg.q.mq_kobj.parent.name.string_().decode('u=
tf-8'):
-            q_id =3D blkg.q.id.value_()
-            if blkg.pd[plid]:
-                root_iocg =3D container_of(blkg.pd[plid], 'struct ioc_gq=
', 'pd')
-                ioc =3D root_iocg.ioc
+        if devname =3D=3D blkg.disk.disk_name.string_().decode('utf-8') =
and \
+           blkg.pd[plid]:
+            disk_id =3D blkg.disk.blkcg_id.value_()
+            root_iocg =3D container_of(blkg.pd[plid], 'struct ioc_gq', '=
pd')
+            ioc =3D root_iocg.ioc
             break
     except:
         pass
@@ -258,7 +258,7 @@ while True:
     else:
         output +=3D json.dumps(iocstat.dict(now))
=20
-    for path, blkg in BlkgIterator(blkcg_root, q_id):
+    for path, blkg in BlkgIterator(blkcg_root, disk_id):
         if filter_re and not filter_re.match(path):
             continue
         if not blkg.pd[plid]:
