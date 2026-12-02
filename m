Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181432;
	b=ZyvgStTTJv38I55aMNJVuiVGWeZR4BI3LiMp/iPkPHbYqqGGtSHweB4AhV7wi5skvr1m
	 yChgWajQozBMVloVuzMSaVsJ17MQbuPAVE3S9ayC6SBZW7yVeDfJ5sxaaUKGz3QN0Ypck
	 JpA5OscK8OXFIlwFvkT+Ai+OmyPRDm4T6CaHbTldI7pyc/bPnlejE/dby44alrPNZjUwz
	 FAzyRXJ6oK+mamGXoK1FjSrcCOUec894gkqOGiHYlQxCWe2A2A/qdqM9rTFMxkiXyeXq2
	 a2GktW2jnZWIzutFqaPW5JRmppfYwH6n28AYmboD3nMHiqXg5SPJDHEkt1pLAn/SNXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mZQVyr58FLeZrJT4c2eA1afU4lT521vudEi1NTFyPk4=;
	b=wi55EfcgQRuwErfTXmRjCd5BTh47rGmPJkR+2xxLZqbFTsY+khYj7E3wjws9dCQovVe0
	 q7YtqU1r5D+duf0qC1A2meKZ9sjw1e3iXsHKRx7d3DQVLwVZlX+2OY8+MKFZJmXzhakbu
	 DXmh7wLWc0s74w34Hv/mrs0KEB3KOQuj4LXGBWbcVmc7xu1khfs3jiRuhfsaXyh9+Lr/6
	 +W8DPSWXg66IKyFt0BHwYTi+xotysmQJ0neDkVAV6xpvpGeNlUexqD3zEdvvfle/nMAFK
	 1OxWvMm7SGP8j7Kz+TE6kdNc8dzuhEOSjgLw8+M5QZ0Tx9xbPzi8v0xFKP3jLAAJ7wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVpHNreN;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04203606A6A7
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 03:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04203606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVpHNreN
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5545441f8f.2
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 19:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181430; x=1796786230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mZQVyr58FLeZrJT4c2eA1afU4lT521vudEi1NTFyPk4=;
        b=QVpHNreNERjdKcsmUi1SjBA5gHZA9QjTQW46K3k7jPs+S5fpB270TmS50HzyrfNnd9
         18gTuJq0Q2aaLCpi+Z+AuoVxEbLLbG2VCwF5VCaR3nkS4Sjw8d3akFhOy2iOuvsLr/MO
         iEeDcfoxhROYwUtms74Mj7b/Hu4Q3pcJy9Ot/ZHFXH1rbiQGZDCZafX/y+ihnz2qFve8
         dJ49uT9t4MHjzFs7sXMqMQfIwhMFItnEAIzYXT2xc+e8rySjsgLTqWq9haGonHdbRicu
         AWjc66Ans1WTGuW7cpXsw8ddZ03dJdc8Z0jeMWVzl8t8WUz/3oaAbkVLn+bx86x25EWL
         ntxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181430; x=1796786230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mZQVyr58FLeZrJT4c2eA1afU4lT521vudEi1NTFyPk4=;
        b=Kc+DcYRlF0wWHiFQkgKZ0kxAvgAla+CprfCTLRARstrSzxCrKiyUL0ZNOriRqwEx48
         4u8eOi98Ln6WnGGvBl5tm31fqF5LuN03mGmwKCHfiMuPu3hNUAhBRE4SIoSspIHZp5YG
         kFGkkg9f+kWGO+cJLWpWCQjuGi3tyroC/rGAvA97+tZd6ny4Aof7P++2UKcByGfgFuov
         KQCTc5xx5MfoGHdxP7gFrf7inKcScrJVM5HXRRwBkZUnTCaPkQT2bd4PQjVVYLmGauYb
         /HUrYPR8ZZBGMj2BoT1eFZ5AKygmLyfolh1iEgMPsruLrYysYyff+hJcFueqN1LW9Cbn
         4/HA==
X-Forwarded-Encrypted: i=1; AL+hErGu2+Nut881otRBfWBXsQdj/U1YYV+IV8YcNvuL5EUYzzNwG+k79UbcTADr0xk0ukS4Z+kKY7Vj9BH36w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9qa6QrwskepxPKmGOeYc24ZYp8OCLeiZjGEA9LypbDJuaqu3y1
	BQOZu5smO0D/Jydv4NnusIS4jMyuwuTRHd+1IxhCeGBSu80lsuAlB8yB
