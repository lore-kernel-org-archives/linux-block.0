Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645620;
	b=bPaP+J2a/24X54+hxFYOO+RP8qX9gydxAq2RqZtxGdacudfZYhz0D4OsZChRwqc3GgzW
	 ht/7ElX6U3azx0CNjmKt4mPnQdOjEUCRqmgW3pxaF8FeYtgtTB8FryFRZuialeBNVGfy/
	 ahGrp9o48Hr012+x02zkbpXHhBkGlysufKE1hcBsv0ieJ12Nvy6/wkfVE/h/r+NKwS8K/
	 +vFl0cbOP+2BK6L0dqNEqMC5JeK+5l2QBivYgd9vOQEBMzDpQ8yWtVsQsvSAK742hJarz
	 HeezRlU9rGO6Up0f0BtviLs//1MnXiP3jqtO3tpU/ITPTyRG0fE+rheGxNk1u1CpnDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=idA38nKhuaCnwI4OJTPdmxK/CouQ3il2ITkGZ2/m1mc=;
	b=x2d6ZGarXzQxT/pd/b8uFk4wqK0Z2raUH0e1WVEeNhmVw5QR/WSP9VRyR4dBK7R/bxli
	 16Cn6NiSJ4ysjF0FVyt4jb6l/VBwC4lNgoPuyN9tX5lYRdN+COPLgvH+BRLRsxN/71AIb
	 OYmW2INCYGd0dO1Z45kKNBqYoA3XavSTtS6KY3qjYtu1Aad/BfxJFJIhBN26L0UypwSo2
	 7MnYJWihdRgxrs5nSvC++MV0dZucbgvhkgqgkBKenF2Hf1MI8VTThZtLSiCYBsvJ8UQG1
	 buqEts9dhp6W/BVnv3dIzgURaEorSXiAWhex/Gf6+fTsSHgKk5WoIBWuOPXcmCBnzew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rznuO6Lb;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E52E606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 15:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E52E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rznuO6Lb
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8ef7387257fso265437b3a.0
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 07:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645620; x=1799250420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=idA38nKhuaCnwI4OJTPdmxK/CouQ3il2ITkGZ2/m1mc=;
        b=rznuO6Lb+kRV+PtcPrDdfkw169ftlWN6NZqJqF3Ys9dTx3/BTSW1EFn9BjetSAbSJ6
         w1dwPzSUF1yk/jwzHX9uu+BTq7RQo/YZ16Rgf0zVHwIMhg2jIGuWXffKSWQsFkJ+eQW+
         tOCv2Y+iKAfwM+2uXHaZH7yJ7a+IivbrjdXcPRir/YhGfX+9cGr5XM7yx+DWTQMqI4Zb
         9GqvHAXQ24b1e4iLfKv+oLwrewenPT5/ZLwIHMUrJcT4BBmlsqgs2vRk/Jjo4CqVZlj0
         tUEKJo+fBSGTUzIzFW7TabCRAwiLFgPmZVfmZgCSytJo1v8+69akQh+NyaJnlIY1RTws
         ubGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645620; x=1799250420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=idA38nKhuaCnwI4OJTPdmxK/CouQ3il2ITkGZ2/m1mc=;
        b=Mjzklulr/rJfCKxoe5pXPxj+RPpz5PJq/MTr4+Qhd0C3iq3bnO7U5K7oD3YohOO4u7
         f1h5WzOLrLuWdK9Njtwlmam8mvbvC+DFJIidbs8nMe1Kf57N/UHvKW221eTMHX5fmquV
         D+oPVrEjL4u57pzW0mKo/0HC9p5mCyzgLcuqCGGvl9c4fFy9jr1xnWJVnMFmM4/mz109
         8X94NM45mtUwGpwXnNhceEoGGHGHjedd0YFIkLy+7jG5J68NbMmbqot55C1lg9yqsyGK
         8/QVp2GdF/JmEht5QgOCKNaYL43uANsiHUWGjvfRMfavpGiXvdNwjSSKyZiz8OIIbmnA
         sXHQ==
