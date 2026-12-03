Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263266;
	b=LrZH+jeCAsMIL2VJWIy4fVuAN/pSaUWE43Nr95cG1/xqZUppmiudAuyBZYwQoL9vJ/CO
	 7EGYNgw1Vbr7wf8TUupcKg+PgnW5twjR0Evskp8TEFAjGv/jvJXYDZLWSPYaLwTSqzbPk
	 38zs0sjsweQR+utQLm6OwF9Sj0QrjdDtwShdbJy1crh4gLTIiSoK8lEBxt0xBe55//H9A
	 CzV2+ckTRmCkmyVAHz/L2vg2p/xasR5QIMdqKRx5oBEHbGgcp5SQQKi9KoVf6050nQwDP
	 BMOtacSX8nOKR3qAFRU3FFJAS1DTN3LXLNivAog0aK0KiIywj4X5INDcy0+Kus52wmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=rCV7bdVOGe8W+KwQs9t/jvFby5JGE3eR6jOvaVIjznw=;
	b=q7T1wkLdjT4g8MY5wiZML/KVgurj51AM+CNvry0SgGDqFRx5+7+cZUllSkKCiMowPlZo
	 lk2Wl5EwT2jbk1j7iCPBi2OgGzgIeCS74LrP/Fj2gfuYVqJn9qp3VNUp8fApxtaPQf6Wv
	 Qn3e6HsWVCUYtbWNyLOZrDcaZ/cS4WZPSpFQYAa9MD4zECzViSc1ZeBQ8TQk/bHCgON/S
	 Tsj2NpGdXjJ7OY/nTHo7oV7FNx7VdA1cQOYN6Y9GlFDMHEXwcbIXrk2KBT93wgXnNJ5nc
	 kLWOEy7GQFY6o7a+H7yJK+9t8Jl9N85WWm0x4GB1DuefpT3TayQnSCQAlQSbutqGoSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=jquk4riy;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7622606A32D
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7622606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=jquk4riy
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXK1yXdzlfl8f;
	Thu,  3 Dec 2026 02:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263260; x=1798855261; bh=rCV7b
	dVOGe8W+KwQs9t/jvFby5JGE3eR6jOvaVIjznw=; b=jquk4riy38HSkl8/bqEtp
	2HmZv6/Gt3pRWlcRFIBP3WC8fJymVM6ESfutqFy/JiQMIkWlZ2vHD4dWPdKvnY6i
	aGqk7HuTNP7w5LEXOMRldG2xiwu37lY4VFsGWngEoWE2VTmko9bGJ++kQlU713kC
	Yx+vnx1nY26JVSuX+Fhy3DwNpZVWNNyOh+sguxXzpB8UBed9djlnqn6Iw4kxgeXD
	Q7c1pgpgoS9SliktwqG58cBpi8coO3j+AWlhU2DtehydUph8q331BLIHTjQEM2Ww
	Tqrnu7XyS5e4CnzBXM+qsJRgOuVynAHsY02nBK+r6wXC8zQ+Bt2sDE3ggaR4BXwC
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id WhiMns5tFPcD; Thu,  3 Dec 2026 02:01:00 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXC2jZ3zlfvqK;
	Thu,  3 Dec 2026 02:00:59 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 12/52] blk-cgroup: Pass q to blkg_create() and blkg_lookup_create()
Date: Wed,  2 Dec 2026 17:59:35 -0800
Message-ID: <7efef1329fe63b4b68409d344bb7c772e6c6ce0c.1796261587.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796261587.git.bvanassche@acm.org>
References: <cover.1796261587.git.bvanassche@acm.org>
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

Make the callers of blkg_create() and blkg_lookup_create() pass the
request queue pointer as an additional argument. All callers already
have that pointer since they hold q->queue_lock while calling these
functions. Use q instead of disk->queue in blkg_create(), remove the
local variable q from blkg_lookup_create() since it is now passed as an
argument, and update the stale kernel-doc comment on
blkg_lookup_create().

