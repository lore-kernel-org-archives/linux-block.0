Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815807;
	b=wLVSZgxIFbXNLUYgebOGFznl82mJkZmIsVRwV0m+2fueaT8MQJI8PSTMq5Iyo3lRPTZw
	 TI4COwKJDZVvW2DUsydB20Bs681RXGVbZ6hWaOloVuia0jlmjwPqKJmXwqlMpsU0kU4yD
	 J34VLsDKlBrzJSSowmVNU1FTvkDmQHfFJKcZGux6mo59efIABj21R36T0goLOM2SSekx8
	 FrUBkpnIGPOpLogLV+EWRNkkmBlzoGtYRdma43pwiWbvVJaia4B7qkmwYQ/2KLYfaBDwe
	 YRxuRD7cwYZ3zzbzMpxT5d7x3QcrIwYadxCqjyScbJCCrxekrCVFcxLr8bhbjAYeCpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WUKzCNlCAgAqVBjXliH3QIWVvXPQgJRqkoEj+g0jPZU=;
	b=pA9CYGnA6Owd9dwSt2DQsOk4N9PyOKroWvA2js7wLdF0XsvsW/NXQ+NQbLt4zzZIQpHt
	 v6dQGNN+WgxQvy4sekBcCLWajb2NRJzOvCT1MZLtQO/e6vopMQoZL55vof0yoSseJ752i
	 gRwNc47ZHcX0myVO7ujj0hjXju99QsduXm80OYR6AcQSUMOKRn/gH8GLgjZeg0OeRpqIf
	 m7yR9kswH+6iXLR7YkMqiGoQX9bmD6CEM0AvPQdx/n9AePc0G0Z7SWd+OtoujtYklMmAd
	 rCVNQblWKqUtx3e2UurzSHSMzwKneEClhthO3gvHeaIBnV0grhw61HKuJE30OmxX3Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maAOBJCK;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D1C606A32D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 11:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D1C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maAOBJCK
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce16907a7f3so52841a12.0
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 03:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815807; x=1797420607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WUKzCNlCAgAqVBjXliH3QIWVvXPQgJRqkoEj+g0jPZU=;
        b=maAOBJCKQl6vYatgTDBRmIEQBPViXY0P6Cv8Kw0gVg8XpaljoBkF00t+6U96NEk+RQ
         HNcEWZm3k7QKgPgX0VejitZ0Jz0CGiiyocvx8B77ZrSywCygGA/kSNIi+gdbeJBdF+QJ
         uYeIruy1LpE0vTMK1PQGIb62G1v6zaAE8c1SEBxCKLiXNL5RUOuz32/r5Wp/25CKk3P7
         G8mmM9r3qHuUz5FGzFfaoJCwIc2rfFcLLVFucZzU7EHA0LoW0XO4GhyFe/QYCsQ84feo
         3SbigaR6ax71WWXdEn9x4rWyL9D/vWZ2tMcgpNB/dGzPQcKcuPzg3ygjAMqH1ECcRwEn
         I6Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815807; x=1797420607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WUKzCNlCAgAqVBjXliH3QIWVvXPQgJRqkoEj+g0jPZU=;
        b=zrWL+oivOPf2AH7QCzfSCocBPA+4itmL1ZdW4AkDZOkXqr+/jbPmVs4+uDtSeY2rEH
         0AGcFkBjwfZDbHOufK6gQOulpWuKbmCKjp/rVAU7wmehZnPkX1uPAC4c8dZIg7H8Onj6
         KbFzXq4Eft72DIZ3+il1unCIzvObflonaQA00DAjDyMSzf9Z0HzO6RUdkAY2J7fnlosV
         /j6cixPJll10J4UF4rTQpSAWvmQALhFNjo1nLzG1Hpy5Jc5CfN1aqMrYjy/EEaZtgyQQ
         C+4LLJkemXFv9YNSm1SJTPyYnIh5uwh40eOnL1/QNrY6ZOEMRY7SuwVB5YSH7TukiiN4
         dhBQ==