X-Forwarded-Encrypted: i=1; AL+hErHZw4mZk0v0HVCfToaP1XeQ1POgu77/GYHdwvg6au2+i5geiAS9r9OYjuNRZACfuGvnWgMZaxGSk1cD2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGASLQx5W/yFmtTc1ShysfQFGoYm/Hpamfan+AmYn08Oxv59/nu
	/sd1fu/HG5gHQFDh14DGfTB3jVm9eBR+MmG/V01lEg7YHb4tgR07sG6G
X-Gm-Gg: AZFdTZfYEhCn7YIlOnJqI2dm6HsSHKTAdbLMWPs08JR2424guv1KzwTkFS13dqNiNoz
	hf/C6kOjw6rLz7947TTGIh//7yXotOompbBhhAFnW7XSsIY3weLoymG4QeTS1ZcOSfQeB9UI5/y
	zjOAwij+Z6u2VJLizyCnEJzjSnR8x0IqChaDFmFS/GREIXYGJ65ylgo/RHRYT2XmrTYxRs/d/KT
	g2gzwSG4SWUuq5T76ItNPoeuBOHfgu7hbMJZ+dft5orUXvJx1ZNjtPalkApL06TQDFWZ8sPOxW7
	6TEPGEXlEin0meEJSvmzGqgvbrMyPIY4dVFEahTXy6X03qdz9Ji4r/ZjAazYHErdGAVeCMYzFbh
	QeZlbMoJEWz32skRM3AWfKDhdun9os83UlsuzrHiSoqFJUFiJpjlYHT70AAmQNe/4nXNT1SuhFg
	Ua5BefvO5PxqDVGiFeRKhfaYUgwTgXRhEC7p3sI7ryL96hjd7ehC7CBGqFlFw5b1/IN7tA8f16M
	Giru2VZ9Vx2i0Ny1P7nUFYV3BRfpRF8y7T10Ugf+1IZkss2IF9orLaFr3Ow0dq5u4FxS7Yg28CK
	0Wq31o2i/y5gOGvB8nEu+GwbNXeL6fs7edfTlf6v33aFIJOxtaGRg3Np8hqj8xD7uT6na+tDhiT
	C/Cc9wIFmCCKwknd2HSkVPX1ZlMUV7d5L7ZypeU5MJ3G5PQ49Jm+WB9lnhaDs5MlQY6Dfdb/tNK
	+D6tSmDMp8J90=
X-Received: by 2002:a05:6a00:8895:20b0:8e0:75d3:12b5 with SMTP id d2e1a72fcca58-8f274c092ecmr26594152b3a.1.1798645619722;
        Wed, 30 Dec 2026 07:46:59 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:c5c1:c411:7913:c997])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529c6sm25111330b3a.24.2026.12.30.07.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:46:59 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	bvanassche@acm.org,
	linux-block@vger.kernel.org
Subject: [PATCH v3 1/5] zloop: fix the emulation of a volatile write cache
Date: Wed, 30 Dec 2026 21:16:36 +0530
Message-ID: <20261230154640.59673-2-namsingh419@gmail.com>
X-Mailer: git-send-email 2.43.0.windows.1
In-Reply-To: <20261230154640.59673-1-namsingh419@gmail.com>
References: <20261230154640.59673-1-namsingh419@gmail.com>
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

With the discard_write_cache option, zloop truncates the zone files to the
size of the last flush when a device is removed. The write pointers at the
time of the last flush are stored in extended attributes of the zone
files. This does not work in several cases:

1) A zone that was never flushed does not have the attribute, and its write
   pointer is taken as 0. As the write pointer is absolute, the new file
   size is negative for all zones but the first one, the truncate fails
   with -EINVAL, and the error is ignored. The data that was not flushed is
   kept.

2) If the missing attribute is for the first zone, the file is truncated to
   0, even if the data was already there when the device was added.

3) Only active zones are handled, so a zone that was written until it was
   full is never truncated.

4) The attribute is not updated by a zone reset, and it is still there when
   the device is added again. So an old value can be used for new data.

5) After a failed write, the write pointer is too high until the next
   operation on the zone corrects it. A flush in between records the wrong
   value, and data written later without a flush can be kept.

Store the file size at the last flush in struct zloop_zone instead. Set it
to the current file size when the device is added, update it for all
sequential zones on a flush, and set it to 0 on a zone reset. Attributes
left on existing zone files are ignored. This also means that the file
system with the zone files does not need to support extended attributes.