X-Gm-Gg: AZFdTZf6izB0ZK3xGo8sYGwMHOTVBlJ/Ygsatp1144bH1VMywfAQJpk8Vki7LcPRGZr
	mrYWzB00PmpbJxlhCaABgHW6akY6F9Mgr8Hom7KE/LIAymFL1G9ihmB4WIvn5vF6DjaZUMtOwW0
	c8Kdp/Cuojnq3JCULpi6Y/zejU5LGolDaD5aHzOgyb3ULazk/Q2jH4HsEQoSbUsgGj/RaYI/ZZL
	ktz3OXm172e2wpJUn3w75jz6oxJ1zBaChHBaPn5VrRp8PHo6MGWV8RP+XgVohPLGIo68Oj6xsgB
	vegowr1Zr7xLXnlyOuLKgTYk1HiJJCxISG14ck8dnbK4dL1QzcADUOEhaliR34AXdNQihU8pmNz
	TVAt5bKKWFlP08MYMrC2fTs/ebTm0AuyBCben6IMG80NCTzOK6iAtPRWVuSWq9OIdkv0KNDYMsP
	YDPut7f1RDDEFUcvdrEI/muWryahK8zFSfhCYfhQ38W9MksIJEAUCLkbNEBZgu0uYTjmaff/H3j
	8l0qpolqiPeoPrQ+AaM9YB3lMOecGiKkVWEn8aoTWd6CA4p0sYIBNvQ9u/gwKJZLMI2hUOJimjL
	ik6DOz0YQDWFs5+A3CWQz1jJ/XYhpjDqP/sKwg==
X-Received: by 2002:a05:6000:2902:b0:4ba:e268:831a with SMTP id ffacd0b85a97d-4bae2688342mr49340793f8f.6.1796181430419;
        Tue, 01 Dec 2026 19:17:10 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:09 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Jens Axboe <axboe@kernel.dk>,
	xen-devel@lists.xenproject.org,
	linux-block@vger.kernel.org
Subject: [RFC PATCH v2 06/13] xen/blkback: Size indirect_pages for the largest page size
Date: Wed,  2 Dec 2026 03:16:27 +0000
Message-ID: <20261202031647.1690622-7-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant. MAX_INDIRECT_PAGES depends on the number of
segments that fit in an indirect frame, which depends on the guest page
size, so it cannot size the indirect_pages array in struct pending_req.

Add SEGS_PER_INDIRECT_FRAME_MIN, computed with the largest page size
(the fewest segments per frame), and MAX_INDIRECT_PAGES_MAX derived from
it, and use that for the array. Check the maximum against
BLKIF_MAX_INDIRECT_PAGES_PER_REQUEST in xen_blkif_alloc().

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/block/xen-blkback/common.h | 7 ++++++-
 drivers/block/xen-blkback/xenbus.c | 2 +-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/block/xen-blkback/common.h b/drivers/block/xen-blkback/common.h
index f5890b3f1df9..14c244aa8807 100644
--- a/drivers/block/xen-blkback/common.h
+++ b/drivers/block/xen-blkback/common.h
@@ -65,6 +65,11 @@ extern unsigned int xenblk_max_queues;
 
 #define MAX_INDIRECT_PAGES \
 	((MAX_INDIRECT_SEGMENTS + SEGS_PER_INDIRECT_FRAME - 1)/SEGS_PER_INDIRECT_FRAME)
+#define SEGS_PER_INDIRECT_FRAME_MIN	\
+	(XEN_PAGES_PER_INDIRECT_FRAME / XEN_PFN_PER_PAGE_MAX)
+#define MAX_INDIRECT_PAGES_MAX \
+	((MAX_INDIRECT_SEGMENTS + SEGS_PER_INDIRECT_FRAME_MIN - 1) / \
+	 SEGS_PER_INDIRECT_FRAME_MIN)
 #define INDIRECT_PAGES(_segs) DIV_ROUND_UP(_segs, XEN_PAGES_PER_INDIRECT_FRAME)
 
 /* Not a real protocol.  Used to generate ring structs which contain
@@ -353,7 +358,7 @@ struct pending_req {
 	struct list_head	free_list;
 	struct grant_page	*segments[MAX_INDIRECT_SEGMENTS];
 	/* Indirect descriptors */
-	struct grant_page	*indirect_pages[MAX_INDIRECT_PAGES];
+	struct grant_page	*indirect_pages[MAX_INDIRECT_PAGES_MAX];
 	struct seg_buf		seg[MAX_INDIRECT_SEGMENTS];
 	struct bio		*biolist[MAX_INDIRECT_SEGMENTS];
 	struct gnttab_unmap_grant_ref unmap[MAX_INDIRECT_SEGMENTS];
diff --git a/drivers/block/xen-blkback/xenbus.c b/drivers/block/xen-blkback/xenbus.c
index 8d0ff8fcac22..d2d51fe6081d 100644
--- a/drivers/block/xen-blkback/xenbus.c
+++ b/drivers/block/xen-blkback/xenbus.c
@@ -174,7 +174,7 @@ static struct xen_blkif *xen_blkif_alloc(domid_t domid)
 {
 	struct xen_blkif *blkif;
 
-	BUILD_BUG_ON(MAX_INDIRECT_PAGES > BLKIF_MAX_INDIRECT_PAGES_PER_REQUEST);
+	BUILD_BUG_ON(MAX_INDIRECT_PAGES_MAX > BLKIF_MAX_INDIRECT_PAGES_PER_REQUEST);
 
 	blkif = kmem_cache_zalloc(xen_blkif_cachep, GFP_KERNEL);
 	if (!blkif)
