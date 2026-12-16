Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401503;
	b=L2gaJ2+pHC6UPk3GivDNmdfS4wRYwmhANepXrwtNbHbCjqMCxUSKm0zrlJzOzRP1Bx07
	 buISNDiSzyhNvlZaeVvIneTJiFnPiQgWj7sGhVlkTwTKVEw7z/N0PBqzqEz8rIm3hfDG4
	 ewZFF9BAI1McypGUgijmDGMb7K1SqK63GkdGzFVlehNguJ+Z4N4cHhhZvD/O60e/XX7MV
	 +R/V4e2uu8KPrHAV0lGeoxCXWGXC6wLyLQK7Y0nS9UTc/HMXPg0VZhcTRLpcocNmzzoYr
	 l2kltj6wqqNuGPMeoUy0n+NE6wrmcYWU+2nZ6ZGYF3pOQADUtclhFgW7GblSzKIx0mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=nORAx3ppkszsEQVwrW4lb68A8N7O5rD8XX3cKZca+tI=;
	b=pNvt1FsCNzBsJQxEupD7jvNDdHboqGzsa1kc4PQXB/8Fn2l0PH2OOtNs/gZdq820u2Io
	 4i2pyL2Q07GhaNLJ1nbyqWa3olIP04clfxvlxu2Y9AESqnEhk1FcilUt/fiZJyd7vklnT
	 iFU9XJpXRX/0TNl46VYygOGfMTqiY72b0k65wccVMGgBtaCU72+PFv/AOehYqiSNNgLcj
	 6PApTA0vCD40ZfntOloSFpi7fRmV+hWfMEzE64dtDmnMzQLL5X1pfF2CMmlm03FJHJzxT
	 bnwvKQO0iahLTWzZnq0GzPC6Kw/3gw5n7+ey8QQZUQ1iRdaGkUl4fGL+aNUdFhKtxfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Rv1ZOQzN;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027C0606A31D
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 06:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Rv1ZOQzN
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so2581443eec.1
        for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 22:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797401497; x=1798006297; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nORAx3ppkszsEQVwrW4lb68A8N7O5rD8XX3cKZca+tI=;
        b=Rv1ZOQzNxTOLWc9JzGWDXp5kgfaGn6a8Vkk2HvLPWIcQ5lrzHNS7NOoICVK2hbh/vE
         8WzFEjycOPE35pIQAeQ3GGjly4V2oc0iPR9/pKCZeh4kZKUkO5+k7W6RU+vvGhwxlB9Q
         DwrJsGPqJK65sjKjRiRZKlyq61pS2Rcy/rRew=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401497; x=1798006297;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nORAx3ppkszsEQVwrW4lb68A8N7O5rD8XX3cKZca+tI=;
        b=MfpFEYbEWgZGN8QzqI5rfuix1mCdSsQatnAawNWY/wAaTWEbNOwXDtnccNZqvNt7s0
         SDGkT2vnn+B8gAj00xPUiJJ/Vh7uYgG1VfDHp2wkAU0/Cyq/md4r269YZyibJBBuoM12
         8eOTADPtjlD/KWGcj0D6cb+HfCJPo/4Pum+4KgCvXwp7wYyFXM7nV9RFTRPII1hqwy2j
         ap9i1USlOmEPX6/d2p1AZm/ykk3FmNs9VkOrD+Me8fpzY/3qTDbUeNw13syCatPlGIeI
         PQNh/6c+Ib21xZ5KmQsJ1ciluOZn5dwpPJRTl/34K2Q0W4f+WEMyfrF/Vd47ugNjhG8o
         7RaQ==
X-Forwarded-Encrypted: i=1; AL+hErH8KOImHCgidaTZ69W0VtNK+3rUbfy39ftfuEMyX+7x3MhV22zMECUjyQBMDUHfKWADt9tywnpvQAy6DQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFJLw80kvE8yLecrEuHngjlYg5F9XrNeI0kbryGhxRnfR/N9QwM
	bwydZLluryFE0YdeoHxv42cMBFQRnqgkzTq3yakbha5SXZjGBxnH0IhywuKrt/UL7Q==
X-Gm-Gg: AZFdTZdTVwoxO1AtvJvzHStXJWpcazT+Y03LcIC0Xt6/WYJTsHjnNSNAxL/8rpKEvWj
	kas47thWzpcMKaDbMQ76u/0rHoweMmtezJeAX+5tGTuqE31Hq2DYmXBxx1wxj8mBLmulLaT51Mf
	5D5pN8Qsi9EjwOx/uBewiFxUYcj44tJmxBAnOB1wiankfppn2Uzc975SkvtgdV6lysAjm9c0GfW
	yVvQMZfDIae1L3RYatSIVVChLCg6Tl2OOK37hKlNtB93J7auWEaQjljC9ZXkYmtkqOqueEkOaIt
	ufXI1pNVX7gG1skCBmiIRYms26clbrEC3KSGItVdGlsVW6PZRrHh0TMqYbyIdMb9QY8BmYrfAkI
	CFvn4RCdYRjf4ob4aA9b/cBe02Ie8evMe/FyYJ0ZwEWOlEuZXLaOIGGkT3QW+SKM2Uholb9Anad
	yGtKLlCgIaX7Nv6cUOCssnfHNgiZeYbbHjBvVjcq09PVgOltvbhM7VKotSW3I2y1772avig7Xx9
	3S8wjfF2Bfo9rYGCww07ovVG3z4hGSEj7wBZfKoFgdRn2SxwgF1ZG0+/USETih5jliJcUJfPZno
	EHssokG+V6DWeBphx6CUhNAGYG1vx6Qr0k13LL7EhgJU5ux+Sf3B9DulKMlamlI9zXnqAhToKKq
	F5RyC5iBntTLf5w==
X-Received: by 2002:a05:693c:2205:10b0:38a:5954:46c0 with SMTP id 5a478bee46e88-38a59544e81mr742683eec.8.1797401497039;
        Tue, 15 Dec 2026 22:11:37 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:ae99:68d9:847:1034])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm2188748eec.18.2026.12.15.22.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:36 -0800 (PST)
Date: Wed, 16 Dec 2026 15:11:29 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Nanzhe Zhao <zhaonanzhe@xiaomi.com>, linux-mm@kvack.org, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jens Axboe <axboe@kernel.dk>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
	Yosry Ahmed <yosry@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Chris Li <chrisl@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Kanchana P Sridhar <kanchana.p.sridhar@intel.com>, 
	Wajdi K Feghali <wajdi.k.feghali@intel.com>, Bala Seshasayee <bala.seshasayee@linux.intel.com>, 
	Nick Terrell <terrelln@fb.com>, Barry Song <baohua@kernel.org>, 
	Tangquan Zheng <zhengtangquan@oppo.com>, Bo Zhang <zhangbo56@xiaomi.com>
Subject: Re: [RFC PATCH v6 0/4] zram/zsmalloc: multi-page compression for
 large folios
Message-ID: <ayIrAX0SYhv0Uz0A@google.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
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
In-Reply-To: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>

On (26/12/12 19:05), Nanzhe Zhao wrote:
> The first issue is internal fragmentation in zsmalloc. Multi-page
> compression increases the class gap between adjacent size classes,
> and unused memory in partially filled zspages grows by ~1.8 to 2.4 MiB
> across our tested apps. However, because the object count drops by
> ~74%, combined with better compression ratios, total memory
> consumption actually decreases. For a synthetic extreme case
> constructed to maximize class padding, memory overhead can increase
> by up to 5.0% under the default chain size.

Yeah, I honestly don't know.  Maybe zsmalloc is not the right allocator
for this.
