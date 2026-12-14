Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236416;
	b=LWxjaH8szooCVf2Hg5r82MtxrKyrSExmNGiyNeThFqGovbf1TSw/Wu6fgOSXzbqKuP6z
	 VJmGjmL9WP8XwK4InOmAOX5RKCvt38Unhc3GeAI/DGjy6obC2EOFKK3NNbv1jHg048rZt
	 +B8khd6O8sFCOhPdpvxEOaI1WufXv5dAt3M6Iy2Ep8caSUiZchJ/f821PA1+YesmsUXU7
	 SqU60xPUpETkZygG114onJHRkDRelBbZS1koM4vVCeIL6EoT4wveDhNOvIrkbLcxnlkvG
	 xM0W91Jql2mryW+1wLFCEPUvLfI7qXOw4SY9kQ2LIIJ6Y+53qwTpoNzPPJk3BN6b2Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7HyAhbwgKyhUuVB0Pq/cTv/KMRylSfZxvIIZ71b/v7Y=;
	b=m2OZ2JeDFH6a5sxrAzHemqJFqDjhm5b+9Q2RUF/zarwim2DjTyH7VOSSEx65WnxMgj/1
	 vrHaFWwe5GzerTjr/va1Bej3+4JZDvfnG+AuX3Wa7HswcZLfjjcsv3V7XsjSg2a1yKxue
	 wyyVMDJpcLDV+87FqB95NU6iG89Sa93XnPsNPxwMF+4Sdu/JVV7ycC8PG5Ki/Y1iQmvjn
	 lnuBbSQ6k5pC1AYreWfs4DbcpjqtZSOeylFi+qbRRD5mz7uB/658NW6+PfBl12YS+Sbjk
	 3FeIY23lvqwTAYsleY1Np3ZisqrrCDmvln6cIwlCv4F31uiPkGF8eE74B551uYFZ9EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSRew41c;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B54E606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 08:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B54E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSRew41c
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so1320071c88.1
        for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 00:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236415; x=1797841215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7HyAhbwgKyhUuVB0Pq/cTv/KMRylSfZxvIIZ71b/v7Y=;
        b=iSRew41c2QorXHkAtPMZdIELfoCtmQtzIPVWtFyP7ixDQFbbmtWUAYtg+MSkMeJqVJ
         +RMqlT8VpmjMCZCG6pwzRAddLhZSYqGg3mTvBiOCdbvihdjO8cy6CsWxFUQ8hCAFhtfx
         XxnKEkAFf7wJZ8opWgl0NsjCBsT6XwbyrDinduFDGqZLnrtA/ZEHOmQxPDXl5EjDeVHs
         Bgs7H9Drup2qk9v9jfOVKbWGt+6QZEl+FKav/+RU8Mm75xhVfbM1JCqf2AWKTtCL1Fhc
         +01TkZ4KUgPoD3uEM/PgUWVJGzzH7U1vyvonGxrXptDukCQ/ZSdJUAI9sWOxCti7Fnjm
         1bjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236415; x=1797841215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7HyAhbwgKyhUuVB0Pq/cTv/KMRylSfZxvIIZ71b/v7Y=;
        b=vqyFFEF3qmMCoAKTs8IALZU8O7GqFbZ6kHDr5kIDg2y44E8JiqjuS08JVQBMn9IlSp
         cqQiZlC02W6ps4u3eu3lHDX+BXtdOF0dtBFsPpRD28TWbUpD2T/HqUUtF5ChuX7+oaDt
         FRkJRCq2p3pEFN+RXryB64X9FQ2OATg+ViAFtpohZH56PpeieuUAU8/l9tRdjN7sKQbD
         zKCq05vXe+T8k5Df/Wwm0kfln9mFYOPJmeq8HaVJn2b+qbXPYASu1tI+SzGCbkbL3jDE
         Fc4hMX4ASmx+bu9tLbR7h0iUAaVVwTv1rj+bw9w8ft9Ds4Jg+5fbTzR+cxT6PIEHGKdx
         aMvQ==
X-Forwarded-Encrypted: i=1; AL+hErGYTnOEQo4ZFxTj54mxstn8yFB/QrklTlMRjdnfROnQUoBlfUWaanv1IJ1boTBfw3gldMeJ2JoMb1FXWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqeKGzBonaKL5o8clVslUhR6J8CPvweiAKzC8tYpNng8MK124C
	1CSKuN9GgR4K49iwnyoIKSfZGjRB6ww7UaPloYkieIorFHQIGP3wCRQq
