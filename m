Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797046588;
	b=06MNk/DUbG+jFVupQ9hcqpWKEkgxC0s6viEiYtVv4pq4gmAMG1Sq1mjxWQxmZ8G1ktWE
	 JXIpOY3I9ekGZrPBcwRK+x1fByQWOkJoOFV1MfV5Rffp7Cim6g7ndklr8dxLEQUcmtqQe
	 IMqt9OSrSfy8NdeU1hlFbIz5NdtBdb2g9bqTR70OLzD1/cAcvgveLQoIENjI1QFu0MXwo
	 pQ73+Rk/QeaRPOYIR8kbw0DyxjEFljatMoLnDLMrPH4V75ci2SQw7Vv83HzKzXRa8VzO9
	 FuYVB4X/ObTd0DdQmmZiHERBznLKjUylV2uKLAXqGJPon7fMBhRpRH96GIuaDrsRqbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046588;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Eh0Mu+iUjkJX4kJqCKzYa5JToEW3+HdC8I5WgSqKcTs=;
	b=JL6oNhadZAO89Kwv9Hta9HzZ/leGv0OZwWL/kzBmbVvFkIbEBfRIkTrYIayzNhi4+uHk
	 xqa4UltV5tb1oauPTKuiWUBQIaTgDPa+dxEYJwTivruDmTW6CQocCqAq626MpmgAhSbM1
	 iG9+VjLbzKVYzYEntTEO2rRHjusJfDRmhvv7MN8RIXu2up7aNhPuUvVEIsK+DiXF2NHdt
	 W6Zyo/QGnjm2+GgvIAWvrvvacOq/KiiFpmLXKN23K7OOlKYYlYz/FNsWdT9MLsFXz/CpA
	 b3SoKtEB0XLShpNRL2dDJx0SAR+LWGp2xNSMsh9APZM5pm0EJtot2ZsFYLZ69U7Ninw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APNZQtNF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1533606A329;
	Sat, 12 Dec 2026 03:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APNZQtNF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797046588;
	b=AaX/5bj13PXZeJtuwTLNcOo0Se49t2NJTPNdHhzYTQE+m5/xv6d7wfMA3M40l6ISM16N
	 mI+DPPS/IK/OtBstZMiqEbPV4k8HMuORHQbqNK0QdI9LNKktYiEMh5q5gcuF7i+iV+znj
	 yAQsxUM1XRNSgAgeKP4hFsJN+9QnVG/A3iQW3izCdkNMP7X4rJj+uw3MvlWVf7cAgjazs
	 56icXepTozcUWn9sPbkOKk6cFjJZuh5BTdE9xRKRXXwXPO0vQU3B5S5nHUpploQQ4sYmT
	 kPPvL2UIEmQajK49ZwmwgUcAa6NJ3DmXUiwoENYOvI6f4hn+u0t1s1Vvuhduy2KEaxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797046588;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Eh0Mu+iUjkJX4kJqCKzYa5JToEW3+HdC8I5WgSqKcTs=;
	b=r+NFgHmkqawYD1mn3UAId3YawFQlZQceHfArtlPpLcInS51Clr4oGtecRYxtH8Z0RcZS
	 KFdVJV9pDHBbEe1qgAtYpyiAYc7BUtCKsktc3Isg5UF1YiuLi2wb/ghF+mFj/zZxH4Com
	 KQK29eydc9FP7zaJS7Dn1j8t9CYX1I6mqeLo+T1jkzHtNWT+1OxA4luOyN0Jrv/8rnOJn
	 hK63iHgo19fO/e38PuMzC4Wr7vU1W2n6a6aimAkh1+A58TTRux5DDz6iyZr3SrSs06HF/
	 85V94hXYhCpJB61FyPvcn5GF7TW7DvUEknbcvTSOhz0ETfmBiOZpIbnsayt5IuUJx3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E6D2D1F01562;
	Sat, 12 Dec 2026 03:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797046588;
	bh=Eh0Mu+iUjkJX4kJqCKzYa5JToEW3+HdC8I5WgSqKcTs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=APNZQtNFPechotDu5gi3ZzCW4t36fESu/jyCAg7cmswnBKbE19svlpKpykAMC15g2
	 VSVUy9uKufoomdRB244BnDY3aJHCCQlLFEwCz2H3CUJDnSEU4GAhmX8zh+unUjWKBN
	 97/qDwY0ovZUIs9gzYTQaErdHSWQLgZn1GK01lv1zZPDtqgoDobufjbQZ7xTZOSMeq
	 zjiNlWaeQqyWt6oxmOgj4kHvlzYEi7c8y7jzTH6HxCJPa6jC9ZU01ZKO9TYVRDr9aD
	 ikBu8ulaFrDIwE87Vi6cLPXwFxBj5/Z/ohjPZq+buEu1A45M9D8C+zW0ltCixYUvVF
	 N+5EQ17A5/g6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 74D4052C4A;
	Sat, 12 Dec 2026 03:36:27 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 03:33:21 +0000
