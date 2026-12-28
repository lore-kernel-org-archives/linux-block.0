Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466077;
	b=r63YGUywDeuuBeHsqQ8jvH+zs8UGjcZF2zFwkvoU9vNcKsitDoAZTIzNpHdzkReUKh/L
	 Co9MZsjt6EAHH7cjXZzKD21I8+bxnKZ5nUdyDIJnAhKIUWKqpmomxNnjiebn8rfsWNUxl
	 TuHslLP8Vtzq/ls0MEf+22llBjwqn6ulD3zQlgUbRmm4M96+eirn02EJPX2RWtRe7v9Pu
	 X22851KRen6GiKt1/i2sC8Oq/E5dcqY8JgAPZ0S9AxZK2/0W2zInPMnkVgDNCneKmZuQX
	 spADK1vCU47iwrLVX/XRY30K4E1I/TLG330YvmoaOtQ924v6sttLA7i4mzHTu1G1zGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WE2zosB3j1gINUpU8BZ5GRpOdrjBJXUbwnHtwluLMyQ=;
	b=XEHTJWZ8/u+fK0/g2hQ4KL7o42+pcPAasqCxvMDaaz86GiQw3fc2578JYwC0HiOmPZ7k
	 jumwT9G49wQzINvtY75mrMdywmnq8RxS+qswVjnKY2EkpmQ1VePWoHxsA7j/Ov+PnJuZn
	 YlK60cCNL6Celrifot4e3bex6Ih90Gi0QeT2Lv3q/oTl3kSQsfJ25mDKxqf1C7en710Is
	 /t23CR6LLkZOU3Fmh0JQP5lGYKY5KgtNnSWroOcOQs/+cYmFrihfblNWM7XJjRjvFwq3S
	 +iNtKbItL/9HwHmKqAeqdbtKODJQGd2HkJyn+cn6PZEsaQdKcpN1Qt1pbpuI1ufHleA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g11ICHPS;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4BD606A682
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D4BD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g11ICHPS
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-866709790c8so2899565a34.0
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466075; x=1799070875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WE2zosB3j1gINUpU8BZ5GRpOdrjBJXUbwnHtwluLMyQ=;
        b=g11ICHPSUTYiOkXYUsMQFA8JQGJ+Tf1NzMsiJP71EtGMEXrELR3hr9czMf6PdrfKkB
         3vqPAimfRDovPWkDgCy6w/gHsi8KFHcEvqEAJICJrrhhWoTNrqKgDLAHY4W1XOgmt8tj
         XxhVC0r1GZrQ2E2i4ewdWR4pvm3h8SKF9id9o5+TtVtjPTi6o38E/QIQiZ+TG37az79r
         KDRSytmTutN0mub/WRfWBENESDddTSVQpfJMjp56/lKjjobu44oJ58T8Tz58b6Q2Zy1w
         EPYAbSa+7+8Q8yClxLcsx5k1U9XNqCWEBZ3M6v31kj4DthUP8UDksYAPbgf4VS0yvtOt
         JI2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466075; x=1799070875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WE2zosB3j1gINUpU8BZ5GRpOdrjBJXUbwnHtwluLMyQ=;
        b=LwjFyrspNjtk3F9OrqI2J0RFiIjK3D07w7I7UkHBkB0GRLlYMlrbn4XU5QweU15XNa
         Yq3YZeBv7I34O/4j1uzgf3tZub3tGzGakXP6AFVdUues6wYeoq1fR2J39LwV3suwRYua
         PPnIqG+m904j+3jYTMnBprlJ4+WGlapOjbCf556xc9AP0xm1cUq3c2A9ErCJZuexe3Lp
         SypcS1U7WhegYxILZz41G/HMXwz46cwFuQz1a5+y4D55l+NP3A0a0S02NgffXHBhTCtC
         MP+LPSY8HsYbff4SM8yaxpbJ9ITojw2UKUdcX0DOCjZmtjgA/fwrmfTb71YatcUzVmd8
         8f0g==
X-Forwarded-Encrypted: i=1; AL+hErF91rBV2OHiMFlUrBtVhrn446ecj3FdkMFNzgyAyVuG1U26gdIOlHDME1Ge9ZNgR0ZvhKPkheLGixzmeg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFN9SyLY76Xc5sZJAMqc55PSaZrZIH/VIThaUNudgxTXt2t4H2B
	emYxszaHy5Lo/oGn+/DMrUmPreVv77QNDgou/68wbNH3njoZMa0g5bdO
