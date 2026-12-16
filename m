Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418152;
	b=uJU16YzT5UUxRTze4lvdfOvDbyQMUy3mN1Rk4dWWIewlnJNzET8FD+dR5X+Z5z+3Z0ox
	 +qqdx/sDrfjGruNIFuXvBlZWnNEVXGwY7s6NDhYEazTGlsIN/mguYpBJQ4EL+S8bhSQS4
	 gu9njgKbeuKygHvkd1FvgSjhaMkEDGo7AAmhmaC+MrEwPjEP7zUSNcvNaU2EjbkbCRwXq
	 878FAp0hig6YauxbhWtuGVZ/quAuNLqci3OXatx/CYxZWZEbLo/RkT+zfQ3DT7lwWNmr9
	 DaTTwLAs/Rjj1lUdxYMrVlzhgD7tPSnQqhRU799RrH9YsCMUuJOF6jqyo9T4bBntMEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GI2KOX/IHIQpfmo05OZtT4yLWPDWBD/8WZJu1uVdOdk=;
	b=E/PQuz2bc7+M8ju/avwxN+0QVflz1z0xrBnivRsyL3JyKc7Ape2RWRmU/2fraSyRpjQh
	 3zeoq90lIK81mVaY749de4kK7tSRJ0L9rXsCuM8kNKpQLg+vsmkC8H51wDyXa3DYBEjv0
	 CfP/59dcEiNPjdazh2HVsEBbrnPxKFRrvUpg0qL9OSjGjP21drqWG0s5YanRmW8ekv5oK
	 xL++zMvh6Ra3Xfg/qOt5aTVEo+lzr9+QlwCZPKyDOKsHLgxykjWGalpEYTWzoWu/aUZoq
	 XZyAAgcbkbgo+69rYtvmqgIefHFVXhlvOYO/kE7V7JG6+sASU/iBQn0yq6YB8WcZZYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=SRedmjY6;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9458606A327
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 10:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9458606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=SRedmjY6
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eb52069387so1347f8f.2
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 02:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797418150; x=1798022950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GI2KOX/IHIQpfmo05OZtT4yLWPDWBD/8WZJu1uVdOdk=;
        b=SRedmjY6R8KKWuLTlo10gfekmo8/gEICIc1zUIR3IgULvMRwrIzfHhZ3F3f9tJcFU9
         InMxn5paMr5TAJ9o4CCk8duehJXzehUFLImS7Be+0FmtYg/xb6pCG9Iw7P4wFg+79RfZ
         LvudU0yNyj06gMI3x5igMjN4Wp0Y6LY9OASrnXZs7hZEVahnk6WikA8fuitXWAvzbLzj
         v272n4na27F++HE3ARPvMq6pI+C9npKvtQIOGASqIG2vr3apbkcrBOihsOI/OmmgyfdE
         JXwL1mHQlATaA8D+AKRjhAFwikmR2AZfRmD/7V/DK5oIEXMjmj+MZL7WBv939ovw7bqH
         bjJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418150; x=1798022950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GI2KOX/IHIQpfmo05OZtT4yLWPDWBD/8WZJu1uVdOdk=;
        b=F8dqRPe5icDNRomNnEjJl0/37Uo/nLtmUgKwENJY0xfRYXlr96EreO8WpyH2GZq9Z0
         AaYphcBepW067Aosq12Ow6J7h20NjKbDi8QlZa6zZN0HyiAhtq3jlPyNh6w/syXcNnMg
         BGT6XADIdQ9h4vnzaxjV8u44fz/N45NGUO1IzHpvD+rsn7ZzUEsrUKJF/NXJEpuBwtPf
         js5mtmq/OaG+F5+rUPaSuNA5wSEsMl69vmkntNTDnshs0LBWkzJmSVhatovFK0l8ugK1
         eR8DNbWtDGOmnFT+ApnUC2RBOSuUw7RAzGaRlL/6N6QJaYqrkfMhmjf4LIr3Zki0unwc
         DHUQ==
X-Forwarded-Encrypted: i=1; AL+hErGZVTfU99DP1pMrFOnL/qTH/FAtGqzTzVwUQSJIIUXNtvMjJhnpmmnlL6QGCzv65KwkFd+0bIYvVyMTpQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uENoC2fEBg6bQ+Vy7cvI+2HO51aGnGJG9CAjkM6g35ob2zDnkcS
	NdIz2fPSFzFPhKy6VGbg1F/nYOKt2a8BwB1NX6G8Uf6KzWrXhdaIObuDLbxsFZKgj5M=
