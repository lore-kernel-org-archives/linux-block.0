Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917463;
	b=iUzdZp+3nclVfln25AXfshHlwGUB6fOeCQBFtKDLT2UJRWc9MmEx00tvRleOer7VlQAK
	 Ez9j8emfF38DNOMvgOvQM7bzWa8E/kwt21odp9DRee1KiVKZr9FTr2MvEnfBrW8u9RMxC
	 0MG7kEmhQFHCcShkpsWyszLpZd7tzIpfHIdDXWc2R7brd3gb5AkiMBPRRjdUWwZmgwGK1
	 JBAs1+BKOFelZpF72dqrPHqdSAdPps4UIlLrw0mbcr1z8CBG8kaDL7AAlb+RCQ0HZWH5D
	 q6pWZw/kxo0wmRBksnZzSIgpfLleXGv+d53Gmi07IVhMaeXY1YQXHJRHXwNfzQeIoPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=J+hTGP44Svw8Uc2PCGiRDuGErS/8hDpu9Q0RNMBgi2s=;
	b=bnJjPhOGM1TcjhfJHiKI00ofhwN6Itl/V0c3mNZAqWbDwfkmJYIpTlM/FnL2U+3JHWTh
	 r31rWUDNJpWz2dMJuQNLY/eZTA1T8+m9aBPsey3pCqOnn95rRnhK9GS6gSJ4kH4JBt9tB
	 q+Plk4iZct9lHOA05mYnJq/1bhffY2soZEZcDHkvjU0vOpOQjxcccXIhEe30onCM+aq0o
	 jI4mNpoDlNnk0Ehkv+uiMWALwtiJyMYzxI/nsPDsH2VGjcRS3tSaXXCRt8CSZxmnnNHjr
	 3lUvNCbyZRv59a3e52Ql8c8olhjp2oSGxed67/zJ8lvyOhcr9WeO+DNs6OWbv8Es9Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hDZ2m9Tf;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC0F606A31C
	for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 01:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AC0F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hDZ2m9Tf
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso4562766a91.2
        for <linux-block@vger.kernel.org>; Sat, 28 Nov 2026 17:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1795917461; x=1796522261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+hTGP44Svw8Uc2PCGiRDuGErS/8hDpu9Q0RNMBgi2s=;
        b=hDZ2m9TfPqhLr7d9UQr20i8CPmh43F/gsIyrF3I0r4IUzr/N8kAt8vc4FIDMqj6tVB
         LmQ9vKESOki1KR9Vetn7jtL3t7HbWVUe6OkxUzx/AmIX2E9SRhe81EizNsSYv/IY7zQX
         ILAkcfzVQAMAB3xKwdt1aHt051AGEyvIsC7gNSP7mwXAZz7P9Thi7fOo+kHSvQqI3UJe
         CoWoEUhU+Qs/STB8PALBWimO+9mdAZ0061S425m9BFZboBUKJYYLroTTTt6/OW3+hkRK
         OUZqluZco3OTN8K/aCHhbHcaZWTvjH3RSJAd0bU7vFZNRUadJb3LrI0dERILookg2GM4
         gA6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795917461; x=1796522261;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+hTGP44Svw8Uc2PCGiRDuGErS/8hDpu9Q0RNMBgi2s=;
        b=pqcqUW3ndwKsYzRmMgOS/tv2l+t5HNtE3xQvqMW4cWzFUITyXe3brgQx+jtcx2ePTX
         tndnQAEDXUdyIaAy+fJ16QaU4vU8YdzOGMyvlpChYOq7CIe8uVLRoA8fMP2MbqBqcdUM
         lwVStx0LOp8VJNRTI8IA9slxJxOBHil7dzKdgNZ7fe6bqBTh0VnmLl5lMpJHMSJgKWqK
         4jcCjtTvfVcko5cePc0KmWRH9H4Bh3MYE8M+dNKSdNChI+Pu/Z4kUBRAKOxl5kEiyH4I
         LRkf5USR9Zxzsca9A4aiOJPLoj1CuNHDHsa9JdMy4OkZ0CbWhvUPqMVYdjOCIT5FcN4x
         dLvg==
