Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466038;
	b=NObSFzjiJjBTeg+ACn4ENxrdmqFOpJa8o9ytv8pDkpeU9O5xCAIXUe6Rolx956fRmjRg
	 EdqfOjkx51TGH0hQPdZAXycbvItRvxH37O7EN0uluicYaMcqn6iiAhsdXoBH1d2Sd8Ihs
	 ef7nzITzoCciQnacslMKEStN905b2vNwhEwJJ+trg9xo10chY6aqSJOx1bC1mmZeBTLBX
	 OMS2yVCULQ4KlvTsPmswt3SSIHJCasPeStI8Lgsg/PrDAnEmfV+bMNukSPhoJs8GavvbE
	 /xnmC/kLXYne78RqcV/b3V81mzRok4NvTy1+LR/y64v5kzpcpBOIuQZ9icUxL1FpSBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=acN4psWYio01iL+yR+lTlynVGot9ATHh//YBWU1TAPQ=;
	b=qqW6W+tQ5oXsDHQFjWgAs6c1Lw+hwMXX0djaLPwT+qzO9fjNcYSFcMUNrwKxWFZMQ8Lk
	 xIiZQSNa+fM8d7UiS7J60o66Xiu6hwfOGnp3LEKIcPR1ziYENTKyoA+BHqH2fkW9IymGa
	 GrTP0RjyTAXb+2+wOkBEYX+xdJ1ZUK6K/6rbqY3u+CJ3ZNYuxi6olU09tkNpbkKNz7QnZ
	 AlzJtCHkaHWpr9UOb8EuH0SRPDUXnaNAbMjmlfgKWKjdGXcyMsmAs35nP2jSGoujwqotp
	 D+gvw5QqCqQKVwYFQ5naHvcPgH2U28SlB3AUDEWTTCcRahe1BGyeggswBamJB95FOmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfT6zizS;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49997606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49997606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfT6zizS
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-866154e7ca4so1948469a34.0
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466037; x=1799070837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=acN4psWYio01iL+yR+lTlynVGot9ATHh//YBWU1TAPQ=;
        b=KfT6zizSh8DRvYooh9qd6pFvglyanUru2YLXlFM9K+4HwWaDujxXGFEMDXazVh/ITC
         c26DnxHedfjs1uaMHUF+UpstptadrCn8xy82Trr4ojScAnaDWNruxpYydP8Bbcwpezp7
         5DAhVm4tCfHCsQ4bWLGuq/Zt4m3ZyTN8bROpJ5785ypBQMwKoLFCCebe+7lZdHVlLV3W
         8gSd38CTzHz5Jtby/tsP+xvagg30NHBWUA8ArWDuYpqSskc0ZAIArLRkNSFbm4my+HeU
         /6fDXlkoadynulRULOWyZJpQiNOLAjRAjJ+7Jr57vK49ugHMUXUof9UmG1XGwinDyin9
         CZGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466037; x=1799070837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=acN4psWYio01iL+yR+lTlynVGot9ATHh//YBWU1TAPQ=;
        b=J9v/b+B8R38w2c4vOivUqRT04VEzGCTbrqN7YfG70pt9V82MctNSgo/9RcVc3KkPAU
         T3nwBRHH1n4mpBTWQgTFGnQolxOht3tZ2Vudw1nPkOK/wfH99dB4yKg8u+ott8gjPzLx
         KJNrO0HAw81bTw9aUcPQecrlgX8sDNHC+pbK/nIN/s7X+jxJz/86eu95bFoolq23amQr
         9fkNLv4Q4cguBruS29Fx1JsuGyckkrS0NazL6NVVyfe5ofm4eKj3SkobT8ww+hkecHsc
         Or0SzxLTp2Ss5V0NgATFGK0DmrOGGg0jVQdHy4lhoLkwcgBnVxnV8HOBcok8L7On6uDL
         jDUg==
