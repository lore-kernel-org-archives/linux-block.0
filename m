Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391158;
	b=424aarbK9sWLUCAe4KgVk2DAaA9tRd52xPmpDKoL3JPiB1OpBwXMGbzoJoyQAbn2bOsQ
	 Qa69+6Eqg8rHFIrezXrf/0j9WCBk2xkWzTHJDn/YjnuANNX4lZe+EW2jR2+JiXq+wbD+y
	 qBxbqcFNLfFGheYw1pir5Udv10Q5f0JPEKVcJ3A4WMsWyCz5jfLk8YguhEyAZxz4Nymz9
	 SuS2BD2OudvGi92hnkYb0fbtaSIh5G/UsYPrIgXQW/ltM5fZpgxixFZiHnRbQq/2CHcT3
	 q8qwTcIGKR9S7mL86FTK1saFru4PScn0v8gB3WWEdB8koROhheBqi6pTJmaSsvV5hog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391158;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IjDJn6Oq9tP9aCSeBvuvFaO++OMxGuUvHNiqo84Ns8Q=;
	b=Hc1HhG6TmtNAZlu6Phwyt3xbfc9Bn99Lbxyea/JNp74p58vVrbJrH+S2NhwgjYvwsm9o
	 xgAHTsdXdCqWeOuhabcy3QPGS/C4lSNGmoWQWjh30Sr/sex9uNBfD1pXZoIORZMK4NTNh
	 rlE+1IMzuBa/tXuMtikOFcpnZPyySVGImfIRmVzIm4WMv5AXHvdW26UsRFE7ZaNw7P99M
	 TFWtoh+YblDkwm18/FGhL87jbE7lwHZImM0f4cZW/p7sb2VUw7BRlPUv4yBbV2DmZ2nMo
	 huShf7wLaROtq9laAfTBhPijZ3OA2m8h5Fvyz2tWI6Ar/9OPnY0c2kViyrAno7nElug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEWN3AID;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F919606A327
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 03:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEWN3AID
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B8DF1F00936;
	Wed, 16 Dec 2026 03:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391158;
	bh=IjDJn6Oq9tP9aCSeBvuvFaO++OMxGuUvHNiqo84Ns8Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FEWN3AIDGj6OMDv4dR5wgwuqMPX/4tnAaICfKlBQ7IsqONR1kgbcy/6qnucN/Z1JB
	 LbKPdOFKXD2FJ3N8SBoYWit1z4NLCnJMzet4SyvmmmK4KaKcSI6qX7/z9T37v7TywL
	 a7SwuH7juGqZ+ACSCEhY9PzPK1E1tEgX+JXkDxQqsK3+hjuyq9EnxCgq5iOfOVxD6F
	 Csr2wTeNxTutdM3fkw3ZGq6twRrxjnNI7eDRh8tne3oEbKDyHNO+1Tu6FX3u+HPjaH
	 wODLShzWglPOfi+/SzmDrRE+rWxdSbul4s7jpvL1kNRiZxQDXMWI1N8QqcTcP5u8qV
	 XrWwtdYe7Av7Q==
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
Subject: [PATCH v6 1/3] blk-cgroup: wait for old blkgs to leave queue before disk rebind
Date: Wed, 16 Dec 2026 11:18:53 +0800
Message-ID: <20261216031855.937946-2-yukuai@kernel.org>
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

On queues reused across disk rebind, blkcg_init_disk() waits for
q->root_blkg to be cleared by blkg_destroy_all(). However, referenced
blkgs can remain on q->blkg_list until their deferred policy cleanup
finishes. A new disk can therefore initialize per-disk state while old
blkgs still use the previous state.

Wait for both root_blkg to be cleared and blkg_list to become empty.
Keep the root check because destruction can yield after the last blkg
leaves the list but before policy teardown completes.

Check the conditions and wake waiters under blkcg_mutex. Wake after
policy teardown and when the root blkg, which outlives its children,
leaves the list.

Fixes: 3dbaacf6ab68 ("blk-cgroup: wait for blkcg cleanup before initializing new disk")
Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 block/blk-cgroup.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 95bb626bcd5a..7c84c42a0fd4 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -143,10 +143,12 @@ static void blkg_free_workfn(struct work_struct *work)
 	if (blkg->parent)
 		blkg_put(blkg->parent);
 	spin_lock_irq(&q->queue_lock);
 	list_del_init(&blkg->q_node);
 	spin_unlock_irq(&q->queue_lock);
+	if (blkg->blkcg == &blkcg_root)
+		wake_up_var_locked(&q->blkg_list, &q->blkcg_mutex);
 	mutex_unlock(&q->blkcg_mutex);
 
 	/*
 	 * Release blkcg css ref only after blkg is removed from q->blkg_list,
 	 * so concurrent iterators won't see a blkg with a freed blkcg.
@@ -631,13 +633,12 @@ static void blkg_destroy_all(struct gendisk *disk)
 			__clear_bit(pol->plid, q->blkcg_pols);
 	}
 
 	q->root_blkg = NULL;
 	spin_unlock_irq(&q->queue_lock);
+	wake_up_var_locked(&q->blkg_list, &q->blkcg_mutex);
 	mutex_unlock(&q->blkcg_mutex);
-
-	wake_up_var(&q->root_blkg);
 }
 
 static void blkg_iostat_set(struct blkg_iostat *dst, struct blkg_iostat *src)
 {
 	int i;
@@ -1506,18 +1507,21 @@ int blkcg_init_disk(struct gendisk *disk)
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
+	 * disk_release() -> blkcg_exit_disk(). Wait for root_blkg to be cleared
+	 * after blkcg_pols so the new root blkg does not allocate policy data
+	 * for the previous disk's policies. Also wait for all old blkgs to
+	 * finish policy cleanup and leave blkg_list before initializing new
+	 * per-disk state on the queue.
 	 */
-	wait_var_event(&q->root_blkg, !READ_ONCE(q->root_blkg));
+	mutex_lock(&q->blkcg_mutex);
+	wait_var_event_mutex(&q->blkg_list,
+			     !q->root_blkg && list_empty(&q->blkg_list),
+			     &q->blkcg_mutex);
+	mutex_unlock(&q->blkcg_mutex);
 
 	new_blkg = blkg_alloc(&blkcg_root, disk, GFP_KERNEL);
 	if (!new_blkg)
 		return -ENOMEM;
 
-- 
2.51.0