A zone finish is not undone, even without a flush, as the zone condition is
not cached. So set the flushed size to the zone capacity on a zone finish.
Data written to the zone before the finish is then kept as well. For this,
make sure that the zone file really has the full size: if the last write to a
zone failed, the zone condition can be full while the file is still shorter.

Read-only and offline zones were skipped when discarding the cache. They are
now truncated to the last flush like all other sequential zones.

Fixes: 829def1e35ca ("zloop: forget write cache on force removal")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Naman Singh <namsingh419@gmail.com>
---
Changes in v3:
- Add the Reviewed-by tag, no code change.

Changes in v2:
- Do not undo a zone finish.
- Zone finish: check the file size instead of the zone condition.

 drivers/block/zloop.c | 105 +++++++++++++-----------------------------
 1 file changed, 32 insertions(+), 73 deletions(-)

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index 3af0ace..f32a0ee 100644
--- a/drivers/block/zloop.c
+++ b/drivers/block/zloop.c
@@ -17,7 +17,6 @@
 #include <linux/mutex.h>
 #include <linux/parser.h>
 #include <linux/seq_file.h>
-#include <linux/xattr.h>
 #include <linux/delay.h>
 
 /*
@@ -136,6 +135,7 @@ struct zloop_zone {
 	enum blk_zone_cond	cond;
 	sector_t		start;
 	sector_t		wp;
+	loff_t			flushed_size;
 	unsigned int		wr_se_id;
 	unsigned int		rd_se_id;
 
@@ -327,10 +327,12 @@ static void zloop_set_zone_cond(struct zloop_device *zlo,
 
 	zloop_lru_remove_open_zone(zlo, zone);
 	zone->cond = cond;
-	if (cond == BLK_ZONE_COND_EMPTY)
+	if (cond == BLK_ZONE_COND_EMPTY) {
 		zone->wp = zone->start;
-	else
+		zone->flushed_size = 0;
+	} else {
 		zone->wp = ULLONG_MAX;
+	}
 }
 
 static inline void zloop_set_zone_full(struct zloop_device *zlo,
@@ -580,6 +582,7 @@ static int zloop_reset_all_zones(struct zloop_device *zlo)
 static int zloop_finish_zone(struct zloop_device *zlo, unsigned int zone_no)
 {
 	struct zloop_zone *zone = &zlo->zones[zone_no];
+	loff_t size;
 	int ret = 0;
 
 	if (test_bit(ZLOOP_ZONE_CONV, &zone->flags))
@@ -592,12 +595,13 @@ static int zloop_finish_zone(struct zloop_device *zlo, unsigned int zone_no)
 		goto unlock;
 	}
 
-	if (!test_bit(ZLOOP_ZONE_SEQ_ERROR, &zone->flags) &&
-	    zone->cond == BLK_ZONE_COND_FULL)
-		goto unlock;
-
-	if (vfs_truncate(&zone->file->f_path,
-			 zlo->zone_capacity << SECTOR_SHIFT)) {
+	/*
+	 * Do not rely on the zone condition: the last write of a full zone may
+	 * have failed.
+	 */
+	size = zlo->zone_capacity << SECTOR_SHIFT;
+	if (i_size_read(file_inode(zone->file)) != size &&
+	    vfs_truncate(&zone->file->f_path, size)) {
 		set_bit(ZLOOP_ZONE_SEQ_ERROR, &zone->flags);
 		ret = -EIO;
 		goto unlock;
@@ -605,6 +609,8 @@ static int zloop_finish_zone(struct zloop_device *zlo, unsigned int zone_no)
 
 	spin_lock(&zone->wp_lock);
 	zloop_set_zone_full(zlo, zone);
+	/* The zone condition is not cached, so the zone must stay full. */
+	zone->flushed_size = size;
 	clear_bit(ZLOOP_ZONE_SEQ_ERROR, &zone->flags);
 	spin_unlock(&zone->wp_lock);
 
@@ -847,44 +853,12 @@ out:
 	zloop_put_cmd(cmd);
 }
 