This change prepares for annotating blkg_create() and
blkg_lookup_create() with __must_hold(&q->queue_lock). Clang's context
analysis cannot determine that e.g. bio->bi_bdev->bd_queue->queue_lock
and bio->bi_bdev->bd_disk->queue->queue_lock in blkg_tryget_closest()
refer to the same spinlock. No functional change is intended since the
request queue pointer passed by all callers equals disk->queue.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-cgroup.c | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 5b7a32293dc6..453c03d78caa 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -391,15 +391,16 @@ static struct blkcg_gq *blkg_alloc(struct blkcg *bl=
kcg, struct gendisk *disk,
  * necessary using %GFP_NOWAIT.  @new_blkg is always consumed on return.
  */
 static struct blkcg_gq *blkg_create(struct blkcg *blkcg, struct gendisk =
*disk,
+				    struct request_queue *q,
 				    struct blkcg_gq *new_blkg)
 {
 	struct blkcg_gq *blkg;
 	int i, ret;
=20
-	lockdep_assert_held(&disk->queue->queue_lock);
+	lockdep_assert_held(&q->queue_lock);
=20
 	/* request_queue is dying, do not create/recreate a blkg */
-	if (blk_queue_dying(disk->queue)) {
+	if (blk_queue_dying(q)) {
 		ret =3D -ENODEV;
 		goto err_free_blkg;
 	}
@@ -416,7 +417,7 @@ static struct blkcg_gq *blkg_create(struct blkcg *blk=
cg, struct gendisk *disk,
=20
 	/* link parent */
 	if (blkcg_parent(blkcg)) {
-		blkg->parent =3D blkg_lookup(blkcg_parent(blkcg), disk->queue);
+		blkg->parent =3D blkg_lookup(blkcg_parent(blkcg), q);
 		if (WARN_ON_ONCE(!blkg->parent)) {
 			ret =3D -ENODEV;
 			goto err_free_blkg;
@@ -434,10 +435,10 @@ static struct blkcg_gq *blkg_create(struct blkcg *b=
lkcg, struct gendisk *disk,
=20
 	/* insert */
 	spin_lock(&blkcg->lock);
-	ret =3D radix_tree_insert(&blkcg->blkg_tree, disk->queue->id, blkg);
+	ret =3D radix_tree_insert(&blkcg->blkg_tree, q->id, blkg);
 	if (likely(!ret)) {
 		hlist_add_head_rcu(&blkg->blkcg_node, &blkcg->blkg_list);
-		list_add(&blkg->q_node, &disk->queue->blkg_list);
+		list_add(&blkg->q_node, &q->blkg_list);
=20
 		for (i =3D 0; i < BLKCG_MAX_POLS; i++) {
 			struct blkcg_policy *pol =3D blkcg_policy[i];
@@ -469,19 +470,19 @@ static struct blkcg_gq *blkg_create(struct blkcg *b=
lkcg, struct gendisk *disk,
  * blkg_lookup_create - lookup blkg, try to create one if not there
  * @blkcg: blkcg of interest
  * @disk: gendisk of interest
+ * @q: request queue associated with @disk
  *
  * Lookup blkg for the @blkcg - @disk pair.  If it doesn't exist, try to
  * create one.  blkg creation is performed recursively from blkcg_root s=
uch
  * that all non-root blkg's have access to the parent blkg.  This functi=
on
- * should be called under RCU read lock and takes @disk->queue->queue_lo=
ck.
+ * must be called with @q->queue_lock held.
  *
  * Returns the blkg or the closest blkg if blkg_create() fails as it wal=
ks
  * down from root.
  */
 static struct blkcg_gq *blkg_lookup_create(struct blkcg *blkcg,
-		struct gendisk *disk)
+		struct gendisk *disk, struct request_queue *q)
 {
-	struct request_queue *q =3D disk->queue;
 	struct blkcg_gq *blkg;
=20
 	rcu_read_lock();
@@ -516,7 +517,7 @@ static struct blkcg_gq *blkg_lookup_create(struct blk=
cg *blkcg,
 			parent =3D blkcg_parent(parent);
 		}
=20
-		blkg =3D blkg_create(pos, disk, NULL);
+		blkg =3D blkg_create(pos, disk, q, NULL);
 		if (IS_ERR(blkg)) {
 			blkg =3D ret_blkg;
 			break;
@@ -915,7 +916,7 @@ int blkg_conf_prep(struct blkcg *blkcg, const struct =
blkcg_policy *pol,
 		if (blkg) {
 			blkg_free(new_blkg);
 		} else {
-			blkg =3D blkg_create(pos, disk, new_blkg);
+			blkg =3D blkg_create(pos, disk, q, new_blkg);
 			if (IS_ERR(blkg)) {
 				ret =3D PTR_ERR(blkg);
 				goto fail_preloaded;
@@ -1512,7 +1513,7 @@ int blkcg_init_disk(struct gendisk *disk)
 	/* Make sure the root blkg exists. */
 	/* spin_lock_irq can serve as RCU read-side critical section. */
 	spin_lock_irq(&q->queue_lock);
-	blkg =3D blkg_create(&blkcg_root, disk, new_blkg);
+	blkg =3D blkg_create(&blkcg_root, disk, q, new_blkg);
 	if (IS_ERR(blkg))
 		goto err_unlock;
 	q->root_blkg =3D blkg;
@@ -2130,7 +2131,7 @@ static inline struct blkcg_gq *blkg_tryget_closest(=
struct bio *bio,
 	 * time, hold lock to create new blkg.
 	 */
 	spin_lock_irqsave(&q->queue_lock, flags);
-	blkg =3D blkg_lookup_create(blkcg, bio->bi_bdev->bd_disk);
+	blkg =3D blkg_lookup_create(blkcg, bio->bi_bdev->bd_disk, q);
 	if (blkg)
 		blkg =3D blkg_lookup_tryget(blkg);
 	spin_unlock_irqrestore(&q->queue_lock, flags);