Subject: [PATCH 6.12.y 1/2] block: move blk_mq_add_queue_tag_set() after
 blk_mq_map_swqueue()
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
Message-Id: <20261212-blkmq-612-v1-1-331bc7ad0c1b@certik.com>
References: <20261212-blkmq-612-v1-0-331bc7ad0c1b@certik.com>
In-Reply-To: <20261212-blkmq-612-v1-0-331bc7ad0c1b@certik.com>
To: stable@vger.kernel.org
Cc: Ming Lei <ming.lei@redhat.com>, Jens Axboe <axboe@kernel.dk>, 
 Josef Bacik <josef@toxicpanda.com>, linux-block@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046400; l=1765;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=ND6C77KrBh/q+ZtOy9IQo9afafZLN3Qw1m8u4owFY5A=;
 b=cO8rFQ31vmasp5oXPa38+KSYqvVXWZ2zHuYROJQcEoabMlg6ZI6uIVumhOeGnNoOpwXDn3iDj
 9wYBMfZgLuADcVn9tDKTGTgmeZ4S2LII1H0xd8nKzozurxwiYdXhgJj
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Ming Lei <ming.lei@redhat.com>

commit f24d47edd1119b162a986bf1e88f30ec88c28029 upstream.

Move blk_mq_add_queue_tag_set() after blk_mq_map_swqueue(), and publish
this request queue to tagset after everything is setup.

This way is safe because BLK_MQ_F_TAG_QUEUE_SHARED isn't used by
blk_mq_map_swqueue(), and this flag is mainly checked in fast IO code
path.

Prepare for removing ->elevator_lock from blk_mq_map_swqueue() which
is supposed to be called when elevator switch can't be done.

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Reported-by: Nilay Shroff <nilay@linux.ibm.com>
Closes: https://lore.kernel.org/linux-block/567cb7ab-23d6-4cee-a915-c8cdac903ddd@linux.ibm.com/
Signed-off-by: Ming Lei <ming.lei@redhat.com>
Link: https://lore.kernel.org/r/20250505141805.2751237-2-ming.lei@redhat.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Clean cherry-pick.

Tested on v6.12.121: W=1 build and QEMU/KVM boot; see the cover letter.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 block/blk-mq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index ff05eb1050992..e4c14b08ceb7e 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -4593,8 +4593,8 @@ int blk_mq_init_allocated_queue(struct blk_mq_tag_set *set,
 	q->nr_requests = set->queue_depth;
 
 	blk_mq_init_cpu_queues(q, set->nr_hw_queues);
-	blk_mq_add_queue_tag_set(set, q);
 	blk_mq_map_swqueue(q);
+	blk_mq_add_queue_tag_set(set, q);
 	return 0;
 
 err_hctxs:

-- 
2.43.0