X-Gm-Gg: AZFdTZfWU+Ff4ttt1QD1AliaBui9T8F8JpVOAI9M9VygqlR5ot1zDxLwWZ6mJXhdzmZ
	4woL1s3xPghIJsTgMtAhqopWL0QYxU1jmtWee268MjC6BsI2ueA7fDv8WaXKU+e5enP9mwkA/Y5
	YvQdgDhaIvqyt/cN50uVofeJNMSWgN+UGGTgq1lX2vtnc2ubsWFOgh7/CyQNY29zbjJLYAsIeur
	m0h5sv/+Aj7jQ1JG9K039kKGGIZg9lcT4kCTMOMFFLvb9dxO6hgDx6p6ZHT3L9e42s18oPaKpYE
	wzCipeKerJTd5rBm9BRL1f6KL9S0hOXatRXjB0xu4RdJe3srbIelxGgqvcUzy3e8pTk1xWeKiWB
	YoWEwph7bycDBJcGIOJkl+zROq1apC5wtTOAR2A/GvluZyKDHLvkInKHKa8CL9S3F2+nX18ex0p
	PPDN8Uf0G2QQdxJAnFcMMsMy/2+IdPNpaTpQZDAugn2wkL+cHzTxwSwhF6Ev+MlheEnBrvtim3i
	xaSdEqjXVfQHaZGXOL1sEdAucgWaaDF4BVkMyAdJcndWi3qTv+fZ2Eh8MPS31GUpuSHwl+Uae3g
	b5t6KkD4xAwvVD3stbKRdqQxvyUKnc1qMRmlKsoy
X-Received: by 2002:a05:7300:2391:b0:389:ae9d:d3dd with SMTP id 5a478bee46e88-389fc9a2c06mr7792790eec.40.1797236414997;
        Mon, 14 Dec 2026 00:20:14 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm43349397eec.18.2026.12.14.00.20.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:14 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-block@vger.kernel.org
Subject: [PATCH v3 2/2] null_blk: lock zones before closing them implicitly
Date: Mon, 14 Dec 2026 16:20:02 +0800
Message-ID: <20261214082002.2819302-3-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214082002.2819302-1-flashhhhha@gmail.com>
References: <20261214082002.2819302-1-flashhhhha@gmail.com>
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

When a zone needs an open zone resource and the open zone limit is
reached, null_check_open() calls null_close_imp_open_zone() to close an
implicitly open zone. This is done with the zone of the command locked
and with zone_res_lock held, but without locking the zone being closed,
although the zone lock protects the condition and the write pointer of
that zone. The zone can thus be closed while another command holding its
lock is changing it.

For example, a write to an implicitly open zone keeps the zone locked
while it processes the data and advances the write pointer. If the zone
is closed in the meantime, its condition becomes CLOSED and
nr_zones_closed is incremented. If the write then fills the zone, the
zone becomes FULL without nr_zones_closed being decremented, and the
count stays elevated after the zone is reset. With zone_max_active set,
writes to empty zones then fail with BLK_STS_ZONE_ACTIVE_RESOURCE.
Similar double accounting is possible when the zone is being reset,
finished, closed, or set read-only or offline. KCSAN reports this race on
zone->cond (null_close_imp_open_zone() and null_zone_mgmt() are inlined):

  BUG: KCSAN: data-race in null_check_zone_resources.isra.0 / null_process_zoned_cmd
  write to 0xffff888009a0aa84 of 4 bytes by task 144 on cpu 2:
   null_check_zone_resources.isra.0+0x2e4/0x350
   null_zone_write+0x671/0x840
   null_process_zoned_cmd+0x76/0xe50
   null_queue_rq+0x4c5/0x780
  read to 0xffff888009a0aa84 of 4 bytes by task 145 on cpu 3:
   null_process_zoned_cmd+0x1e4/0xe50
   null_queue_rq+0x4c5/0x780

Fix this by locking the zone before closing it. Since that lock may be a
mutex, and its holder may be waiting for zone_res_lock, only try to lock
it, and skip the zones that cannot be locked, as well as the zone of the
command, which is already locked. If no implicitly open zone can be
closed, fail the command with BLK_STS_ZONE_OPEN_RESOURCE, as a device may
do when it does not have enough zone resources for the commands it is
executing, instead of exceeding the open zone limit as was done when no
implicitly open zone was found. A write, or a zone open or finish
operation, that needs an open zone resource can thus now fail when all
implicitly open zones are locked by other commands.

Fixes: aa1c09cb65e2 ("null_blk: Fix locking in zoned mode")
Suggested-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
---
 drivers/block/null_blk/zoned.c | 60 +++++++++++++++++++++++++++++-----
 1 file changed, 52 insertions(+), 8 deletions(-)

diff --git a/drivers/block/null_blk/zoned.c b/drivers/block/null_blk/zoned.c
index 3d78fa01c628..17ae6bda9a3f 100644
--- a/drivers/block/null_blk/zoned.c
+++ b/drivers/block/null_blk/zoned.c
@@ -50,6 +50,33 @@ static inline void null_unlock_zone(struct nullb_device *dev,
 		mutex_unlock(&zone->mutex);
 }
 