X-Forwarded-Encrypted: i=1; AL+hErHkE8MqKPomtCiXXzxqgPC1+w0W+OVM4uzITSlcvYPDZ724c5Ue243MGRpTYz82ovEJNKwvB3CJX38d0A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvsgAV7tAoCBTypI35gwLzG4IHrFgjJWtuHt9v+nEjDbBRE9+5
	bL8fYPXGKGan6HKbi40lICtaqso0XEenK+IfCs4wdXnYRJRgSyWlU7m4TrQcK7EjN6S9ICym
X-Gm-Gg: AZFdTZf7I+L23Efexxgl6PJJKZm7Xtm95C0kYC61tb+IqOK4tj+2dcNKgqL4piosCIw
	5+kscOoOQp1RHVHbQtkTjordVdWlG7eY2/MQQn4P1ApM6PUIC3zlDZxggKkELVhfukV0FxgrJA+
	wZSOErE6dPTW14dcg97TG2geUtqgTJCq27RHoDHp0aiA1SKTa5fFYA9MyI9gyCoCwnhbGEkkvzg
	+xp2gszTPW5LX4ZvAU/tdXRtxOmyh86lNrOP20WEAYm5bQb1CgTDMz82voOSuhDUPp3MFuEQv2I
	cRxSGR8NfVJBdRRKub2m8XaeLmLftde3NW4SmbwWrOyfQV07gZefp9UKiImcwFG1GITpSK3lLtg
	vstL4FFsEc8SnpbrmvvvM2Wyp3LV61HuAfVGkHFBioxB6+UB/YFPgW5cMzVDj2CJQLEvomJqsnm
	vK1Jv0yoZDk4QzqtONUCNW6LurltbApQNRQ0y8zRwfhaFoGMBwuIMcPqpJ221VbIhZJzHsIwPJU
	QbEhUMArbJhBCZbsEi8nd3rN8tiF+kCFiNeO0TJBIzYkMO6uHx1I1asGvs9aMiwT1+GkuO4OLb9
	exccsONeg7Gj3DduepWiTN+ckfqXwQq21YgB0lkL1Q==
X-Received: by 2002:a05:6a00:2186:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8e4f9a7fbc2mr2455770b3a.30.1796815806712;
        Wed, 09 Dec 2026 03:30:06 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm1521173b3a.0.2026.12.09.03.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:30:06 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-block@vger.kernel.org
Subject: [PATCH 2/2] null_blk: lock zones before closing them implicitly
Date: Wed,  9 Dec 2026 19:29:45 +0800
Message-ID: <20261209112945.125012-3-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209112945.125012-1-flashhhhha@gmail.com>
References: <20261209112945.125012-1-flashhhhha@gmail.com>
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

The zone to close cannot be locked from null_check_open(): its lock is a
mutex for memory backed devices, and its holder may be waiting for
zone_res_lock. Instead, have null_check_open() return BLK_STS_AGAIN, and
have null_zone_write() and null_zone_mgmt() unlock their zone, call
null_close_imp_open_zone() and retry. null_close_imp_open_zone() now
selects an implicitly open zone with zone_res_lock held, then locks that
zone and closes it if it is still implicitly open and an open zone
resource is still needed.

Also set the condition of a zone that becomes implicitly open while
holding zone_res_lock, together with the counters, so that an implicitly
open zone can be found whenever nr_zones_imp_open is not zero. Changes
from the implicitly open condition are still made after zone_res_lock is
released, so the selected zone may no longer be implicitly open once it
is locked, in which case the caller just retries. If no implicitly open
zone can be found, fail the command with BLK_STS_ZONE_OPEN_RESOURCE
instead of exceeding the open zone limit.

Fixes: aa1c09cb65e2 ("null_blk: Fix locking in zoned mode")
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
 drivers/block/null_blk/zoned.c | 136 ++++++++++++++++++++++++---------
 1 file changed, 99 insertions(+), 37 deletions(-)

