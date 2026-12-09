Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836441;
	b=ZnY4YtYRY33HNH6YYoK7v3lNYMoNdFzn68FQgBA8snYbnkC7dczQmVHuDCgAaxmAPfLo
	 88fwRk8LujRS+i6ZWnX2cb8OlcGQiku0d0GT3b8afKU1kkL+zAIPpvvNknP7axVX37ZQE
	 yG8TyF7jd3FpEGWHsXlMKMS85bb7ZdVY6AKBaCSlGY2EdxjNmB4EOW1Dgds/1s+qhApbC
	 uAX+YdHM8wWfMey+fG5Z6QkhWCgqq9RDsuWeplyo9HGldJe6mZvGeh4GU9YIhHY9sauX+
	 u3cMJD1pPNha0P77Kp+HEu+oajlnGL8KJWBs7BI5cJHe6Q1b8+rFIkZXyMiYx0apPeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=TVYBPaK178R5DqXkDi72nNKm/3OnfPauEa/v2ZHmItc=;
	b=uuq5U0YbkTHtjvj3JQeGMt/WhGTWFsXJazRsA0FTL5ZuODw+LP79tima83e6O9e+sEcr
	 LlxVEZza6AQtPMkuATczw4JvtJQzk2g+xumkSYfk8w8DXM9rsdHqVCXxwNtylTCXnjexE
	 Tm9vRlyNENu6PLWJmv+H/tXnhdAoeScIp4a8zUHSqVsVGqFSpUoIPw1J2i0xDev7hpkAt
	 QISsPpnHlvSfVpkQfIkz6Xtcg6BrdwhW8Pkn5BCwa0PAQfJu4vu9UmxkqI0Umq86O5kTU
	 UFsvMG4zzhvKf/Cqj/7RmwaVpudqEWhvvvY9JSCVIRk3zs8A7O9RZ2AUzwvPk5UZaZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wz1Dh47Q;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FE2606A335
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 17:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4FE2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wz1Dh47Q
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6ddef424972so992832eaf.3
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 09:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796836439; x=1797441239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TVYBPaK178R5DqXkDi72nNKm/3OnfPauEa/v2ZHmItc=;
        b=Wz1Dh47QCgbGDPnQrbIEXTPZF+SNlwiCao4qPzSUfz1s/KSVs7CP6afBk8QsCuZbzC
         FZhtxKiMXH6mh1iJf1SjGG5+FM6qFnqChSOZzBH5wlxITYh/z6QfaWBYigp6CbPysGxy
         8Ji+uY2PNmrxOJ2fY0m23aqss5rET4+BYVFyRR3WTpd4jfvZMkYoMgMOfuKy3dZOkcIu
         Fn0XoLKy0+3WhtywFQgm3VO845dEgVThsRg3EKnbiZ1KK1fQ0cAaxj7iEGgckNL1fyak
         Ck5t7mneb4LquBeo+wIYNgAr53wRs1rq+5hS/nsLNHYDwvwoJ0IYsVDb/QCqgROn+rTQ
         kpDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836439; x=1797441239;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVYBPaK178R5DqXkDi72nNKm/3OnfPauEa/v2ZHmItc=;
        b=QpE5JyiLLGRtPGWE/SqseTtJjAP2Fo+/QYLhymOJPsCoi9Aig+gvXg6V40qTfIKQ2p
         AlWHyO5+rmD5w6ZWkJVeMuDrHfQLMo+3wy0WVcSRSKeuHTC7Lx4XPghfXixzNy64wygh
         sABU6uhcgmybVbYYl+UcFBrSjs/0E4ZXdxh42bu2BA8+KfeP312z1LQ4Fp3eghbDrD2r
         qFdK71+2eywkbEZp8E+i7my8Rej61AKTjsIufm8EmHMcPjaH9eFwPHp0EDG6UPAzswv2
         eL/W+cS8xV5n/+rLwUOeSNpBTrW4PrZX0XzWMvnCm4/aWkD/QfAsm9TALmD7J+00TEji
         ZzYw==
