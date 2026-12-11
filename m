Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988357;
	b=ExrUQY7UtXDgeYv7gePSvPCa5Xt2xSUdw73FUihbmn7tIRQvX3aOLtKaegN7nxwbMQS+
	 WkD+Ijjle8I5+HdQbBDaFPFiL57TnJwOusAOub/9Ei1QD8FkVyw/Ogd5K8feYa/QuH8pc
	 r+yWDVez4r48b4xDj1+qd2VA6mrNLI3uyaKMHBCJ5BWZb0XwfPz7TytkF0qXa9Rl3nk48
	 pHlHtGRQ4JSCBxSL/BzJq+qMEVhrFtPqCxSy50nvdlH8pDThJVBmVfjop0FcX2LKnAAw0
	 9Kmp+sydR6KpoWoNkTam0O50zZUNYzry+RWul00V29qSUF/NmblbF74zRv4/nhzkBEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zxwZrO5QrHhrE4CHo3ELV4tit978hxria7EqBnD/j0M=;
	b=f0hdCZeDNg3ttRZp6rPiBHCnEu2HDL1TqNxJ6zmM0e+9lOIcxYgHiDYj8+xmGg8NP3AE
	 QqB8jK0EwhipQM9nCpUcl7sH24WBBAhFqhbAELV/JJdv0DOpTrwjByxKPrZzVnmBFBLDo
	 QGk/SdOQiJdc/K3bpByVYbNAYWulcgl3CY3k4pTqoJeFIIOPDstYvxUiKI4426iJzKUu3
	 4pPxZS/3Iq3XA22TifsRerdKby3MkJCop9JMJZhliqZKg73dsLrJN4nBsskOJSSXHKCVk
	 Q9oZ9sIKEHWpLU6bmCwghi3Ar4H8d/6cWaznJreKAl+rhczTRJ1KZq0nMKHbA5Mxibw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOJ13S8S;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B2C606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 11:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOJ13S8S
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f45440bab6so2076805ad.0
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 03:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988356; x=1797593156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zxwZrO5QrHhrE4CHo3ELV4tit978hxria7EqBnD/j0M=;
        b=UOJ13S8StZX8mcypnVVyPuH2U40pxrrCMFltZ1hiLXh4evZMa4OZuKzODedzSZ2YIY
         s9nZiEyxZNcXARI3BsHXYrozx99Wpcn0gJscn9MpXjXi0wytjwRTLk+3K+P5vDr2ScrW
         zfM4kkrvS/hK5KQRX686qgIDSXJfdr6X0GSG6n6GWf9AGPedBrvkJzpb6eU/ntFEaXT0
         RMpcHujB2lGxhPcjZnLCnPFdaL6/cGN4G0IRjfTJ6lnpY34WZ0MkZw80nruiLHWIEXvO
         FqXukOr4jKvhFnXV/s9F46BC6iHVYeWrgSPOEjZ2KeMqDcfx1T8eWNHV4g6LIHjMZ0FC
         EbQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988356; x=1797593156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zxwZrO5QrHhrE4CHo3ELV4tit978hxria7EqBnD/j0M=;
        b=bRo0xpqGEreEKoZPDIJTypPwdV1DuzJ/8WD+WW8aV7Uu1YM0OkAP7D3SmVbV/Z67GY
         YjT29S2bTTSlC6z7Tt568bfi8Z5tO6vn0Fn0JS2H5d4cThaszxQVBOBXCO2sCtAWt9GO
         yMdW8VsZKOjh1bjvU2z94/As2IAtFUuW8k5qhr9Tpdo1y+s0KtTjpwlzNB9aJDhCpYin
         lqe+KPtoHrs1thIhv9rNHEnkHhctBAevBobqjnMko1UMBrPa3NapEqBSXHAs9GP3yNHJ
         u2Y2BNCztyo+0eRjOca140NAnXebJuNSUR7kiwp7UXLwel1jqCpX4iDZ40m9D4PamW5P
         kcPA==
X-Forwarded-Encrypted: i=1; AL+hErHQix8N1qJ477UX5j9ZtLFdhRjxere11iGzTNydJe9YNtSBYxWWXchYvFG+DT6mCDz9ikrYWPN3Hl0CQw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ViDcgBnYhg21sp8pSwn2HdnUlnvje3Q565ajosiHaJKcomtzQ
	wflwz/h8odH6GktZXBYjzhGLnau0qDNsVmRXgbMphnGvp95fc4EaWA1J
