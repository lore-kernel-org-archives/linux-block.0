Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535272;
	b=TgvKnso7pL05+T80YEx05VZA/czT7yLiEKGAt9U71wRU9yozhd2FAwggEX+ejTw+IaLc
	 pBRZOBeqhLixPiHWmK81gS8Tvyulyq0w+DM9WKvsE6PbiWsjnkkJtwxvOjtjXmMHXCBY+
	 TwAFmCbAABO2Yi503ofSDKs2XPObkDcEKK8DJVfq8ZHAgwelM1rwKclHW4/EYzdVH3h0I
	 sX0GeOIcaxP2u9r69/W7LPCjms/VwFQQam5nNuYvQRkumpsQM1zyBqYi6fdcM3CqXjVJ2
	 vxnVr6EhZWD5IkMwcs3SV5Pkl7kbtAbsk6gJ+QglmZVbe8wXlvgK+jnvs0sUsE+jx1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=isZomD8BdqnJ9S3gwu1VpeUyZo+NsaPLnzChpI45QEU=;
	b=HIoKkC1kvThSzWAu+L4qD5G1v1bUjDSlXp78Cg/IMg5ivkU+z+7qMvb4dHsLy5raHJSo
	 mfmekWyuAje1ZTz0oM3cFWKANEtGXFRhe0uaw8CqdoGGj7DzP7OKKQT9jfmfjH8j/z7aJ
	 rON9V0ITAh00DAVKXn+mST0RT3LWUXKsnHGXymQ4fCbiFlC7UgWT2x9hlJnMRvSnCuWti
	 De+bWS8RpM93Rf2/Eaw0llRk3eJg/cKVhIAcXcNiM+OHVjpQuB2sMSnESYak16gH6VjQj
	 FCPS8X/0N5FCPgsWAwPzcgKLGtLFoFhWgHwnGgb+9dRxQqtNYu6LTHOr1QaYmQmWfmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AgW40Wfb;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB49606A321
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 05:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB49606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AgW40Wfb
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385c497bf94so5714027eec.1
        for <linux-block@vger.kernel.org>; Sat, 05 Dec 2026 21:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796535270; x=1797140070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=isZomD8BdqnJ9S3gwu1VpeUyZo+NsaPLnzChpI45QEU=;
        b=AgW40WfbH3AiKCJTE8AVJHO9+bxsgW2tmNPUsmfQgwiHPpAv8kENJOeZnRmgVgN5M5
         WRZuDWSWsk+nd5LrRTUI3X9xyLV11cbRtU8hl1SGXgvtjeB2pQKiM62onysbybeSr+PM
         Jsszc3Z5MqQwWRC2X76Xzpj6YnvglQc0i046k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535270; x=1797140070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=isZomD8BdqnJ9S3gwu1VpeUyZo+NsaPLnzChpI45QEU=;
        b=tU7UxpeAlfXHMZVdXQTLyPbv7NFRYqF+zLN3T3afWeadSVirKt95liiH9sDTSQgHQu
         K/t9eFUgx9nHtQH+E22Sr+WNg3ShrVVZhRL2nBpkWaJdKIAeA0PZmuerodiLuV5oYPgJ
         L7MsQuVC7dgNcxPEnT9W4SypgCg1D/d5BXaSfvdHbxPOYlPX1A1ROOHb6aW5YJmjEnbU
         D77XPiI05Bx7W9Uu+5l8JEAdRN578P8zjfK4jlizBIZ9QtnX1xT3e9KuFLJuT5cRmxkp
         F+yt+OubTHSBUJcs+o6kTzRBwEHd37Co9VqO8VGhqDgQUuNMI9t5x1l1fU1znVtWAr8O
         6CCQ==
X-Forwarded-Encrypted: i=1; AL+hErEVD+8IfonDcnX03SJE1LrRAyxnD8hOdPtMK+olPf7qPhm0F3G9jKnwK4GZV021fhvR68fpAZLQfu5SYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbfgWwCGbZjbyl2md1RG5qNx8pk8XfNpCb7dhT0IUIomz1QIqO
	XXwTQwUId1Czs8jvtwzkUbt77ViTXdRMnaYjSIlsm4CzkYLPY0s5XF+f2e7SBtI5aA==
