Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555373;
	b=GH8pgpDM/PBp7PQw6IyS90lvCt5Em2edRa2IDBBJ7da9R/rtl4fDcJ4qwyvsF7YChv45
	 VuhQ4rt1/lP2hr2NFKBIZLNVn41t6qqhpYhcBrqaRDjcf8NpkM7q0Qy+oYgdxtNasOkAh
	 ctR1AnA4xAD+o/uapnnAj6OfonZNTOdCFuzfgNiKl2miBW8CBiGc+xv0OUhxPCSPVPNuT
	 VsIgUsdK3fIuWwS131N6hdqbumoJyRgTH2+rce9dzpbmaUINJgfCcBeS1w/G8KulxgBkw
	 KRSEuA7WL37vtCifJHMVNquebzHrDSd5Ld4IROODmtQmhrx3HX+wI8WwOw88xWGKGig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IFkjPsdwguNMM5yWWdXttJHUjPDiooAibfw2Pm1AUM0=;
	b=rvuK+AFNGqTfWVOrGBIQ5EdUudI57vGttz9x310jL6kgDrsthwcwjf0AA21Vf/GEQNxe
	 Cn78s2DHBrmeqNXjsOZ7jU1KyAih3cycpGYVix7XyEkoSFE9+mwyMp+spNRkGBRFLeCKg
	 sCsbMTAUd3vrKBDvGsX75i+DeKHG8seKWG6sxF/1rYg9TlXCJSEq8ovuU5ghj0ZMy9Flp
	 rmWoSIw9WQQtjV0nw6/y0sVbAZ6yn78GdAQ63+mzJxmV+SBcJGZVPsdcYveNQ/RMLe0qN
	 +A7U17cCe7Vwl/I0BCRP0ePlWEqP0nRTNajeEx+66SNflOhVEAAo7rnmSuodyzejfvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UxPhRKJ4;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B3D606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 14:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UxPhRKJ4
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f077d20b47so400853b3a.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 06:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798555372; x=1799160172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFkjPsdwguNMM5yWWdXttJHUjPDiooAibfw2Pm1AUM0=;
        b=UxPhRKJ4JagCrhvILjT81+uSeqtJ4YgEBU9s1lBFetRstU3bJj6ANCZEt+BDyW4o+e
         K/JlTCMK0w+Wp5iKxG43jAZEwB97xhwXN2VZGnAsmVOvzb5FW6gItZdmJO9QOnotpQxK
         F3iKf1y+QA9WwKo2BoExmzU+4/044t6lkP0hbrSxWSWxPWLYb9ZxCceN9j1gahfmPpeu
         rJpXdEHOb6+8uAKyqhX0nLq/taY5wgkCJs7r1iSqEvRtO0I5ULOPaCEQJVhebWvx6z4V
         o9r1H9DA1G8+b2imn/W6Dv+gI/MPrUfJ1s8SAyyLUR7WJKShLBsF/zZpGejvJFcLSusV
         H+Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798555372; x=1799160172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IFkjPsdwguNMM5yWWdXttJHUjPDiooAibfw2Pm1AUM0=;
        b=0esllC9ElSzFqAynNDe4LOHdQFxBsYOlenV8F7fXgWvXI1ybe0Bj3Pb6JXBUF3Gges
         j/hKznp1FXSp6j2mew20tYjEqRvWWHYAqPWpJp6kOGOoG9fpdiJuO+7j95Zr7n44jgDC
         t0VZV6vxtiwq9mDysPV+ylkeNY2c5NomHyMLfIkqbYWZKofWRBixIw9ENYjMIUMX4UrL
         1w2VM58LS/4AjcejEAu4/tPu8xzA82rPm7fwbI54cKgGqvMLRLa82dK6HmIsEv51axQ1
         MV1dmH2E0jUwHz8idcmRe2vjZ3M7QaD1Vo9cmCap4PdYj6bu2DuGvQf8B97Mt9R2pomM
         +GMw==
X-Forwarded-Encrypted: i=1; AL+hErEdLyPP8VeupZ+CFr9KE41CLmzQ6RoHAN4FavfgFcklD11Fakg6U3GgbI/oJkUQF0MqocycS8xOOLi7BA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGN2jPpCqw/KKVAxHwd3brZl5z1hGGVtRC14zb8nQuP33k1qlsN
	MURiVOJ8joBnMDi9mi20tVJFA7A7Q3QA8a/Ux7OPXsTUTn6IzR5SPhoM
