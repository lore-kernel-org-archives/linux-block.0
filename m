Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455254;
	b=FPjNI5hLoYlFEmSbV72xuvbzqyBrOZBGkAomuxTl9GKXeG9e30yKkttYtw69+FO9ccFh
	 7PyNCBeg27mx/IFdPPd6NyjRIb794pdmSf2FivKqmYVB1uQCN8oqwkDCfy1sovRP2g6qE
	 cSkhTzo24IivTqYReGoaT9a7y43iNU+ZaZhPmPWWhQJY4yZTSRUzRYne5gHqWbkw56MTZ
	 pgt7RVYpVWm2gmW48XZKJk7Zgh1nVRNySKMHpdficQ+GG8nhrTc/eGflBh5/fpfufD1MK
	 CqhoR+UzNZh/spDvLPhZJtr1j28s+0lEWdG3x4dbyXw7/jwyvKQ9/oUqbA8bCoWS/8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=haORg0hxmNS0Q5IaQtgJjIUrJAJiUFYeiEHcK0U9gyg=;
	b=Z36jgPlvVq60ZqfVVjnqkoM+r123DbShCUlpEfFpTq7Q5S0COhp688ApaDl03fOjaal1
	 U7JuO7Ml2hY3BV7svBlUeYfokyva0TNKGVkbc+NJ5C27VyeUfDynQ9flZ+BXhgn5NDuUP
	 fBYrQ1CR1B6AN5itGYmppCOb8NzlGqPpWeCFWs0sJbtXTJhMLwp2hC4nkumB8WCRTWz5O
	 +iLt+iYLw+ZRnriAnJgER++qc/ekT0qgvD388Nk/B7GMQtg0K70F4rPRdNMDiY4PIxiaH
	 6Ya7CYH/JRq/osHQ/eGnRjVYsyBlAWWQDs4FYjzYDFPLyv26W6ZapTBMJPvS4qDKMGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fyp6w7WX;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098BE606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 10:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fyp6w7WX
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8ef7387257fso217864b3a.0
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 02:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455253; x=1799060053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=haORg0hxmNS0Q5IaQtgJjIUrJAJiUFYeiEHcK0U9gyg=;
        b=Fyp6w7WXc28AaDQKPOpVTWezNJaPTVOqx7aWPgeotqVsLgMRe/sO80i7dkJk46nkkd
         NQ055sxO3WbbpT4SttsQpLru0QoxyrAkwYRX6Ff5u2MrZHjsmumoTunftLlLOR/K/kGI
         Xm3PMKe2cm4m0oIU3rpSkNFnW8U5HRX+w+QIzYAju+JToqSr937zsuCN/vFT+/t7HROp
         4SDb/j0rHZ668/kSTcw/s8AjKbtkGEhFv2Ui+fytsY5aA4J/5UHQL2plJqkPiEUkMIvv
         v9AXD9zO/VWo6KtydM7tgAnxerQj1BxUHs8hEL3SX5YoIpJNEkwlnxJ4pTpy7hnR2D1s
         hPPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455253; x=1799060053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=haORg0hxmNS0Q5IaQtgJjIUrJAJiUFYeiEHcK0U9gyg=;
        b=bL5UnqhSSYUTaToScg+EPgQD505GHCpwhGfCGwz/3eoXqSzO/EUgU3URqa5axYMFsD
         sIietW0LvoAdsIswlAwrksjbrUvEeIAlgiUoOWn/+nn/a2ApYp3+Zqw7YlKTfYJHijqT
         32rQ03tusj1m5lpTUFOOCuPT/hefQKxMWkLRiCzUxJhL7Ss5zTAmqnq24LBI0Cuqo/Ek
         2jyiufDzd+PTLQHFzWOtKYIbEipfw8CPD+SnuJatR/B3XY57uSnUZBWpEnldDpB6IfCb
         vgxi7yJRhD4uLQYkrdeHAuFKx+tbEG+ZNiDGxWBsHnp6Kb0m1sUXjF0YUGtglfxcTJbU
         RoZA==
X-Forwarded-Encrypted: i=1; AL+hErGpFeVpuOVoeRPgVWEEtsMdNfnPmEej8HYnvAZbdSIQQQBYvjE8udLSu8OysTZYo0OUitplogi5U9Ojvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHF5zQVLrWQwhVRELO0V6KjcaN0cXAPbDAKML4aBRTp8sYLSr+P
	S0GSwduEkq0NzpzmSw37vzQwHN3moCIjyM2/mQFC/KeKrr/iSDgYr1q1
X-Gm-Gg: AZFdTZfSGEhn2gS0TNPhEK0vk3UcKP39uKcrybsQ6EX/2gBYM+/2WfAW3HiL7nmyh8Q
	46RdWZw8PKR/TxcerkvwhoSiQMIv5IuGr6oPBjkrOVh/ZakAjfnHxEHUX1z1J+bH8BxfihfyjA9
	d/aaCTEVkrsahvDPjHoIsfM/Y/4JXGfWBbg+zH0n55VV3L7wvsbUANODtY7W7nWIAz6Vg1ALgzi
	coWbBykKcLbUa70uY/Owv6tRAXW7tVM4fbKXbPuoIe0hujN8YOauKwiQUtsyNxKgX+I9JZ9Fs3U
	20tFcc45tPA203u8JfoIjhtbpT8atTZ17gmSYJ5m9l2GxZ+TbJ7ECLNUawSzPi/ijb4TlQgCspf
	74supF/W3oPFRwE0+lSGuSVwcxlHaZi0H0HL/hVTWYnJbmcZiMZC7kWnzuKq/RnsN+k0z9XzWXA
	JCbluoQxN/SRL64Nyrr8dZH6zROCGDlPfXE69o75YU+ChuXaaAgJqsK750Ob7TMakGlZPHu8Wxd
	WxkWqKQqBWyBmpA8UW6Snhm70luH46NiPNGZoh/KVM6+EKSvPTK/x/BhtVaHvmIaUgZH9+M3GFj
	ybEEJZQ09X0L/0qni/qtfs3RH2I0Je3rIe+wu+pCwrdiF4PmYyR6owzMHQNJJEtlvpuy3fIcuVS
	JwoCG+pFcHUFkgMeQjuYwfJhzuBzkGmedPqsGR9V5Us5YGR8zl1vFlJ+laBmjX1jjqSu40D7HY9
	GpAHhzcBwSkLE=
