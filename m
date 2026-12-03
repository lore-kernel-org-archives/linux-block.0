Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263275;
	b=lx7tj4MmqWdaq1Jzv7Nkl7uDiiCFiDo5lQfIuH7KLBsJbE6DOUZ1a8fSw6GnUsD3Og03
	 ZCK8ZTZH/xbKrdycU0hyxh7y/o948gPOAUrE4I94BLGbX/OX8QtpN+raFecJ67G55mNjR
	 sXvlHqgcL+l5AqJOVVgGYaWfSPulTLoejF6S/8Tc/pBnHyM7bn3vNvH24soR3RQfDwZKM
	 IrxbZmEQJvAkJ+Qf/aQdXuMlgJal+MKmpLOlZrMhkut8hYd55nS26Jm/XYbs2f9J1EEnD
	 jxRk6+a3gtW454vrGfIds2wFSJWpisFFW/2LudLiAI3213nPqte3et4pS5uVh3b8JQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=nYq5YmT6EMMXWkbjZ7q9hlZs5UrqlB6MLkYV2yoF89o=;
	b=Si5/7klROL+c8zByZGFKd7UIvJpxzgqpaMRTnRkqa3XyyK0jZda2FvxjSzLg16g56jgH
	 N5sofZwUtG2hNAnQL+66ASSFvwKcivP5RqDUqseVNr4TA8YM2+hzffuZBVcKR0r4STzg1
	 on3LwpPG41E7I0bcxv1eYiYWlwL8OQIWWevAro2FAi0LQQ48jBLO6Tfw+R1vlRHAh0xBH
	 ez/35DzMayZxu8c5xYpeZi7verLlflUtdh6FrvQLSTzQq0EwJrgJy90UrIqZVu/YNmwwx
	 zKxlzDxQlCUi5DDkssX+MpKiOerQAga7xBsWsi8bcwdF3V+S/1BBzxhJqBqtqPCDIug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=snaF7W5a;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BC0606A337
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35BC0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=snaF7W5a
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXV4p7Rzlfl7m;
	Thu,  3 Dec 2026 02:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263271; x=1798855272; bh=nYq5Y
	mT6EMMXWkbjZ7q9hlZs5UrqlB6MLkYV2yoF89o=; b=snaF7W5akSeMwEozqTItn
	mIYMUMclwby+4MzF1SrVsQhGRTLpm5gFChMCCd5xXZ7EsieAdyy6yLbRE4Q8WRZ2
	2D6sIJMQz9h+A+0Gf0NXy3KE9yh7HNkpuIHTE8xgCy9jVVmaNY8QZHCBFAVHGqP9
	6QlY3ukFgXUnKGGNvYCTjThI3m5VgxOfszpXp/zN7pq6iVB2MefrkojUf/GArRaO
	tPjKxI/KAVQtQkSObvKY4Lfq2CXyV9uKAP2oG6nHGaG5k/a6p1trXtUOZspHxaNT
	CkppFN56KfHkhOPmRupYsRUZtZc1sbITN1WmrORi+x0ePv/j25FsHGqFpiD2U2ml
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id TATV74FJt852; Thu,  3 Dec 2026 02:01:11 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXQ5gRszlfwHP;
	Thu,  3 Dec 2026 02:01:10 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 30/52] blk-zoned: Annotate struct blk_zone_wplug members with __guarded_by()
Date: Wed,  2 Dec 2026 17:59:53 -0800
Message-ID: <e000f48dd1e486d8a5d1176087cf7c8780c550ba.1796261587.git.bvanassche@acm.org>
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

The bio_list, flags, wp_offset and cond members of struct
blk_zone_wplug are protected by the zone write plug spinlock. Annotate
these members with __guarded_by() such that Clang's context analysis
can verify that the lock is held when these members are accessed.

Add __must_hold() annotations to disk_zone_wplug_is_full() and
disk_zone_wplug_is_offline_or_readonly() since all callers hold the
zone write plug lock. Use scoped_guard(spinlock_init, ...) to
initialize the guarded members of a newly allocated zone write plug.
Use context_unsafe() for setting the zone condition before the zone
write plug is published in the hash table and for the accesses in
disk_free_zone_wplug(), which runs when the last reference has been
dropped and may be called either with or without zwplug->lock held.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-zoned.c | 49 +++++++++++++++++++++++++++++++----------------
 1 file changed, 32 insertions(+), 17 deletions(-)

diff --git a/block/blk-zoned.c b/block/blk-zoned.c
index f19ad4816d12..8f8fb88fa7d8 100644
--- a/block/blk-zoned.c
+++ b/block/blk-zoned.c
@@ -165,16 +165,16 @@ static inline bool blk_zstate_is_conv(enum blk_zsta=
te zs)
 struct blk_zone_wplug {
 	struct hlist_node	node;
 	struct list_head	entry;
-	struct bio_list		bio_list;
+	struct bio_list		bio_list __guarded_by(&lock);
 	struct work_struct	bio_work;
 	struct rcu_head		rcu_head;
 	struct gendisk		*disk;
 	spinlock_t		lock;
 	refcount_t		ref;
-	unsigned int		flags;
+	unsigned int		flags __guarded_by(&lock);
 	unsigned int		zone_no;
-	unsigned int		wp_offset;
-	enum blk_zone_cond	cond;
+	unsigned int		wp_offset __guarded_by(&lock);
+	enum blk_zone_cond	cond __guarded_by(&lock);
 };