X-Gm-Gg: AZFdTZdUJ56cjNmXuFHuZnYtCmdGr4GSDiIahvJeriz6vFGtXLhLXg2w9ns1kYtUcRv
	/0AJdeCdvlTO12ml//9n5dGBO05oh5pfqYmxQA8ZMrLIRj5msTE1j0a1tBNdjuhLZbIU/3GB1Pq
	E98CKEmyr9xcrjSGNWzs6S+KkUZYujW+dDU2SaUOCP8drWM/jZohA+DuPOVP/hBpsL0XCV+H5Ld
	yW8lnKYqoD/bE7S6wKSjmYEQqLguDCrRadxIyMJpIb+thtHSPu1IHKoMeXNvDhKKRU0cVEiuMF2
	hzWmAzGaAaGuffvBWRImQHn7DZCyhM9MvP+7roKUOA8KXKQjCxryEBE70oFn52FqK5nWOhhLgdT
	HBa18EQhkIfSr+BfUTnEQVqXAJVooN9aCNXbNuc9Uzw3Qlrzi3fEq1NrKPPIGNaQvW7lp7ClcmJ
	FFZ1c+dU7hc9Azd26F2pSAL4XMSFdZffB1qryofdNae8F+2VdQJ299FrU/jwusc25b5K6+49dPl
	4xEdtSYZy6oY8q8VKFW9m93CdSh0aItsmNQcND58WV6TvaCr+WsIbotYNy3vimYh+CenGlMBgsx
	aZ7vnwRJde+1EEvZJbPBX4cnv2L4fjbCMDdFQfSXPMXNqO1vCm7gQTKcCmRTwZPf/ks+sUSdAaQ
	CB5JkA4ZQWvUD7PqDkVn3
X-Received: by 2002:a05:6000:2b84:b0:4eb:424c:e37b with SMTP id ffacd0b85a97d-4eb424ce49emr330105f8f.3.1797418150104;
        Wed, 16 Dec 2026 02:49:10 -0800 (PST)
