Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941525;
	b=2jkSj4f/9P6uR2If3vPgjH9Nv+Uz2CQr23M8FqcbIivvnETiCbAiGow5b4f97GJvR56O
	 LJ4efNpiA+jWSb9MM3wKRLE1S0qtoTqJ7X2Q7FVpHewc4HorvmGbfC+I4nNpjQS7GkxFp
	 bNFeoigbTN817UMLJsdpz/4Ovs3DWgeoc/LvVdStJW+GOTf2v0zcfcBtwUiGoKE3QqlBH
	 GGy8qpk8sW3zYRTA0DKKfOWNuUrpmdB33BNGO/KYZXD2k6O6KF8kpmXIUsm9E591A6Ots
	 vSYh36hJCY6FhKCdlqGnMf2IQkA4mrCUv/b2JghD5IKzjHorHzVbPc3cPE81PE/VLSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SPc6ZqKIpshiYt+cNEZ5SgjObKpUmZv477/TJJBDLZg=;
	b=bFucvfIjXLkBmZQQxcrl0w1SWJmHCs8XAFF3gLVNqf9iMFVy5AckuoNTnCdSXPSn1tFI
	 4OQoJ9EhE/CkXCOBCJmNYd9kUZGhse5IDX4tGf6736WN+66BiHch2lnPXKOCxvRnupKXX
	 rZZByWeP3wiuJKqANIESbGzx3tnXsIl+JQK3HGyBik1D0InxIU2OCLdfo5PVwfS3q1m6Y
	 2h0BQo17LsyctCEvjX8/NKMt9raW+tKQ98GcrfubmfJzEiReHMRZaJ20nllIkydru+Lne
	 JGgO4Gp5DZIybZ0okdnSahZha80bjJd0f/M9Lx4LCJCNlq391y21dbBKtvPelo0cLJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVqjoRZE;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301B8606A339
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 12:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301B8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVqjoRZE
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so331703b3a.0
        for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 04:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941524; x=1798546324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPc6ZqKIpshiYt+cNEZ5SgjObKpUmZv477/TJJBDLZg=;
        b=SVqjoRZEiGuc39ke1vSae3oqi9z7rZ/WdnKEjUDJ3e4ENqonX+oTA7eISH71WTm4n9
         uGHryd/1DF16WcvvGLMbykxiX2rGcNE1OX7IJZXSjsybj5JW004zbHk4GQ9aCuAJKepy
         z+oV/J3aZjUTjnt5LevFwbqCs6KPrp/a7+mH5rJy2tfiXra7utnumCMVUhW7w5YFxpZB
         JU3PjfWFOw1qAuj0wofWnw5CZaSXHqQ9V/FbZnDa4TqNTN3FwMFVrQmiVlw7IClStRu5
         6dH9ufzxPyrlBvx9J1Ef0xKJJ72hkbUm/lXgi14zHttdQGcEmbtWp2n6KR3QGjiqsgtZ
         XEbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941524; x=1798546324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPc6ZqKIpshiYt+cNEZ5SgjObKpUmZv477/TJJBDLZg=;
        b=MOxuzW7QIlrt7Ji/Ly7kfDlpu4DpzIuRhAGfdV1LmPv/FeujqWbVcACrwREl7UxQtz
         OGsx+jJgug1zA031NAoN1spSNrAsGLufixTimwY+Yz0b07nL836LXXzaJNU8DCiSMNg4
         jFhXvQ7XRymXLmRjx1yuiN3k9WILb6sGpIOu2+L16MxY2iyy2TsbSVv0Kq437oxh9zBh
         eoWac0YyXszwHj1nil7YV/AZ4jFZ2f2ayFS0ZMPCWTlWN1Ch7X08DvfmQcu8fhKjKzmm
         QhTLul+rHpyQiNdvfu0TlX58qLVt3uvvsao8CoWI7UPo43HloxkR1J58S2CplRPpbMGf
         Fvtw==