=20
 static inline bool disk_need_zone_resources(struct gendisk *disk)
@@ -633,6 +633,7 @@ static bool disk_zone_is_last(struct gendisk *disk, s=
truct blk_zone *zone)
=20
 static bool disk_zone_wplug_is_full(struct gendisk *disk,
 				    struct blk_zone_wplug *zwplug)
+	__must_hold(&zwplug->lock)
 {
 	if (zwplug->zone_no < disk->nr_zones - 1)
 		return zwplug->wp_offset >=3D disk->zone_capacity;
@@ -640,6 +641,7 @@ static bool disk_zone_wplug_is_full(struct gendisk *d=
isk,
 }
=20
 static bool disk_zone_wplug_is_offline_or_readonly(struct blk_zone_wplug=
 *zwplug)
+	__must_hold(&zwplug->lock)
 {
 	return disk_zone_cond_is_offline_or_readonly(zwplug->cond);
 }
@@ -675,11 +677,10 @@ static bool disk_insert_zone_wplug(struct gendisk *=
disk,
 	 */
 	zones_state =3D rcu_dereference_check(disk->zones_state,
 				lockdep_is_held(&disk->zone_wplugs_hash_lock));
-	if (zones_state)
-		zwplug->cond =3D
-			blk_zstate_to_zone_cond(zones_state[zwplug->zone_no]);
-	else
-		zwplug->cond =3D BLK_ZONE_COND_ACTIVE;
+	/* Not yet published in zone_wplugs_hash, so zwplug->lock is unneeded. =
*/
+	context_unsafe(zwplug->cond =3D zones_state ?
+		blk_zstate_to_zone_cond(zones_state[zwplug->zone_no]) :
+		BLK_ZONE_COND_ACTIVE);
=20
 	hlist_add_head_rcu(&zwplug->node, &disk->zone_wplugs_hash[idx]);
 	atomic_inc(&disk->nr_zone_wplugs);
@@ -751,15 +752,27 @@ static void disk_free_zone_wplug(struct blk_zone_wp=
lug *zwplug)
 {
 	struct gendisk *disk =3D zwplug->disk;
 	unsigned long flags;
+	unsigned int zwp_flags;
+	bool empty;
=20
-	WARN_ON_ONCE(!(zwplug->flags & BLK_ZONE_WPLUG_DEAD));
-	WARN_ON_ONCE(zwplug->flags & BLK_ZONE_WPLUG_PLUGGED);
-	WARN_ON_ONCE(!bio_list_empty(&zwplug->bio_list));
+	/*
+	 * The last reference has been dropped and disk_free_zone_wplug() may
+	 * be called either with or without zwplug->lock held, so zwplug->lock
+	 * cannot be acquired here.
+	 */
+	zwp_flags =3D context_unsafe(zwplug->flags);
+	/* Same as above: zwplug->lock may or may not be held. */
+	empty =3D context_unsafe(bio_list_empty(&zwplug->bio_list));
+	WARN_ON_ONCE(!(zwp_flags & BLK_ZONE_WPLUG_DEAD));
+	WARN_ON_ONCE(zwp_flags & BLK_ZONE_WPLUG_PLUGGED);
+	WARN_ON_ONCE(!empty);
=20
 	spin_lock_irqsave(&disk->zone_wplugs_hash_lock, flags);
 	blk_zstate_set(rcu_dereference_check(disk->zones_state,
 				lockdep_is_held(&disk->zone_wplugs_hash_lock)),
-		       disk->nr_zones, zwplug->zone_no, zwplug->cond, 0);
+		       disk->nr_zones, zwplug->zone_no,
+		       /* May be called with or without zwplug->lock held. */
+		       context_unsafe(zwplug->cond), 0);
 	hlist_del_init_rcu(&zwplug->node);
 	atomic_dec(&disk->nr_zone_wplugs);
 	spin_unlock_irqrestore(&disk->zone_wplugs_hash_lock, flags);
@@ -907,11 +920,13 @@ static struct blk_zone_wplug *disk_get_or_alloc_zon=
e_wplug(struct gendisk *disk,
=20
 	INIT_HLIST_NODE(&zwplug->node);
 	refcount_set(&zwplug->ref, 2);
-	spin_lock_init(&zwplug->lock);
-	zwplug->flags =3D 0;
+	scoped_guard(spinlock_init, &zwplug->lock) {
+		zwplug->flags =3D 0;
+		zwplug->wp_offset =3D
+			bdev_offset_from_zone_start(disk->part0, sector);
+		bio_list_init(&zwplug->bio_list);
+	}
 	zwplug->zone_no =3D zno;
-	zwplug->wp_offset =3D bdev_offset_from_zone_start(disk->part0, sector);
-	bio_list_init(&zwplug->bio_list);
 	INIT_WORK(&zwplug->bio_work, blk_zone_wplug_bio_work);
 	INIT_LIST_HEAD(&zwplug->entry);
 	zwplug->disk =3D disk;