X-Received: by 2002:a05:6a00:a50c:20b0:8f2:44ab:a6b1 with SMTP id d2e1a72fcca58-8f274df2a53mr19267844b3a.3.1798455253169;
        Mon, 28 Dec 2026 02:54:13 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:4867:3377:b214:9540])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm20183086b3a.22.2026.12.28.02.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:54:12 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	linux-block@vger.kernel.org
Subject: [PATCH 3/4] zloop: check the zone condition under open_zones_lock
Date: Mon, 28 Dec 2026 16:23:49 +0530
Message-ID: <20261228105350.45173-4-namsingh419@gmail.com>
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

This was found by code inspection. The first case was reproduced with 8
threads writing to, closing and resetting one zone each of a device with
max_open_zones=2, with an udelay(200) added before taking the lock in
zloop_lru_remove_open_zone() to widen the race window. It did not trigger
without the delay. The second case was not reproduced.

Check the zone condition with open_zones_lock held. This means that the
lock is now also taken for writes to open zones without a limit.

The bug was found, and the fix written and tested, with the help of an AI
coding assistant (Claude Code).

Fixes: b2a78fec344e ("zloop: add max_open_zones option")
Signed-off-by: Naman Singh <namsingh419@gmail.com>
---
 drivers/block/zloop.c | 44 ++++++++++++++++++++++++-------------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index 296253e34..afd16846f 100644
--- a/drivers/block/zloop.c
+++ b/drivers/block/zloop.c
@@ -210,24 +210,23 @@ static unsigned int rq_zone_no(struct request *rq)
 static inline void zloop_lru_rotate_open_zone(struct zloop_device *zlo,
 					      struct zloop_zone *zone)
 {
-	if (zlo->max_open_zones) {
-		spin_lock(&zlo->open_zones_lock);
+	lockdep_assert_held(&zlo->open_zones_lock);
+
+	if (zlo->max_open_zones)
 		list_move_tail(&zone->open_zone_entry,
 			       &zlo->open_zones_lru_list);
-		spin_unlock(&zlo->open_zones_lock);
-	}
 }
 
 static inline void zloop_lru_remove_open_zone(struct zloop_device *zlo,
 					      struct zloop_zone *zone)
 {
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
@@ -265,7 +264,7 @@ static bool zloop_open_closed_or_empty_zone(struct zloop_device *zlo,
 					    struct zloop_zone *zone,
 					    bool explicit)
 {
-	spin_lock(&zlo->open_zones_lock);
+	lockdep_assert_held(&zlo->open_zones_lock);
 
 	if (explicit) {
 		/*
@@ -273,7 +272,7 @@ static bool zloop_open_closed_or_empty_zone(struct zloop_device *zlo,
 		 * maximum open zones limit.
 		 */
 		if (!zloop_can_open_zone(zlo))
-			goto fail;
+			return false;
 		zone->cond = BLK_ZONE_COND_EXP_OPEN;
 	} else {
 		/*
@@ -281,7 +280,7 @@ static bool zloop_open_closed_or_empty_zone(struct zloop_device *zlo,
 		 * limit, try to close an implicitly open zone first.
 		 */
 		if (!zloop_close_imp_open_zone(zlo))
-			goto fail;
+			return false;
 		zone->cond = BLK_ZONE_COND_IMP_OPEN;
 	}
 
@@ -289,32 +288,39 @@ static bool zloop_open_closed_or_empty_zone(struct zloop_device *zlo,
 	list_add_tail(&zone->open_zone_entry,
 		      &zlo->open_zones_lru_list);
 
-	spin_unlock(&zlo->open_zones_lock);
-
 	return true;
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
+	/*
+	 * Opening another zone may implicitly close this one, with only
+	 * open_zones_lock held. So check the zone condition under this lock.
+	 */
+	spin_lock(&zlo->open_zones_lock);
+
 	switch (zone->cond) {
 	case BLK_ZONE_COND_IMP_OPEN:
 	case BLK_ZONE_COND_EXP_OPEN:
 		if (explicit)
 			zone->cond = BLK_ZONE_COND_EXP_OPEN;
 		zloop_lru_rotate_open_zone(zlo, zone);
-		return true;
+		ret = true;
+		break;
 	case BLK_ZONE_COND_EMPTY:
 	case BLK_ZONE_COND_CLOSED:
-		return zloop_open_closed_or_empty_zone(zlo, zone, explicit);
+		ret = zloop_open_closed_or_empty_zone(zlo, zone, explicit);
+		break;
 	default:
-		return false;
+		break;
 	}
+
+	spin_unlock(&zlo->open_zones_lock);
+
+	return ret;
 }
 
 static void zloop_set_zone_cond(struct zloop_device *zlo,
-- 
2.43.0

