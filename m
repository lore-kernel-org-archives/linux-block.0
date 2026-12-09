Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796808701;
	b=3EbPUAuEko4CDL1Fph+7OjdsQiNc8P8HstjDztQwNtUz7Mum/aRPn8MTE0hCzGA9ZMw4
	 9IiOrWwSOelYCJlU3m9yFmDvUJgwn8pd8ByodCU399OGHQTI2BX5dPstHsnYtU6jvsVF0
	 DXs1/Z5uPkxsy1KQPaU9NBUuz7kRv2KQdm9FcM5Sym9g4GKnXiZV6MsRagM321LekF6JI
	 d4Q06RKsNjaNl4NqpYNN7Fyua/350O2Y6rcwdqo0rUpJto6xi6KDfs9f7e1A9P+A8GvmB
	 K6Ns+v6D8Jgv57W7lhT8DOTNsuksH1EVlkwUh6iuKuO40QA5ANLXlLdeHR4myN5WzvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808701;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rB5NJrLag7+JLw2h5zemvwFimQp8zrW2x9N1LbQYHCI=;
	b=xNfIfPQHvG83aoKlrt4WkFOnxfwoayZ/aPABQqxKFFg8at16xg+xu7q8Gk/YuVESGtGU
	 R6RAUh/9cXpAId4Y+U4aqMryLHP0/XsiweoZYy6plWaQP86+hU9I5eiHgNuRcu88S3CkB
	 ROUTZPtdRuGdBL+Qdpzz56EZmoqesUsqMypRekS3gjYQsImRDjVCOpQ1mwi8+3q+nTMUh
	 zReayWbMxj/yeybB5KoRBbGmtxm0uRGYokg9iy+hd32EX4DdWEgfGWEasYJWLBn3EQoI/
	 taBOAw3v1BuMztQpxfoqJMjd9XZGpUQXF1aAHzfYj1IYYPf9VLXLiLi5c872/BkclmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzODs4NP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF5D606A32D;
	Wed,  9 Dec 2026 09:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzODs4NP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796808700;
	b=AgrZ9ViYBkJhlMl7chzmA20R91l80CwNZYvQAVdO1U6ZleUjoDNpNx0jpibabw3PXcTm
	 mizS67k+kEsUpHjxEo1MM3aOK+uLRIosJP4asr41BzTLg6lwWzJ6F45Fn6+2iuy4UkDD8
	 wQOBpOcKR6m0BTSVN7pjGErsI3Nc9lvmKlavy1e4mgHmVae2oLpJtqe016qAXCWQFXDYj
	 ASv30dV+jJ53dIEWSwvxLkEoaAOf/XIf78LpISn+JHhyaTYBqyBx2QAQJJmaZlrYR9ikC
	 I/jQXfl67C8pdR3lmuV8b2LhWEYJndYZdV2F9Wa9mDTQjBJDYIkOoMyzok5Sqec9tOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796808700;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rB5NJrLag7+JLw2h5zemvwFimQp8zrW2x9N1LbQYHCI=;
	b=wap8cAkXpaahmjihDYcmI+a6Ijo+GMPdg5suzFhECjlN1PgX/1MNojyCqqGVyN/NY8D5
	 Akz2ww8Lae6OqFmPB9liiCOCgxD+YIrg6PlxECoMgl/4ENlXPkqK3nMAh0iiKh9qcHS0S
	 9/oRF7dp37GAvQaUj0NI3GeYL8/E9hOmYOk7HQVqwTTToNeGTOb0Se8An1lhTUG94LLcT
	 iqLjtFSLJ5s69N2qLdYholccG6KnlEVvIi1SrZ2OxcMA8uq8OFA6mzfnxqkjQxAaeBGwL
	 RL42NXvVcNRp4h2v1q6ykNAb7+YT6Tgy68T9xT3wcgIf5xNTOSD9v9vr2tMplYo4cnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 641B11F00936;
	Wed,  9 Dec 2026 09:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808700;
	bh=rB5NJrLag7+JLw2h5zemvwFimQp8zrW2x9N1LbQYHCI=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=mzODs4NPA2I6L7ezVJfKU9vW+ciS81j6lx3ZLc2Du8H9ET5xP1Yk4YHmcarZ72uQV
	 /aCGVr5A7f90VwOHDOTmtGnKdvwHlxGr/vz/VSeiNzsBcgTzfqyBcEeaJ/muhAVSG+
	 z0sOroNEIqkvsSWfM3QTum88ieO3mvDh/j3WYy6UaQRnO8qEPq/O1pFkck9iv5lYch
	 mvCVmmFJWRRWMhpFolawv5Fosk/j5q1Nlp84srTWFwt7dsDNMgO0s3+9tQarkt8QSg
	 +gI1LDpaEngen1U2gjnlvZj5+PvefspNh7yXDrz4+y4lb+dCNkTVwCJecJIY7qsST0
	 nCPyfOfQgqS/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8FC1517F2;
	Wed,  9 Dec 2026 09:31:39 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Ming Lei <tom.leiming@gmail.com>, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ublk: prevent opening or starting a device after deletion
 begins
