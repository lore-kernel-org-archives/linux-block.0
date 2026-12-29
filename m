Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555376;
	b=CeRWTacnuOENTCx8dV2Q8BDhIf7xbCBjKs/yQQK9OGpVb6H61G2NPypbXSVT3iHD1mUy
	 Faz86hFE9WcSvPE8K4vrSyUaUalrXNeDNI8WCa6lK6LT8onK4BHwBWPk5JkvRr15r8GyQ
	 lJugBCgdB1lPmMEpTGHwtXLwO4MIlsndKliIyUua6y0vN0YUjQ51+dmIQn5dvjUzrqv12
	 J2haTpb/8MmzyRrNTzkrYWBhpb2AeZHIAxlN+JxKa/EqnhZxG/kcuLsow0SXN7P64F3SA
	 TfDmvi6JWdn8FzHclg0yFqxwz8eOneoLvLFNIhFUaqRiN2MoE2hsP1XBRZ/FSjEwFnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IwSyJ01dK2H0gSTBYYLi5XCKAsD+gz77YwIZFKzS0kA=;
	b=y36O0hmpIEXq9RBild9ca9mdwGzULqYpFgf6qXIZNWU19OZEtjwvnBOfHqhrwkbabpqp
	 wOpIdMlxzmwkOm5qJO+FqIdRVKvENm9KfYtO7OgPJGVdZj088Z9Ut793gJ3/fpoLVC92j
	 Z7KwIkhma0YTzY5fVYO5smTE6EGkurgCkAOVKes1NXxsjUOClkfw3TSEsrFF1xfZz0apZ
	 xgFj2oGxH8wcVg46j5JpepYEu6KynCcVXUtgKXXxM3BUB1rR+cFNBYs3Xp8lCsAgjfwfZ
	 oqUFuFEcQ995StAtGINtgd7CS/X3bg1ZorYy8A3yXqLnPPtZ9T5OGoY63jLtBIEXyjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X69f/Lrs";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A34606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 14:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X69f/Lrs
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb6841cc91so1004873a91.3
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 06:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798555375; x=1799160175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwSyJ01dK2H0gSTBYYLi5XCKAsD+gz77YwIZFKzS0kA=;
        b=X69f/LrszC3A8APWypazFLEa2lN7rXMZlFbJ9ckDd49UCX+BX3dd9USNG+J3Zd9U3y
         PrUvL4ifTjkkyyzFBZsevFJONrse8Qgmg9d+1DuJ0KyCxicpp3Oq6k1riW9c3Mrx9zDe
         EoB8k+Xo0aCDlab38Pkt6SB1EvpiRUTrZH3edvIUbyFj+HTh5fqOrBiH00iO/lbfcOYW
         a6nF9Fc0rWQ9RJdmx2G3J+IXB5wbZOPWO/km+yDlTpYThpuf5b+G82lHO9DRX4XTwFG1
         xCUZxHoEDeBXrvivZ0KD1dB1YEyc+fIaczaTC5vPzMOZ3trfSQqfuJD08YAolaLM7FjN
         0OCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798555375; x=1799160175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IwSyJ01dK2H0gSTBYYLi5XCKAsD+gz77YwIZFKzS0kA=;
        b=hP1S5/cyVz3WIsiEc6fc6yEM2U0OCgLnvzkQK6LgJD4Jnc/dTSmV5JiaoYs4bge+F3
         l829fYZUKM5erLXVS3KfVnPo9Xn0gRBs9PTkxu+B3aqV8Bl7S/+GZ48cs0kmH9XNcUtr
         zrO/Ea5RTB0vGgnCKC5RlJidJnawuVsPVpZRb29zivDZ/e+mYVhZfeIOaisdCQW2mmP6
         Ilj+Cicx+IayJRZo5r92fDkWcQkIL4uE8fLH//dnLfjCsqsOEiSvDoMmXwRD8w5OYGZs
         u5tCemkC5q4CkSTy4yN14d2r3HjEZ0NJ3e7p6Eooofi2SSbtdyOtu7LYDCds+DVvuQtX
         Jewg==
