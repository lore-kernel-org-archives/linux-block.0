Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797046588;
	b=G3VOvyCBawdgSMc/utalrDmijmbtgJTDRRahoQQskPQH1Gq8BWFd2EurYsIMY9A2jE7C
	 S9fm+2lLG/lTlnE8yZqy70zaE9tWzfZ3hTMwIQaiK6J/H859GSliAwBxCOTYXQF7bJMEp
	 ClPB5lrTL8Jbp0mRAKp0OXjUIDcYQp+kIssTI0reLuM+JEoPE4X6H4w/mbWopVIpucQxZ
	 W9JCtz1JaDAZVTPYz6XkfFVeK5eHbptVbULgE7bMj3S50yJ/AxchRpoYH4dZRNlmv83Sm
	 X9FH7qVmZDagaGHfllml6S+tHAZ/VXlI04OOZRNTLr21Yo+oqDpQckHg/+KfuW0C6pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046588;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=aNUAEn6ifvMZn2Yw8UkLOXO3PjgqYTYVkWYFZnIUpUc=;
	b=LTywfAR1JfPXD+LdZU5Azt2BMDgWkeHiEskT8vuZW7OmjXDntqbCB5UiblejHGG8UEiI
	 73QfagZVEB+crviiojDIti6iDCBJH5I4XXsvCGE4E54II6COdqysBSHbz7/1U275bu0L7
	 auGTyxAF782vEoeNzQFHbWE69Lb7KjjYwFALcYhxXkMPJfL7dsVjOXvZgTFfh2KlUlJ6+
	 6inXTppkOafMKngp7oiZRLFVzIKQBpvqs2H3LOxsoX1fqRI82y39ppEq4V6XD89Kla0kT
	 epDuPJzD6xFBVhyxgSwEeAcPfFeA0tizvu3noT7pnMG4NRyF6NWjW0VQhnITrmK+sNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m8dxFZ/T";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A9F606A32C;
	Sat, 12 Dec 2026 03:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8dxFZ/T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797046588;
	b=WzSq2+N+gOPS9xdFVkGUphbuSW+soZY71iPzLl1xXh3WdYpqekTLWLziI5c9XZ8YTo7H
	 0/V7cHzVIqmplVic8ZZcqUKNM6l79e+sXPBErrg/KOq7GKr4jgMnrHvnzWY+NxbgSjXdO
	 RBNXkl2T70guGObqyohwr+3VHtehj2+biQvTENNHx80/uqp0AC6UqJUJ/0qt+cMqS2SBN
	 JTr7J0TVpA6d03VVZ/THHpC2QC/8yvbDi5y4YHMFeLBidczvvCJlsjgXaGdKi/QHuSstT
	 OxhTl7re/YGQA3aALL5KAdajJliqrBcXY56kYoOQB2vZjnGsU6xsh2VnR4oYrSvkjfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797046588;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aNUAEn6ifvMZn2Yw8UkLOXO3PjgqYTYVkWYFZnIUpUc=;
	b=Bb2blbiwNlvrOPn79IDQTjUfj9OEwlQAJHbG7RCW8wtdMaaESOUgWEBqC2JafrvQjjwA
	 gRBOwl4oI/aSYoj8GGdW6QvxHJ64b8wayEo3Z2Mh4LnwydBCGNhXFme6a4bpSRJSF9Rfj
	 LKblaJ2FQKnThPD3J9y0aHmn4219R2jlbAOzuMBZwHIpl5mrpTN2amZuFh1xDgfDk9mPq
	 mogpnrXYAFUEBvgTSRajTJ/YViE745m+MaK4IpbLyCKC5AL5xR+3rhs06PMnlvyV9yPIM
	 YoqexXIUeVn/cvaGWuhZXpo0pOZEx+FIQYduq1ZW+zaQqNxXAWy6s2dP5DG6jJN+s8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 278BE1F01564;
	Sat, 12 Dec 2026 03:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797046588;
	bh=aNUAEn6ifvMZn2Yw8UkLOXO3PjgqYTYVkWYFZnIUpUc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m8dxFZ/T0LgtxhTjhvyWega+9SfUlueoiag5Zye1o6426HgQKeRHaZYHfAXr2jQaq
	 lbxavc9FaqRnJEQlPtcYVGRxYMvrTmPlY1F6wtuBMxz1hWnV/F02a/JUdLjtbqeg/t
	 GVF2D5k6PsdLvdqJXVXmS07fMHMv2REAhqPeQWA2N8QR0hjSUxx+S0ELHR1HjeLCA8
	 NQFR9gJW2vn3oWrMO5txd0Mqxm6nwme3uMvsVO+Nk4ld1RVkA7zzXIB2CkHbYoOVGh
	 OE6yYH6Qtr6HWQBfC4jo7KChcNISJD2ldew0w91XZyzJ5i4P+rNZKAmuX1jF/NKMzL
	 /QKHqvjC7SPaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A81DB52C46;
	Sat, 12 Dec 2026 03:36:27 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 03:33:22 +0000
