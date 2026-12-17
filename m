Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540845;
	b=qV/ZJ7CX0IbQDPLnJ1jJDA3rnrfDAX1YKQd4UqE/nfR2AjEMC+KGeOuWfuK6rsnkMIPZ
	 /Uv7RLJWH2kEbyIGIfbB/rupg6U7bixuQBY/QiHxiGhWP2p9MeJSC80e4CP5NXWB4rrvc
	 ZQuxtd2TsMfvWeVuGWmz03QtzSJTuxyvdzjnThcefNA0pBHTYdl7NEvHxMvSJCNiB9091
	 sxeVSnlU9D7bQi2w4XYydUYuzu4M1cr8KmFtNDHNAulMNNe3ycLhufgRMiyHgpANEymFm
	 3LCjtpZ9R4AtTNn9MVtzyLrl6OC+AtywnCo/VjCjUfUSEMCF/I3KKbM2jnzHvcqxg1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=SqoyAjY6eiWQTdgGVIdKSTgQaf9MryXmcRc38k5NGmo=;
	b=clabHbLgJTxH022T47a4Q7EpV8FOGhEHtZuc7da3gnUsSI/aE0ao26DuLq+Lv3B08HIs
	 geRb+SynWweDxAPNnbKU5NB6gngICoQ1j5KX3hx8r+OWf97ARc2YHY7mB3UjDCg3nJExp
	 weO4iYMQChlEmTACVyhd67NRiubxKh8orX6FSK+FKYhx5vC/gP5EybJSg02A/6pcHDs/m
	 Vtup6OT2R3X70jv6bp70rx1uJrtfrO6+QgcJ3AHXaGu1WcR0ICcUNMpHRnnHumGLgXNFQ
	 5jdEnvQHnfBUkrYBzr/kDLYHRZZ4TG0VrJv3QAHModl45Mun0Y4gGVUYcIH1dTWxzYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=h1tiwUtW;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E52606A32C
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E52606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=h1tiwUtW
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jr3184MbkzlfpMf;
	Thu, 17 Dec 2026 20:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797540840; x=1800132841; bh=SqoyA
	jY6eiWQTdgGVIdKSTgQaf9MryXmcRc38k5NGmo=; b=h1tiwUtWsTa8jUJt8VB6W
	KdrA9rrO9kzyBOSHq+33Ddpwq2KVIACjXg3xyQZAmvV7iVHhDmeFWgvSkfoYWRfi
	7T3DhsziJpoV0xkaUmGpp07qiKFeikdgYFEjLjW0u7GIbn76KRAPhJsxOaqBXmj8
	xj/XlCoU1oo+lwL8cH59g96TzvZmrf6utA6CSoFZnecS0ZMldmoZJO7tOVkI8ZhL
	6ElnGI+KTQKVHvVer6hJh1AdMIXIlUkg5ttYjwx2G8AxgkOZeHP/R1qXvII8B9ld
	ENr/smOCLUL3D8uHw3lwOHAFmkd2kB6Igmev3x1QtFfWKza7IC9HlUMvB+r5WkUW
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id AeQ1U4_J9oF4; Thu, 17 Dec 2026 20:54:00 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jr30x2Pxdzlffv8;
	Thu, 17 Dec 2026 20:53:53 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Hannes Reinecke <hare@suse.de>
Subject: [PATCH 3/8] dm mpath: Offline GD_DEAD path disks on clone and activation
Date: Thu, 17 Dec 2026 12:53:15 -0800
Message-ID: <2527a09d26b1346145ed0e55dcc30a7b78e3bbce.1797540420.git.bvanassche@acm.org>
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

For shared request_queues whose dead gendisk has not been released yet
because an opener keeps the path device alive, __del_gendisk() unfreezes
the shared queue for passthrough requests.  Request-based dm-multipath
can allocate and dispatch cloned requests on that path when GD_DEAD is
already set, because dm-mpath only checks blk_queue_dying(q) which
remains false for a shared queue.

Check GD_DEAD on the path's bdev->bd_disk in multipath_clone_and_map()
(both before and after blk_mq_alloc_request()) and in
activate_or_offline_path(), offlining and delaying requeue instead of
dispatching cloned requests to dead path disks.

Fixes: 6f8191fdf41d ("block: simplify disk shutdown")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/md/dm-mpath.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/md/dm-mpath.c b/drivers/md/dm-mpath.c
index d2e94b96d2e4..6f8e381169c4 100644
--- a/drivers/md/dm-mpath.c
+++ b/drivers/md/dm-mpath.c
@@ -535,15 +535,15 @@ static int multipath_clone_and_map(struct dm_target=
 *ti, struct request *rq,
=20
 	bdev =3D pgpath->path.dev->bdev;
 	q =3D bdev_get_queue(bdev);
+	if (unlikely(test_bit(GD_DEAD, &bdev->bd_disk->state)))
+		goto offline_path;
 	clone =3D blk_mq_alloc_request(q, rq->cmd_flags | REQ_NOMERGE,
 			BLK_MQ_REQ_NOWAIT);
 	if (IS_ERR(clone)) {
 		/* EBUSY, ENODEV or EWOULDBLOCK: requeue */
-		if (blk_queue_dying(q)) {
-			atomic_inc(&m->pg_init_in_progress);
-			activate_or_offline_path(pgpath);
-			return DM_MAPIO_DELAY_REQUEUE;
-		}
+		if (blk_queue_dying(q) ||
+		    unlikely(test_bit(GD_DEAD, &bdev->bd_disk->state)))
+			goto offline_path;
=20
 		/*
 		 * blk-mq's SCHED_RESTART can cover this requeue, so we
@@ -554,6 +554,10 @@ static int multipath_clone_and_map(struct dm_target =
*ti, struct request *rq,
 		 */
 		return DM_MAPIO_REQUEUE;
 	}
+	if (unlikely(test_bit(GD_DEAD, &bdev->bd_disk->state))) {
+		blk_mq_free_request(clone);
+		goto offline_path;
+	}
 	clone->bio =3D clone->biotail =3D NULL;
 	clone->cmd_flags |=3D REQ_FAILFAST_TRANSPORT;
 	*__clone =3D clone;
@@ -563,6 +567,11 @@ static int multipath_clone_and_map(struct dm_target =
*ti, struct request *rq,
 					      &pgpath->path,
 					      nr_bytes);
 	return DM_MAPIO_REMAPPED;
+
+offline_path:
+	atomic_inc(&m->pg_init_in_progress);
+	activate_or_offline_path(pgpath);
+	return DM_MAPIO_DELAY_REQUEUE;
 }
=20
 static void multipath_release_clone(struct request *clone,
@@ -1626,9 +1635,11 @@ static void pg_init_done(void *data, int errors)
=20
 static void activate_or_offline_path(struct pgpath *pgpath)
 {
-	struct request_queue *q =3D bdev_get_queue(pgpath->path.dev->bdev);
+	struct block_device *bdev =3D pgpath->path.dev->bdev;
+	struct request_queue *q =3D bdev_get_queue(bdev);
=20
-	if (pgpath->is_active && !blk_queue_dying(q))
+	if (pgpath->is_active && !blk_queue_dying(q) &&
+	    !test_bit(GD_DEAD, &bdev->bd_disk->state))
 		scsi_dh_activate(q, pg_init_done, pgpath);
 	else
 		pg_init_done(pgpath, SCSI_DH_DEV_OFFLINED);
