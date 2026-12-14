Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797219240;
	b=N75w3QTw0+Hs163g+8xIKBGGQJqpQTxrcHYkRY5W8EinznqaTFedO6ygswqbPRheVVJX
	 im+wY44cnd9y+VqB0qtclTfPoi1wekicbh4tNEEsC/CagHLba6keNvJR8+SmwLgT6w2x1
	 OsTLzwRGn3ODRpS2vJzFuJMbAj8T1emeXnl+fA6TbyWQbaL78qdOUKu6+T0xZ0WaZPvFN
	 ArDcNxfr+e3nmH7JMGVpsRBgBRvpJjjd9iOwztX3J9yryZVFPeP61wOwbjBzh8kD/T8tZ
	 PB6YHW8l15mZ1BVyIjlG4dTkvDHMZbifr+NVsqFghu8AyNRU8acMmFOW/g0DaCVAQFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219240;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2SS6fN2Vu20sQRwztiZgOWvfKTIAmkyQf7JD440Du9k=;
	b=SqMR8JwJcIqFqHQPqEKjZZDlfgEW1vd+KasuSIdU5o0wTJ7gIdYIpGwC10Tt40H0Jjhm
	 6YEgG5KDQQ285iE90JI28LKXEkFqbQYNP2fBFdcv0yrywsHIJJZIoexdNnIey3ALXZKCK
	 ocivfSgcRkwxCl4BbkTodTHs9PrxDas+0Rq/P+oAtkZdiVQSyAOfSn/nKhSMlJbvou89u
	 EGbhB2WvL74iwZFMoFzDZMSOH9L0PTaV9/iazrxq8a4tzZhW/b/DGuYXWuS9wucJYSjZ/
	 4kVZ1Zzm1eWwzyHarv4dlXM2QgyZUAAWGvGomvw/6EQx4RFmJumu+3VlI5ZvmUQvDvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExeuLCZ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CC2606A31D;
	Mon, 14 Dec 2026 03:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExeuLCZ7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797219240;
	b=Bx/K6jrtNZsQblyJgRFiQxAGFaMWxXM5eAgvwXLTDR1Ekt7zS8w39eMIKpd2fMEDuZ6k
	 Dlz3QdCsC8w/pX5fCyR8GDaDi9xP+Frvlh4Q4Sa+WUaIN+7gdgktkGBMvufVL8+/wGwa0
	 Ct4oNeA+/Xd6H9P2p9ErDX6KqqobE2POx9aFgXbCrKDH+j/9+EhvvTUDwyXrbRV7vmHay
	 IAGG3EhBUS1DVusdvsCCNLBW5UmolvMMMDloeOxWe19k6CCcQkIWl9m/iQHIohDdlf7em
	 leVeNTE613oTEK7OsuLeiFNk/25msaEl+qR0DdQBIDsefogZy7Yogtn8zZchAVSUcjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797219240;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2SS6fN2Vu20sQRwztiZgOWvfKTIAmkyQf7JD440Du9k=;
	b=TtSYdT4T3pXJjl4rSxAy56d5XWhloTnaMxaN1pQ1g6PRgFH8tdh/ghmohcbOTFCkqFQC
	 QtS1q7knByo4NJiJGLNBVpOql6hi3U81H81qGS/60pATgL57uFd1VKn0oHyMrPYceEwdz
	 UWizeg+5D1JQbej9/TopiEu6aN0mWKkSf8wbB7EFmSr9cRFOc3tqxPjpkQ5KBZdDdhRQT
	 Ll+zNBQ9DdOx0/GComvpKatt9ryksLjNyKXwQz8xUGEdtu2w5puMA4ONCiuoEbIaCWqUP
	 J6W8pf9z2azPdupfJc+MQyWIjms9t+D07bjvlIq9SbNVbxixtJpVeGu2nW58clYDbTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 04F601F01566;
	Mon, 14 Dec 2026 03:34:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219240;
	bh=2SS6fN2Vu20sQRwztiZgOWvfKTIAmkyQf7JD440Du9k=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=ExeuLCZ7t46E7XTqXE67wjUxDmO6/5aDSIQtqYFphp++ZzkrOWEsrdka9L/O/7W2w
	 dBCptcvP3YRWboWqN9AlJF7Ec1VsaI76V9/n4BbaqxpZoypkZXo+jVv8muWlh9ffAZ
	 5ZkrRLL37ALG0e8WywSZcQCuYFmwAMqzoPvi7M4FLL+DGpKOHwsPmtSMjNN+bvhAP+
	 pBjiEtkf8f6CR3xDVMWI8nEq4PulzdURkH3rvM7yjJbsXXBddkLEsAZv/vQ+UwKvkB
	 h22kwHw4sjVyDRd9O8V5DCWYfGFkUVxjGhV7iLooUAkndF+zxga7leJYhca2CsEunR
	 zoLYYCFAMrhww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87F68538D6;
	Mon, 14 Dec 2026 03:33:59 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Ming Lei <tom.leiming@gmail.com>, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] ublk: prevent starting a device after deletion begins
