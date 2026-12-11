Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979103;
	b=vIb7eLWZSrd9CoD0aBJ1UyTvk2zpyOnH+cukJmexBHJPeCOsoRXiC8cgV4YgsYmwQL9C
	 E9OEkF9IBoWgh18yYv/y4OCHtj8SfT82nAwE7mezioJSKvzNQGSlhxbFmjiykgpBTP4b2
	 8Vg6EGFy+7SgFJQ+rPJBKhHwbEORB6fENTvDG17l5Eh1p02HvXl/sd53uWzUOjfJKglG8
	 CLcJB5PBfWc7XkSTqDE1KlZZh0WakC/OtSvrJhy2Er1ypABXCpQGGliC8hGyRXNdG54K+
	 wUpTQmOMuABF3VSIUIDvZRiJ6KhHZ6nlhrSVNd4p1GHiei40X3vzH/r4SgFZuVu7Zug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979103;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WNG7o7N/ZBmCjU1Bfqwg6Jb6KxtwDrwGX13XMaPRwV8=;
	b=Kq6KmSiRkoogoWhitiSsyzgXRL1FgAuxuQD/Jajs8CVAmWwooTiCM/lBAuItzw3ExEKV
	 js+UlkreJbMSohlJTAvF7gM0LWep9yTpFsqEelaEKs9SV7AaX15BUQeNZT1XkGN6PFvzV
	 Ci1vOVNwdGqdadM/tPDgu0OY9rR7w5gydbhq0ELJ4zXlfoavPltFCufyeYDFzUEig45PM
	 cUVkg8apllMiAqptkS6xOJ4y/+5xTeROOtR43JsgbpA1Dg6WemiueUmfMAIC8MeiRD1d7
	 2VHxxymOJ6xhlDxn3MODxMJvFiV2GhZvhC+eOwCYY8IyzuGZrnN1BVh5Vle1v1iqT7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljNdrU+T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBEE606A68A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 08:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljNdrU+T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C05971F0093B;
	Fri, 11 Dec 2026 08:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979103;
	bh=WNG7o7N/ZBmCjU1Bfqwg6Jb6KxtwDrwGX13XMaPRwV8=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=ljNdrU+TKSOvGtv2jJOJSKjExseatHGVb+o2BGIF0b3S3hfaRNNEeahg3/YmNtsqU
	 grI64yIi88eELSMDpgT0Qr5BYpqITo1vWYa027ZpMAMWREcGdYG4R8C4rFQyfUw/L4
	 u/4D8rFlOUeJQ2PiygAqzYyxRWN/3L3RPz63dLCNWeBoE0a+1ejwKk6cJaKLsqMCaF
	 mkS5MzM56++V9AjxhZjbjfQUpSiWjSCLbGLkIwTQebcLQaV/gDEtoc71Qqh01Nwi/l
	 7M1shb09M0uCXLTgPEqH30LiWR13O4UbRnMAZNdkvmw0/fk4/D4Un7PgZPgPm9gxiI
	 bXpMOhKfF0iUw==
Message-ID: <2ba85d1c-d8cd-412c-8154-3c821f3306c5@kernel.org>
Date: Fri, 11 Dec 2026 17:51:41 +0900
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
Subject: Re: [PATCH 2/2] null_blk: lock zones before closing them implicitly
From: Damien Le Moal <dlemoal@kernel.org>
To: Yingjie Wang <flashhhhha@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Niklas Cassel <cassel@kernel.org>,
 linux-block@vger.kernel.org
References: <433a04e8-6fbb-4d5d-a273-243eb2e37222@kernel.org>
 <20261210081307.471116-1-flashhhhha@gmail.com>
 <9465519a-f852-428d-8815-e7b4cb6fe4a7@kernel.org>
 <4c159ada-21cd-4515-9865-c806dc679d50@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <4c159ada-21cd-4515-9865-c806dc679d50@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 14:55, Damien Le Moal wrote:
> On 12/11/26 14:39, Damien Le Moal wrote:
>> On 12/10/26 17:13, Yingjie Wang wrote:
>>> On 12/10/26 11:46, Damien Le Moal wrote:
>>>>> +	null_lock_zone(dev, zone);
>>>>> +	spin_lock(&dev->zone_res_lock);
>>>>> +	/*
>>>>> +	 * Close the zone only if it is still implicitly open and if an open
>>>>> +	 * zone resource is still needed.
>>>>> +	 */
>>>>> +	if (zone->cond == BLK_ZONE_COND_IMP_OPEN &&
>>>>> +	    null_check_open(dev) == BLK_STS_AGAIN) {
>>> [...]
>>>> Hmm... your commit message rightly explains the race with writes that make a
>>>> zone full. So here, if the zone became full exactly between the zone_res_unlock
>>>> and the null_lock_zone(), this will change the full zone to closed, which is
>>>> incorrect. So we need to check for the FULL condition.
>>>
>>> I think the zone->cond check above already covers this, since it is done
>>> after null_lock_zone(). With this patch, apart from device setup,
>>> zone->cond is only changed with the zone locked: in null_zone_write(), in
>>> the zone management functions called from null_zone_mgmt(), in
>>> null_set_zone_readonly_or_offline() and in null_close_imp_open_zone().
>>> A write that fills the zone sets BLK_ZONE_COND_FULL before releasing the
>>> zone lock, so if it runs in that window, the check sees FULL, the zone is
>>> left alone and the caller retries.
>>
>> I missed that. The entire second block under the zone lock is in fact a nop if
>> the zone is not implicitly open anymore. true is returned and null_zone_write()
>> or null_zone_mgmt() retries.
>>
>> That was hard to follow. The bool return is odd given the name of the function,
>> null_close_imp_open_zone(), as true seems to imply the zone was implicitly
>> closed. So to clarify, I suggest you return BLK_STS_AGAIN to force a retry,
>> BLK_STS_ZONE_OPEN_RESOURCE for the error case, and 0 (success) if the zone was
>> really closed.
>>
>> The use of this function in null_zone_mgmt() is also odd as the retry should be
>> potentially needed only for null_open_zone(). So only that function should
>> handle the retry.
>>
>> Overall, the fix is OK, but the code is now really hard to follow. Ideally, we
>> should have the retry handled inside null_check_zone_resources(). That function
>> is always called with the target zone lock and the resource lock held. So we can
>> drop these locks in there and retake them.
>>
>> Another very simple solution not messing the code so much is to actually lock
>> the zone we want to implicitely close in null_close_imp_open_zone() but with a
>> trlock() instead of the regular lock: if trylock fails, we simply return
>> BLK_STS_ZONE_OPEN_RESOURCE to signal that too many things are being attempted at
>> the same time and that there are not enough zone resources. That is inline with
>> what a real drive could do (the specs do not dictate that all operations should
>> succeed if waiting could lead to an implicitly close succeeding, a drive is free
>> to faill command immediately for lack of zone resources when it hits such
>> condition). This I think, together with a good comment, would be the less
>> invasive solution here.
> 
> Something like this completely untested solution:
> 
> diff --git a/drivers/block/null_blk/zoned.c b/drivers/block/null_blk/zoned.c
> index b271d0a88ff2..ede22f0efa37 100644
> --- a/drivers/block/null_blk/zoned.c
> +++ b/drivers/block/null_blk/zoned.c
> @@ -41,6 +41,14 @@ static inline void null_lock_zone(struct nullb_device *dev,
>                 mutex_lock(&zone->mutex);
>  }
> 
> +static inline int null_trylock_zone(struct nullb_device *dev,
> +                                   struct nullb_zone *zone)
> +{
> +       if (!dev->memory_backed)
> +               return spin_trylock_irq(&zone->spinlock);
> +       return mutex_trylock(&zone->mutex);
> +}
> +
>  static inline void null_unlock_zone(struct nullb_device *dev,
>                                     struct nullb_zone *zone)
>  {
> @@ -261,7 +269,7 @@ size_t null_zone_valid_read_len(struct nullb *nullb,
>         return (zone->wp - sector) << SECTOR_SHIFT;
>  }
> 
> -static void null_close_imp_open_zone(struct nullb_device *dev)
> +static blk_status_t null_close_imp_open_zone(struct nullb_device *dev)
>  {
>         struct nullb_zone *zone;
>         unsigned int zno, i;
> @@ -276,6 +284,9 @@ static void null_close_imp_open_zone(struct nullb_device *dev)
>                 if (zno >= dev->nr_zones)
>                         zno = dev->zone_nr_conv;
> 
> +               if (!null_trylock_zone(dev, zone)) {
> +                       return BLK_STS_ZONE_OPEN_RESOURCE;

s/return BLK_STS_ZONE_OPEN_RESOURCE/continue here. That would be better.

> +
>                 if (zone->cond == BLK_ZONE_COND_IMP_OPEN) {
>                         dev->nr_zones_imp_open--;
>                         if (zone->wp == zone->start) {
> @@ -284,10 +295,14 @@ static void null_close_imp_open_zone(struct nullb_device *dev)
>                                 zone->cond = BLK_ZONE_COND_CLOSED;
>                                 dev->nr_zones_closed++;
>                         }
> +                       null_unlock_zone(dev, zone);
>                         dev->imp_close_zone_no = zno;
> -                       return;
> +                       return BLK_STS_OK;
>                 }
> +               null_unlock_zone(dev, zone);
>         }
> +
> +       return BLK_STS_ZONE_OPEN_RESOURCE;
>  }
> 
>  static blk_status_t null_check_active(struct nullb_device *dev)
> @@ -310,10 +325,8 @@ static blk_status_t null_check_open(struct nullb_device *dev)
>         if (dev->nr_zones_exp_open + dev->nr_zones_imp_open < dev->zone_max_open)
>                 return BLK_STS_OK;
> 
> -       if (dev->nr_zones_imp_open) {
> -               null_close_imp_open_zone(dev);
> -               return BLK_STS_OK;
> -       }
> +       if (dev->nr_zones_imp_open)
> +               return null_close_imp_open_zone(dev);
> 
>         return BLK_STS_ZONE_OPEN_RESOURCE;
>  }
> 
> 


-- 
Damien Le Moal
Western Digital Research
