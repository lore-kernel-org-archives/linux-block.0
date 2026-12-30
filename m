Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645626;
	b=UWB8dpGgXPq+10oZWiV16cOy4nuV6fyxjzevHww1YfXjtNdHC8Xpn2LxiUFoG6+KFr6w
	 yNEe6y0drIEuQQIzCQFN0ELIJObsyOaB4sKEeU0VMV85TyAAWhXh+c2/pS/wDmU+RiIFZ
	 CtwVxnJBPmMyCU1CoEWwPTBmyiyf+06B8Rwldfn7SJY3KKN1gqOvKjTir8gPYZQnJLGqq
	 jtJYiKZwAevOIHVGNpJYwm7lr5M8p9wp12lnYBctMXKQBWGrmBJphHXu1z7pU6KF6cxNp
	 G0CrXQDpZcq7uAgHRCo77SEZlIOf9+rbFsmN7gEZUmEfR/zn3AYLrdeBSb9dj6spEpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3pE0xUTgG4wa5IC6s8cv4X3wcKZfEi83SzUdNDL4c/c=;
	b=X8Z2YfRS9G/eZ7jMH2lvs0omZPhZqFWAYC65vkVdYrXPCQQqmDvpSKqi5HEPCwg0c3Ec
	 7vm4xLdWpbaBHArjNF1MuenacJrbObbqLt4rJtN0y49El13NK7jziw6yBWOntvteChuxr
	 NnDnDGAqp2R3UqZV6j5vYtizbWCelDW7NsdUWzIzzMr5L1+3lwtYU90B9tI8fYWSCc3w5
	 gKlwtfLc9CtRGwnfJmfqb8VEGXJp9eIRvPyXNiPluE6BXddRVUBHALyNuoMi6UEsuI00S
	 o7NCbp8daLZAmd2v2wxtrRMQb0XS9xI1ia1y29B7tiozO/+uPZrhEjcf7snduq2oYKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vHJqRGhb;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACFC606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 15:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ACFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vHJqRGhb
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f732d3cfc3so11426285ad.3
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 07:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645626; x=1799250426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3pE0xUTgG4wa5IC6s8cv4X3wcKZfEi83SzUdNDL4c/c=;
        b=vHJqRGhbxDSKNi62VV1JVONSXxOv5XBUwDE391kGYXj6QmZxLNyV5VXXx09zDFoflC
         M6ZSS9ev73/ARqD4ymyudVPvrRii2ubSPA0jq2bjBSdQK0QyIgXQgG1AbP4wZJ8mqkMO
         LonJKI6oAlvaYE4AXaxulGmli19QvvGFwZWS7DnbsQFqbT98NBiwFRIpZF5V18adSZ8h
         t3JYuII+wxzB0xWpJaKMGDtutoeqIxLLCfT7TgNHx09iltRpfYg/eNjvI+JMwyHdfCaC
         d05QixsJDSsn5Jyd7Pdo2ZZQUFnAXYemp3ewR4y+GTNJSrgocvBNN+LecGr+CsvOlN3e
         t8rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645626; x=1799250426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3pE0xUTgG4wa5IC6s8cv4X3wcKZfEi83SzUdNDL4c/c=;
        b=rVAP9LTNvD89p9K0u7se7C6t/gVLOrXTWRMmel9FoYsJPyB1D/lyKW3IWpCoEzgkC9
         ndjkKnn9/itOg5vLpL1XKFfMgz75rqSFJWagLX9SsVSR5RUS6C2k7cGWz/ylPGcoS3xa
         tseAEzreTs4I/KZbG/7m4OjbQs+ydmP4xJvjWhm2WxPnFASwIGeMumxhTgn2uXwY8Pig
         bYlfaaB8x33CMVdKwVm9UpTR9kT8zb4wLGwnLqNBhzA74YCvo9z878Ydb1cFzloOBu7D
         W9QIohL+BYuFtlbJIjuRxhHsIOvivwZSRD+qvyP0TGDbk4uu9hYB62OREJVqVGKgFN/U
         CFBQ==
X-Forwarded-Encrypted: i=1; AL+hErFSuC2Vr4WaE6Z1IQ74al/dFJbAvRJUX7wmWWGu9LTjRsFO2yV1PTNVvlc1lSKUj0l2UF34ld0/HSKmAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgiB89tpzp5bhA4gF4N2ZM1l6gzjLIAz7W4jsd5DSCkLyj+ZgA
	CUYvIOvZX96qfWJQHwRgmyHJtQ15dXNjzZYMkbg8grMY3BK482BnBQHU
