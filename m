Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493007;
	b=3WG+KtzL07Hfh1TBPS20lIHFhlsrkT6leR35lu5CejBUpypngbB8R86SM/soVI1NCpGe
	 8L/3sUtf4l/anJYh+atAfWvoJdbPMS9fYw6RyFtmqd5zlzydPi1EKrr1RRt+KkkMo4KPP
	 Up+6DDWm3zPad2lo4ptgydkdo1Ro08t97OnlqQlLjiX0S4NDZMsZw4tFtDQ0I4Yr2+bsD
	 6v7KuTqI5km4dsG62EDaidtGh/ToHejRU69YJ5JoRWH4a5f5ZcfzeVS94mQ7A1D3HnHmd
	 PM0Q1XZUoHBDINj6GL4ouBUI17vSuM6dfjQA/GH2ppKCpevrfnBCU3aIPmI56CICvaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dliQSXsjHKN2onDx2sEfWSTeG0xBpeENRcyHfuNdeFE=;
	b=VKbTRd0fDx0wXo0btZTa2wn/ZoVhktuEjowu1ssmB1w8J3K7YFr/wtSskuAjhZxgyi9u
	 hfWDsf+kLuuQhVrsL7lUz93AQ8jlL6WLtG9BJvYokwx1l8N71AJxivFWqBYXss8ICFhAP
	 r2/S0icw2qGzKtQsCh96Uc20we9OTgm+ngyg3Hf/CZ/7WQ+yXjPvLfF1t256O6HJHLVOp
	 l+xU68M2K7eTjipd+ZXHlafC0DgTFuBXUQR9jHTqefJzKO6khGKFLyvM8T0PmMmL9SeDh
	 mDIw+uDba3VXTlKJaUU2OpzvxA/ox809oniJh/LfA1rb5D9jYV7Ksxjsxln7xZC8+iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d1wmb+xS;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4461606A329
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 07:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4461606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d1wmb+xS
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a456f1491so1133476eec.1
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 23:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797493006; x=1798097806; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dliQSXsjHKN2onDx2sEfWSTeG0xBpeENRcyHfuNdeFE=;
        b=d1wmb+xS5OO/RS3hUoF4ca79sZocclHUZ7rPbC7kl8AVKOuA7wv5oURhIFESU9hAmV
         tfYZPMia7sUeaLiktjnVduIpkjYK34t+saPO9MQ/AjciZR0csvUB9koT/IHbuqi9OgE2
         DEts5hK/QOTTbJ3G8FvrKr+GNCgq0PJXe2tTw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493006; x=1798097806;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dliQSXsjHKN2onDx2sEfWSTeG0xBpeENRcyHfuNdeFE=;
        b=pHngiKyoEYxqgFZL5390yLMxaaQ0CRzxGaE+1YWp0GVdg+z0HX6TqL8VZHuxcKxzoy
         Lps1m0KP2W0Gs2ZV+nMClTwN9+piyOeRqgxa8pa+DhPCkGo60AjdG3teY+ugctc+217I
         4Nv5AFhsMwFVykCegcnbJhtdkNopYGXkWB5MLZW/SZ8XpRnfsQNq2Q+DC7QH9HwC0ZHY
         nAs//b6DWmJRkMIH4rZv5IEVilQaRku1YS7eOw2Ibl/FLfkWFL95SzYyKqcN4KGAIfKG
         vQ58yrVXAp0sxBj+PoUAxitEAP317yBNyNxRDTcQS4Ylp/6+GmncDhySwKZcNKj2ZFXD
         zQOA==
X-Forwarded-Encrypted: i=1; AL+hErH/41t3QraFsUl19NlsRsROtmUowXP4na9Ileeuw1zBPbHvS7365oOHwRX0AQcnqYXI2TosPAk1mT5tcw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEHtD9f50Eq7fEycQddSSQObVGOzltZ5xYk5r2YbRzxDpaRcqvj
	sWVRCB75F75DjSY6KuKoKhqa6VmWUO4laXyptxnRcwPRlri4x8uaU7xlujphfDkKGw==
