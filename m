Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918677;
	b=3T/Ohg42fPRPeEUGVADsLNuU0xK/cNwL3TJZ/+6BXPdM881ZJm+qh74xWwmU2cWe0D5s
	 erwLQiXw8e7oImYOtDyAAxUVJbtthEtgYAHppzME6daMgGnNYSlOX05Um//I2SflY9Ygh
	 sQULUzI/c9AJPl1WXsma8GNp7Cdqxt5BgM4KgXDpwebOkVI7QJN8QfRCEEPVTT+lmO1et
	 NdJXis2DH5/iqc89VTK0IpNl3DMr30TRuhMSh9cQ1/3ItnG3u6z9j7lZo49QzAF9Vzboo
	 6/CdAS/dUZqkHDXCB2ilmAwOQYQYeLW9J2+sNT6ApeGZj8Frfz7MQTA5TcS/QDE4yjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0kxvseiryg83B1J0UMqTyzokCuRsUeTFvzPr91iWlPM=;
	b=Rzc6lDK2xpLDyc0y6kiNBQ7d5psDj/r52ClDP4KDUt++NNToLQhrNIoAnAW/JWowvAb4
	 bHSGPFCfJD3prH3evhFUIYiZYflQ6Yvq0SqNt7mZnDrfTClJ/aA56b+4VK/O0wO4o0zxp
	 1s91zPQ40WtkV/aU86CinvJZMxLVjpvGmB8sq2PN/1Llxjur4XzQoomHiNA+2kmv4TBmR
	 xs1GYJkpBlGJV939OQ/zv/hGV5nL+vQ+OGmm2aJnoTi3Z61sytnmxhjfWkYWQp/SUuuGd
	 tQ7CF7J60QAN7SLctQehiNfwIvZYa0HSuvS5fBqCdaNgv7Z7GMW7Pj7axcIWNA7MWgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2fkQA6n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AF7606A31D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 16:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2fkQA6n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3FCE1F0092B;
	Thu, 10 Dec 2026 16:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918676;
	bh=0kxvseiryg83B1J0UMqTyzokCuRsUeTFvzPr91iWlPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2fkQA6nV/8nB79LvdRObpJS3/Iu5uJ6H1cgz4HFdxaHtg5jRxivIhonus59ragRM
	 1SATrkv49PytQISaUIMIrSfQRiBlOfPg49rXP24Tr05AzrlkcQh41MepLYf3+rvyTs
	 NX+JVZBJSkmyRht6N02DhOInPajZ90Iez2sONDfPfg/PK9bTKUxQOyMxjf7nxyord4
	 QlmYaIt6Rin1dYhNUIjS5nJt1FOVWvIshzas1LPk6fjaWWrqPLX32ybrnJQob2mxD2
	 FmX/hWM4tob1TZM8s/0obB14tNaaMs+jd9f29HoJGM+wq5J/KjhlrK5Qzgi6jslmaz
	 oP8zg/zshew/w==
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
Subject: [PATCH v5 1/4] blk-cgroup: wait for old blkgs to leave queue before disk rebind
Date: Fri, 11 Dec 2026 00:04:09 +0800
Message-ID: <20261210160412.1005619-2-yukuai@kernel.org>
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

blkcg_init_disk() currently waits for q->root_blkg to become NULL before
initializing blkcg state for a rebound disk. However, blkg_destroy_all()
clears q->root_blkg after calling blkg_destroy() for each blkg. At that
point the initial references have only been killed, and the blkgs remain
on q->blkg_list until the remaining references drain and
blkg_free_workfn() removes them.

A rebound disk can therefore install new blkcg state while old blkgs are
still attached to the request queue. Wait for q->blkg_list to become empty
instead, and wake the waiter when the final blkg is removed. This covers
the complete queue-side blkg lifetime without adding separate state.

Fixes: 3dbaacf6ab68 ("blk-cgroup: wait for blkcg cleanup before initializing new disk")
Signed-off-by: Yu Kuai <yukuai@fygo.io>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 block/blk-cgroup.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 5b7a32293dc6..1b3cd5727ed4 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -139,10 +139,12 @@ static void blkg_free_workfn(struct work_struct *work)
 			blkcg_policy[i]->pd_free_fn(blkg->pd[i]);
 	if (blkg->parent)
 		blkg_put(blkg->parent);
 	spin_lock_irq(&q->queue_lock);
 	list_del_init(&blkg->q_node);
+	if (list_empty(&q->blkg_list))
+		wake_up_var(&q->blkg_list);
 	spin_unlock_irq(&q->queue_lock);
 	mutex_unlock(&q->blkcg_mutex);
 
 	/*
 	 * Release blkcg css ref only after blkg is removed from q->blkg_list,
@@ -621,12 +623,10 @@ static void blkg_destroy_all(struct gendisk *disk)
 	}
 
 	q->root_blkg = NULL;
 	spin_unlock_irq(&q->queue_lock);
 	mutex_unlock(&q->blkcg_mutex);
-
-	wake_up_var(&q->root_blkg);
 }
 
 static void blkg_iostat_set(struct blkg_iostat *dst, struct blkg_iostat *src)
 {
 	int i;
@@ -1492,18 +1492,14 @@ int blkcg_init_disk(struct gendisk *disk)
 	bool preloaded;
 
 	/*
 	 * If the queue is shared across disk rebind (e.g., SCSI), the
 	 * previous disk's blkcg state is cleaned up asynchronously via
-	 * disk_release() -> blkcg_exit_disk(). Wait for that cleanup to
-	 * finish (indicated by root_blkg becoming NULL) before setting up
-	 * new blkcg state. Otherwise, we may overwrite q->root_blkg while
-	 * the old one is still alive, and radix_tree_insert() in
-	 * blkg_create() will fail with -EEXIST because the old entries
-	 * still occupy the same queue id slot in blkcg->blkg_tree.
+	 * disk_release() -> blkcg_exit_disk(). Wait for all old blkgs to be
+	 * removed from the queue list before setting up new blkcg state.
 	 */
-	wait_var_event(&q->root_blkg, !READ_ONCE(q->root_blkg));
+	wait_var_event(&q->blkg_list, list_empty_careful(&q->blkg_list));
 
 	new_blkg = blkg_alloc(&blkcg_root, disk, GFP_KERNEL);
 	if (!new_blkg)
 		return -ENOMEM;
 
-- 
2.51.0

