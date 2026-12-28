Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439629;
	b=Fhknm2cDW2VmLLZvOn1arFMFbrSh2oGAfyrsp1b2VQTKTnOOLjFpk1guWgvUG+Oue5Pd
	 4/oLbHfCUT7VeRpA3ei+JmtzkpZOWkD17b2op6YfPx/AMAi8pM/q7j5BcfyaIOiRXrhUU
	 8BQVNh6TArsY8DsYQdyt17CD4fejS+TcAGz5d0Ls5nZ4oMZwoZGgkjDccZ68vOi0Dvtpz
	 D3BhvpSVLxhUXhFZVhXnQ97SxXMx/H57p/1xTfTJtftQXbtxSzWE29SridWBVC4zavmX3
	 fhd0yi8K3gZBMuLyoHRTajIeVx9I9zn8UNHxrrvk6nQAqzavR0XPWtrZw5hAA2/HZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439629;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dHSYKgw0QNXdxpBd6j0ZvuYy99QNsoneX9sbp0dK3JQ=;
	b=4NTEUhLSMEsjw+4IiUh631e6iV2TOkpsYRGerVwyBxObW8RSfhDIG1fqZ65zn1O6EwGp
	 007z3GUKy6aEbbtsOf6ZLhHJIIm7dfkHad51PTMnCmjisv3yS9VcxTCudcxoAsGpsFU/J
	 y3qfScN5/KCEIj+hRPrmUbxZfI5kQcvLcJzn95a0iTd2I1dnS9gBp7+I91ZE9biW74JOz
	 jRreLm0h8CD0ZaZ2uSX6sTLhBLPxRRvN/R1vLEOKPPhprwgnY4iDlkS07cBhw3LPi2W+E
	 ez/44GO1WO4Ke7HeeKdx8VPU/wTP5Ud/Wb9cdqakVgDd1qgRDbglZafZns/IjBVhyIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O6k/ZiH1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EC6606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 06:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6k/ZiH1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38FC11F000D9;
	Mon, 28 Dec 2026 06:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798439628;
	bh=dHSYKgw0QNXdxpBd6j0ZvuYy99QNsoneX9sbp0dK3JQ=;
	h=From:To:Subject:Date;
	b=O6k/ZiH1hTHB7FS5CHcQigK3E3MouRMSDBFAeu28/qGqdnePIDXAQLtwUFk9m8Twx
	 t6Op8o8zmGATfyWo9z5zuEOLiEZEImVcxkTcKRU2bb86RtrjEeqGBZRgAx3SZwahJB
	 piN8nm8nzVYFA4i8wXAf4TDyQmfV2RFaXelYXsjBOd/OwsC4lbKXFt/U+BC4Fc7ZYu
	 gSYRrmVSEpA4E5SFH6hufJaN31N8NG2CyKg4Ihe38jNZJHFjolcJqMZB94p2FudNLa
	 faGYxSmBpO14ujH9Y1SI651ZoaWOUJr2bupXJTQ03Jf7Asgg+SAcE1SObSMqOmKbep
	 a6SzWXS+1ESCA==
From: Damien Le Moal <dlemoal@kernel.org>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Subject: [PATCH] block: revalidate storage element management
Date: Mon, 28 Dec 2026 15:33:46 +0900
Message-ID: <20261228063346.167981-1-dlemoal@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Storage element management support is identified and initialized from
__add_disk() with a call to the function disk_init_storage_element_mgmt().
If the disk configuration suffers from a transient error, or more rarely
if support for the storage element management feature changes at runtime,
support for the storage element management feature is never checked again,
even with a user initiated rescan.

Improve this by renaming disk_init_storage_element_mgmt() to
disk_check_storage_element_mgmt() and by calling this function from
disk_revalidate_zones(), to ensure that runtime errors and support changes
are recovered and correctly reflect the drive support for the storage
element management feature.

With this change, a disk nr_storage_elements field may change under the
revalidation lock. So warn if such change is detected and also modify
accesses to the nr_storage_element field to use READ_ONCE()/WRITE_ONCE().

Fixes: b1996430d11c ("block: introduce storage element management")
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 block/blk-zoned.c | 69 ++++++++++++++++++++++++++++++++++++-----------
 block/blk.h       |  4 +--
 block/genhd.c     |  2 +-
 3 files changed, 56 insertions(+), 19 deletions(-)

diff --git a/block/blk-zoned.c b/block/blk-zoned.c
index 587b07997585..51b2cf9baf6b 100644
--- a/block/blk-zoned.c
+++ b/block/blk-zoned.c
@@ -2571,6 +2571,10 @@ static int disk_revalidate_zones(struct gendisk *disk, bool drop_all_zwplugs)
 	int retries = 2;
 	int ret;
 