X-Forwarded-Encrypted: i=1; AL+hErG4dzkRsagKSF09OOFa279tKnPsDUgvQ++TaQthPCte4WPt3GYbUj5Thft218ovbbU+gCs9BDFeDwyz/g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9R0A/2iFMrSFiXGTDwTxQ0errD+Kc3I+Lu7ClAAJ9dzQeajySv
	YNzApYBP2Gg539V5OkkaYjfN1hY3xMFUp7GOcye8YMJEYhxJinBNwARYk26knITfA4sIJDW8fJa
	Vr4Rgry8=
X-Gm-Gg: AZFdTZfNKSCNcIzrutSclk7k9Z1GBktcoEI/GAObH6J2dr99QCzktH7bakKzkB01qF3
	x4sE4zSIvDV2F39UfCn9jLiOLEfKt9GZ/mgfycdJElASmM1vXBbXcdNl286WQdte/EYnq4abjg4
	ej2ybVHbtmqWkkJL2ZwKLTiPuU7XvonxMfSoCP4eoQ1gDvH8g2AIoQ6dyAsILeunItu2jp2LSCs
	nPaYmUgzAn4zyn1lHoj3i568baluUcDeWZhgBddjALY7sTLNkQEz3RCrSghBg7bZKShtO61sG1s
	o8kv7XxudnwyaGd6E1q3W8avHJWtbKdR9WgY/GA3mT2OMl/JCaHdzaCS1U0f1Mf0WYN9oZ3XKdk
	6KdKKb43e+HI+s29wbKwM/yd3Wi4cU0Hkg83jDun0tinIP647XgDpDXXUabR+7vY115fSuICEWz
	MsIp6zcFyKsopsyfgRUgft6CQuw3ETOpEilFiuUFXYwzgKe5SUwqa95PyjVdOFBLlJkpn3lj7Vl
	JPrYdBx6HXBastuBBuaGALHyeR5psMEXhl6OMB4C+9kM/KZfglpEzGOzvI8PhpussP6oHGBR7Xq
	VKZXY3XDjL3fZvuOqRCWtRFZOawq//qym1dSScjbA4mfeB4vHYr83etcmWxpESgFGbNruTg7K/a
	NM4rNoJh6KeA9YQ3JIWc5kus4DAaG/X+T6rsvgzTFsTkD5Yc=
X-Received: by 2002:a05:6820:c3c4:20b0:709:529a:478f with SMTP id 006d021491bc7-71c29a5b28cmr1759384eaf.60.1796836439642;
        Wed, 09 Dec 2026 09:13:59 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d965b9asm2656928a34.14.2026.12.09.09.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:13:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Christoph Hellwig <hch@infradead.org>, 
 Nilay Vaish <nilayvaish@google.com>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261209165908.2656293-1-nilayvaish@google.com>
References: <20261209165908.2656293-1-nilayvaish@google.com>
Subject: Re: [PATCH v3 0/2] null_blk: stop using page->private
Message-Id: <179683643868.30840.17466833458831494115.b4-ty@b4>
Date: Wed, 09 Dec 2026 10:13:58 -0700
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


On Wed, 09 Dec 2026 08:59:06 -0800, Nilay Vaish wrote:
> null_blk records the index of each backing page in page->private. The
> index is only there to work around radix_tree_gang_lookup(), which
> returns entries without their indices.
> 
> Patch 1 converts the two page stores from radix trees to XArrays. Patch 2
> takes the index from the XArray iteration and stops storing it in the
> page. After the series null_blk does not touch page->private.
> 
> [...]

Applied, thanks!

[1/2] null_blk: convert the page stores to XArray
      commit: 738fb34042f28fa6b54ec42c21d5aca030828475
[2/2] null_blk: stop storing the page index in page->private
      commit: 5efde7da12992ad3b1196a9e850e0fba71fdfdda

Best regards,
-- 
Jens Axboe