X-Gm-Gg: AZFdTZdEvbutBDm6aYHWtHKYOurNIMt/bf4nqhR6ONjkvk0mUKLt4GMOi5+09RLm83z
	GywX+joQFZY/zrp6m0Ftz1Ix+dyxlR+4CN4tWgIaX6Dce+6A+LMXvToLetcoB2M093bckRmAGLC
	ocZmapsd0qOhGb4BVYhGVMvDKKkrIgBJKmQZ0s8J6N5MrPCyDCPhynlo6mD1lyGDOqkWCgwF95t
	S7/cGuU6KZ34CVTes/slDxqcH0OMWbVeFVEvZo7gxWRcNwevv7eXLokCD3HylAmdYqT4BGRu7Rv
	Ll8OX76Q1c5mqkedBbrl/bTk0PkMBqGovsDFwNQGbVP/j2MfBOfQHc7LkNkIwBK3j05NgkN450i
	uWm9m+nuGMga1u/FN0ODU+18C+U39cPjexgnGrsM4hCM+yZ598m10xZpKuevuohUZnwGJuTvKLZ
	cf+rpq7qv5xj5Y4jk6IbjGGTZ1KukGQMBimeXWekPNJ5k1SOIDjfAY1PzXbRS7na97lp2ajGZi9
	bTtmJRHRQu3eCpsoZsasJ9SbX+kc8SDM3wsWv32LKHMFLGk4VR/fLuV4wL+MrDTPR627e1yUgYw
	FWM3FQbSScOdDchKPOBLUSD2tgkLLNEMyiquD8Od
X-Received: by 2002:a05:6a20:c903:b0:3e2:86b6:9bed with SMTP id adf61e73a8af0-41f336d172emr2482522637.57.1796988356502;
        Fri, 11 Dec 2026 03:25:56 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c708d7sm1313031a12.12.2026.12.11.03.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:25:56 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-block@vger.kernel.org
Subject: [PATCH v2 2/2] null_blk: lock zones before closing them implicitly
Date: Fri, 11 Dec 2026 19:25:45 +0800
Message-ID: <20261211112545.962922-3-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211112545.962922-1-flashhhhha@gmail.com>
References: <20261211112545.962922-1-flashhhhha@gmail.com>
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
---
 drivers/block/null_blk/zoned.c | 56 +++++++++++++++++++++++++++++-----
 1 file changed, 48 insertions(+), 8 deletions(-)

diff --git a/drivers/block/null_blk/zoned.c b/drivers/block/null_blk/zoned.c
index 3d78fa01c62..827f7680b9f 100644
--- a/drivers/block/null_blk/zoned.c
+++ b/drivers/block/null_blk/zoned.c
@@ -50,6 +50,29 @@ static inline void null_unlock_zone(struct nullb_device *dev,
 		mutex_unlock(&zone->mutex);
 }
 
+/*
+ * Lock a zone while the zone of a command is locked and zone_res_lock is held.
+ * The holder of the zone lock may be waiting for zone_res_lock, so only try to
+ * lock the zone. For devices that are not memory backed, interrupts are
+ * already disabled by the lock of the zone of the command.
+ */
+static inline bool null_trylock_other_zone(struct nullb_device *dev,
+					   struct nullb_zone *zone)
+{
+	if (!dev->memory_backed)
+		return spin_trylock(&zone->spinlock);
+	return mutex_trylock(&zone->mutex);
+}
+
+static inline void null_unlock_other_zone(struct nullb_device *dev,
+					  struct nullb_zone *zone)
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
@@ -270,7 +293,17 @@ size_t null_zone_valid_read_len(struct nullb *nullb,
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
@@ -285,6 +318,9 @@ static void null_close_imp_open_zone(struct nullb_device *dev)
 		if (zno >= dev->nr_zones)
 			zno = dev->zone_nr_conv;
 
+		if (zone == cmd_zone || !null_trylock_other_zone(dev, zone))
+			continue;
+
 		if (zone->cond == BLK_ZONE_COND_IMP_OPEN) {
 			dev->nr_zones_imp_open--;
 			if (zone->wp == zone->start) {
@@ -293,10 +329,15 @@ static void null_close_imp_open_zone(struct nullb_device *dev)
 				zone->cond = BLK_ZONE_COND_CLOSED;
 				dev->nr_zones_closed++;
 			}
+			null_unlock_other_zone(dev, zone);
 			dev->imp_close_zone_no = zno;
-			return;
+			return BLK_STS_OK;
 		}
+
+		null_unlock_other_zone(dev, zone);
 	}
+
+	return BLK_STS_ZONE_OPEN_RESOURCE;
 }
 
 static blk_status_t null_check_active(struct nullb_device *dev)
@@ -311,7 +352,8 @@ static blk_status_t null_check_active(struct nullb_device *dev)
 	return BLK_STS_ZONE_ACTIVE_RESOURCE;
 }
 
-static blk_status_t null_check_open(struct nullb_device *dev)
+static blk_status_t null_check_open(struct nullb_device *dev,
+				    struct nullb_zone *zone)
 {
 	if (!dev->zone_max_open)
 		return BLK_STS_OK;
@@ -319,10 +361,8 @@ static blk_status_t null_check_open(struct nullb_device *dev)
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
@@ -355,7 +395,7 @@ static blk_status_t null_check_zone_resources(struct nullb_device *dev,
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