X-Gm-Gg: AZFdTZcZ6Ccu4nWpP9wU6TbryCFZH1XqgAzFDbolYiMisYvhdF4X6Qs2Y5GO/ihvDpY
	xbuxgSkpL0mlvxuxQv/mBUn0UzJH5ioV6iN/h9rABbGnIjj56hzSqQhhJ8VeeA2k5uc74DCApVY
	IqlftFTlbNf7gMK8VEE0HGY6qaKpzPK6rPtwJf2pn8AoyRHkbNGKFA01tQ7odDv64y8AuRhSN14
	87sQOQKyCpZV7V1T8oIAFSKwuqtRYWM7zlH63+/u+BI0Ws1uMHb75lOGqTxXJhstdhz9t4loJ7B
	EoEMCJQF5sHtBUChlsFWzoc8IYtn3zwCebjkULqkkfYAXHTslaeFMySN6Nri8tEjw1cptIcG+Nk
	Nk6dUbayqZsnFB3dY0kqD5Wvc3rbfy4U7xn1XNXvhiGWqpnl29KAtZHftRuxc2hs76BlOcmPH0n
	i7T3b4OTUujkhAkIbJZkJeff9tOi36zqJh7KF88AXf/G4ABVMBtQQk0MsvEqopgwtpLM9Attsds
	3gxtJTZDtr2yPE78gZ/APJhZpAHn1LUBBQ4daYT3r1oD+EEPwhA4aYfjf9sZ86EWAFZiUo+CY8n
	tr1hnAjfxdAtcSth0pMlWNaSg5SCucaL9+gb3BYw8Tl/VqRg0B59bDJc3Jbg5z7bz+k8iCKDm7B
	G3T5QHaPN81FNCA==
X-Received: by 2002:a05:693c:2a12:b0:387:4975:eb1a with SMTP id 5a478bee46e88-387521d3b94mr7424922eec.29.1796535270429;
        Sat, 05 Dec 2026 21:34:30 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm40280702eec.10.2026.12.05.21.34.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:34:29 -0800 (PST)
Date: Sun, 6 Dec 2026 14:34:23 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Barry Song <baohua@kernel.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axTzkF6jZLzhC9aP@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
 <axTcYGKlBli05jpe@google.com>
 <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
 <20261206052928.1523132-1-chenhongfeng0212@gmail.com>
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
In-Reply-To: <20261206052928.1523132-1-chenhongfeng0212@gmail.com>

Hi,

On (26/12/06 13:29), Hongfeng Chen wrote:
> On Sun, Dec 06, 2026 at 12:58:53PM +0800, Barry Song wrote:
> > On Sun, Dec 6, 2026 at 11:55 AM Sergey Senozhatsky
> > <senozhatsky@chromium.org> wrote:
> > >
> > > How about __local64_add() / __local64_sub()?
> >
> > Makes sense to me, thanks!
> >
> > > Is {WRITE, READ}_ONCE of s64 is going to work on 32-bit arch?
> >
> > I don't think so if there are cross-CPU reads. get_cpu_ptr()
> > only disables preemption on the local CPU and doesn't prevent
> > other CPUs from concurrently reading the counter. A remote
> > CPU could still observe a torn 64-bit value on a 32-bit
> > architecture.
> 
> Agreed.  How about the below?  It reads the counters under
> u64_stats_sync.  On 32-bit this keeps the 64-bit reads consistent.  On
> 64-bit u64_stats_sync is empty.
> 
> ---
> diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
> index cadce71c2d2a..820e693f0593 100644
> --- a/drivers/block/zram/zram_drv.c
> +++ b/drivers/block/zram/zram_drv.c
> @@ -106,7 +106,9 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
>  {
>  	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
>  
> -	local64_add(amount, &stats->stat[item]);
> +	u64_stats_update_begin(&stats->syncp);
> +	__local64_add(amount, &stats->stat[item]);
> +	u64_stats_update_end(&stats->syncp);

I did a combo of syncp and s64 [1]

[1] https://lore.kernel.org/linux-kernel/20261206052927.2499698-1-senozhatsky@chromium.org