diff --git a/drivers/block/null_blk/zoned.c b/drivers/block/null_blk/zoned.c
index 1d0b04d22b0..a80fed3eaa7 100644
--- a/drivers/block/null_blk/zoned.c
+++ b/drivers/block/null_blk/zoned.c
@@ -264,35 +264,6 @@ size_t null_zone_valid_read_len(struct nullb *nullb,
 	return (zone->wp - sector) << SECTOR_SHIFT;
 }
 
-static void null_close_imp_open_zone(struct nullb_device *dev)
-{
-	struct nullb_zone *zone;
-	unsigned int zno, i;
-
-	zno = dev->imp_close_zone_no;
-	if (zno >= dev->nr_zones)
-		zno = dev->zone_nr_conv;
-
-	for (i = dev->zone_nr_conv; i < dev->nr_zones; i++) {
-		zone = &dev->zones[zno];
-		zno++;
-		if (zno >= dev->nr_zones)
-			zno = dev->zone_nr_conv;
-
-		if (zone->cond == BLK_ZONE_COND_IMP_OPEN) {
-			dev->nr_zones_imp_open--;
-			if (zone->wp == zone->start) {
-				zone->cond = BLK_ZONE_COND_EMPTY;
-			} else {
-				zone->cond = BLK_ZONE_COND_CLOSED;
-				dev->nr_zones_closed++;
-			}
-			dev->imp_close_zone_no = zno;
-			return;
-		}
-	}
-}
-
 static blk_status_t null_check_active(struct nullb_device *dev)
 {
 	if (!dev->zone_max_active)
@@ -313,10 +284,12 @@ static blk_status_t null_check_open(struct nullb_device *dev)
 	if (dev->nr_zones_exp_open + dev->nr_zones_imp_open < dev->zone_max_open)
 		return BLK_STS_OK;
 
-	if (dev->nr_zones_imp_open) {
-		null_close_imp_open_zone(dev);
-		return BLK_STS_OK;
-	}
+	/*
+	 * Closing an implicitly open zone requires locking that zone, which
+	 * cannot be done here: let the caller close it and retry.
+	 */
+	if (dev->nr_zones_imp_open)
+		return BLK_STS_AGAIN;
 
 	return BLK_STS_ZONE_OPEN_RESOURCE;
 }
@@ -326,8 +299,10 @@ static blk_status_t null_check_open(struct nullb_device *dev)
  * with the addition of max active zones support (added in the ZNS standard).
  *
  * The function determines if a zone can transition to implicit open or explicit open,
- * while maintaining the max open zone (and max active zone) limit(s). It may close an
- * implicit open zone in order to make additional zone resources available.
+ * while maintaining the max open zone (and max active zone) limit(s). If an
+ * implicit open zone must be closed to free an open zone resource, it returns
+ * BLK_STS_AGAIN: the caller must then unlock its zone, call
+ * null_close_imp_open_zone() and retry.
  *
  * ZBC states that an implicit open zone shall be closed only if there is not
  * room within the open limit. However, with the addition of an active limit,
@@ -357,6 +332,72 @@ static blk_status_t null_check_zone_resources(struct nullb_device *dev,
 	}
 }
 