X-Gm-Message-State: APuU4Z+rXHpKjuT9R/2HjqZiETLTwOSHY5373MPjmp2+mYW7RSbrItKh
	nfulrdBReM3Su8n7Qea/C7qrHhUhGKPsl69w6cKeZyhQzpsIZxhQmC1LlfGnuiOePwmiJS/LTn7
	DcWkyLfs=
X-Gm-Gg: AZFdTZfLiW83f7EoL3fLR6HPGBzAoiT1PfYXwn+Ew6ID6HaDmL/zKQaFl7ZXJIVrKms
	6ZBHvmUTsCxdEYo9zpaYEZe/UMpKeVt1y1AqGYaHdyZGd+Diq8KMdxw/+iDyVpa4+hCFa1z114b
	ElhaiJa4pcVJTJZoR3HzeTkHeDhkAzPb2kuRdG19SqD0JAyigQgP7Yi1kfdXKnhSu0H/qDnY4Ht
	QD3MamociwC7XzWhtM6FcHMxJB6fv8OKvndHJo6mUl9ML+Oi8abusZisH63hYuGBMdcgfMuH7WF
	3rONBNhqlJO4s2oPkrddfJD4GFG0GwdogNw4Zr4J1td9+8Dk2131SuOxrN/z5bWXQo+Kqba/Pr3
	YSdC9AVJ+qb9GB6RSenN5aVAA3URSG17oCEuGv6bsevW8XeBB+VmLBzs19Zc5TsuI72IU4FBj6u
	vX0QIF+BpS60zZK8Xjgf4y6joKI+HIK+ilp7ZtOgmQyEhwvDsQrbTESNjMzjUdCG2zZqqN+sKoD
	h6D6cPovPfV2BJprmrdt2MCgXjCIOh1pGObEPBN4Bm5lOh9xYuO8tRwsqLrOMikhY7s1Ejg+9R3
	aYy3Np5riVX3T5zMEtJK8hO9tNpafEx4MMKJr+fUAqT1xW8QL0LBqTTAvN+EouF+/ttmEP9+Lif
	Er807J/L1zGVN0TDFstsnyWTiBRlOXM9YYEPfp1SxEcYZMpIZqIa97zbSP0SsX4QXk0TWhg==
X-Received: by 2002:a17:90b:2f8f:b0:3b3:b915:2c03 with SMTP id 98e67ed59e1d1-3b41c92ce36mr29052502a91.31.1795917461496;
        Sat, 28 Nov 2026 17:57:41 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm48148286a91.4.2026.11.28.17.57.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 17:57:41 -0800 (PST)
Message-ID: <88ceae60-a3e3-4048-b5ca-2fecb118b3fa@kernel.dk>
Date: Sat, 28 Nov 2026 18:57:40 -0700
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
Subject: Re: [GIT PULL] block fixes for 7.4-rc5
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
References: <5a6a58ee-f07e-40ae-8601-0f4aa9a6f4fe@kernel.dk>
 <CAHk-=whexm9p=mMV6-0XrD5jQm3GZYc8Xky+eVxk_ZbvWDJ0cg@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAHk-=whexm9p=mMV6-0XrD5jQm3GZYc8Xky+eVxk_ZbvWDJ0cg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/28/26 6:32 PM, Linus Torvalds wrote:
> On Sat, 28 Nov 2026 at 15:26, Jens Axboe <axboe@kernel.dk> wrote:
>>
>>   git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.4-20261127
> 
> -ENOSUCHTAG.
> 
> Forgot to push?

Gah yes I did... Pushed now! Sorry about that.

-- 
Jens Axboe

