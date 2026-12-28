Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466042;
	b=zx5I3kQgTR6smvmW3HygEKMbgpTLEJJKmDj+DIF0nohPsDdTreLpkjBYkzMrSLhe2T2X
	 3dweParqsO5fuYguJ0jfOXxCVaDVuR+opsOkYYkWifBMW+Ebkam5MN01B/73P/Rh61PSF
	 UXkPP5r8Eosv4tEfFjgcFUXWAMlWYMtguOpIivvKH5a/eRvCg928rXUvxPhBv+vU/N6s5
	 l7UTNx4mUIPAdviV+bPJ4DUlR02mnbyvahmsYlkLQqOBJq6M1v4zjfrk3h4UIgvbDK6UU
	 eE9GX3PGm7q2xDz3a7SP/1C3GDF+sI9NanX6wqSVX4Al0m3aKeFgCYsVRsnbTovJE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AGb3mzBz/fESvv8Wq6cgnzNWnWGyq63VgtWN8+2TVGA=;
	b=JYcV6XiDfRHErtLTOzWS3DT904x1I/vOJetof9+qbde+7D12ijoqS1MJo3DRgE7VbneF
	 +w6rkL9ZQFfXZwO9QF+NqVD6bBaywDjzHMJe3WNpBGXRh9FSNAp9x2pER2S8iCdHUxc96
	 raM3/8e5yX+kAgfobTB53eBy1kcVDjLDBJLUaJCswnlyISnK1XTZKPqWa+/hrogEfSekQ
	 EupGT/ZlR+znCqHOyB0MDu1zQHEMo7DWrhAPc4JAQiYIyTaVYcH8eRTAWqi4vOXQbrTAQ
	 JEOtOR09h3sUiqtIkSmNImuNeFp3F5nQV0+uoq4fOfRkr6D6608Z3OS8dkEqXsYv+Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rXL6/Nwr";
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54ED5606A682
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54ED5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXL6/Nwr
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-586dfbe4e2fso2954124b6e.1
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466041; x=1799070841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGb3mzBz/fESvv8Wq6cgnzNWnWGyq63VgtWN8+2TVGA=;
        b=rXL6/Nwr8laj5VQMN1TgGSVcEvF4Hq2fWnYjeWo6V5Uz0G4driy5gvhWQVUvQvT1kQ
         nZ2zQoOBn8YZCkKIOIuW849cmUXyzQ/pDrNgoYBrC49xk2MvKO+ApvTwpoKwTSlEvqnO
         imWXoEEUIBUihaAnQx2QetVgH+6kcGhKjJ3eOATiLKNEG+7PPC+CNboTiktnNOQuonvG
         jDkuJnQaAx8XHaFXNckPE1mp3d2wuRNGRwvGUR/qFsbseJIRWScYPKhXBvuy8ZaMSw+q
         CdwfQDhhn48ShZe76KN5JiG6rQmshntPlLzYjTPuKtJRnh3Kg9RGoqSimhAcZlIHQSE5
         nVoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466041; x=1799070841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AGb3mzBz/fESvv8Wq6cgnzNWnWGyq63VgtWN8+2TVGA=;
        b=QaBZf2RhosnG8Wf/rjcVd/nDVZmYNm/Ln6LDASNjkPziFXrFk5N3Bm4kKgzdBgv/pA
         qIb2EnThZRwVZ8hNIiMCt+5sbR4uIjnnr8+OfmH5aO7EOfOzzgox6ziuYh66wheS1bct
         dtxQDoo0EUN571FzqcBYCCvWz5RzRUDsXf9p27gOCCPgrFZhVOjvV60FBEPYXoEAhKaa
         g0FX2D9jznvfYXn5+BWK+Q39/rz9bI0ttXk4u08dKnSm+onxqfSfUxveCDG4Y3pnbeem
         IY6UziPu4NBNG6S0ZJt+4Xyqu0fvWgSQp6+Mt8+cGA17KINiAZoGvPP+yrk1/rcoLZ2X
         q1Cg==
X-Forwarded-Encrypted: i=1; AL+hErH7gVf9IWPNEKAX2WB+GfTDs0iF5nh7AgjSVeSYTVv2yrecIs2h3WOqrjlShEttItcdgz4r1c9mzRZBPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEyf57T122fZq5V3W5bUMgcwdlP29ZbuQjGSZbTsLV6UUXBJL1E
	8o55UVeHxWYXxIUr1bJD7BO8GPeInJAQTwzSU7HS/vu5ICHoW2Vxnx7w
X-Gm-Gg: AZFdTZceYXLdnpDtoy1K5lSyqeIYNaBvAl7OJydhqAEqozYQi467iJD56HLSsaSIQr7
	kio1RbNwg5tP8nFl//gPjqd6UrcV0lAuUhnR8Dp/PtOTQAoAZhCVRqg1t2LbHnEh7ALP8TXbgua
	VjmGgKHR7PkruDVIdU8EVY+sY3i2n2Kf8gOCxVw2vP0Qgzv6AuC/FkbNyo4KeSbioG522lKfFb1
	ouPdQuR4Gae6AOJjcOZiTzf7pNImZfnXgTHckqEEd+vhSiugyjqecNosKZn0GE//xPc+wEWq/nG
	VrmISWr86VLYG7Tg447pOwH6DcoJew6SETGPEFvfBXpwKbBvFjjPnE8iULcptT1sDTThVGiF9Ww
	Q88syzgbluw+L7uSz2pPNe6DCMBan6DoOMOwlM+HALiXn3NShJv7I7hNxH3IgZ6xJK0miMwpZsm
	1Oio1BCNX9qSj1vpp5WIgaKUUTbqyd4EzAT7xRuDqDFqK7w8OFMalexu/CfRRVvM5PNY8vZk/dZ
	oG5p+7kiEenGfCqmlC1Q029hWUNpGpY+HapcV24nduxz9iD1S4oweDDzgwFVpEogKT4HmwUR5Ky
	yT0wWzel7HkOS0Z+qqbuRERxWpeHyWTO9tNVD46MSsaaXPU+5thMaBtNEUqGt6Ti/VUonQh2l0k
	fiDfdq65HfEoq+epJ/qVLbzwflBic8fzFYZvBBV9RIhbGJkt7H8GxUdiOEh7rSi4pMh6OHAI+82
	tfmPcCIO9vtoUtfI8dVMhUipShB3IRyZwznqDrJNA=