X-Gm-Gg: AZFdTZdmvoLMx/f9rNRgLCFYol8k5c36h5QhVXmaBHzMcrVk9R9Hag9s3gTCEBmtVWP
	EOGrasKKHoVwu5EIY5SKijpirRfuHcERkAMz+5ZnJwKPCyHHzioE8DUCi60XnoM/TM2ZhRVSMJ5
	IAEZNbVebScknHOLqb/NU061u/GZV/wVnYj3XnUmLOBLxZ2JueR01V9TpthH9do5U+QTOfHLxys
	W3KuxmIyMEY8LAmL0knQrX+I6fVxKMHvBiK6jWUPZK7Wsz59C71P3mO0oBw4m4zvbaYM6YHs1/r
	ynnnOyNQy5dqxZ/tZoWcrlHrNyirIseKAcO8wklEbOSGuzFOi8pIXzf0pM0q76zkbNeGze3SQyg
	qdAJZcwbGuS7t1AUyoyk3jsvZsveccI8D9HmvsK/WC7w+2Y8rhml4XHLle2R1IaeIsLjGED+BRL
	oLCFyX9/QB7zeQDC6WtbgZD37AtbQlznS01Nu67yHe6KHWmoKMrubA2lbs/WAbDBGG3k8Rm2yI7
	YO5h6wJ66Ighr7HrN6rccxljGmmq7CGsfrZ0MF7BxIPaRBcTUETLxzM39rmhE4eACnVgybl5G4s
	YNTQpPzUN/YFv3eHsnfvMWohYcWyJDILT+5PPFsUqr/LkD8QocpXVuGmnu860KW6pN89pnDU8N/
	zm3CVsrv+dK4P3PZ1M77wEE4IAU/aI+nl7gcrIH8+cZWiLIjPsGH0cC4KEiXSey3pkFozuQquBR
	Cw2BVd8Ef6r+k=
X-Received: by 2002:a17:902:c952:b0:2f5:8b74:47ad with SMTP id d9443c01a7336-2f7722ef803mr366885375ad.3.1798645625579;
        Wed, 30 Dec 2026 07:47:05 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:c5c1:c411:7913:c997])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529c6sm25111330b3a.24.2026.12.30.07.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:47:05 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	bvanassche@acm.org,
	linux-block@vger.kernel.org
Subject: [PATCH v3 3/5] zloop: check the zone condition under open_zones_lock
Date: Wed, 30 Dec 2026 21:16:38 +0530
Message-ID: <20261230154640.59673-4-namsingh419@gmail.com>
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

When the max_open_zones limit is reached, zloop_close_imp_open_zone()
closes another zone, holding open_zones_lock but not the locks of that
zone. zloop_lru_remove_open_zone() and zloop_do_open_zone() however check
the condition of their zone before taking open_zones_lock. If the zone is
implicitly closed in between:

- zloop_lru_remove_open_zone() decrements nr_open_zones for a zone that is
  not open anymore. As the counter is unsigned, it can wrap around. From
  then on the limit always seems to be reached, and opening or writing to
  an empty or closed zone fails, even after a reset of all zones.

- zloop_do_open_zone() puts a closed zone back on the list of open zones,
  or sets it to explicitly open without counting it. The next write to the
  closed zone adds it to the list a second time, which corrupts the list.

This is easy to trigger: with three threads that write and reset one zone
each on a device with max_open_zones=2, CONFIG_DEBUG_LIST reports within a
second

  list_add double add: new=..., prev=..., next=...

or "list_del corruption", and then the writes hang. The wrong counter was seen
with 8 threads that write to, close and reset one zone each, and with a
udelay(200) added before the lock is taken in zloop_lru_remove_open_zone().

Check the zone condition with open_zones_lock held. Without a limit, zones
are never implicitly closed. So do not take the lock and do not track the
open zones in that case.

Fixes: b2a78fec344e ("zloop: add max_open_zones option")
Signed-off-by: Naman Singh <namsingh419@gmail.com>
---
Changes in v3:
- None. The race with a write to the zone that is closed is fixed in patch 4.

Changes in v2:
- Without a limit, do not take the lock and do not track the open zones.
- Update the description: the bug can be reproduced without a delay.

 drivers/block/zloop.c | 125 ++++++++++++++++++++++--------------------
 1 file changed, 65 insertions(+), 60 deletions(-)

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index 23a409c..21abcfb 100644
--- a/drivers/block/zloop.c
+++ b/drivers/block/zloop.c
@@ -201,38 +201,25 @@ static unsigned int rq_zone_no(struct request *rq)
 	return blk_rq_pos(rq) >> zlo->zone_shift;
 }
 
