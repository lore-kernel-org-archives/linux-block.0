Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555369;
	b=q06zkPUao0GRfPSyCWYoqNyfhz73rse9Tr9W7gLD6s2hM2IGswdDvTWTfpOyNdEAv6Q9
	 o9GspHG6sj/05429LTIaGFALB0wGa26k010LP7MP+ctJURt2jp75eaEiQHbjL+JpCPfJ4
	 g7yNVaejBus3MSpjJ3SI5wU7zZiCYAP5tmujXpor6JZrHyiP5xRTKht1p/YBsfaGuBbT8
	 kWT5bNcoyQnhUgIYKsIzv2RR9rQZOZSrM3Eii0OD4XqCvHzt0Msf7U5pzYotBk3BS+6MP
	 2xAGU2swwi/jzrKzfMbcLHGLlzr9uzGznk9QQi1gNcd3NiMgxg9pRgHrDgY91IHVRRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ouvQzkIR9lWIHAPybdssNTyho5www36ssct9UpLz3nE=;
	b=wMitrrhKigr/szKgMap/CoVcdTloWSO2woWsc7ds/nbrJLk/Znmq4KXB79dvm3Ym1oxm
	 eh/aK3UkUM3nLK5sucjh8aAK3ktPwnMkFxzvxhItAm0LFmb2EXJ3mb5j/d+SNcx3CGTaw
	 f8t0i5WwLZ/QPh1w34o2/zptJEnh8x7Q+FxLUjRfdEjeJ7C4gS2lHGWsP7ZrBmnFfgnSF
	 tlu8Dkd6kvPk9G6+EBNAqLi5nVXuaBATyCkQzJJtD+ZX3G8WFedUGGa+6laXbQ2blAHQJ
	 GlvBbVEJJtm8nnfPjf8fABYpDGotrOa5pAdHeCdlQg/MV2vt1EDt6eGU9hlVDHv5wXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyARSEDl;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92290606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 14:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92290606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyARSEDl
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb6841cc91so1004855a91.3
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 06:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798555368; x=1799160168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouvQzkIR9lWIHAPybdssNTyho5www36ssct9UpLz3nE=;
        b=wyARSEDlZ6dvEPGQbY2NPKEODz9fmkpH/yCjsK9+SxzUiWgtmA6T03Ul87BMT5nN+x
         PyM3kVkYpiToee/pw9Lzp8QKHdu0rnc7W/ejYYtJ5NH2t/KExa/XdtpIuFDBTMJlOIOl
         yqhcrmvb1i/hcJ9aKM5jEiRHVHxXzpYIfqDki9TSW9t28LpJ6o82vQTYN8Nt90bq9qbD
         95dbCUeaGsvvNTi2Xr7MuctaeUNHZBWXnP28fd0kFWNMTakULQthV8R3CDppgFshrR3l
         wHplJhrEtA8BKIr0TTgpF8nuMOML7iC7dXLNZkAhxC7dramr1Fff3dKa5dDmMMX0ujsk
         lriQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798555368; x=1799160168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouvQzkIR9lWIHAPybdssNTyho5www36ssct9UpLz3nE=;
        b=VY9zbGxwl3RV6Dvg5tldHvmzMGHF0g+ARxQ0iZzwhPmQJ8Z14fW0El2J2Ma9wHtCcU
         rVbqeifrv2aSUcVH/kVwvE0EW3oznIT8gpCEpQrsz5ueneeLHJTMGS3C2qg5HKzYrHd7
         /UuMW772X/da6a3EgimjiuDN3+GJCXW4HOrGNUd1iiDWXS6n70DEWXPY231FRPJby8NL
         rqUDS0QCY8RGyHvNK95eViDany99UwWWwumpSHaW7kVUEJElVDlRZAJxuiJGQJ6on/ic
         Lxntzmm8Qm4x0j79jK8jnq4m74LMIufQujhoHliyDZ6BrJwMwNerDwMisy5vTfbUdVoT
         ryVw==
X-Forwarded-Encrypted: i=1; AL+hErHMatIDnBzQUxcOYbcuFU0rJ34TX1/gy09jD91zWkvnPIjzd9ny41fCq2S7jOqfRqZIlOXs1sdK+ZJ9xw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFpPca+vCBbcys/WD5pkALHS9c6LvbsrGHtXms2oYg1FXogn5ry
	ASNZWY16acQ3dW8NwLNqENfJ58x2WtzLJj56ZYukyurHIZ6vtrEXlLJ2
X-Gm-Gg: AZFdTZeu44cqUkXlnLoBItRCDxG3LXU81Vjcs/7x/YQ9Hhgd7ydol+wHaaQElcRrige
	r5gp65dPFSuXe/gKSr4r6hW/nTP2njz9FWsNIkW24gduPz0bls2T1CuQ6xq6iz+aoN/Cl5g0hKe
	Xq4s51GIcL3he28u1UwCZsfTa7F4H+nTAaFoNMjjp2Xi28XpfpuyLFBXJ7d50+CiRVugh9MLlz8
	ljdR7nDBRkHwr33O2btAT//qqzQ/9uUUW/vt7SjhwGSFel9tdk8+bLLuYVmGUHQr03AMDTNnx+0
	ofQHZnnJiUFhwOCFa+Wm2ePOjrkPWmk3AJU8ta2wt8XLlEx51pruJVPgm6nnDyIBxsRsf6FuiHK
	PPREgvZ3P4u/3jM03awl/yZVU4aH+DrbSM8EaZ/GKyB3PC+xfRjk4exIEbkohYgIBngkXS9dOIy
	1QrUjcVBqC2dDkWitFva+gy0d2LZnfiXf4hyS9Jifj+UITc9pTw1I0ypyy5rzt6gPD1TkoNZE5G
	RonBaNFW0I14i0YBKGVPZsLLBKBbDQH3Ngvry2XQVqF3e4BnRhUOdDJYaoVn4sMAEOQwHYUrNeA
	4HZ656ltr1DipFtlg/qic5n/FrPWlOrq4YTUs++HWCOHBgRRnly6Kx4umLZxZYH8Y+oeevrrARM
	aNCyYz7Niq8glt8NbkXDt6d6wWWNkb88norCvSIRWnlTqNo3YjLcxU7WltjNgZ3ccaRht6OOC7d
	cnCJxDhTlpcKtS3MPAk1GDldNo+oMsJWT1
X-Received: by 2002:a17:90b:4b0d:b0:3bb:885b:cdde with SMTP id 98e67ed59e1d1-3bbbb459400mr31068290a91.4.1798555367806;
        Tue, 29 Dec 2026 06:42:47 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:c5c1:c411:7913:c997])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm27478331a91.3.2026.12.29.06.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:42:47 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	bvanassche@acm.org,
	linux-block@vger.kernel.org
Subject: [PATCH v2 1/4] zloop: fix the emulation of a volatile write cache
Date: Tue, 29 Dec 2026 20:12:25 +0530
Message-ID: <20261229144228.43177-2-namsingh419@gmail.com>
X-Mailer: git-send-email 2.43.0.windows.1
In-Reply-To: <20261229144228.43177-1-namsingh419@gmail.com>
References: <20261229144228.43177-1-namsingh419@gmail.com>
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
make sure that the zone file really has the full size: if the last write to
a zone failed, the zone condition can be full while the file is shorter.

Read-only and offline zones were skipped when discarding the cache. They
are now truncated to the last flush like all other sequential zones.

Fixes: 829def1e35ca ("zloop: forget write cache on force removal")
Signed-off-by: Naman Singh <namsingh419@gmail.com>
---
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
 