X-Forwarded-Encrypted: i=1; AL+hErGcB+8goTEHmn5c6DMZjJ4biWM4Y4jZCH6Q8GhB3qQ9lULRVnn7x8+kENY56TrSzLJbC7w6EHlFNkJLrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG1MRvh7jfk83LxWVwEDct7IICwtF7UZqpJsyGRROguElUMYswv
	ltyoBPJ4VEb6NEhkEXZmGRGKXUp9edQhzOKANspqwHyvjSLYMzXR3SIc
X-Gm-Gg: AZFdTZdbd0faMXdd4r1JrcnHX7jh2WJGSlmqTvVv9ocEQeYCwUV5q3oyzzU+mqWFW4t
	xZM2vMQBwebn18gy3eIDRoyQ3zADGJTrO7gXzFtIULfp/fxP0f0CLyxKo2TQcZpfBFB/Y30RqNr
	UxPpi1ZbZfnV0F5+xLZYsnmi4uiLfMLurmcFkyLxJJq0yu9QBIRTDYMP91D10orOx/wobYCCLW0
	sWW2a4lDgjgJypFyHsBTg0tIexQeBwyxIlb2MwuSw9PIZn9MdAgHbdvRC3mZbsFCnkSP+M5QFgy
	KlDhvCgaYZ7DuhJP3pnXoM2y/5lYagqtYr8xiN1hs5IdTUfLpKCo54nyQ98Vt769pPAHRyMQMW7
	/HK60YAoUQ+A6cTXTzOwOolPTZhJBxHuakhHBQsIq9Elkfzxsai0GQMPTHJUOJqXHmVaDjGFRk+
	6jVpKLTJ6S6Y3NXglWIcbIcKZTk2BRG2BcjV1QM19VEFUzkL6FSqeYe1yKmghfHd6cGTbWrIdE8
	GwEm5Ut4ekESUNVJi5nLOzf3hCRGZGWPzRWpbXUt2fcKJTKpOOfW3f8V9JyRheJwWj8HS4PA3TP
	IdtE0YGSm54kMJKm6afdDyOA0cYkroaZf5Rc5EK3/jYIbqRSUzxTeZ0ua5wcbs7Hynd6jpi6iuI
	eXAr20ZBWPVbXbmjgyd1R
X-Received: by 2002:a05:6a00:99e:b0:8e4:c8c5:df06 with SMTP id d2e1a72fcca58-8f274d8acc2mr1734006b3a.43.1797941524422;
        Tue, 22 Dec 2026 04:12:04 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8288943b3a.52.2026.12.22.04.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:12:03 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/2] mm/swap: skip non-persistent block devices for hibernation
Date: Tue, 22 Dec 2026 20:11:46 +0800
Message-ID: <20261222121146.209419-3-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222121146.209419-1-wujianyue000@gmail.com>
References: <20261222121146.209419-1-wujianyue000@gmail.com>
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

RAM-backed block devices such as zram and brd provide a valid
struct block_device, so hibernation currently treats them as eligible
swap targets.

If a non-persistent swap device is selected automatically when resume=
is not set, or selected explicitly through resume= or
SNAPSHOT_SET_SWAP_AREA, hibernation writes the snapshot image into RAM.
The write can fail under memory pressure, or appear to succeed and power
off while losing the image on power loss.

Skip swap areas backed by bdev_non_persistent() devices in
find_first_swap() and __find_hibernation_swap_type(). Active
non-persistent swap devices such as zram remain usable as normal swap
while the hibernation image is written to a persistent block swap
device.

Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
 mm/swapfile.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 29a53951b628..0cf40c6bae93 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2300,7 +2300,8 @@ static int __find_hibernation_swap_type(dev_t device, sector_t offset)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) ||
+		    (sis->bdev && bdev_non_persistent(sis->bdev)))
 			continue;
 
 		if (device == sis->bdev->bd_dev) {
@@ -2487,7 +2488,8 @@ int find_first_swap(dev_t *device)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) ||
+		    (sis->bdev && bdev_non_persistent(sis->bdev)))
 			continue;
 		*device = sis->bdev->bd_dev;
 		spin_unlock(&swap_lock);
-- 
2.43.0