Subject: [PATCH 6.12.y 2/2] blk-mq: set up a queue under tag_list_lock
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-blkmq-612-v1-2-331bc7ad0c1b@certik.com>
References: <20261212-blkmq-612-v1-0-331bc7ad0c1b@certik.com>
In-Reply-To: <20261212-blkmq-612-v1-0-331bc7ad0c1b@certik.com>
To: stable@vger.kernel.org
Cc: Ming Lei <ming.lei@redhat.com>, Jens Axboe <axboe@kernel.dk>, 
 Josef Bacik <josef@toxicpanda.com>, linux-block@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046400; l=3442;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=x/NLCsz+IcI4Fh6+4rRzvOs47X5iLuuDeQkYs2F53mg=;
 b=fDrjERWFUnPY9huJLf51Zf/PeLqnYoW5ivVTwYV846F4soJ0GwtAqIjWkg4HoHUFfK70fz2Cq
 RTqn7gwUIa5BTGTOwz7Feg7/LDgihkJH46+Xn+h+rP2zNRPw9UmMYj9
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Josef Bacik <josef@toxicpanda.com>

commit 4fcc499ea9bc31b02393904a1903e794d146f5f7 upstream.

blk_mq_init_allocated_queue() only takes tag_list_lock at the end, when
it adds the queue to the set. Before that it sizes the queue by
set->nr_hw_queues, hands out set->tags[], maps by set->map[], and
blk_mq_map_swqueue() frees tags of the set. An update clearing the maps
at that time makes the new queue free tags that all the other queues
share. An NVMe controller reset during a namespace scan does exactly
that.

Take the lock before the first look at the set. An update can be part of
error handling, so the allocations under the lock must not wait for IO:
memalloc_noio_save(), as in add_disk_fwnode().

Fixes: 868f2f0b7206 ("blk-mq: dynamic h/w context count")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261028164415.1262013-39-axboe@kernel.dk
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Only context differs: 6.12.y still calls xa_init() just before the
new lock.

Tested on v6.12.121: W=1 build and QEMU/KVM boot; the race was not
reproduced.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 block/blk-mq.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index e4c14b08ceb7e..72ca10c1bb65e 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -4286,7 +4286,7 @@ static void blk_mq_add_queue_tag_set(struct blk_mq_tag_set *set,
 {
 	unsigned int i;
 
-	mutex_lock(&set->tag_list_lock);
+	lockdep_assert_held(&set->tag_list_lock);
 
 	/*
 	 * Check to see if we're transitioning to shared (from 1 to 2 queues).
@@ -4311,8 +4311,6 @@ static void blk_mq_add_queue_tag_set(struct blk_mq_tag_set *set,
 			blk_mq_quiesce_queue_nowait(q);
 	}
 	spin_unlock(&set->quiesce_lock);
-
-	mutex_unlock(&set->tag_list_lock);
 }
 
 /* All allocations will be freed in release handler of q->mq_kobj */
@@ -4556,6 +4554,8 @@ static void blk_mq_realloc_hw_ctxs(struct blk_mq_tag_set *set,
 int blk_mq_init_allocated_queue(struct blk_mq_tag_set *set,
 		struct request_queue *q)
 {
+	unsigned int memflags;
+
 	/* mark the queue as mq asap */
 	q->mq_ops = set->ops;
 
@@ -4576,6 +4576,16 @@ int blk_mq_init_allocated_queue(struct blk_mq_tag_set *set,
 
 	xa_init(&q->hctx_table);
 
+	/*
+	 * Keep blk_mq_update_nr_hw_queues() away until the queue is on
+	 * set->tag_list: it changes the number of hardware queues, the tags and
+	 * the maps, and blk_mq_map_swqueue() allocates and frees tags of the set.
+	 * An update can be part of the error handling of a driver, so it must
+	 * not have to wait for somebody who waits for I/O.
+	 */
+	memflags = memalloc_noio_save();
+	mutex_lock(&set->tag_list_lock);
+
 	blk_mq_realloc_hw_ctxs(set, q);
 	if (!q->nr_hw_queues)
 		goto err_hctxs;
@@ -4595,9 +4605,14 @@ int blk_mq_init_allocated_queue(struct blk_mq_tag_set *set,
 	blk_mq_init_cpu_queues(q, set->nr_hw_queues);
 	blk_mq_map_swqueue(q);
 	blk_mq_add_queue_tag_set(set, q);
+
+	mutex_unlock(&set->tag_list_lock);
+	memalloc_noio_restore(memflags);
 	return 0;
 
 err_hctxs:
+	mutex_unlock(&set->tag_list_lock);
+	memalloc_noio_restore(memflags);
 	blk_mq_release(q);
 err_exit:
 	q->mq_ops = NULL;

-- 
2.43.0