Date: Wed, 09 Dec 2026 17:31:37 +0800
Message-ID: <20261209093137.490-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808697; l=4902;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=XA7resCsXj4oRAQlVqt8CJi4q4nYx9o0jSeF1UvNWm8=;
 b=sfShqcgg5Rc/oFVF1oNAXuOq17Tf3j++99plwqnGVnHZqVi1rMqmDkvB7BW8MzFzpPWjVBIpd
 gkxyS6FVa2gBtWXkewzFgRMopncbBofwLMoTWWTOwX+C5Q1mzEFaN/9
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

In ublk_ctrl_del_dev(), UB_STATE_DELETED is claimed atomically before
calling ublk_remove(), which runs ublk_stop_dev() and then
cdev_device_del(). When no server holds /dev/ublkcN open at the time
ublk_stop_dev() runs, ublk_get_ch_file() returns NULL so
UB_STATE_STOPPING is not set and nr_queue_ready waiters are not woken.

Before cdev_device_del() finishes unregistering the character device, a
concurrent open() on /dev/ublkcN can enter ublk_ch_open(), which does
not check UB_STATE_DELETED and succeeds while pinning ub->cdev_dev via
cdev_get(). After DEL_DEV_ASYNC returns 0 and removes /dev/ublkcN, that
server can still submit FETCH requests and issue UBLK_U_CMD_START_DEV.
Because ublk_ctrl_start_dev() checks UB_STATE_STOPPING but not
UB_STATE_DELETED, it allocates and calls add_disk() for /dev/ublkbN on
an already-deleted device.

With UBLK_F_USER_RECOVERY, closing /dev/ublkcN then leaves /dev/ublkbN
live in UBLK_S_DEV_QUIESCED while /dev/ublkcN is already gone (making
recovery impossible) and UB_STATE_DELETED is already set (causing any
subsequent synchronous UBLK_U_CMD_DEL_DEV to skip ublk_remove() and wait
indefinitely for ublk_idr_freed()). For UBLK_F_UNPRIVILEGED_DEV,
unprivileged_ublks_added has also already been decremented. Similarly,
if UBLK_U_CMD_START_DEV or UBLK_U_CMD_END_USER_RECOVERY is already
sleeping in ublk_wait_dev_ready_and_lock() when DEL_DEV runs with no
server attached, ublk_stop_dev() returns without waking nr_queue_ready,
leaving both the waiter and DEL_DEV blocked.

