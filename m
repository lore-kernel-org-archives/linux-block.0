Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455249;
	b=hrRDIPJo+pb2fd4xVLmc0nayogs2ZxMCczjmaZYMO1eZ/WxyTGh+1Sj1baS98RAHKc6M
	 zh++CMYbKcZIRAMG8iwhOq54yR1bteaL0kq2ukvvYBR4CAK2Kcvfu5jYG38pgR+RPYHNn
	 W/LeDJT9jXOXuHa9Mlz/oH46M4NaipSEZ96R+1rNVKpEBP+/m0Ir2qg2nOMw2NCDL/Jhs
	 JvVQO4zHwFkS5Vu+TAbmj/vfAWLqIKLM+/8goGTLwZHtB5Xaaq8hE7flcf9z0tJqZyCDJ
	 0EWor6bHpmP7ElMBVdWPX88KAXPg08rJXE9/o3UxvtL+021YgtAvYUVfsudO0zlJ0Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qaoHze6SuCzRWoeNcvGtaLV9q5tkJV9G8IE1oBwI+Iw=;
	b=IEM/9uUl4SH+DyS73SA0It/zFJ5UC0IDFsqOwb5hGtdPjEfbLeiqJn1fcQuZThTG+OQA
	 EqVfGkf3g69FFjFX0d5rmvBm/Irq0ChjzVqcxrENlFVUY4hIhPuVB1X8kvOeYLxcu/8Br
	 1X7ltSpd8iqEW31WWMHlInHyNFHgE60moQlbDd+q6wWMX50r3Y4yctGnnPkFCCzqtinxV
	 u/jGHx628Efr7junwF14hg/wWKtxLZC1/B+cwfGU2AnIGocdzY6hQEdpO+NikNOgoLvac
	 tit7MPeT8pQ9MuTkAxA93U7A871UAv53FicKRaXc9CrRV/Hwuqd+2TziNtHhcPpLEmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0QQHcSb;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AEE5606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 10:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AEE5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0QQHcSb
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f058e2520fso272181b3a.1
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 02:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455248; x=1799060048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qaoHze6SuCzRWoeNcvGtaLV9q5tkJV9G8IE1oBwI+Iw=;
        b=V0QQHcSbjNPxaT5frJnHldEUubpUbutv4unHyHSZFdzAv+taMV5h+tjeGgSSQtG1TX
         rRfcVTcumcsN3Akbx+RRbAvtTUh/FKgMMN9E+A4geSxwu4QTYqo6qmV+qTqoxbjLzSis
         f4LSlrS6Pf6aL5xn/4mxpfa6zxkpGqaabz9CkxAj8k8MC7Uio4Mc/HuNvmkKH6+KxMz8
         LQkiPezQYL1QdnE7kfO/MsmVLZ1WnstYsBsidNv2dvOIfBWG+AF0WmGM0yGIdBALAoMl
         fFxtdTSU7G6r+vyoUgbLdGdHlx9inudVtAzxB9I1OmsugOF7byPkZtGNZD/q6Cl6Zzvv
         tTvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455248; x=1799060048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qaoHze6SuCzRWoeNcvGtaLV9q5tkJV9G8IE1oBwI+Iw=;
        b=ZoOMbZtZxW1vNHHDrR0Ye6rbv/TQHkyqhUpF/WVmX4oc//JHc3O3RSDQN39Ol0WGOF
         18r23TfyUCyGv5uPQHS4zlOVGBG3VXSjHzeWF1bj13MQeIe0BMawkbSUKgaQ0R+da3EB
         NtpnHH2Tg66LK5gzM4NGMOIrJ3fzqjo/qPYANGfw5XsrY9zHBfrwpO4ADBJHEyEWmDTR
         XRAsKlKZD/E8kHZ2K9eQ9EQNPc/B1oKxRAsA/eYIn8QemaKWomm8vHBCiFokhsan3Q+c
         XlhMGcD/5rf/VWDfYBZBGt/itDH+21Z1HeJATyu4GI8E8KFGbXME4U/yDwXbr8KrRSWz
         jl7w==
X-Forwarded-Encrypted: i=1; AL+hErHOaVOB83KkdaaeGA68W4hKxyzMjpsveFPO5x0C/h08cDvga/kiML5VYP7KAlylxW/+GieIKLbKhLCzYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHV9ZtLTxEMSJfHv99LEpW5uLQc4I8b4Dc53+krThKUSyRAE1SY
	TBS2S88xUbfoAcp9Ht894xF9RAWXsODPiQyGdnmpS2lHY6I2DeuOTscJ