X-Gm-Gg: AZFdTZd9Fgex5pxfF+kbO5qSmQEWJfoaRXCjf7KeWcgDek9K8woeDJQZDcgsKQpdk9T
	gyaEsx3LSJCMabBLscW386QZxQyOezOFtjJCz9QRfEm6vk5VQofbfbDnByXFzCb+QIFAwWhX8sz
	IaP7fo9CnL673GB0FuKJMwbxYJKNd2G8H1LEwLBs0F6XXOemSVjS8Dy6V2C/+vjmk8O/j6zUQY4
	ut51oUSojkkyssJnoDw0immiKXlNW5cB6AzkuP5xF+nWEWT7j+HFmR+EwptZ9Q/Sr7fHri2clt/
	+Fx8IaXM9D11uCxSPvysgxc73RTzx8s7OCKAqSLjH7DonTViH2VBnM8IJr0qWduSscdTnJwu1Fu
	N/Z55pkfEgkP2DnRAsTx/O6OA2GptHwuTqsCZMqqOSSssRn+12wHmTrDhzZFNtdspK2b7Px0+5l
	5RJEmtwgyklcgOn4R6yjnW4EZ2zdilhdbuMMtGj9n4eWfxYGNbeqiRn4YgqPtWxAjwVYQLZLje5
	jDWxnd5RbpEP2d60dIJE4CbLnBQnwFfxcDv4ijySQ15hGs9iYhC8QkXKrXaib/2LWkfaHk+4YiO
	oBc/Ziy7jembn8OCNXH2YT4DP04ZrbtmJBoIAlVXLRXPiSvqB8yiEYXUJJMRmRHIedFPv1zzou+
	ygRnH7DLIuQ9X02KTC/KSwPZ3qBNUZHfWTteVGgANM8BGWhgzlWCTY2CYSfuSV3wAEnrTOglyFe
	r36bDfR2jKo2FbungeOyN5F4FLGyb7EaLgaLscxC36GceRsGCKyXWoa69NdnnI
X-Received: by 2002:a05:6808:c236:b0:4d7:17d5:6c9b with SMTP id 5614622812f47-589a0596a5bmr16307644b6e.9.1798466075452;
        Mon, 28 Dec 2026 05:54:35 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:35 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.12.y 12/15] ublk: let STOP_DEV cancel the server's commands before its release
Date: Mon, 28 Dec 2026 21:53:20 +0800
Message-ID: <20261228135323.3014430-13-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

[ Upstream commit c8b349f9daf6d88ff21033028167d00e819dafb6 ]

STOP_DEV cancels the fetched commands after dropping ub->mutex, so
START_DEV and FETCH can run in between:

  STOP_DEV                          START_DEV / FETCH
  lock ub->mutex
    ublk_stop_dev_unlocked()        (not started: does nothing)
  unlock ub->mutex
                                    START_DEV goes live, schedules scan
                                    FETCH publishes a new command
  cancel_work_sync(scan)            cancels the new disk's scan
  ublk_cancel_dev()                 takes the new command: NULL io->cmd
                                    on a queue which isn't canceling

A START_DEV after STOP_DEV also goes live over the canceled commands.

Hold a reference on the server's /dev/ublkcN while canceling:

  STOP_DEV
  lock ub->mutex
    ublk_stop_dev_unlocked()
    cancel_work_sync(scan)
    server attached: take a reference on its file, set STOPPING
  unlock ub->mutex
  ublk_cancel_dev()
  drop the reference

 - STOPPING makes FETCH and PREP get UBLK_IO_RES_ABORT and START_DEV
   -EBUSY; a START_DEV or END_USER_RECOVERY waiting for the device
   to get ready wakes up too; the reset in the server's release
   clears it
 - the release can't run before the reference is dropped, so no new
   server can attach, and the cancel only meets this server's commands
 - the cancel still runs after the unlock: io_uring_cmd_done() may take
   uring_lock, under which FETCH takes ub->mutex

ublk_ch_open() saves the file in ->ch_file and ublk_ch_release() clears
it, under cancel_mutex. The release runs after the last reference is
gone, so take ours with file_ref_get(). Drop it with __fput_sync(): if
it is the last one, fput() would defer the release to this task, which
DEL_DEV then makes wait for the device to be freed.

A server which opened the device but hasn't fetched is stopped too.
Document what a server sees after STOP_DEV in ublk.rst.