X-Gm-Gg: AZFdTZeKrTv2NV2k8gjlIC2YEukwUMhylPMehjxmpace4Ie+cGy1QRIyDLPplE6YoEB
	L/dbC+5v6rCXmPsYX4QvTr6xYERU5vddrUGsmIaapcd0/U6S2DwcCP/ZevLzdNeEJeT+pWHFwjH
	DPqwLlKCsoALgUKkG66rKWUfP+8ARRRt+XS5YwSbz3wdHbc3Sh7j96l9vNmJQr1B8pPEac8dDqk
	kK4cHRD8xvVXDyuKkrLMH7jUIcb2AYyHaicRZVf7BSnbTkSiiyFKvQO4HbCAEGhI5TdWHW9Vxiq
	H01NXux84melr66uyAEOkdHeANhkZNLJTTldS6gW3r6F5bGaU3sioEdJwSTD4It67xMKWxgsH0G
	VCC6khyXDsrZrRFYDs5pPoFWcSEFfCcoplZdy8+FZtu6p3PwgLQb3yjLrIY1Ms9w6jiQmS7w4Zn
	u06jDUrQLcCvWhU/z6bFT5uHALiWYdPc9RW0uTOI8ECJ1FqIC6XIMZwDf+dAHJnQx4R70BFQmxa
	+/UU57WlzdyYzPux4P6jg4O1rTTkdKAQTSZ4RG8YR6pQ+c9N+ueeL8Xl31IctQyghV1p7vLYkVT
	DXqvFoOeJJZCTQW1VYdYuLyW3QyzWHpdjfpwm3nodvzSp+I/6YrqnqYZyNmQRoxvPmccSyLT2uw
	uRsoFgRYmxtX7F5P6IHAi3UYTb4B3ezbL+ZT72YEIjqgncx1zCWI+BChumD97TcByaiges5E+zX
	3wvAyb0XC+mI8=
X-Received: by 2002:a17:90b:4a01:b0:3b9:7f98:ba06 with SMTP id 98e67ed59e1d1-3bbbb47ccccmr31596081a91.3.1798555371616;
        Tue, 29 Dec 2026 06:42:51 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:c5c1:c411:7913:c997])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm27478331a91.3.2026.12.29.06.42.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:42:51 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	bvanassche@acm.org,
	linux-block@vger.kernel.org
Subject: [PATCH v2 2/4] zloop: do not clear the gfp mask of the zone files on removal
Date: Tue, 29 Dec 2026 20:12:26 +0530
Message-ID: <20261229144228.43177-3-namsingh419@gmail.com>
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

zloop_free_disk() restores the gfp mask of the page cache mapping of each
zone file from zone->old_gfp_mask. But this field is never set, and zloop
never changes the gfp mask of the mapping either. So removing a device
sets the gfp mask of its zone files to 0, and it stays like this for as
long as the inodes are in memory.

Page cache allocations for these files can then not reclaim memory. With
the zone files on tmpfs and most of the memory used by clean page cache,
writing to a zone file after removing the device fails with -ENOMEM:

  dd: page allocation failure: order:0, mode:0x40000(__GFP_COMP)

while writing the same amount of data to another file of the same file
system works.

Remove the field, and do not touch the gfp mask.

Fixes: eb0570c7df23 ("block: new zoned loop block device driver")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Naman Singh <namsingh419@gmail.com>
---
Changes in v2:
- Add the Reviewed-by tag, no code change.

 drivers/block/zloop.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index f32a0ee..23a409c 100644
--- a/drivers/block/zloop.c
+++ b/drivers/block/zloop.c
@@ -138,8 +138,6 @@ struct zloop_zone {
 	loff_t			flushed_size;
 	unsigned int		wr_se_id;
 	unsigned int		rd_se_id;
-
-	gfp_t			old_gfp_mask;
 };
 
 struct zloop_device {
@@ -1518,8 +1516,6 @@ static void zloop_free_disk(struct gendisk *disk)
 	for (i = 0; i < zlo->nr_zones; i++) {
 		struct zloop_zone *zone = &zlo->zones[i];
 
-		mapping_set_gfp_mask(zone->file->f_mapping,
-				zone->old_gfp_mask);
 		fput(zone->file);
 	}
 