X-Forwarded-Encrypted: i=1; AL+hErGa4lxgi5PywQ2bSbtpOdGpQDpmNBPLOwnbWoJqFh4uNgA67MMIRG0hXjGizC4xM3k/CPN3j0Lr3oPBBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMov0GlGrrpd7HUHDUCOSZNR+oUpZ1C89mbfaSwKBknpQCstoJ
	V/qaZDhsbobcP+QVUI+42jYdp34j4xx1Svr/7ddD0OtM2pHV/Dyb39aS
X-Gm-Gg: AZFdTZfWPa0Xzj1BOny6R4MI3n3vXNMRwXXeXuAU2PxXizFwlACXHvBlOXBsa9vMBka
	LkAI+cgusVAmbiE8rkQB2cg4BzJYcHG7IRkD9xZy5bZt9vQe/yH41DpWW0WmT4j3Nlc8Il8Yohg
	HfSGnr+Apd10YZCGi7mZ86aPQ3EQMcdsncv57Ikxryr8Eo+dq7BTSg1OhmoZQG3ahhJrMjwSLSA
	yy+zr76CxWdYEXJdH7175e/P6QOTTucl4LQfYQ8JDbep3DKJYQAk3I5VtqAOkN/GYunyuqEx/p0
	qfxEZ3kA30DebdkJ+6rJMvd1JrYlHwLvX9ywlR+1z07BMGkolU5U4jHx3zKFEvT4RD9itf6AhVS
	XhIMPIbPoi0vszdQRCqqB+hl4u1qGCU6YIq64GhMneySwCDmgfpeyjL+7RBdWgCn+z2xt/3W/j+
	dy8asvfWH6jNH1zXPfooUtoVV4S0QWnuM4U0L/Od1fTKxTBpTybj8NCqznl7lYtaKHJujZxF5GK
	IlDedUYw9QL1UxXmzoTDyFxuv6NUTKhhP7tYKNslgPV5QEbzqaJTxY6kkpBdXvXkMLjaTZrAD1e
	9vz2Vn81MbOrrYWuH3ArN0/rOzhZN9CrBC6b486q6a29GhNX0DrTYJ3JtiyXDJT6B32G+c0NQZf
	qm6nilphqRjAFGbBsjFxLoe48M4fk62jtrkNFGrPlTwSy1uUku+pwer7+mCQAupIqOCIZNWSDDo
	RrKvUDx+5tUeI=
X-Received: by 2002:a17:90b:2745:b0:3bb:f37d:efec with SMTP id 98e67ed59e1d1-3bbf37df3f3mr24435869a91.0.1798555375144;
        Tue, 29 Dec 2026 06:42:55 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:c5c1:c411:7913:c997])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm27478331a91.3.2026.12.29.06.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:42:54 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	bvanassche@acm.org,
	linux-block@vger.kernel.org
Subject: [PATCH v2 3/4] zloop: check the zone condition under open_zones_lock
Date: Tue, 29 Dec 2026 20:12:27 +0530
Message-ID: <20261229144228.43177-4-namsingh419@gmail.com>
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

or "list_del corruption", and then the writes hang. The wrong counter was
seen with 8 threads that write to, close and reset one zone each, and with
a udelay(200) added before the lock is taken in
zloop_lru_remove_open_zone().

Check the zone condition with open_zones_lock held. Without a limit, zones
are never implicitly closed. So do not take the lock and do not track the
open zones in that case.

Fixes: b2a78fec344e ("zloop: add max_open_zones option")
Signed-off-by: Naman Singh <namsingh419@gmail.com>
---
Changes in v2:
- Without a limit, do not take the lock and do not track the open zones.
- Update the description: the bug can be reproduced without a delay.

I also tested the proposal to use mutex_trylock() on the zone to close, and
to return an error if that fails. As the zone lock is held while a write is
submitted, the trylock fails very often. With 8 threads that write to one
zone each and max_open_zones=2, more than 95 % of the write attempts failed
with EIO. With 3 threads it was more than 85 %. So this patch only uses
open_zones_lock.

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