Received: from jwang-ThinkPad-T14-Gen-6.fkb.profitbricks.net ([212.227.34.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm4743854f8f.27.2026.12.16.02.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:49:09 -0800 (PST)
From: Jack Wang <jinpu.wang@ionos.com>
To: Yu Kuai <yukuai@fygo.io>,
	Song Liu <song@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>
Cc: Li Nan <linan122@huawei.com>,
	Xiao Ni <xni@redhat.com>,
	linux-raid@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jack Wang <jinpu.wang@cloud.ionos.com>
Subject: [PATCH v5 1/2] block: suspend bio based disks around queue limits updates
Date: Wed, 16 Dec 2026 11:49:07 +0100
Message-ID: <20261216104908.609655-2-jinpu.wang@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216104908.609655-1-jinpu.wang@ionos.com>
References: <20261216104908.609655-1-jinpu.wang@ionos.com>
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

From: Jack Wang <jinpu.wang@cloud.ionos.com>

queue_attr_store() freezes the queue under q->limits_lock. For md this can
deadlock: a bio parked while the array is suspended still holds a
q_usage_counter reference, so the freeze waits for it, while the suspender
waits for reconfig_mutex held by md_start_sync(), which waits for
q->limits_lock.

Add optional ->suspend() and ->resume() block_device_operations. When
present, queue_attr_store() and the integrity flag_store() suspend the disk
before taking q->limits_lock and commit the limits without freezing the
queue. Other disks behave as before.

Fixes: c99f66e4084a ("block: fix queue freeze vs limits lock order in sysfs store methods")
Suggested-by: Yu Kuai <yukuai@fygo.io>
Signed-off-by: Jack Wang <jinpu.wang@cloud.ionos.com>
---
 block/blk-integrity.c  | 10 ++++++++--
 block/blk-sysfs.c      | 19 +++++++++++++------
 block/blk.h            | 21 +++++++++++++++++++++
 include/linux/blkdev.h |  7 +++++++
 4 files changed, 49 insertions(+), 8 deletions(-)

diff --git a/block/blk-integrity.c b/block/blk-integrity.c
index 964eebbee14d..b449e7c04eea 100644
--- a/block/blk-integrity.c
+++ b/block/blk-integrity.c
@@ -226,7 +226,8 @@ EXPORT_SYMBOL_GPL(blk_integrity_profile_name);
 static ssize_t flag_store(struct device *dev, const char *page, size_t count,
 		unsigned char flag)
 {
-	struct request_queue *q = dev_to_disk(dev)->queue;
+	struct gendisk *disk = dev_to_disk(dev);
+	struct request_queue *q = disk->queue;
 	struct queue_limits lim;
 	unsigned long val;
 	int err;
@@ -235,6 +236,10 @@ static ssize_t flag_store(struct device *dev, const char *page, size_t count,
 	if (err)
 		return err;
 
+	err = blk_disk_suspend(disk);
+	if (err)
+		return err;
+
 	/* note that the flags are inverted vs the values in the sysfs files */
 	lim = queue_limits_start_update(q);
 	if (val)
@@ -242,7 +247,8 @@ static ssize_t flag_store(struct device *dev, const char *page, size_t count,
 	else
 		lim.integrity.flags |= flag;
 
-	err = queue_limits_commit_update_frozen(q, &lim);
+	err = blk_disk_commit_limits(disk, &lim);
+	blk_disk_resume(disk);
 	if (err)
 		return err;
 	return count;
diff --git a/block/blk-sysfs.c b/block/blk-sysfs.c
index 520972676ab4..3cbe36d04699 100644
--- a/block/blk-sysfs.c
+++ b/block/blk-sysfs.c
@@ -887,20 +887,27 @@ queue_attr_store(struct kobject *kobj, struct attribute *attr,
 		return -EIO;
 
 	if (entry->store_limit) {
+		struct queue_limits lim;
 		ssize_t res;
 
-		struct queue_limits lim = queue_limits_start_update(q);
+		res = blk_disk_suspend(disk);
+		if (res)
+			return res;
+
+		lim = queue_limits_start_update(q);
 
 		res = entry->store_limit(disk, page, length, &lim);
 		if (res < 0) {
 			queue_limits_cancel_update(q);
-			return res;
+			goto out_resume;
 		}
 
-		res = queue_limits_commit_update_frozen(q, &lim);
-		if (res)
-			return res;
-		return length;
+		res = blk_disk_commit_limits(disk, &lim);
+		if (!res)
+			res = length;
+out_resume:
+		blk_disk_resume(disk);
+		return res;
 	}
 
 	return entry->store(disk, page, length);
diff --git a/block/blk.h b/block/blk.h
index 105fff157bfb..6d3fe6b4abbc 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -663,6 +663,27 @@ void drop_partition(struct block_device *part);
 
 void bdev_set_nr_sectors(struct block_device *bdev, sector_t sectors);
 
+/* Suspend before queue_limits_start_update(), never under q->limits_lock. */
+static inline int blk_disk_suspend(struct gendisk *disk)
+{
+	return disk->fops->suspend ? disk->fops->suspend(disk) : 0;
+}
+
+static inline void blk_disk_resume(struct gendisk *disk)
+{
+	if (disk->fops->suspend)
+		disk->fops->resume(disk);
+}
+
+static inline int blk_disk_commit_limits(struct gendisk *disk,
+					 struct queue_limits *lim)
+	__releases(&disk->queue->limits_lock)
+{
+	if (disk->fops->suspend)
+		return queue_limits_commit_update(disk->queue, lim);
+	return queue_limits_commit_update_frozen(disk->queue, lim);
+}
+
 struct gendisk *__alloc_disk_node(struct request_queue *q, int node_id,
 		struct lock_class_key *lkclass);
 struct request_queue *blk_alloc_queue(struct queue_limits *lim, int node_id);
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..47533b4e7a2e 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -1599,6 +1599,13 @@ struct block_device_operations {
 			enum blk_unique_id id_type);
 	int (*init_dma_buf_io_ctx)(struct block_device *,
 				   struct dma_buf_io_ctx *);
+	/*
+	 * Optional, for bio based drivers that cannot be frozen under
+	 * q->limits_lock: stop I/O around a sysfs limits update.  Called
+	 * before q->limits_lock is taken, with no queue frozen.
+	 */
+	int (*suspend)(struct gendisk *disk);
+	void (*resume)(struct gendisk *disk);
 	struct module *owner;
 	const struct pr_ops *pr_ops;
 
-- 
2.53.0