X-Received: by 2002:a05:6808:67c6:b0:594:17d:bb57 with SMTP id 5614622812f47-594017dc131mr2543121b6e.62.1798466041221;
        Mon, 28 Dec 2026 05:54:01 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:00 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <ming.lei@redhat.com>,
	Ruikai Peng <ruikai@pwno.io>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 05/15] ublk: fix use-after-free in ublk_partition_scan_work
Date: Mon, 28 Dec 2026 21:53:13 +0800
Message-ID: <20261228135323.3014430-6-tom.leiming@gmail.com>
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

[ Upstream commit f0d385f6689f37a2828c686fb279121df006b4cb ]

A race condition exists between the async partition scan work and device
teardown that can lead to a use-after-free of ub->ub_disk:

1. ublk_ctrl_start_dev() schedules partition_scan_work after add_disk()
2. ublk_stop_dev() calls ublk_stop_dev_unlocked() which does:
   - del_gendisk(ub->ub_disk)
   - ublk_detach_disk() sets ub->ub_disk = NULL
   - put_disk() which may free the disk
3. The worker ublk_partition_scan_work() then dereferences ub->ub_disk
   leading to UAF

Fix this by using ublk_get_disk()/ublk_put_disk() in the worker to hold
a reference to the disk during the partition scan. The spinlock in
ublk_get_disk() synchronizes with ublk_detach_disk() ensuring the worker
either gets a valid reference or sees NULL and exits early.

Also change flush_work() to cancel_work_sync() to avoid running the
partition scan work unnecessarily when the disk is already detached.

[ Ming: adapted: added ublk_get_disk() and ublk_put_disk(), which 6.12.y
  does not have. ]

Fixes: 7fc4da6a304b ("ublk: scan partition in async way")
Reported-by: Ruikai Peng <ruikai@pwno.io>
Signed-off-by: Ming Lei <ming.lei@redhat.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 56 +++++++++++++++++++++++++++++-----------
 1 file changed, 41 insertions(+), 15 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 35f4bf3eeab2..d9e0c4d54ddf 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -195,20 +195,6 @@ static bool ublk_abort_requests(struct ublk_device *ub, struct ublk_queue *ubq);
 static inline unsigned int ublk_req_build_flags(struct request *req);
 static inline struct ublksrv_io_desc *ublk_get_iod(struct ublk_queue *ubq,
 						   int tag);
-static void ublk_partition_scan_work(struct work_struct *work)
-{
-	struct ublk_device *ub =
-		container_of(work, struct ublk_device, partition_scan_work);
-
-	if (WARN_ON_ONCE(!test_and_clear_bit(GD_SUPPRESS_PART_SCAN,
-					     &ub->ub_disk->state)))
-		return;
-
-	mutex_lock(&ub->ub_disk->open_mutex);
-	bdev_disk_changed(ub->ub_disk, false);
-	mutex_unlock(&ub->ub_disk->open_mutex);
-}
-
 static inline bool ublk_dev_is_user_copy(const struct ublk_device *ub)
 {
 	return ub->dev_info.flags & UBLK_F_USER_COPY;
@@ -1534,6 +1520,46 @@ static void ublk_abort_queue(struct ublk_device *ub, struct ublk_queue *ubq)
 	}
 }
 
+static struct gendisk *ublk_get_disk(struct ublk_device *ub)
+{
+	struct gendisk *disk;
+
+	spin_lock(&ub->lock);
+	disk = ub->ub_disk;
+	if (disk)
+		get_device(disk_to_dev(disk));
+	spin_unlock(&ub->lock);
+
+	return disk;
+}
+
+static void ublk_put_disk(struct gendisk *disk)
+{
+	if (disk)
+		put_device(disk_to_dev(disk));
+}
+
+static void ublk_partition_scan_work(struct work_struct *work)
+{
+	struct ublk_device *ub =
+		container_of(work, struct ublk_device, partition_scan_work);
+	/* Hold disk reference to prevent UAF during concurrent teardown */
+	struct gendisk *disk = ublk_get_disk(ub);
+
+	if (!disk)
+		return;
+
+	if (WARN_ON_ONCE(!test_and_clear_bit(GD_SUPPRESS_PART_SCAN,
+					     &disk->state)))
+		goto out;
+
+	mutex_lock(&disk->open_mutex);
+	bdev_disk_changed(disk, false);
+	mutex_unlock(&disk->open_mutex);
+out:
+	ublk_put_disk(disk);
+}
+
 /* Must be called when queue is frozen */
 static bool ublk_mark_queue_canceling(struct ublk_queue *ubq)
 {
@@ -1785,7 +1811,7 @@ static void ublk_stop_dev(struct ublk_device *ub)
 	put_disk(disk);
  unlock:
 	mutex_unlock(&ub->mutex);
-	flush_work(&ub->partition_scan_work);
+	cancel_work_sync(&ub->partition_scan_work);
 	ublk_cancel_dev(ub);
 }
 
-- 
2.56.1

