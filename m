Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645623;
	b=wD4z1ebhIaplfO0PlE8NZDX/PhQqy3zH4razQSicghdeTQ98rYV1JpY8twqOXmctvx7r
	 Dde0165KpPAwiACvOySjRT6lzbK1TVhDAuJ6Jp0MzwmUPhZYB7AUKLwKyZrzPbBPtwYa6
	 UONMVrKpaHvu9k3QjdXy7EExb90c+QZ6xZfdIQZoUIxnoQgaKs/h9uZkqHNH84wNU2x1p
	 D5R4Ka5ZXhN8NRKMcBxSS62sF/nJlW13a3w6tVp7MXkiOZ5yDQW8RYrImAFYKvHFoqVeZ
	 NJsx7iX+TjZ8I0BnOwnw8ZTcqlLo4HUo8/I+OQETwvhhHbZPgMID4hUggTpvtlfxHWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ay08px5JdNUCO5OI1dnCongGWcKfhy/QcGZeplBK15Y=;
	b=GY36/ug5jf+QuIwgSXOUKqQbcyus4T6dQsLGB1L4C0An8gk7I3DgR8Llt3aUChebVBup
	 rwHyaI5lI0gXIzm7XJUtwcJDYetILiV4/8VD9ShzFzD4prHJWlQdZuDDO6twy2HkdwqG7
	 7EQj5WUQwsNehBgI9RX4ERYMZ9iob/U6tZ7+q2CLsEI+SpkNzFVsFYbl79/GMKgC9AhlL
	 VL79qSpWHAIamX072eo/DUejZpZsIQrgtSjDvGJmsYB4CKsQnQYqCADmyMWZNK+cJTm9k
	 8sMdBwqDN5fLCjogifWzQZAfb26Bh5u1TgldOxEzL+PtgwbLnSS022m8lxBJzIOOKoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RATSfbWs;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB58606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 15:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB58606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RATSfbWs
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce15a8f9bbeso145768a12.1
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 07:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645623; x=1799250423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ay08px5JdNUCO5OI1dnCongGWcKfhy/QcGZeplBK15Y=;
        b=RATSfbWsYjn40mE5ssuojZ8Ua1KJ9aaY6emusaQWTr2J3byuWISw5VgDICGhpVUwwG
         JmVhpuyX/YC1iUjxhYWkU/DsXAVRaI9ykHRld/jY57NUxR7+BVnNjYFu89733UGxiwOt
         JHEqDhS23Se9XiVujG0Ju59gE64dP4CSVxKOLK3SgfrJR4Z8zKqTC42CTexGvfP56GhJ
         JC0ke0xGK2yrl/CMdB2wzNwglmlfsfUepSzdl2VQvYU/q6s+UUH8/leJwq1SwQbvnf21
         d0h+TjetHa21RdXNZeTDG7DNrEUIuPudVmCFyl1FYii3fNbjtpFbPaTJzBK8dfBWDD3I
         N+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645623; x=1799250423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ay08px5JdNUCO5OI1dnCongGWcKfhy/QcGZeplBK15Y=;
        b=PcqepY7u7J7kbrpP+44+tGGOQD/oLpHntEm5p1ObKWpsmOh5IHYrVxLI5Hly7vrVxw
         h//fskd4Lxgpea9qMZtwKrQk8bR/gaJYl0y9KteM12vcbrjnSfmXCGphD0RLCgWFbpSH
         EOB9s7v+DCM6Bc+oRjd1g8zmKAQGOPQ1aqBEqgKNRz6adukRC11+Hzy1wKWMyvlNsrRN
         ci6ssoET3AoVgWahxIiRsjwIKCEHgLsXBCFleP+FsGIYOToSXysooSQzcyx4wXUc3wUD
         YUshU6hOC2iQ8ELzinGohwNHjV7vnKwEjA3ydIxba5AO/nHbq6iEU6XX3m51+3fldELL
         1TIw==
X-Forwarded-Encrypted: i=1; AL+hErFsmu8QcIM5KVd/mYNvFHQKBgw3bNLhA1KB/ehcIXQ1t6CtgM2xLzss7XJM9pN9IiW9lAhWESIdN/09Hw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHyqiIZQcLk0DD3kwYXycu50nbLSqGF91mGsiN4L7Ji/+PI2wSo
	4b3X49SUZKO4+ql7BVMDBa73tTO690CmKrLJ28VuGfqmdlxX69VP70r5
X-Gm-Gg: AZFdTZftPS0VgItQqWumDn5lQCyG7X9dfgDRDXug3sPuzuSXyvJh1ZUHi3ncUAKIlXj
	jrGbh+1esNVbRgJ6+QsThb6vYySH62WXh1gO4vl3/8npKmbFbptXx0Gdx4AbFwqJROMIEEZCmYu
	GuSbyoUlM9ga2yYkVtSMA6sNmJrIDZka1ftDDj32WuudWIa5BpCkRk/gh85tuEotW+fH2jOD3Hd
	eH2WfyE9+Qk5ovy1Kv+Lfy9VPraoWmhF9mc/Q3CICSnpADgdKcHDej5RS1Ud1S69/wUjGtURt0H
	hy641lMayk8Ic46JfhKnuxR9eyyAte04RklWWHr/6rgMg1MPNNye68dxlXad9JvCvlYnmjQje/q
	BqNGNpvDx3YPp2wlRJqnIUlAYKYHW/jI8KtwemGPzoS9zsgS8iTaEWz/Bld4Xz+Sr/7kuulGjMp
	U+pz6UKq22f+TNO7M/j+EkI1lQ91Ri9ASkzsU81OudIeIGE6s0Y4m7GqDCoU4yt0F9VhYezWF/O
	EnRGW5BL9Bo7ISyyIsoHHc93p6H1kCT5cSinEcxrO0jOLzru+9MMzi5vOn2+Oa5KWzxD69Kf7od
	ug7W7BB6bvEEHcoUbWeTpyrOqNAt/qh4BBC6904vnl7frAx1ZIqBP8by8D59Ly0t8jRBAijHFw8
	W+KU5EzU3k5p5vLeS4wr7iPC6vnYfdeUMURtFzDrdK2EUfG8V1qBu2ac093TBsMgqu+vEnluZgt
	KoQWFYC3XL3WU=
X-Received: by 2002:a05:6a00:c1d3:10b0:8e9:3457:4b33 with SMTP id d2e1a72fcca58-8f274c09ba1mr26251291b3a.1.1798645622647;
        Wed, 30 Dec 2026 07:47:02 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:c5c1:c411:7913:c997])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529c6sm25111330b3a.24.2026.12.30.07.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:47:02 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	bvanassche@acm.org,
	linux-block@vger.kernel.org
Subject: [PATCH v3 2/5] zloop: do not clear the gfp mask of the zone files on removal
Date: Wed, 30 Dec 2026 21:16:37 +0530
Message-ID: <20261230154640.59673-3-namsingh419@gmail.com>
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
Changes in v3:
- None.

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
 
-- 
2.43.0.windows.1