X-Gm-Gg: AZFdTZfpigHEFrBEeV1mhPDq6hVN2cLxsxY8aoKUKoUpyU5kcKwuWqFo3cCdxjfDLQy
	de97nez2jpAwgNVsCmkyuHfX/h2dR7kX4pLa89NRI3UmqdCH+5/OozjCDDwLRKEPNNaMitdiLEp
	V0z0u2hbVr5ldm+J+ZhUxx4YYYa1HysjDeyOigZNptjHoq8vw/6myQzzMNf146ZeIVuiZNpr8GJ
	8+NPlRdWuaBO2CDnnPhtn0PNonwDnIPGqbZqy/65u8pCD87jhkY0tBUya9hs9laboMk/FuT5u9a
	6odBk1ZBmmZo3EQVy1ie75p5NDZRtmpGgTWOVgjbdQxlJk/8/h9rACLiedhKrF2YT6IlDmiTwXz
	i9/YGzEU5gGpvk3AiQkGW81rkXNMlPKb3w33OsTJx5qUoNEj9YtHMc6uxORj81+dNzB3esVBcpT
	ZhAE83Qc8pfUzG1wWiraWjNozYE2QTQHTOSDYV6f4cwDFkjKpIEQ4XK/B0ugs3kfHOBaR3tm+Wf
	g1Pwpi9L24aS+xYqvsxoVQ8fMoSVucP2FYSumqUDH5wkVD5iwTNTvmWux/k7kRSwW2uUzUPK7g4
	7/hVGVQ1BwYd3eTAfIwgahgnaKPcqDuXhaiqv/OV1M3agmLaT69fhjxiGyW8oVodvrW5U1JMizr
	84lIKOF8EuGaIDS8=
X-Received: by 2002:a05:693c:2d94:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-38a7262aa18mr1276649eec.27.1797493005468;
        Wed, 16 Dec 2026 23:36:45 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:d977:9565:d36c:70d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm19397568eec.27.2026.12.16.23.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:36:44 -0800 (PST)
Date: Thu, 17 Dec 2026 16:36:40 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yingjie Wang <flashhhhha@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Brian Geffon <bgeffon@google.com>, 
	Richard Chang <richardycc@google.com>, linux-block@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] zram: fix bitmap size truncation for large backing
 devices
Message-ID: <ayOPfobfGBWx40aq@google.com>
References: <20261217052442.223608-1-flashhhhha@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217052442.223608-1-flashhhhha@gmail.com>

On (26/12/17 13:24), Yingjie Wang wrote:
> backing_dev_store() computes the size of the writeback bitmap in an
> unsigned int, but keeps the full page count in zram->nr_pages, which
> zram_reserve_bdev_block() later passes to find_next_zero_bit().
> 
> With 4 KiB pages, a backing device of about 128 TiB or more needs a
> bitmap of 4 GiB or more, so bitmap_sz wraps and a much smaller bitmap
> can be allocated.  Once the bits that fit in the allocation are used
> up, find_next_zero_bit() scans past its end and set_bit() can then
> write there.  With a 128 TiB + 1 MiB null_blk device as the backing
> device the bitmap is 32 bytes, and writing back 2048 pages triggers:
> 
>   BUG: KASAN: slab-out-of-bounds in _find_next_zero_bit+0xe4/0x110
>   Read of size 8 at addr ffff8880100871a0 by task zram_bitmap_tes/310
>   Call Trace:
>    _find_next_zero_bit+0xe4/0x110
>    zram_writeback_slots+0x5e0/0xee0
>    writeback_store+0x785/0xdf0
>    dev_attr_store+0x58/0x80
>    ...
>   The buggy address is located 0 bytes to the right of
>    allocated 32-byte region [ffff888010087180, ffff8880100871a0)
> 
> On 32-bit, BITS_TO_LONGS(nr_pages) itself overflows when nr_pages is
> above ULONG_MAX - 31, for example with a 16 TiB - 4 KiB backing device,
> and the computed size is 0.  When the size is 0 (also a 128 TiB device
> on 64-bit), kvzalloc() returns ZERO_SIZE_PTR, which is accepted as the
> bitmap and dereferenced on writeback.
> 
> Compute the size in 64-bit arithmetic and keep it in a size_t.  On
> 64-bit such a bitmap exceeds INT_MAX, which kvmalloc() refuses with a
> WARN_ON_ONCE().  The size depends only on the backing device chosen by
> the administrator, so pass __GFP_NOWARN and let the store fail with
> -ENOMEM when the bitmap cannot be allocated.  This also removes the
> warning already hit by devices between 64 TiB and 128 TiB, whose
> bitmap size fits in an unsigned int but exceeds INT_MAX.
> 
> Fixes: 1363d4662a0d ("zram: add free space management in backing device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