+/*
+ * Implicitly close an implicitly open zone to free an open zone resource, as
+ * requested by null_check_zone_resources() returning BLK_STS_AGAIN. The
+ * condition of a zone must only be changed with the zone locked, so this must
+ * be called without any zone locked. Return true if the caller should retry,
+ * and false if no implicitly open zone could be found.
+ */
+static bool null_close_imp_open_zone(struct nullb_device *dev)
+{
+	struct nullb_zone *zone = NULL;
+	unsigned int zno, i;
+
+	spin_lock(&dev->zone_res_lock);
+
+	/* An open zone resource may have been released in the meantime. */
+	if (null_check_open(dev) != BLK_STS_AGAIN) {
+		spin_unlock(&dev->zone_res_lock);
+		return true;
+	}
+
+	zno = dev->imp_close_zone_no;
+	if (zno >= dev->nr_zones)
+		zno = dev->zone_nr_conv;
+
+	for (i = dev->zone_nr_conv; i < dev->nr_zones; i++) {
+		struct nullb_zone *z = &dev->zones[zno];
+
+		zno++;
+		if (zno >= dev->nr_zones)
+			zno = dev->zone_nr_conv;
+
+		/* The zone condition is checked again with the zone locked. */
+		if (READ_ONCE(z->cond) == BLK_ZONE_COND_IMP_OPEN) {
+			dev->imp_close_zone_no = zno;
+			zone = z;
+			break;
+		}
+	}
+
+	spin_unlock(&dev->zone_res_lock);
+
+	if (!zone)
+		return false;
+
+	null_lock_zone(dev, zone);
+	spin_lock(&dev->zone_res_lock);
+	/*
+	 * Close the zone only if it is still implicitly open and if an open
+	 * zone resource is still needed.
+	 */
+	if (zone->cond == BLK_ZONE_COND_IMP_OPEN &&
+	    null_check_open(dev) == BLK_STS_AGAIN) {
+		dev->nr_zones_imp_open--;
+		if (zone->wp == zone->start) {
+			zone->cond = BLK_ZONE_COND_EMPTY;
+		} else {
+			zone->cond = BLK_ZONE_COND_CLOSED;
+			dev->nr_zones_closed++;
+		}
+	}
+	spin_unlock(&dev->zone_res_lock);
+	null_unlock_zone(dev, zone);
+
+	return true;
+}
+
 static blk_status_t null_zone_write(struct nullb_cmd *cmd, sector_t sector,
 				    unsigned int nr_sectors, bool append)
 {
@@ -374,6 +415,7 @@ static blk_status_t null_zone_write(struct nullb_cmd *cmd, sector_t sector,
 		return null_process_cmd(cmd, REQ_OP_WRITE, sector, nr_sectors);
 	}
 
+retry:
 	null_lock_zone(dev, zone);
 
 	/*
@@ -417,10 +459,17 @@ static blk_status_t null_zone_write(struct nullb_cmd *cmd, sector_t sector,
 				dev->nr_zones_imp_open++;
 			}
 
+			/*
+			 * Change the condition with zone_res_lock held so that
+			 * null_close_imp_open_zone() can find this zone as
+			 * soon as it is counted as implicitly open.
+			 */
+			zone->cond = BLK_ZONE_COND_IMP_OPEN;
+
 			spin_unlock(&dev->zone_res_lock);
+		} else {
+			zone->cond = BLK_ZONE_COND_IMP_OPEN;
 		}
-
-		zone->cond = BLK_ZONE_COND_IMP_OPEN;
 	}
 
 	if (dev->badblocks.shift != -1) {
@@ -456,6 +505,12 @@ static blk_status_t null_zone_write(struct nullb_cmd *cmd, sector_t sector,
 unlock_zone:
 	null_unlock_zone(dev, zone);
 
+	if (ret == BLK_STS_AGAIN) {
+		if (null_close_imp_open_zone(dev))
+			goto retry;
+		ret = BLK_STS_ZONE_OPEN_RESOURCE;
+	}
+
 	return ret;
 }
 
@@ -680,6 +735,7 @@ static blk_status_t null_zone_mgmt(struct nullb_cmd *cmd, enum req_op op,
 	zone_no = null_zone_no(dev, sector);
 	zone = &dev->zones[zone_no];
 
+retry:
 	null_lock_zone(dev, zone);
 
 	if (zone->cond == BLK_ZONE_COND_READONLY ||
@@ -712,6 +768,12 @@ static blk_status_t null_zone_mgmt(struct nullb_cmd *cmd, enum req_op op,
 unlock:
 	null_unlock_zone(dev, zone);
 
+	if (ret == BLK_STS_AGAIN) {
+		if (null_close_imp_open_zone(dev))
+			goto retry;
+		ret = BLK_STS_ZONE_OPEN_RESOURCE;
+	}
+
 	return ret;
 }
 
-- 
2.43.0