-static inline bool zloop_zone_is_active(struct zloop_zone *zone)
-{
-	switch (zone->cond) {
-	case BLK_ZONE_COND_EXP_OPEN:
-	case BLK_ZONE_COND_IMP_OPEN:
-	case BLK_ZONE_COND_CLOSED:
-		return true;
-	default:
-		return false;
-	}
-}
-
-static int zloop_record_safe_wps(struct zloop_device *zlo)
+static void zloop_record_flushed_size(struct zloop_zone *zone)
 {
-	unsigned int i;
-	int ret;
-
-	for (i = 0; i < zlo->nr_zones; i++) {
-		struct zloop_zone *zone = &zlo->zones[i];
-		struct file *file = zone->file;
-
-		if (!zloop_zone_is_active(zone))
-			continue;
-		ret = mnt_want_write_file(file);
-		if (!ret) {
-			ret = vfs_setxattr(file_mnt_idmap(file),
-					file_dentry(file), "user.zloop.wp",
-					&zone->wp, sizeof(zone->wp), 0);
-			mnt_drop_write_file(file);
-		}
-		if (ret) {
-			pr_err("%pg: failed to record write pointer (%d)\n",
-				zlo->disk->part0, ret);
-			return ret;
-		}
-	}
-
-	return 0;
+	/* Do not use the write pointer: it is too high after a failed write. */
+	spin_lock(&zone->wp_lock);
+	zone->flushed_size = i_size_read(file_inode(zone->file));
+	spin_unlock(&zone->wp_lock);
 }
 
 /*
@@ -893,12 +867,12 @@ static int zloop_record_safe_wps(struct zloop_device *zlo)
 static int zloop_flush(struct zloop_device *zlo)
 {
 	struct super_block *sb = file_inode(zlo->data_dir)->i_sb;
+	unsigned int i;
 	int ret;
 
 	if (zlo->discard_write_cache) {
-		ret = zloop_record_safe_wps(zlo);
-		if (ret)
-			return ret;
+		for (i = zlo->nr_conv_zones; i < zlo->nr_zones; i++)
+			zloop_record_flushed_size(&zlo->zones[i]);
 	}
 
 	down_read(&sb->s_umount);
@@ -1730,6 +1704,9 @@ static int zloop_init_zone(struct zloop_device *zlo, struct zloop_options *opts,
 		mutex_unlock(&zone->lock);
 		if (ret)
 			goto out_fput;
+
+		/* Data already in the file is not in the write cache. */
+		zloop_record_flushed_size(zone);
 	}
 
 	return 0;
@@ -2093,35 +2070,17 @@ static void zloop_forget_cache(struct zloop_device *zlo)
 
 	pr_info("%pg: discarding volatile write cache\n", zlo->disk->part0);
 
-	for (i = 0; i < zlo->nr_zones; i++) {
+	for (i = zlo->nr_conv_zones; i < zlo->nr_zones; i++) {
 		struct zloop_zone *zone = &zlo->zones[i];
 		struct file *file = zone->file;
-		sector_t old_wp;
-
-		if (!zloop_zone_is_active(zone))
-			continue;
-
-		ret = vfs_getxattr(file_mnt_idmap(file), file_dentry(file),
-				"user.zloop.wp", &old_wp, sizeof(old_wp));
-		if (ret == -ENODATA) {
-			old_wp = 0;
-		} else if (ret != sizeof(old_wp)) {
-			pr_err("%pg: failed to retrieve write pointer (%d)\n",
-				zlo->disk->part0, ret);
-			continue;
-		}
 
-		if (old_wp > zone->wp)
-			continue;
-		/*
-		 * This should not happen, if we recored a full zone, it can't
-		 * be active.
-		 */
-		if (WARN_ON_ONCE(old_wp == ULLONG_MAX))
+		if (i_size_read(file_inode(file)) <= zone->flushed_size)
 			continue;
 
-		vfs_truncate(&file->f_path,
-			(old_wp - zone->start) << SECTOR_SHIFT);
+		ret = vfs_truncate(&file->f_path, zone->flushed_size);
+		if (ret)
+			pr_err("%pg: failed to truncate zone %u file (%d)\n",
+			       zlo->disk->part0, i, ret);
 	}
 }
 
-- 
2.43.0.windows.1