X-Forwarded-Encrypted: i=1; AL+hErG1anwlxkYaCWpKKqeplBgVyRSZ7JuaUkAXn8uZa8GcV52sepAkExJMN5fZNpBNCfJpDSGqqAYHwsKx9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHUyt23A4ZtrhSDRwyedsyNNIDEG/EoUOrkyj5sa2aXWRbWK0ej
	0rCt4J92dSsfBMnu+CWYNgrwl6UrQmg8bs0Fk4hD4VVmQUBVBNZAZO35
X-Gm-Gg: AZFdTZd4SkzF4z6onfqUXk++NFvyXRAEVyMIFcdRnw9EPpi4SnsCGvbmmc+2eqVVS3J
	CMrrKQB0ErdKj0Ay/yB/k8jmGQSB6ZF1qJsDqp3HCOvwmfE3pb7NNM/kg7l+LFOZP142GKOgQ33
	vCEKI1jTkt91b+Vb5jzyTJzvwfuMAyGMNwUqTlMQvfEJil9ELfUu9C8XSadARWRlRYSZAiHe0aX
	WNrEzpNCNBQxZjvyiWiGk88cTum5ApCpj0WwgwWjK3cBMdxm4DBmNGFWDMDqzdFD5DxpmJlKhtU
	Au8kLV6YsQysxu8BFjYnW76jiLsBAzsR1t5WnIJ0fkuv0S5z+e8AgNozeJsyeKyb5hIM3iC0zYx
	IlgwjxIwWA4fd/dRqNmmAJ/uvP8bSdJPY17mj2RWBSGdpmQDy4OufajHthdAbmxtfzFMxVdvb/g
	t5m3WJrLg7Q/XEDA+5laIPUZPY+8Vs8sTM+zv9ojO7bqvjGH8XrITNiskWIxCzY38FWaNfWYSox
	nTb2dgDpxq1LqJF44RemUe0L3Kb+zlTFfACNP0Mq2UmxLmsRdJGUZe2RJQl/jet84b9yEVGNg2F
	72PnNLwzB0fvcPBRkMgtUAOlKsHRGUjJyCOrkSJkIvbQk45q8v1ZS5sW9DwISp1gbge2vkIL7xr
	oNfRLK/gtxxKdWSCvWeq1T1xjMLM8B6S/yVMH+aV9MsdrC2mP2QCcNTuo3/EXKUz786ScKEgou1
	IW7wEhNCrPOLad0Qzv2VpEHqqJKvvhivajsgn4b/A=
X-Received: by 2002:a05:6809:2254:10b0:58d:5d0f:c303 with SMTP id 5614622812f47-58d5d1f1387mr5952030b6e.33.1798466037180;
        Mon, 28 Dec 2026 05:53:57 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.53.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:53:56 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <ming.lei@redhat.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Yoav Cohen <yoav@nvidia.com>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 04/15] ublk: scan partition in async way
Date: Mon, 28 Dec 2026 21:53:12 +0800
Message-ID: <20261228135323.3014430-5-tom.leiming@gmail.com>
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

From: Ming Lei <ming.lei@redhat.com>

[ Upstream commit 7fc4da6a304bdcd3de14fc946dc2c19437a9cc5a ]

Implement async partition scan to avoid IO hang when reading partition
tables. Similar to nvme_partition_scan_work(), partition scanning is
deferred to a work queue to prevent deadlocks.

When partition scan happens synchronously during add_disk(), IO errors
can cause the partition scan to wait while holding ub->mutex, which
can deadlock with other operations that need the mutex.

Changes:
- Add partition_scan_work to ublk_device structure
- Implement ublk_partition_scan_work() to perform async scan
- Always suppress sync partition scan during add_disk()
- Schedule async work after add_disk() for trusted daemons
- Add flush_work() in ublk_stop_dev() before grabbing ub->mutex