[ Ming: 6.12.y has no cancel_mutex, protect ch_file by ub->lock, and
  file->f_count is an atomic_long_t. 6.12.y does not reset a queue when
  /dev/ublkcN is closed: the release only clears STOPPING, and ub->mm so
  that a new server can map the command buffer. STOP_DEV marks the
  queues which have fetched commands as canceling: START_DEV can't
  succeed any more, and the device has to be deleted. The release clears
  STOPPING without ub->mutex. Upstream does it under the mutex since
  commit 84824afdb5a4 ("ublk: reset the FETCH round under ub->mutex"),
  so check in START_DEV also that the device is ready, which only
  changes under ub->mutex. A cancel doesn't clear io->cmd in 6.12.y, it
  is left pointing to the completed command. Documentation adjusted.
  There is no F_BATCH and no PREP command. ]

Fixes: 85248d670b71 ("ublk: move ublk_cancel_dev() out of ub->mutex")
Cc: stable@vger.kernel.org
Reported-by: Josef Bacik <josef@toxicpanda.com>
Closes: https://lore.kernel.org/linux-block/20260928-b4-ublk-cancel-stop-v1-0-4a4360232a46@toxicpanda.com/
Tested-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20261011063555.1142277-8-tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 Documentation/block/ublk.rst |  8 ++++
 drivers/block/ublk_drv.c     | 86 +++++++++++++++++++++++++++++++++---
 2 files changed, 87 insertions(+), 7 deletions(-)

diff --git a/Documentation/block/ublk.rst b/Documentation/block/ublk.rst
index ba4b3dc11cc1..90d8ac75bf28 100644
--- a/Documentation/block/ublk.rst
+++ b/Documentation/block/ublk.rst
@@ -129,6 +129,14 @@ managing and controlling ublk devices with help of several control commands:
   ublk server will release resources (such as destroying per-queue pthread &
   io_uring).
 
+  If a server has ``/dev/ublkc*`` open, its fetched I/O commands complete with
+  ``UBLK_IO_RES_ABORT``. Until it closes ``/dev/ublkc*``,
+  ``UBLK_IO_FETCH_REQ`` commands for tags which were not fetched before
+  complete with ``UBLK_IO_RES_ABORT`` too, and ``UBLK_CMD_START_DEV`` fails
+  with ``-EBUSY``, even if the server hadn't fetched anything. After that, a
+  new server can start the device only if nothing was fetched before,
+  otherwise the device has to be deleted.
+
 - ``UBLK_CMD_DEL_DEV``
 
   Remove ``/dev/ublkc*``. When this command returns, the allocated ublk device
diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 38ea258cb7aa..e92c559bf059 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -174,6 +174,8 @@ struct ublk_device {
 #define UB_STATE_OPEN		0
 #define UB_STATE_USED		1
 #define UB_STATE_DELETED	2
+/* STOP_DEV canceled the server's commands, until its release */
+#define UB_STATE_STOPPING	3
 	unsigned long		state;
 	int			ub_number;
 
@@ -186,6 +188,8 @@ struct ublk_device {
 
 	unsigned int		nr_queues_ready;
 	unsigned int		nr_privileged_daemon;
+	/* the open /dev/ublkcN, protected by ->lock */
+	struct file		*ch_file;
 
 	struct work_struct	quiesce_work;
 	struct work_struct	stop_work;
@@ -1394,6 +1398,9 @@ static int ublk_ch_open(struct inode *inode, struct file *filp)
 	if (test_and_set_bit(UB_STATE_OPEN, &ub->state))
 		return -EBUSY;
 	filp->private_data = ub;
+	spin_lock(&ub->lock);
+	ub->ch_file = filp;
+	spin_unlock(&ub->lock);
 	return 0;
 }
 
@@ -1401,6 +1408,12 @@ static int ublk_ch_release(struct inode *inode, struct file *filp)
 {
 	struct ublk_device *ub = filp->private_data;
 
+	spin_lock(&ub->lock);
+	ub->ch_file = NULL;
+	/* let a new server map the command buffer */
+	ub->mm = NULL;
+	spin_unlock(&ub->lock);
+	clear_bit(UB_STATE_STOPPING, &ub->state);
 	clear_bit(UB_STATE_OPEN, &ub->state);
 	return 0;
 }
@@ -1782,10 +1795,33 @@ static struct gendisk *ublk_detach_disk(struct ublk_device *ub)
 	return disk;
 }
 
