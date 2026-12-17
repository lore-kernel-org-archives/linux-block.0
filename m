Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542378;
	b=ides2tDAd0zQX8xd8c1z1DA5M/g/hv+8/dX0hxu8/5DRDxUO1CDF2mpytiIf/UV4pIul
	 Gw1320d1NBJ44aL+S4iuPd4CQ7Z8WGEe7HdnLCP8lPCL70iGDvGmc1XHNtdIA5s7jFO+b
	 2RF6Ow7TnLy8zEYJFtiI2OmKE1HjGhgQXmo46LGWdpBQJbDwUVojIsERhkJERW7DFI/6y
	 9SQHcsL/R85oL1rlgnu9PlVH9USI/GHhnupTfGDcYhub/VRJQipV+bhR2IQwD9y5mf25P
	 9dq8RfOwTb8PmkVlGXdXIxOVGGpplwt9dn5vCp/uyKeLgaJPpPUglnQ0ILUG2DY/4kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=HiciSBdfXznh/c3bu0M6vqawwF9sVW7jpJcoR8Rp3z8=;
	b=fGNsPSJlZskb9x0hCOQX9IWA6a0z3lxX5M5wcNiaVwjZzBB8RO1Ei6tMuBeBGDA5WFdf
	 Kugw9Un6UnrGlbG2LzLHhr1RIyT4q5cNetGi8e9MCXBzZOIikD+lwj97Yr45fuqVVswYh
	 ChTW3MXXyBNBNME3+6x2yandaSQDWBUxMYLLHdPsgcGFfsvFRe3yvWaETH/Pn8L9upx6p
	 l6Y4aGVjq9t/xdjNVKLtBRklUrzUsnhW8pwtT1KnbYw3pDJxzO3V7KxDv7V1mfsvnBCcU
	 CE6IRffrFGcz3Mbq1QxzGxtiB8p2NEkU4kTP+3+Nzm52RIC3N/cn6DfLyxHogB2whOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kJJSITgb;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6FF606A33C
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 21:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6FF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kJJSITgb
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1532666c88.1
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 13:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542378; x=1798147178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiciSBdfXznh/c3bu0M6vqawwF9sVW7jpJcoR8Rp3z8=;
        b=kJJSITgbXiO08bm/3kHjWgrV4Y1o4Y6BMFPXR9NsE0mSfPMchvCGjjJghbrdhV/2g6
         7Jt4GoqJfC1ssLQEXqC/7qD9JSB86KZLRnFsVosPkQR8Xg0pGVhXc5DBGGp7L5G9daXE
         yT+DgIoAozJ1EJOsrcfopeChjJt0oantcv7c5mmdnXP03nDA6NiJ4KpMwhOoclBiFi9m
         LbC3939yyIdcjOXQy79ctMWJGaxHzwToC+oo4XU7RIe4peupcj62HIXcx4Rc75+p8x83
         jDsPML8yltg1rKq9ykUNs3gKoR3uVHbr2C/ccmwaVgNA+ageOYWHeLfMRWHZuWGj2Y33
         D7GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542378; x=1798147178;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiciSBdfXznh/c3bu0M6vqawwF9sVW7jpJcoR8Rp3z8=;
        b=2XlTLWYlK34iQa5q5p5fJ+Zb+j0kg9z8jQzhQ70xlmaMFQOZANBfuH6hWXn3HJefTC
         HZvPlwDdHKv+OUpDafyKcE542eJdvBFlVEuNw3u+FRcrYb2iSWVTzfQo45D2GYSowjvl
         xh34MP6Yzgb2q+BKqAapaxWhlm4cv1ZM/5t147sZ4+0HQKeRTeDwzZrupepgIH2jyWdw
         d0JDqyftn3Jm09CxcBm3KkjeplRVGu9Ot6Ji78Kx++vOFfZ5At1OifaAVL/7X/xs2z7D
         lxCjL7iuFpnpITgmP6q1WuiOt3QZUjf1yh/ECdbKgVajnARVhrf+CU5LCu6JRuM3PhHE
         x07g==
X-Forwarded-Encrypted: i=1; AL+hErHUDr5oetB/mGYwAWOtEh8XyHSGO1gqY7eSTU/h74zSz/KW43jltw2oUjJSAXyCuEJmSwSlU9NEOqSbEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGf/W9Hb+6yPz4rNn769qboArofAD175WzWupxOegewYH/Sn+Uw
	hkmBlTouD2pGmYF3UQM6PkYanCx5IKLS9GOQjNlxhkU5k1qn48Cqw2ulaNhiYyehU5M9gBjrKmh
	7/HIhmvY=
X-Gm-Gg: AZFdTZcuA2UPqm2rzO2KfG/3C9i5JhA3lK6nurpZ3lLQK+WR1ni0rXiKy4+FwwZ9t7J
	rCxZ6GVdoqXRIJ0q9cWzEyn+zbs/NHnINp6nnEvYWJDRixkL5rujoi+vyw0g2SVrVVAUxg2cb0l
	Fg1AHZsEWLGioOOz7M0M0K9hnrkIGYJYWea9Sga6FRdSTu4UUFKqIYT6gqYaiSzcEYEP2CmMuCc
	g1JZJIlXdu78PA3byjdYWDJVsDlqJC3X0cE/E2CpmbVQOeG26Bt3YMSXqAEdpwOVedb77cw4b4k
	ZXectc6IRA/s3MR84mTTDjLAwPqRo6WjL+eVjvcXJV6GoSD/Iu6cE5VaY8mM/WxPMq7gfkcxzJP
	ZTzN5wpVOSL37hKOacM2IgVejVZvPHBP/4z8T+RhhRtVmoUS14k7suKeaklTnMOY2s47OI8/2Lq
	cmJqLo+7xG26YHVYjvO/ZLN42v17lR7WY0IvfDgdMRTvp0t+/4NUDXmP+c59g7muq8koo/wZZws
	dYYwbQA/xKdUR9m8R0jGWLfHSj8eO18zoYNa/ZJzIaEDu9HhWuf+MNm1sHOapCk0yi1OoI90FNH
	RRBYitRfvRP1CE/Gc89uPK/lmY0dVUY47mgn+SEKFU3ycx8eplqPfA3mCvhUzrbgeQz6uLFvXC/
	HGdtffSTT99zdHE3MTISVjiXXLEgLWckpXrp2ipx4BMq7v3dV+AKwLTX8e21oEjOwonXY2Q==
X-Received: by 2002:a05:7300:691e:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38a725f02ccmr4233780eec.20.1797542377686;
        Thu, 17 Dec 2026 13:19:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm20701871eec.15.2026.12.17.13.19.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:19:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Lucas Jacques <contact@lucasjacques.com>
Cc: tj@kernel.org, josef@bacik.io, cgroups@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261217121929.33229-1-contact@lucasjacques.com>
References: <20261217121929.33229-1-contact@lucasjacques.com>
Subject: Re: [PATCH] blk-throttle: read jiffies once in throtl_trim_slice()
Message-Id: <179754237685.554856.5103037915867137627.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:19:36 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 17 Dec 2026 13:19:29 +0100, Lucas Jacques wrote:
> throtl_trim_slice() reads jiffies twice: once to set slice_end and once
> to compute how far slice_start advances. If the CPU stalls between the
> two reads, slice_start can pass slice_end, and the next trim of that
> group hits:
> 
>   BUG_ON(time_before(tg->slice_end[rw], tg->slice_start[rw]));
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] blk-throttle: read jiffies once in throtl_trim_slice()
      commit: ef4a3c414cce816f38bc35d047ac435772217198

Best regards,
-- 
Jens Axboe