[ Ming: adapted: 6.12.y has no unprivileged_daemons, so compare
  nr_privileged_daemon with nr_queues_ready as before. The other
  conflicts are in the context only. ]

Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
Reported-by: Yoav Cohen <yoav@nvidia.com>
Closes: https://lore.kernel.org/linux-block/DM4PR12MB63280C5637917C071C2F0D65A9A8A@DM4PR12MB6328.namprd12.prod.outlook.com/
Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
Signed-off-by: Ming Lei <ming.lei@redhat.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 35 ++++++++++++++++++++++++++++++++---
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index e455af5a5c16..35f4bf3eeab2 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -181,6 +181,7 @@ struct ublk_device {
 
 	struct work_struct	quiesce_work;
 	struct work_struct	stop_work;
+	struct work_struct	partition_scan_work;
 };
 
 /* header of ublk_params */
@@ -194,6 +195,20 @@ static bool ublk_abort_requests(struct ublk_device *ub, struct ublk_queue *ubq);
 static inline unsigned int ublk_req_build_flags(struct request *req);
 static inline struct ublksrv_io_desc *ublk_get_iod(struct ublk_queue *ubq,
 						   int tag);
+static void ublk_partition_scan_work(struct work_struct *work)
+{
+	struct ublk_device *ub =
+		container_of(work, struct ublk_device, partition_scan_work);
+
+	if (WARN_ON_ONCE(!test_and_clear_bit(GD_SUPPRESS_PART_SCAN,
+					     &ub->ub_disk->state)))
+		return;
+
+	mutex_lock(&ub->ub_disk->open_mutex);
+	bdev_disk_changed(ub->ub_disk, false);
+	mutex_unlock(&ub->ub_disk->open_mutex);
+}
+
 static inline bool ublk_dev_is_user_copy(const struct ublk_device *ub)
 {
 	return ub->dev_info.flags & UBLK_F_USER_COPY;
@@ -1770,6 +1785,7 @@ static void ublk_stop_dev(struct ublk_device *ub)
 	put_disk(disk);
  unlock:
 	mutex_unlock(&ub->mutex);
+	flush_work(&ub->partition_scan_work);
 	ublk_cancel_dev(ub);
 }
 
@@ -2458,9 +2474,17 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub, struct io_uring_cmd *cmd)
 
 	ublk_apply_params(ub);
 
-	/* don't probe partitions if any one ubq daemon is un-trusted */
-	if (ub->nr_privileged_daemon != ub->nr_queues_ready)
-		set_bit(GD_SUPPRESS_PART_SCAN, &disk->state);
+	/*
+	 * Suppress partition scan to avoid potential IO hang.
+	 *
+	 * If ublk server error occurs during partition scan, the IO may
+	 * wait while holding ub->mutex, which can deadlock with other
+	 * operations that need the mutex. Defer partition scan to async
+	 * work.
+	 * For unprivileged daemons, keep GD_SUPPRESS_PART_SCAN set
+	 * permanently.
+	 */
+	set_bit(GD_SUPPRESS_PART_SCAN, &disk->state);
 
 	ublk_get_device(ub);
 	ub->dev_info.state = UBLK_S_DEV_LIVE;
@@ -2477,6 +2501,10 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub, struct io_uring_cmd *cmd)
 
 	set_bit(UB_STATE_USED, &ub->state);
 
+	/* Schedule async partition scan for trusted daemons */
+	if (ub->nr_privileged_daemon == ub->nr_queues_ready)
+		schedule_work(&ub->partition_scan_work);
+
 out_put_cdev:
 	if (ret) {
 		ublk_detach_disk(ub);
@@ -2624,6 +2652,7 @@ static int ublk_ctrl_add_dev(struct io_uring_cmd *cmd)
 	spin_lock_init(&ub->lock);
 	INIT_WORK(&ub->quiesce_work, ublk_quiesce_work_fn);
 	INIT_WORK(&ub->stop_work, ublk_stop_work_fn);
+	INIT_WORK(&ub->partition_scan_work, ublk_partition_scan_work);
 
 	ret = ublk_alloc_dev_number(ub, header->dev_id);
 	if (ret < 0)
-- 
2.56.1

