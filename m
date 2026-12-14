Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797224460;
	b=OnSAFN671Kxqw6L/ommftNI0FzOYk3LRcSlnwUrC1/tGGtu2aoX+ZLtMgFR5LqBVzi7l
	 bPeUkejIZaxdqje2cQRTbidTxveQQ9LvnDM2yD9V3ZwY6Suq1NrrVxxa5cUJb25Aqhcnx
	 pa8xNQr8ZhFVBQyrtKyhOLMkz4iZ6drVrm3B5k94qakMzJPYGM7gUjfUNuGDtQX4hd6Qa
	 QrnTHyg/VYKhnWKJGJzI9E+ZjFNhsrtYIIvmEw5+YIPpsBON11peN1bRnzCKMFiIOMWVo
	 HeKwcx8OrCstAqnLuKoZOmD9UoAkzKmTdMlwCSmpvGvdDGSAyHGWy7zXj1FM3MtFjRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224460;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=44pVW8NsNoG4wjH9xz+x42OBd0mZA2T/03t2pBp2t28=;
	b=vGCew+PBl70ZyN2epmRD+sMm6iRKjHIDypclHDpFX+yB0kSn2ce4N4NUnMGYmISFS/y1
	 bPoGjrVW0tg2prtaBn+TAw1rEc8RjkubKLPYNEwBgZGaVUl72iXC80tWHZVQomiIxMg0b
	 S6ArKXmeQtGAUvazkzoPkba0aMYe/L5VI0/Mt/++82kz+uLyaXfwOJ+jWNgD9Jdrv7YMy
	 7eFboIgqOO1Lmy7/neeUB1JcU4rNTY8gT44skUxzrV1JyfbgzxPApiAseaIleuPWI7RCe
	 zZefF/b5AB053rG0JYqyFAo7lODS8ZwQJZWk+MhOc7s8sbLRoSrm7j1lKgeoFskw2PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fN0fATLg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D62606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 05:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fN0fATLg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6F81F00936;
	Mon, 14 Dec 2026 05:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224460;
	bh=44pVW8NsNoG4wjH9xz+x42OBd0mZA2T/03t2pBp2t28=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fN0fATLgkJ9rQB2aMz6auFL51YKOf1ThYw+BHKE57Xy81ODY6TpRllAqpEajcXX+6
	 0YumzNZXYktYackdFBXB94g+SITRa9tt372Q+a/Jw1ji3mLyeq17QUA/sWsgNK9dCt
	 hEqlRLGHM47vX5pnDy6CCkk6T+7QoP7N8BA+PX6donpNS4JG0D7umcRIlHbfAwa/Md
	 luBcH8xeXVOr3kNQgkMXpmAiXa+Uu6JHsmHmnSp2KrveGjNE0dQ2/I34JNrjOGj2Jb
	 ZZ0jMYyoOvPGPTq9FAphi2h7H8t0Kvrd7QcRalhS9lEbeZkyC47jHISqOm6LdM8bue
	 C2dvRE0MPdZxA==
Message-ID: <79eb51b4-9800-4856-9b7a-0faebfa4fd47@kernel.org>
Date: Mon, 14 Dec 2026 14:00:58 +0900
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
Subject: Re: [PATCH v2 2/2] null_blk: lock zones before closing them
 implicitly
To: Yingjie Wang <flashhhhha@gmail.com>, Jens Axboe <axboe@kernel.dk>
Cc: Niklas Cassel <cassel@kernel.org>, linux-block@vger.kernel.org
References: <20261211112545.962922-1-flashhhhha@gmail.com>
 <20261211112545.962922-3-flashhhhha@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211112545.962922-3-flashhhhha@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 20:25, Yingjie Wang wrote:
> When a zone needs an open zone resource and the open zone limit is
> reached, null_check_open() calls null_close_imp_open_zone() to close an
> implicitly open zone. This is done with the zone of the command locked
> and with zone_res_lock held, but without locking the zone being closed,
> although the zone lock protects the condition and the write pointer of
> that zone. The zone can thus be closed while another command holding its
> lock is changing it.
> 
> For example, a write to an implicitly open zone keeps the zone locked
> while it processes the data and advances the write pointer. If the zone
> is closed in the meantime, its condition becomes CLOSED and
> nr_zones_closed is incremented. If the write then fills the zone, the
> zone becomes FULL without nr_zones_closed being decremented, and the
> count stays elevated after the zone is reset. With zone_max_active set,
> writes to empty zones then fail with BLK_STS_ZONE_ACTIVE_RESOURCE.
> Similar double accounting is possible when the zone is being reset,
> finished, closed, or set read-only or offline. KCSAN reports this race on
> zone->cond (null_close_imp_open_zone() and null_zone_mgmt() are inlined):
> 
>   BUG: KCSAN: data-race in null_check_zone_resources.isra.0 / null_process_zoned_cmd
>   write to 0xffff888009a0aa84 of 4 bytes by task 144 on cpu 2:
>    null_check_zone_resources.isra.0+0x2e4/0x350
>    null_zone_write+0x671/0x840
>    null_process_zoned_cmd+0x76/0xe50
>    null_queue_rq+0x4c5/0x780
>   read to 0xffff888009a0aa84 of 4 bytes by task 145 on cpu 3:
>    null_process_zoned_cmd+0x1e4/0xe50
>    null_queue_rq+0x4c5/0x780
> 
> Fix this by locking the zone before closing it. Since that lock may be a
> mutex, and its holder may be waiting for zone_res_lock, only try to lock
> it, and skip the zones that cannot be locked, as well as the zone of the
> command, which is already locked. If no implicitly open zone can be
> closed, fail the command with BLK_STS_ZONE_OPEN_RESOURCE, as a device may
> do when it does not have enough zone resources for the commands it is
> executing, instead of exceeding the open zone limit as was done when no
> implicitly open zone was found. A write, or a zone open or finish
> operation, that needs an open zone resource can thus now fail when all
> implicitly open zones are locked by other commands.
> 
> Fixes: aa1c09cb65e2 ("null_blk: Fix locking in zoned mode")
> Suggested-by: Damien Le Moal <dlemoal@kernel.org>
> Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
> ---
>  drivers/block/null_blk/zoned.c | 56 +++++++++++++++++++++++++++++-----
>  1 file changed, 48 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/block/null_blk/zoned.c b/drivers/block/null_blk/zoned.c
> index 3d78fa01c62..827f7680b9f 100644
> --- a/drivers/block/null_blk/zoned.c
> +++ b/drivers/block/null_blk/zoned.c
> @@ -50,6 +50,29 @@ static inline void null_unlock_zone(struct nullb_device *dev,
>  		mutex_unlock(&zone->mutex);
>  }
>  
> +/*
> + * Lock a zone while the zone of a command is locked and zone_res_lock is held.
> + * The holder of the zone lock may be waiting for zone_res_lock, so only try to
> + * lock the zone. For devices that are not memory backed, interrupts are
> + * already disabled by the lock of the zone of the command.
> + */
> +static inline bool null_trylock_other_zone(struct nullb_device *dev,
> +					   struct nullb_zone *zone)
> +{
> +	if (!dev->memory_backed)
> +		return spin_trylock(&zone->spinlock);
> +	return mutex_trylock(&zone->mutex);
> +}
> +
> +static inline void null_unlock_other_zone(struct nullb_device *dev,
> +					  struct nullb_zone *zone)

Overall, this is a lot better! Thanks for doing this.
However, I am not a big fan of the "other_zone" naming here. That is vague/not
descriptive.

Given that these functions are used only in null_close_imp_open_zone(), I would
rename these null_trylock_imp_open_zone() and null_unlock_imp_open_zone() and
mention in the comment that these functions are for use *only* in
null_close_imp_open_zone(). Also mention that a zone locked with
null_trylock_imp_open_zone() must be unlocked using null_unlock_imp_open_zone().

And with that corrected, feel free to add:

Reviewed-by: Damien Le Moal <dlemoa@kernel.org>

-- 
Damien Le Moal
Western Digital Research