Date: Mon, 14 Dec 2026 11:33:58 +0800
Message-ID: <20261214033358.494-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797219238; l=5025;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=g+T7QE75XfbOk5gxJe+qq7+3KgRgB1l7q1yigCtAr1c=;
 b=fDxSUE5kkdMFVZqULR/FMvG3oBy5WAK427DfSiDtpzyh8jueOV5Ci+DU64zid9zv9Iv9PJ1Po
 YLyJ4TXA3L3DQjCik688pIQYwbpBQksD4hk7Bqsg6w810lgooJkHlQH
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
concurrent open() on /dev/ublkcN can succeed while pinning ub->cdev_dev
via cdev_get(). After DEL_DEV_ASYNC returns 0 and removes /dev/ublkcN,
that server can still submit FETCH requests and issue
UBLK_U_CMD_START_DEV. Because ublk_ctrl_start_dev() checks
UB_STATE_STOPPING but not UB_STATE_DELETED, it allocates and calls
add_disk() for /dev/ublkbN on an already-deleted device.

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
 - Unconditionally waking ub->nr_queue_ready in ublk_stop_dev() even
   when no char file is attached.
 - Including UB_STATE_DELETED in ublk_dev_ready_or_stopping(), checking
   UB_STATE_DELETED under ub->mutex in ublk_wait_dev_ready_and_lock() to
   return -ENODEV, and propagating that error from ublk_ctrl_start_dev()
   and ublk_ctrl_end_recovery().

Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Drop the UB_STATE_DELETED checks in ublk_ch_open() and
  ublk_ctrl_start_recovery() (as suggested by Ming Lei).
- Wake ub->nr_queue_ready unconditionally in ublk_stop_dev().
- Move the UB_STATE_DELETED check into ublk_wait_dev_ready_and_lock()
  returning -ENODEV and propagate its return value in both callers
  (ublk_ctrl_start_dev() and ublk_ctrl_end_recovery()).
 drivers/block/ublk_drv.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 3ab4a5e91b89..abe7cecc4c9d 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -3146,12 +3146,12 @@ static void ublk_stop_dev(struct ublk_device *ub)
 	}
 	mutex_unlock(&ub->mutex);
 
+	/* wake a START_DEV waiting for the device to get ready */
+	wake_up_var(&ub->nr_queue_ready);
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
@@ -4618,12 +4618,14 @@ static bool ublk_validate_user_pid(struct ublk_device *ub, pid_t ublksrv_pid)
 
 static bool ublk_dev_ready_or_stopping(const struct ublk_device *ub)
 {
-	return ublk_dev_ready(ub) || test_bit(UB_STATE_STOPPING, &ub->state);
+	return ublk_dev_ready(ub) || test_bit(UB_STATE_STOPPING, &ub->state) ||
+		test_bit(UB_STATE_DELETED, &ub->state);
 }
 
 /*
  * Wait until all queues have fetched their I/O commands, or STOP_DEV set
- * UB_STATE_STOPPING, and return with ub->mutex held. The queues stay
+ * UB_STATE_STOPPING, and return with ub->mutex held (or -ENODEV without
+ * holding ub->mutex if DEL_DEV set UB_STATE_DELETED). The queues stay
  * canceling if this round saw a cancel, see ublk_queue_reset_io_flags().
  * Ready may regress between wakeup and mutex_lock() (F_BATCH UNPREP,
  * daemon death), so re-check it under the mutex and wait again.
@@ -4636,6 +4638,10 @@ static int ublk_wait_dev_ready_and_lock(struct ublk_device *ub)
 			return -EINTR;
 
 		mutex_lock(&ub->mutex);
+		if (test_bit(UB_STATE_DELETED, &ub->state)) {
+			mutex_unlock(&ub->mutex);
+			return -ENODEV;
+		}
 		if (ublk_dev_ready_or_stopping(ub))
 			return 0;
 		mutex_unlock(&ub->mutex);
@@ -4725,8 +4731,9 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub,
 		};
 	}
 
-	if (ublk_wait_dev_ready_and_lock(ub))
-		return -EINTR;
+	ret = ublk_wait_dev_ready_and_lock(ub);
+	if (ret)
+		return ret;
 
 	if (!ublk_validate_user_pid(ub, ublksrv_pid)) {
 		ret = -EINVAL;
@@ -5353,8 +5360,9 @@ static int ublk_ctrl_end_recovery(struct ublk_device *ub,
 	pr_devel("%s: Waiting for all FETCH_REQs, dev id %d...\n", __func__,
 		 header->dev_id);
 
-	if (ublk_wait_dev_ready_and_lock(ub))
-		return -EINTR;
+	ret = ublk_wait_dev_ready_and_lock(ub);
+	if (ret)
+		return ret;
 
 	pr_devel("%s: All FETCH_REQs received, dev id %d\n", __func__,
 		 header->dev_id);
-- 
2.43.0