-/*
- * Open an already open zone. This is mostly a no-op, except for the imp open ->
- * exp open condition change that may happen. We also move a zone at the tail of
- * the list of open zones so that if we need to
- * implicitly close one open zone, we can do so in LRU order.
- */
-static inline void zloop_lru_rotate_open_zone(struct zloop_device *zlo,
-					      struct zloop_zone *zone)
-{
-	if (zlo->max_open_zones) {
-		spin_lock(&zlo->open_zones_lock);
-		list_move_tail(&zone->open_zone_entry,
-			       &zlo->open_zones_lru_list);
-		spin_unlock(&zlo->open_zones_lock);
-	}
-}
-
 static inline void zloop_lru_remove_open_zone(struct zloop_device *zlo,
 					      struct zloop_zone *zone)
 {
+	/* Without a limit, open zones are not tracked. */
+	if (!zlo->max_open_zones)
+		return;
+
+	spin_lock(&zlo->open_zones_lock);
 	if (zone->cond == BLK_ZONE_COND_IMP_OPEN ||
 	    zone->cond == BLK_ZONE_COND_EXP_OPEN) {
-		spin_lock(&zlo->open_zones_lock);
 		list_del_init(&zone->open_zone_entry);
 		zlo->nr_open_zones--;
-		spin_unlock(&zlo->open_zones_lock);
 	}
+	spin_unlock(&zlo->open_zones_lock);
 }
 
 static inline bool zloop_can_open_zone(struct zloop_device *zlo)
 {
-	return !zlo->max_open_zones || zlo->nr_open_zones < zlo->max_open_zones;
+	return zlo->nr_open_zones < zlo->max_open_zones;
 }
 
 /*
@@ -261,60 +248,78 @@ static bool zloop_close_imp_open_zone(struct zloop_device *zlo)
 	return false;
 }
 
-static bool zloop_open_closed_or_empty_zone(struct zloop_device *zlo,
-					    struct zloop_zone *zone,
-					    bool explicit)
+/*
+ * Set the condition of a zone that can be opened, or that is open already.
+ */
+static bool zloop_set_zone_open(struct zloop_zone *zone, bool explicit)
 {
-	spin_lock(&zlo->open_zones_lock);
-
-	if (explicit) {
-		/*
-		 * Explicit open: we cannot allow this if we have reached the
-		 * maximum open zones limit.
-		 */
-		if (!zloop_can_open_zone(zlo))
-			goto fail;
-		zone->cond = BLK_ZONE_COND_EXP_OPEN;
-	} else {
-		/*
-		 * Implicit open case: if we have reached the maximum open zones
-		 * limit, try to close an implicitly open zone first.
-		 */
-		if (!zloop_close_imp_open_zone(zlo))
-			goto fail;
-		zone->cond = BLK_ZONE_COND_IMP_OPEN;
+	switch (zone->cond) {
+	case BLK_ZONE_COND_EXP_OPEN:
+		return true;
+	case BLK_ZONE_COND_IMP_OPEN:
+	case BLK_ZONE_COND_EMPTY:
+	case BLK_ZONE_COND_CLOSED:
+		zone->cond = explicit ? BLK_ZONE_COND_EXP_OPEN :
+					BLK_ZONE_COND_IMP_OPEN;
+		return true;
+	default:
+		return false;
 	}
-
-	zlo->nr_open_zones++;
-	list_add_tail(&zone->open_zone_entry,
-		      &zlo->open_zones_lru_list);
-
-	spin_unlock(&zlo->open_zones_lock);
-
-	return true;
-
-fail:
-	spin_unlock(&zlo->open_zones_lock);
-
-	return false;
 }
 
 static bool zloop_do_open_zone(struct zloop_device *zlo,
 			       struct zloop_zone *zone, bool explicit)
 {
+	bool ret = false;
+
+	if (!zlo->max_open_zones)
+		return zloop_set_zone_open(zone, explicit);
+
+	/*
+	 * Opening another zone may implicitly close this one with only
+	 * open_zones_lock held. So check the zone condition with this lock
+	 * held.
+	 */
+	spin_lock(&zlo->open_zones_lock);
+
 	switch (zone->cond) {
 	case BLK_ZONE_COND_IMP_OPEN:
 	case BLK_ZONE_COND_EXP_OPEN:
-		if (explicit)
-			zone->cond = BLK_ZONE_COND_EXP_OPEN;
-		zloop_lru_rotate_open_zone(zlo, zone);
-		return true;
+		/*
+		 * Move the zone to the tail of the list, so that zones are
+		 * implicitly closed in LRU order.
+		 */
+		list_move_tail(&zone->open_zone_entry,
+			       &zlo->open_zones_lru_list);
+		break;
 	case BLK_ZONE_COND_EMPTY:
 	case BLK_ZONE_COND_CLOSED:
-		return zloop_open_closed_or_empty_zone(zlo, zone, explicit);
+		/*
+		 * An explicit open fails if the maximum open zones limit is
+		 * reached. For an implicit open, try to close an implicitly
+		 * open zone first.
+		 */
+		if (explicit) {
+			if (!zloop_can_open_zone(zlo))
+				goto unlock;
+		} else {
+			if (!zloop_close_imp_open_zone(zlo))
+				goto unlock;
+		}
+		zlo->nr_open_zones++;
+		list_add_tail(&zone->open_zone_entry,
+			      &zlo->open_zones_lru_list);
+		break;
 	default:
-		return false;
+		goto unlock;
 	}
+
+	ret = zloop_set_zone_open(zone, explicit);
+
+unlock:
+	spin_unlock(&zlo->open_zones_lock);
+
+	return ret;
 }
 
 static void zloop_set_zone_cond(struct zloop_device *zlo,
-- 
2.43.0.windows.1

