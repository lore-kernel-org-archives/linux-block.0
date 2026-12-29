Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510854;
	b=gjfrSeiuD/nbjk0BTYEK7jOaVq2/yItyXR7Om9cHWWjoN5tJgDAKHatIpdmURWbvXTJu
	 5McrYx7Jlaz4UhXIXWmkUgKJtRxWf1UkilsjdG8WDMUyrGPr3Vm+wLw+Hn9qYLZdBn8/M
	 Z0kmIDDpV79c3PrOU9/A9nukG0+EJsF1h32p5flLv6VTzyVw8e2uqOIJakfVdi/9j47cu
	 R6IbLoZ21MVIb1Tu+VNdFTEmbRXq1nQk8hni23ws/0IzHCrmS/dGePTMPvEHcsZsYCRH1
	 jorpP+mYICethcDHGc2O7haH6NS5RXx5UAnIMcWU1B8rK8GDNoTb8HCp6EeW2BvB+gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510854;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NVrPqyx63kzW4Ftn2CYpmKvbavhl6nSmrYcBClRh2sM=;
	b=hvF5RgOjQ5y/UMSSlklr5LYVWHiz0akAgKUTQN/Jt4pi2+ayMb6SedMalrPaqXzpF6s9
	 uOUgnmU3b+bwOozPLq+k0gVJwgJtigcV40lKa0agZWxzVatnJ5KV1oizGDCBiW/rCJvuq
	 tyeJaBWu98dFxMX2tC7DCRp+PNnB3jdudUwCQ+Q4szX1uso3yS+V+S3GjxyFqysFo0LQW
	 Q6bbkcZNz1PbFU3RTecVDXqBJEitb41mAcZE12nyAh8DDPutUBCDUHUjd7kzR/KWPPQf8
	 k1FHAn9wnJwVkGvF5X7utl9KNM4Lso1EJttNTjVJ3bVi9TIxTFWc7WtrtTNIdargOHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIeZkEgu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5A8606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 02:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIeZkEgu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 776031F000DA;
	Tue, 29 Dec 2026 02:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798510854;
	bh=NVrPqyx63kzW4Ftn2CYpmKvbavhl6nSmrYcBClRh2sM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AIeZkEguK2Q7hmVfunis4a41v0Geamd9QCGjY2lleCinwHEZq9e3cshTsE3jwt+OD
	 mTse2NaMyDGiNBQP0o4BKyrp/9Hvr4WdpiHukflb1KtVlIOxOaVrfyTJOUzhy+VMvA
	 YsYupduBcNa3KOcPpPWayze2Sr754LXt9cbaIfHYKIgpLp2ko8Nkf7U23+uAFLXOzc
	 aSVbHgHVYTSl+LNX+H/iB4TNo/7RSGKi/DJB5fGBLpghu9040VkUM/eftTvQBMXH8i
	 sCIBW4LnVka4tCM2nC2VhPwbccwmppnHUkyTZL6JUcVA8lG2QOcf8sRPlUbGEeFjYv
	 4dwjtZHCIUztw==
Message-ID: <c8ca0210-8149-4099-a526-1a197a7c7c19@kernel.org>
Date: Tue, 29 Dec 2026 11:20:49 +0900
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] zloop: check the zone condition under open_zones_lock
To: Naman Singh <namsingh419@gmail.com>
Cc: hch@lst.de, axboe@kernel.dk, linux-block@vger.kernel.org
References: <20261228105350.45173-1-namsingh419@gmail.com>
 <20261228105350.45173-4-namsingh419@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261228105350.45173-4-namsingh419@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/28/26 19:53, Naman Singh wrote:
> When the max_open_zones limit is reached, zloop_close_imp_open_zone()
> closes another zone, holding open_zones_lock but not the locks of that
> zone. zloop_lru_remove_open_zone() and zloop_do_open_zone() however check
> the condition of their zone before taking open_zones_lock. If the zone is
> implicitly closed in between:
> 
> - zloop_lru_remove_open_zone() decrements nr_open_zones for a zone that is
>   not open anymore. As the counter is unsigned, it can wrap around. From
>   then on the limit always seems to be reached, and opening or writing to
>   an empty or closed zone fails, even after a reset of all zones.
> 
> - zloop_do_open_zone() puts a closed zone back on the list of open zones,
>   or sets it to explicitly open without counting it. The next write to the
>   closed zone adds it to the list a second time, which corrupts the list.
> 
> This was found by code inspection. The first case was reproduced with 8
> threads writing to, closing and resetting one zone each of a device with
> max_open_zones=2, with an udelay(200) added before taking the lock in
> zloop_lru_remove_open_zone() to widen the race window. It did not trigger
> without the delay. The second case was not reproduced.
> 
> Check the zone condition with open_zones_lock held. This means that the
> lock is now also taken for writes to open zones without a limit.

Not great. If there is no zone open limit, there is no need to implicitly close
any zone, so we should not need to take that single big hammer at all, except
for the first write to an empty zone or the zone becomes full.

I think we really need to rework that implicit close by taking the lock of the
zone we want to close. So what about something like this (only compile tested):

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index 3af0aceca246..33370b64feca 100644
--- a/drivers/block/zloop.c
+++ b/drivers/block/zloop.c
@@ -124,7 +124,8 @@ enum zloop_zone_flags {

 /*
  * Zone descriptor.
- * Locking order: z.lock -> z.wp_lock -> zlo.open_zones_lock
+ * Locking order: z.lock -> z.wp_lock -> zlo.open_zones_lock ->
+ * z'.lock (trylock) -> * z'.wp_lock (trylock)
  */
 struct zloop_zone {
        struct list_head        open_zone_entry;
@@ -251,13 +252,34 @@ static bool zloop_close_imp_open_zone(struct zloop_device
*zlo)
        if (zloop_can_open_zone(zlo))
                return true;

+       /*
+        * We need to lock the zone we want to close. But as we already have a
+        * zone locked, be careful and only trylock the candidate zone. If that
+        * fails, we will return a zone resource error.
+        */
        list_for_each_entry(zone, &zlo->open_zones_lru_list, open_zone_entry) {
-               if (zone->cond == BLK_ZONE_COND_IMP_OPEN) {
-                       zone->cond = BLK_ZONE_COND_CLOSED;
-                       list_del_init(&zone->open_zone_entry);
-                       zlo->nr_open_zones--;
-                       return true;
+               if (!mutex_trylock(&zone->lock))
+                       continue;
+               if (zone->cond != BLK_ZONE_COND_IMP_OPEN) {
+                       mutex_unlock(&zone->lock);
+                       continue;
                }
+               if (!spin_trylock(&zone->wp_lock)) {
+                       mutex_unlock(&zone->lock);
+                       continue;
+               }
+
+               if (zone->wp == zone->start)
+                       zone->cond = BLK_ZONE_COND_EMPTY;
+               else
+                       zone->cond = BLK_ZONE_COND_CLOSED;
+
+               spin_unlock(&zone->wp_lock);
+               mutex_unlock(&zone->lock);
+
+               list_del_init(&zone->open_zone_entry);
+               zlo->nr_open_zones--;
+               return true;
        }

        return false;


-- 
Damien Le Moal
Western Digital Research