X-Gm-Gg: AZFdTZdJbabURtfLt4tzk/S2r3yLi+s+QwMMnH7KcdQ14oHmv26yj+YWOVqVtXDKohI
	3E3ciXlBbYfqoh1IHEERxNZG7U0/jUssaY1MuHcLgtjKVQ0sf5ez4vG3LBZiE1nKppEOhvaP5gu
	W+f3mGXNmqyHMkN+R/p+KnLhJCypkMUug/zN4aBVJ0V5QIjD+0XO4e8nfZ60J6DeVRbjopdzaD8
	E+k6HjeDJ6JuX+k4GPR3F8U7HGkUP0RjVh5YG5xVYoVoFptCQI4U4N1ZWs20bxpG1zVcbR2BaJP
	fhkVW212ZpgsfkUexdy4xkRzEMrPvNuR5oWlrCTO1BHx4/D4WpwDt6McCDNhISonlNNfU95XB/O
	kge8J9CW1rFUlsvYAgDqepm3y93gHN1w0t2NhH8wuQx8N/QWSyrpx1e0xKd67OofiLNNocmbBXV
	aKx7VjrmZ6em+2zggKXhrkc/mJQQOxCqGlO9LxyhEn67HybzH8P9+asyZyykhurtS2ISw8dD/M9
	3+Cu0IqhCCe5MOaPiJOoCO1pK3BC+sGc4cDo8AXYP8+qEPXZ8H9L7eEQ37ueJjFW2iva+QgbxwV
	XZqfPFxpjB9vNezxE626NYwO4pZj4TJ/zffPZ9y4N9zK8NLmwgTgbadyHRk8rnfEPK4uJBqRq/B
	qXujZcFB0fYwzLD69Xru82fMH4IwN6qOOUORao1V0Og9g/tG+GuqlUWycph1hv49ZetnGCwACUd
	YMessZkT2kX3U=
X-Received: by 2002:a05:6a00:c085:b0:8f2:3db0:29f4 with SMTP id d2e1a72fcca58-8f274db1063mr16835838b3a.2.1798455248277;
        Mon, 28 Dec 2026 02:54:08 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:4867:3377:b214:9540])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm20183086b3a.22.2026.12.28.02.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:54:08 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	linux-block@vger.kernel.org
Subject: [PATCH 1/4] zloop: fix the emulation of a volatile write cache
Date: Mon, 28 Dec 2026 16:23:47 +0530
Message-ID: <20261228105350.45173-2-namsingh419@gmail.com>
X-Mailer: git-send-email 2.43.0.windows.1
In-Reply-To: <20261228105350.45173-1-namsingh419@gmail.com>
References: <20261228105350.45173-1-namsingh419@gmail.com>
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

A zone finish that was not followed by a flush is now undone too, as for
writes that were not flushed.

The bug was found, and the fix written and tested, with the help of an AI
coding assistant (Claude Code).

Fixes: 829def1e35ca ("zloop: forget write cache on force removal")
Signed-off-by: Naman Singh <namsingh419@gmail.com>
---
 drivers/block/zloop.c | 89 +++++++++++--------------------------------
 1 file changed, 22 insertions(+), 67 deletions(-)

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index 3af0aceca..5fb7de65c 100644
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
@@ -847,44 +849,12 @@ static void zloop_rw(struct zloop_cmd *cmd)
 	zloop_put_cmd(cmd);
 }
 
-static inline bool zloop_zone_is_active(struct zloop_zone *zone)
+static void zloop_record_flushed_size(struct zloop_zone *zone)
 {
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
-{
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
@@ -893,12 +863,12 @@ static int zloop_record_safe_wps(struct zloop_device *zlo)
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
@@ -1730,6 +1700,9 @@ static int zloop_init_zone(struct zloop_device *zlo, struct zloop_options *opts,
 		mutex_unlock(&zone->lock);
 		if (ret)
 			goto out_fput;
+
+		/* Data that is already in the file is not in the write cache. */
+		zloop_record_flushed_size(zone);
 	}
 
 	return 0;
@@ -2093,35 +2066,17 @@ static void zloop_forget_cache(struct zloop_device *zlo)
 
 	pr_info("%pg: discarding volatile write cache\n", zlo->disk->part0);
 
-	for (i = 0; i < zlo->nr_zones; i++) {
+	for (i = zlo->nr_conv_zones; i < zlo->nr_zones; i++) {
 		struct zloop_zone *zone = &zlo->zones[i];
 		struct file *file = zone->file;
-		sector_t old_wp;
-
-		if (!zloop_zone_is_active(zone))
-			continue;
 
-		ret = vfs_getxattr(file_mnt_idmap(file), file_dentry(file),
-				"user.zloop.wp", &old_wp, sizeof(old_wp));
-		if (ret == -ENODATA) {
-			old_wp = 0;
-		} else if (ret != sizeof(old_wp)) {
-			pr_err("%pg: failed to retrieve write pointer (%d)\n",
-				zlo->disk->part0, ret);
+		if (i_size_read(file_inode(file)) <= zone->flushed_size)
 			continue;
-		}
 
-		if (old_wp > zone->wp)
-			continue;
-		/*
-		 * This should not happen, if we recored a full zone, it can't
-		 * be active.
-		 */
-		if (WARN_ON_ONCE(old_wp == ULLONG_MAX))
-			continue;
-
-		vfs_truncate(&file->f_path,
-			(old_wp - zone->start) << SECTOR_SHIFT);
+		ret = vfs_truncate(&file->f_path, zone->flushed_size);
+		if (ret)
+			pr_err("%pg: failed to truncate zone %u file (%d)\n",
+			       zlo->disk->part0, i, ret);
 	}
 }
 
-- 
2.43.0

