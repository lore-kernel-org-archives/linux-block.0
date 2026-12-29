Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551556;
	b=3npxbzB6rBbzIWl9zMMk+9l67X9L4Vg03YeZ2CQwgU05nCEukxC9yZ7CNs4uwNzikBwt
	 Akt3OdvidiZCyHgmkQtZUUOVQi0BnJ+41cknmZv9yF9mQu/MAw5ia3pRX0CtId5Z/sjqn
	 3U1geLG/7OMN6mqVllmfIRYk9d7hGOTbkvi7HSDapAB5IXdu7GXY0IB73bKLUFIIa45i+
	 zEfaXWfeXUy6d/2a+xZhs5AGR8Xyiz2P8CmzrfCB8mj3EHz4Bql5FmwdJLsJk9w0y2B17
	 IPwHeZKM4YATreHaCnZHsCS2HYn1EKeqf4mMgCKW5WlknnhlhSBBmAywoqqrS8ddM0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=S+pw3HS6UeUgbygUCgo+kEfDAlFQc/n47t/i5QTt5d4=;
	b=5GXm91nN0wEnxK9DD9+roIQmM7m17hYBVieljsc3hkdYRVCBEwh/uo2YFX5caevU5dF1
	 JpKFzr34kARaMtESKU5R7z0R5aSMOATCiB8mIIYLa34dLm/wEVT0sZOEt1YT/s0XS2aYN
	 /tdVBHrhoH3sE63rankm755wrqwlaNmmRSaFTW1tLjc0UqX3sPPDGOvmKDt0/HK9w+yMD
	 wFa4gOdQqve4vCF+0o7ddSZIsb+tN2X3s/O3GxOD/HEQpTeHfkkFbcg9ApHsIlukXjukg
	 oOh6tsKnVeKl66RDO68jptDcBxeRIM/nDVAwnpFi5KekW+I2NC5Szm0JWZSGDVQeubg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=uEXGKFp9;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC881606A69C
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 13:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC881606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=uEXGKFp9
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1d46385cc5aso1287524c88.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 05:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551555; x=1799156355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S+pw3HS6UeUgbygUCgo+kEfDAlFQc/n47t/i5QTt5d4=;
        b=uEXGKFp9IcOx0cwcRooRnN38lPZ2LgHj7xA3r9qogr1+wMMGVCKvA99uZ+JpSIDXtw
         edBU5sc5XiMw2FAE6komQtCWnS2QmKlwuK8jvo6s7f9sov0UNSdZt87Nt5C6ZUH9/09k
         EAe8jlwTXqBHXTlQF3ud7KOKGO5oW4KB67hwGDk1QmCCiIWS3gMSwP4TKzFuT1+VcNbB
         bUpr8GWoH8OE8vJRYG8DCkyUV8UXLQhHUaAXOUQq4KMeA2g0CLGy0GOz5ewCr67eSS6F
         iz+ZaL/Y1YbWSpofF2VB0NQMBy/XJxBlSYvtES6JW2coqvF/X1ZBvqYtEOCzqBxcEZBB
         kNUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551555; x=1799156355;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+pw3HS6UeUgbygUCgo+kEfDAlFQc/n47t/i5QTt5d4=;
        b=MlBcifUiNyZnAOd9fG7MaR8KSPO4qDBbsz+pm/2B/0bZfolZJwKZXJwSTh52TRGJw9
         cPC3czIOHRF1eYpCpFLDfDsGs7AQhK9NoVsRVguWfrJcSqSVXphjfRfEKLYX5jIOCG6V
         MCO+cfDsqmifGuY4Hy4M2igJoMekIloXp/4eUykNcSY0irzIjydSIBZxIFsjnpGM0I/8
         3KkFhFqCt0/dySLAqy2+3U67aVC0mo2ly19kMqEHo50iooh4NVd1ZUaOfGxDiKE1r7lc
         7SKKR4p258uOJPCyCFEbAbZfQznZPvwye/0OwfEP6LLguO/sFmQfkBcGiUQXqW2xnKCG
         oCHA==
X-Gm-Message-State: AB4q+uH5/x6h/wPVE47y3CiisyAnOf4wudvvJH6iSSfOq3ZqWodcujtt
	akZBcNmkj+hxKnJwNKdk4+3eONyqZloWYyDcaJAKTeFEuwtAjXKuS6AF6H4DQp+59SI=
X-Gm-Gg: AZFdTZfwM+url5nNb0flxVD4X+8BJLyDvComQfE5gppJ/K5YcPDIn/db2cjnPApzSoy
	njs8DAmmkpmm1dtwOgxufwToUMpCp39AgpTtoolniYPVg++A0yfT3OiRwYo6aNxOiGxk7rACJjK
	6tqCUNytuu2nfxMzTKKVrHam+OXDmYZI97gySM/ZzX/kWV2Ex0wZD4CFbd3HyXosHJ6nWoz1ht5
	GMyko0wwHJVsfwFnm/jCD9JAVkqs5zhue14up23N6TwcZ/vS3PiCVGTRDOzmr7JHOmUHNuHNzod
	9J9eqqAX/HMdQ0YDdN3I7WwBx053C9UsC9FspfknTlTQJi6CrlKzortKpCYACRBgbNbMVnzMUGS
	UIKkdDQpJFF6vsfCO7wDXCXi1eovSCMMCCTS3pcw0qL8q/oV7mc0X2A7QaKM7y6rk6FIYkGI+47
	xG2XGWpdY0AZvDp53sGkf/zJJg1yv8NS5eLZXRTcul5cOBIgaRjvHaT2FuWTLHVjDvQgjlpzH/Y
	zxKxaIs6dL6w8/hfPps8p8WFqNRG3uIQ8W8xwjkF7J5v+Jp6WS1R9iyFJ1sO6uz1vODGfz/kx5R
	2tvHI39rp+VkwvY2tiBxspQ/AEiGxFRb4FtYDLZw0Dj3HuTEEnhSPi3zGkimVSDM30u+M1EETBi
	gdeKMfaY0bE2WLIaBSHkps9LLjHzMY+zz481jpBxrIqTGdpaQpA0x6ZBbmxaMvwB9MzMhjlPc
X-Received: by 2002:a05:7022:b18b:10b0:187:c940:21b9 with SMTP id a92af1059eb24-1c9b96c91c5mr21413533c88.30.1798551554802;
        Tue, 29 Dec 2026 05:39:14 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm101543610c88.8.2026.12.29.05.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:39:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: chenliming <chenliming@kaihong.com>
Cc: linux-block@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261228072736.1955522-1-chenliming@kaihong.com>
References: <20261228072736.1955522-1-chenliming@kaihong.com>
Subject: Re: [PATCH] block: reject max_sectors_kb values that overflow
Message-Id: <179855155426.250246.3348545526609872944.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:39:14 -0700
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

On Mon, 28 Dec 2026 07:27:36 +0000, chenliming wrote:
> queue_var_store() accepts any max_sectors_kb up to UINT_MAX, and
> queue_max_sectors_store() stores max_sectors_kb << 1 in the unsigned int
> max_user_sectors.  A KB value above UINT_MAX >> 1 overflows that shift.
> 
> Writing 2147483648 wraps to 0.  blk_validate_limits() treats a zero
> max_user_sectors as unset and restores the default limit, so the write
> succeeds and the previous value is lost.  Writing 2147483652 wraps to 8
> sectors and is accepted as 4 KiB.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] block: reject max_sectors_kb values that overflow
      commit: 973e877515a5711b98a10acc44b6fc73b98951f9

Best regards,
-- 
Jens Axboe