+/*
+ * Lock and unlock a zone that null_close_imp_open_zone() may close. These
+ * functions must be used only in null_close_imp_open_zone(), which is called
+ * with the zone of the command locked and with zone_res_lock held. The holder
+ * of the zone lock may be waiting for zone_res_lock, so only try to lock the
+ * zone. For devices that are not memory backed, interrupts are already
+ * disabled by the lock of the zone of the command, so they are not enabled
+ * again on unlock. A zone locked with null_trylock_imp_open_zone() must thus
+ * be unlocked with null_unlock_imp_open_zone().
+ */
+static inline bool null_trylock_imp_open_zone(struct nullb_device *dev,
+					      struct nullb_zone *zone)
+{
+	if (!dev->memory_backed)
+		return spin_trylock(&zone->spinlock);
+	return mutex_trylock(&zone->mutex);
+}
+
+static inline void null_unlock_imp_open_zone(struct nullb_device *dev,
+					     struct nullb_zone *zone)
+{
+	if (!dev->memory_backed)
+		spin_unlock(&zone->spinlock);
+	else
+		mutex_unlock(&zone->mutex);
+}
+
 int null_init_zoned_dev(struct nullb_device *dev,
 			struct queue_limits *lim)
 {
@@ -270,7 +297,17 @@ size_t null_zone_valid_read_len(struct nullb *nullb,
 	return (zone->wp - sector) << SECTOR_SHIFT;
 }
 
-static void null_close_imp_open_zone(struct nullb_device *dev)
+/*
+ * Implicitly close an implicitly open zone to free an open zone resource for
+ * the command on @cmd_zone. This is called with @cmd_zone locked and with
+ * zone_res_lock held. The zone to close must be locked to change its
+ * condition, so zones that cannot be locked immediately are skipped. If no
+ * implicitly open zone can be closed, fail with BLK_STS_ZONE_OPEN_RESOURCE, as
+ * a device may do when it does not have enough zone resources for the commands
+ * it is executing.
+ */
+static blk_status_t null_close_imp_open_zone(struct nullb_device *dev,
+					     struct nullb_zone *cmd_zone)
 {
 	struct nullb_zone *zone;
 	unsigned int zno, i;
@@ -285,6 +322,9 @@ static void null_close_imp_open_zone(struct nullb_device *dev)
 		if (zno >= dev->nr_zones)
 			zno = dev->zone_nr_conv;
 
+		if (zone == cmd_zone || !null_trylock_imp_open_zone(dev, zone))
+			continue;
+
 		if (zone->cond == BLK_ZONE_COND_IMP_OPEN) {
 			dev->nr_zones_imp_open--;
 			if (zone->wp == zone->start) {
@@ -293,10 +333,15 @@ static void null_close_imp_open_zone(struct nullb_device *dev)
 				zone->cond = BLK_ZONE_COND_CLOSED;
 				dev->nr_zones_closed++;
 			}
+			null_unlock_imp_open_zone(dev, zone);
 			dev->imp_close_zone_no = zno;
-			return;
+			return BLK_STS_OK;
 		}
+
+		null_unlock_imp_open_zone(dev, zone);
 	}
+
+	return BLK_STS_ZONE_OPEN_RESOURCE;
 }
 
 static blk_status_t null_check_active(struct nullb_device *dev)
@@ -311,7 +356,8 @@ static blk_status_t null_check_active(struct nullb_device *dev)
 	return BLK_STS_ZONE_ACTIVE_RESOURCE;
 }
 
-static blk_status_t null_check_open(struct nullb_device *dev)
+static blk_status_t null_check_open(struct nullb_device *dev,
+				    struct nullb_zone *zone)
 {
 	if (!dev->zone_max_open)
 		return BLK_STS_OK;
@@ -319,10 +365,8 @@ static blk_status_t null_check_open(struct nullb_device *dev)
 	if (dev->nr_zones_exp_open + dev->nr_zones_imp_open < dev->zone_max_open)
 		return BLK_STS_OK;
 
-	if (dev->nr_zones_imp_open) {
-		null_close_imp_open_zone(dev);
-		return BLK_STS_OK;
-	}
+	if (dev->nr_zones_imp_open)
+		return null_close_imp_open_zone(dev, zone);
 
 	return BLK_STS_ZONE_OPEN_RESOURCE;
 }
@@ -355,7 +399,7 @@ static blk_status_t null_check_zone_resources(struct nullb_device *dev,
 			return ret;
 		fallthrough;
 	case BLK_ZONE_COND_CLOSED:
-		return null_check_open(dev);
+		return null_check_open(dev, zone);
 	default:
 		/* Should never be called for other states */
 		WARN_ON(1);
-- 
2.43.0