+	ret = disk_check_storage_element_mgmt(disk);
+	if (ret)
+		return ret;
+
 	if (drop_all_zwplugs)
 		disk_for_all_zone_wplugs(disk, disk_drop_zone_wplug, NULL);
 
@@ -2765,22 +2769,23 @@ int bdev_report_storage_elements(struct block_device *bdev,
 				 unsigned int *nr_elements)
 {
 	struct gendisk *disk = bdev->bd_disk;
+	unsigned int nr_storage_elements = READ_ONCE(disk->nr_storage_elements);
 
 	if (test_bit(GD_DEAD, &disk->state))
 		return -ENODEV;
 
-	if (!blk_queue_is_zoned(disk->queue) || !disk->nr_storage_elements)
+	if (!blk_queue_is_zoned(disk->queue) || !nr_storage_elements)
 		return -EOPNOTSUPP;
 
 	if (!nr_elements)
 		return -EINVAL;
 
 	if (!elements) {
-		*nr_elements = disk->nr_storage_elements;
+		*nr_elements = nr_storage_elements;
 		return 0;
 	}
 
-	*nr_elements = min(*nr_elements, disk->nr_storage_elements);
+	*nr_elements = min(*nr_elements, nr_storage_elements);
 	if (!*nr_elements)
 		return -EINVAL;
 
@@ -2793,16 +2798,21 @@ static int blkdev_ioctl_report_storage_elements(struct block_device *bdev,
 						void __user *argp)
 {
 	struct gendisk *disk = bdev->bd_disk;
+	unsigned int nr_storage_elements;
 	struct blk_se_report *rep;
 	int ret = 0;
 
+	nr_storage_elements = READ_ONCE(disk->nr_storage_elements);
+	if (!nr_storage_elements)
+		return -ENOTTY;
+
 	/*
 	 * Allocate the report header with an array of elements, assuming that
 	 * we need the maximum number of storage elements. In practice, we may
 	 * need less than that, but this potentially unnecessary preallocation
 	 * simplifies the code.
 	 */
-	rep = kzalloc_flex(*rep, elements, disk->nr_storage_elements);
+	rep = kzalloc_flex(*rep, elements, nr_storage_elements);
 	if (!rep)
 		return -ENOMEM;
 
@@ -2816,9 +2826,8 @@ static int blkdev_ioctl_report_storage_elements(struct block_device *bdev,
 		goto free_rep;
 	}
 
-	rep->nr_reported_elements =
-		min(rep->nr_elements, disk->nr_storage_elements);
-	rep->nr_elements = disk->nr_storage_elements;
+	rep->nr_reported_elements = min(rep->nr_elements, nr_storage_elements);
+	rep->nr_elements = nr_storage_elements;
 
 	if (rep->nr_reported_elements) {
 		ret = bdev_report_storage_elements(bdev, rep->elements,
@@ -2860,7 +2869,7 @@ int bdev_remove_storage_element(struct block_device *bdev,
 	if (test_bit(GD_DEAD, &disk->state))
 		return -ENODEV;
 
-	if (!blk_queue_is_zoned(disk->queue) || !disk->nr_storage_elements)
+	if (!blk_queue_is_zoned(disk->queue))
 		return -EOPNOTSUPP;
 
 	/* Zero is not a valid storage element ID. */
@@ -2874,6 +2883,11 @@ int bdev_remove_storage_element(struct block_device *bdev,
 	 */
 	mutex_lock(&disk->zone_revalidate_mutex);
 
+	if (!READ_ONCE(disk->nr_storage_elements)) {
+		ret = -EOPNOTSUPP;
+		goto unlock;
+	}
+
 	/*
 	 * Freeze and unfreeze the queue to flush any outstanding command.
 	 * The caller is responsible for not queuing up more I/Os by higher
@@ -2893,6 +2907,7 @@ int bdev_remove_storage_element(struct block_device *bdev,
 	if (err && !ret)
 		ret = err;
 
+unlock:
 	mutex_unlock(&disk->zone_revalidate_mutex);
 
 	return ret;
@@ -2978,7 +2993,7 @@ int bdev_restore_storage_elements(struct block_device *bdev)
 	if (test_bit(GD_DEAD, &disk->state))
 		return -ENODEV;
 
-	if (!blk_queue_is_zoned(disk->queue) || !disk->nr_storage_elements)
+	if (!blk_queue_is_zoned(disk->queue))
 		return -EOPNOTSUPP;
 
 	/*
@@ -2988,6 +3003,11 @@ int bdev_restore_storage_elements(struct block_device *bdev)
 	 */
 	mutex_lock(&disk->zone_revalidate_mutex);
 
+	if (!READ_ONCE(disk->nr_storage_elements)) {
+		ret = -EOPNOTSUPP;
+		goto unlock;
+	}
+
 	/*
 	 * Freeze and unfreeze the queue to flush any outstanding commands.
 	 * The caller is responsible for not queuing up more I/O by higher
@@ -3014,6 +3034,7 @@ int bdev_restore_storage_elements(struct block_device *bdev)
 	if (err && !ret)
 		ret = err;
 
+unlock:
 	mutex_unlock(&disk->zone_revalidate_mutex);
 
 	return ret;
@@ -3056,8 +3077,10 @@ static int blkdev_ioctl_restore_storage_elements(struct block_device *bdev,
 	return ret;
 }
 
-int disk_init_storage_element_mgmt(struct gendisk *disk)
+int disk_check_storage_element_mgmt(struct gendisk *disk)
 {
+	unsigned int nr_storage_elements = 0;
+	unsigned int old_nr_elements;
 	int ret;
 
 	/*
@@ -3078,13 +3101,26 @@ int disk_init_storage_element_mgmt(struct gendisk *disk)
 
 	/*
 	 * Get the number of storage elements of the disk. If this fails,
-	 * do not report an error as the failure may be because the zoned disk
-	 * does not support storage element management.
+	 * do not report an error so that we do not fail adding or revalidating
+	 * the disk.
 	 */
 	ret = disk->fops->se_ops->report_elements(disk, NULL,
-						  &disk->nr_storage_elements);
-	if (ret)
-		disk->nr_storage_elements = 0;
+						  &nr_storage_elements);
+	if (ret) {
+		if (ret == -EOPNOTSUPP)
+			WRITE_ONCE(disk->nr_storage_elements, 0);
+		else
+			pr_err("%s: report storage elements failed %d\n",
+			       disk->disk_name, ret);
+		return 0;
+	}
+
+	old_nr_elements = READ_ONCE(disk->nr_storage_elements);
+	if (old_nr_elements && old_nr_elements != nr_storage_elements)
+		pr_warn("%s: number of storage elements changed (%u -> %u)\n",
+			disk->disk_name,
+			old_nr_elements, nr_storage_elements);
+	WRITE_ONCE(disk->nr_storage_elements, nr_storage_elements);
 
 	return 0;
 }
@@ -3095,7 +3131,8 @@ int blk_ioctl_zone_storage_elements(struct block_device *bdev,
 {
 	struct gendisk *disk = bdev->bd_disk;
 
-	if (!disk->nr_storage_elements)
+	if (!blk_queue_is_zoned(disk->queue) || !disk->fops->se_ops ||
+	    !READ_ONCE(disk->nr_storage_elements))
 		return -ENOTTY;
 
 	switch (cmd) {
diff --git a/block/blk.h b/block/blk.h
index 6e4fa080e345..2535a30bdd78 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -523,7 +523,7 @@ static inline void ioc_clear_queue(struct request_queue *q)
 #endif /* CONFIG_BLK_ICQ */
 
 #ifdef CONFIG_BLK_DEV_ZONED
-int disk_init_storage_element_mgmt(struct gendisk *disk);
+int disk_check_storage_element_mgmt(struct gendisk *disk);
 void disk_init_zone_resources(struct gendisk *disk);
 void disk_release_zone_resources(struct gendisk *disk);
 static inline bool bio_zone_write_plugging(struct bio *bio)
@@ -579,7 +579,7 @@ int blk_ioctl_zone_storage_elements(struct block_device *bdev,
 				    blk_mode_t mode, unsigned int cmd,
 				    void __user *argp);
 #else /* CONFIG_BLK_DEV_ZONED */
-static inline int disk_init_storage_element_mgmt(struct gendisk *disk)
+static inline int disk_check_storage_element_mgmt(struct gendisk *disk)
 {
 	return 0;
 }
diff --git a/block/genhd.c b/block/genhd.c
index 251a5b07baff..5933817fa4d6 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -435,7 +435,7 @@ static int __add_disk(struct device *parent, struct gendisk *disk,
 	if (WARN_ON_ONCE(bdev_nr_sectors(disk->part0) > BLK_DEV_MAX_SECTORS))
 		return -EINVAL;
 
-	ret = disk_init_storage_element_mgmt(disk);
+	ret = disk_check_storage_element_mgmt(disk);
 	if (ret)
 		return ret;
 
-- 
2.56.1