Fix this by:
 - Checking UB_STATE_DELETED under ub->cancel_mutex in ublk_ch_open(),
   serializing with ublk_get_ch_file() in ublk_stop_dev(), and clearing
   UB_STATE_OPEN with -ENODEV if deletion has started.
 - Including UB_STATE_DELETED in ublk_dev_ready_or_stopping() and waking
   ub->nr_queue_ready in ublk_stop_dev() whenever UB_STATE_DELETED is
   set even if no char file is attached.
 - Rejecting UB_STATE_DELETED with -ENODEV under ub->mutex in
   ublk_ctrl_start_dev(), ublk_ctrl_start_recovery(), and
   ublk_ctrl_end_recovery().

Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/block/ublk_drv.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 0699f22714fd..20339822caa1 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2420,9 +2420,14 @@ static int ublk_ch_open(struct inode *inode, struct file *filp)
 
 	if (test_and_set_bit(UB_STATE_OPEN, &ub->state))
 		return -EBUSY;
+	mutex_lock(&ub->cancel_mutex);
+	if (test_bit(UB_STATE_DELETED, &ub->state)) {
+		mutex_unlock(&ub->cancel_mutex);
+		clear_bit(UB_STATE_OPEN, &ub->state);
+		return -ENODEV;
+	}
 	filp->private_data = ub;
 	ub->ublksrv_tgid = current->tgid;
-	mutex_lock(&ub->cancel_mutex);
 	ub->ch_file = filp;
 	mutex_unlock(&ub->cancel_mutex);
 	return 0;
@@ -3094,12 +3099,13 @@ static void ublk_stop_dev(struct ublk_device *ub)
 	}
 	mutex_unlock(&ub->mutex);
 
+	/* wake a START_DEV waiting for the device to get ready */
+	if (file || test_bit(UB_STATE_DELETED, &ub->state))
+		wake_up_var(&ub->nr_queue_ready);
+
 	/* no server: nothing to cancel */
 	if (!file)
 		return;
-
-	/* wake a START_DEV waiting for the device to get ready */
-	wake_up_var(&ub->nr_queue_ready);
 	ublk_cancel_dev(ub);
 	__fput_sync(file);
 }
@@ -4562,7 +4568,8 @@ static bool ublk_validate_user_pid(struct ublk_device *ub, pid_t ublksrv_pid)
 
 static bool ublk_dev_ready_or_stopping(const struct ublk_device *ub)
 {
-	return ublk_dev_ready(ub) || test_bit(UB_STATE_STOPPING, &ub->state);
+	return ublk_dev_ready(ub) || test_bit(UB_STATE_STOPPING, &ub->state) ||
+		test_bit(UB_STATE_DELETED, &ub->state);
 }
 
 /*
@@ -4672,6 +4679,10 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub,
 	if (ublk_wait_dev_ready_and_lock(ub))
 		return -EINTR;
 
+	if (test_bit(UB_STATE_DELETED, &ub->state)) {
+		ret = -ENODEV;
+		goto out_unlock;
+	}
 	if (!ublk_validate_user_pid(ub, ublksrv_pid)) {
 		ret = -EINVAL;
 		goto out_unlock;
@@ -5256,6 +5267,10 @@ static int ublk_ctrl_start_recovery(struct ublk_device *ub)
 	int ret = -EINVAL;
 
 	mutex_lock(&ub->mutex);
+	if (test_bit(UB_STATE_DELETED, &ub->state)) {
+		ret = -ENODEV;
+		goto out_unlock;
+	}
 	if (ublk_nosrv_should_stop_dev(ub))
 		goto out_unlock;
 	/*
@@ -5303,6 +5318,11 @@ static int ublk_ctrl_end_recovery(struct ublk_device *ub,
 	pr_devel("%s: All FETCH_REQs received, dev id %d\n", __func__,
 		 header->dev_id);
 
+	if (test_bit(UB_STATE_DELETED, &ub->state)) {
+		ret = -ENODEV;
+		goto out_unlock;
+	}
+
 	if (!ublk_validate_user_pid(ub, ublksrv_pid)) {
 		ret = -EINVAL;
 		goto out_unlock;
-- 
2.43.0



