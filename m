Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824751;
	b=ZlHcJmDtY10PUh0Z2hJnX2qm5IAl9cWEdpz0TYzfjM2JLiFfZbBjS8d7SGXmgtjlNywI
	 pp1uBeNYJX0LekJZCarHfxi7tL7MUfmL2BG3D2d1hePkAkUC6L9K1RMWld8d8CiDkA26I
	 z1MIbLHMi4unqfa3ksOi5pqSwflPQwWO22JP7yIciVYfNL34uchgTHjR2A6QtwFFXz5bo
	 1QRdVAVNbIZ6mH4BrLNEOSXNDzzvRGgtH5bsFjKm0V/iKi/lXKlWuu9OjJHZdC8ZFnQvt
	 oJDgZfuZiwGhpXqauG67uCrwq0c3cx5xuSBP6+7OpVthJt0C4CIwyVHveWWCPIcPDgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oChRQUu9A+guCb0bG9zfIp09jI5mjYcWIU+CqwQ4ItY=;
	b=M5YOAXbm383YTP2YXLP32noq7wNszoa0tVcBRe/EyN1nRssG1uDItleHNzY5TXDhbJOn
	 0Nk5OLImQF2zywZv6BB5eHkJ0+jmwW4xNWeUxWN1ucguMiuanDwmQjvswGTYaM/S4/5dm
	 uspjidQBDcPwGluJ2MQEmYqEZq7S3bMTXwu2GPHEdnkbeQBPTq96qEM/2HjwwKi4o4mf4
	 knvYHm+Dc3c92W79EhaxdESprmnG26GSiBZjd6s+76WrXF224StTRzuAqgw4cdxO/FSf1
	 8BBAlnB5x28Vn3boS+RjHYBmKlPWH/lNEqCyvU2kYEqnJRugx83FT7cnmzbH93Ijzqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ei13MOBk;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4912A606A32D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 13:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4912A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ei13MOBk
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f02f04a426so9042195ad.1
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 05:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796824750; x=1797429550; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oChRQUu9A+guCb0bG9zfIp09jI5mjYcWIU+CqwQ4ItY=;
        b=ei13MOBk1zaHd8Y8BBhIUy2Tv94vu+2U48Ht5mIalPBUCQ45y8DJX9LpnlJB7lcFht
         SCg/kr+w/0ltZH+SFAzFAE4TpS0g3QBnWHzTfAAREbxEClE0Q6W2DPH2WQWmBgX6RoDB
         wbd5IGQ3vAYLpHOFbm2RnvEBRXVtoAOwMgfIQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824750; x=1797429550;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oChRQUu9A+guCb0bG9zfIp09jI5mjYcWIU+CqwQ4ItY=;
        b=uBrOMdw0eui5mUYjaRIq2eccPvk6/dGaqX/6YxcRSdnAeO1qCCLVEC9Dk+uDVhlUe0
         IT6cJDVXj9RkomAgVuBi7u69PjiP5IjfO1x2W4XRIRYqMFGoZf/emhyHAU8RZihy8Srf
         kCn1yqR0lX/RxmB2fiJpaQ8exm34vZV4CH6aRUbm/lQRFdO16Mg+/JtiOasSWnrLLPWR
         if3vKKS5MOa9edLAkbQLywO1AiPT/0kpr3vrdn9W+DLqJ1+IxYy4UHYgD1dOzpzmx4ED
         zwSHjQOGqs5KiJSBk3f0UzEPSrIkC55/RIyLl9p2UJVOwCaDXxsFaMkPEvZZHlOa6Q1V
         xawQ==
X-Forwarded-Encrypted: i=1; AL+hErE4c1cTq9WT8MxbyP8Nfe+96NvQ3CxuMC4PdGk0d4h5IgoFh0eAa2dRQGCb3msejjD+ycT/ma3Eu7ZCkg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGUpho8Xo8D4c7A5DfXogdUl35G8O7WhH25uarYIg1DwfhznRXa
	h110hBs50WQnpV4LuQwyLwwIkIElwMrWSavkpbxtt6sDXEOFTl5cDtTzGi5oJkWzzw==
X-Gm-Gg: AZFdTZe/u1itdmZxO0p8wOxgP/we9FiH6aRS2r0Baxx6WoaUAqMujDAXnuoTU8IvJlk
	JGdFulnIWLonLwmLG3YZbYM5YWV05CwiGIEBlRYA5hiOV7hXk+wVw1pi16AXROEgiTTVJe2Q79j
	VXlsPvZu7cYuczBxtlyT0OIv/wdklQwwX2vjCPj7nDpQtyHj/ApiQrJpWw2FvVIMRB61Me1IdUZ
	31fetG6oKYp2xkkIQ+xrujhMVB4Vgw5aOigPj2nTj9C8s5hClpZouYpjTTxo8r+ckVfoOEl2rzv
	NPVO8AevjTlBxnngvVfeWJ8q+KpRtJcazHUBnSCpVywjkQ/wnrH12pjSIlySL9GqwR46YkaM+Zw
	Pe3OMFqL7NNRswF/GssR3ftvP/GX5tkoS6XE2NP6GJXKUZjVH8j3fsCc1oFYGtFUwaKJtxlxChV
	Mve8H4aOmiO4rKzrD+KRtdWQW98DWZnurZ6KMQruzitYZc6lPBAFWIUFqoEf8eYraRPSo5Ap/+e
	JoFI7+aPao8mKAOGPukJEFfTM6KgquA+Pp+4PmIdoJqV6rR++ecZq4vvGVSeah0wAbMtKBf4WAb
	Sqat+Ov/INwV6R3sC/VaKd8ZwrjXOnu816f+g2vOQZJzM3yGfUxIYoYz05vJ5kwjE60=
X-Received: by 2002:a17:90b:2884:b0:3ab:36c4:b502 with SMTP id 98e67ed59e1d1-3b86f5082b4mr3110552a91.30.1796824750578;
        Wed, 09 Dec 2026 05:59:10 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5c26sm16941785ad.13.2026.12.09.05.59.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:59:10 -0800 (PST)
Date: Wed, 9 Dec 2026 22:59:00 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Chris Wiseman <chriswiseman@google.com>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org, Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axleDobSF8-UO4Ve@google.com>
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
 <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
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
In-Reply-To: <20261209132432.2367261-1-nzzhao.sigma@gmail.com>

As a side note:

On (26/12/09 21:24), Nanzhe Zhao wrote:
[..]
> Here I ask the same [1]:
> 
> 1. Is increasing the delay every time the threshold is not met a bit too
> aggressive?
> 
> 2. Is it possible to keep a pool-wide atomic_long_t pages_wasted, which tracks
> how many pages compaction could free across all size classes? It would be
> updated in zs_malloc(), zs_free() and zspage free, and zs_free() could then
> check the pool-wide threshold directly, instead of looking only at the class
> being freed. One possible downside is the extra shared atomic access on the
> zs_free() path, which might cause cache-line contention. Any thoughts on this
> direction?
> 
> [1] https://lore.kernel.org/linux-mm/20261205085745.12736-1-zhaonanzhe@xiaomi.com/

I have never received this email and was not aware of it.

In fact, apparently, SPAM has a ton of emails from you.... gmail
doesn't like your email address, for some reason.  I'm surprised
this email made it through.