+static struct file *ublk_get_ch_file(struct ublk_device *ub)
+{
+	struct file *file;
+
+	spin_lock(&ub->lock);
+	file = ub->ch_file;
+	if (file && !atomic_long_inc_not_zero(&file->f_count))
+		file = NULL;
+	spin_unlock(&ub->lock);
+	return file;
+}
+
 static void ublk_stop_dev(struct ublk_device *ub)
 {
 	struct gendisk *disk;
+	struct file *file;
+	int i;
 
+	/*
+	 * FETCH and START_DEV take ub->mutex. If a server has /dev/ublkcN
+	 * open, set STOPPING, which turns it away, and hold a reference on
+	 * the file: the server's release, which clears STOPPING and lets a
+	 * new server attach, can't run before we drop it.
+	 * So the cancel can run after the unlock and only meets this server's
+	 * commands; it has to: io_uring_cmd_done() may take uring_lock, under
+	 * which FETCH takes ub->mutex.
+	 */
 	mutex_lock(&ub->mutex);
 	if (ub->dev_info.state == UBLK_S_DEV_DEAD)
 		goto unlock;
@@ -1798,9 +1834,30 @@ static void ublk_stop_dev(struct ublk_device *ub)
 	disk = ublk_detach_disk(ub);
 	put_disk(disk);
  unlock:
-	mutex_unlock(&ub->mutex);
 	cancel_work_sync(&ub->partition_scan_work);
+	file = ublk_get_ch_file(ub);
+	if (file) {
+		set_bit(UB_STATE_STOPPING, &ub->state);
+		/* for wake_up_var() below, see wake_up_bit() */
+		smp_mb__after_atomic();
+		/* the release doesn't reset a fetched queue: no START_DEV */
+		for (i = 0; i < ub->dev_info.nr_hw_queues; i++) {
+			struct ublk_queue *ubq = ublk_get_queue(ub, i);
+
+			if (ubq->nr_io_ready)
+				ublk_mark_queue_canceling(ubq);
+		}
+	}
+	mutex_unlock(&ub->mutex);
+
+	/* no server: nothing to cancel */
+	if (!file)
+		return;
+
+	/* wake a START_DEV waiting for the device to get ready */
+	wake_up_var(&ub->nr_queues_ready);
 	ublk_cancel_dev(ub);
+	__fput_sync(file);
 }
 
 /* device can only be started after all IOs are ready */
@@ -1902,6 +1959,11 @@ static int ublk_fetch(struct io_uring_cmd *cmd, struct ublk_queue *ubq,
 	 * FETCH, so it is fine even for IO_URING_F_NONBLOCK.
 	 */
 	mutex_lock(&ub->mutex);
+	if (test_bit(UB_STATE_STOPPING, &ub->state)) {
+		ret = UBLK_IO_RES_ABORT;
+		goto out;
+	}
+
 	/* UBLK_IO_FETCH_REQ is only allowed before queue is setup */
 	if (ublk_queue_ready(ubq)) {
 		ret = -EBUSY;
@@ -2454,21 +2516,26 @@ static bool ublk_dev_canceling(struct ublk_device *ub)
 	return false;
 }
 
+static bool ublk_dev_ready_or_stopping(const struct ublk_device *ub)
+{
+	return ublk_dev_ready(ub) || test_bit(UB_STATE_STOPPING, &ub->state);
+}
+
 /*
- * Wait until all queues have fetched their I/O commands, and return with
- * ub->mutex held and readiness guaranteed. Ready may regress between
- * wakeup and mutex_lock() (START_USER_RECOVERY), so re-check it under the
- * mutex and wait again.
+ * Wait until all queues have fetched their I/O commands, or STOP_DEV set
+ * UB_STATE_STOPPING, and return with ub->mutex held. Ready may regress
+ * between wakeup and mutex_lock() (START_USER_RECOVERY), so re-check it
+ * under the mutex and wait again.
  */
 static int ublk_wait_dev_ready_and_lock(struct ublk_device *ub)
 {
 	while (true) {
 		if (wait_var_event_interruptible(&ub->nr_queues_ready,
-						 ublk_dev_ready(ub)))
+						 ublk_dev_ready_or_stopping(ub)))
 			return -EINTR;
 
 		mutex_lock(&ub->mutex);
-		if (ublk_dev_ready(ub))
+		if (ublk_dev_ready_or_stopping(ub))
 			return 0;
 		mutex_unlock(&ub->mutex);
 	}
@@ -2539,6 +2606,11 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub, struct io_uring_cmd *cmd)
 		ret = -EEXIST;
 		goto out_unlock;
 	}
+	/* the release may clear STOPPING at any time, so check ready too */
+	if (!ublk_dev_ready(ub) || test_bit(UB_STATE_STOPPING, &ub->state)) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
 
 	disk = blk_mq_alloc_disk(&ub->tag_set, &lim, NULL);
 	if (IS_ERR(disk)) {
-- 
2.56.1

