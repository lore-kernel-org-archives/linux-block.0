Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917277;
	b=YnCBbuE6DHsMB4U0QcuwifQ2TqsJxkPCnssxou564xb6V+cPHlneNSEvjWTicMfUicPL
	 IkgnVOzslHpZXUFmsPR9P0yNwt4Bt9g6yt/d4iVT5DvniiVrsnAh7shWaP727ZyzcCXzm
	 V6XZHD2TZzPBuYNYSyJQFWDlAQAB0XqWrsMs05rDlh1fJUQhG5wrFomxoSh0SfNsWBUVV
	 B57P13TzdJpQhbmLdpwi4ntwoVj4VZBGl5nvf+i0aVOW+ZqEdCFFJWYw13hQRxcRKtfF/
	 qeD7wfsTixKj3nxVZFXqqPVAZAR/jl8ZR565OI7zm42FqmOr77iOxj+/GZSEgyicG3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=9osOYyoeXWaucxhlpFNdg0rSB10psllZwoEY1KJkM9g=;
	b=qEQq5VkpYsXNH9ha9oBZaKA63ClAcBmxx3OUOgL54MutYCRCAMnHrlW1Tt5AXF5+bjAP
	 TmiIQZGgranjWTHlwQksGAOYEZJfreTT3jhWTZaFhUS5g0ftcWKV7kS2WOCQzKSz6epp+
	 1YUoFPrT3aPBsIDghyFPqSj0Wmu4gtNYe9V+LfumSNFs9mr+4iRf5IZLtvDS5ie0sNDDk
	 a0kbH9RwziAAffaZmvJEPmxOWM5kdwKwhkBGA8jUaQ2DllId8wQU5a0UyukDL3Rp7IA3T
	 GXszh3zuMsiuTEua5v9LYYl4VAoIOoh5SwBTLkQpBjbhLo4O8/b6Qr1ZRN4rXQPmKaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VYc3DLDD;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CAE606A33B
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 15:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CAE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VYc3DLDD
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso4371064eec.0
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 07:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796917276; x=1797522076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9osOYyoeXWaucxhlpFNdg0rSB10psllZwoEY1KJkM9g=;
        b=VYc3DLDD/lu08bKNUt6yM2o8YXn9iUK4CHat0K1rGPx+jlNbVAPyFM6H33yQMNhPwC
         UCx5j3T421PKwV+DjCrxhh8lMlgLH8Xl3ZyFufrE23i08n11sSNS0oKQyKp1xE10zPYf
         ad9a38qPgE780EgTgCh6Loy6QkTgox1edkhoMqkdr5i7EDhzhHcBSkYZ56irjB/PfWcT
         LpHi822nGu9YfhF04gjIZdaOTknLwDFpByHYfrUw6WU/GG7iN1dIZoFKjoKapJ7gKYZ9
         XuTg5aAqjCTFKf7l97gD6/rq4w6ihDj+bxZNr/IGxmtNlOA+1ilZn9z5M4ZQ2gAMbjP/
         7yXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917276; x=1797522076;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9osOYyoeXWaucxhlpFNdg0rSB10psllZwoEY1KJkM9g=;
        b=VrAgJbNrzjsk1hISWRsXwCSCf1WSWvBpSI66AEQ8rhwylFDPBhbmhrY/7n54Vu5B7X
         kqd59LfvfDkWriRe9glSeLsAAvKp84h7Wjtnm1bNczM/txTUN+f9mckZd+F+dUSKRAoK
         9Xhkrs2JqZQZCQAxezdWYkCEwqsCA58Gii7MDMJiVJmSfdSbPhz+SmkQDt1I8C03SAKX
         wel4o/pNjz8KWZMz5kOpn3qS94ZqXoBl8b+TsWuZOzSKJhldeC184i8hFb05QWcJ7UfS
         1ahLzMRa5ueDQSFEgFApgIKO7VqTNsdQVFrGPWF+hNsOd8yvoaTcU8yrBT/0S69gEhXx
         pUeQ==
X-Forwarded-Encrypted: i=1; AL+hErE+/l/O9J3mg9TeLnEpT4DpOwor3Ap20BT5NNsepVgF1+ujAkPxK33InTDl+xKaYIyG6BvFC+SXdFUqUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBnU8uhIW49WtAPpLW/fhH6UdwO1l2SsLfsZ0PR0SvZ4oB+pOH
	j7GoKDyqONP7yA/jpDptdkq3esi4JV8j2EyjvmSLLaEMNHwZXpnikWedq3XpRpfPOKo=
X-Gm-Gg: AZFdTZdyetDcoS1qszwAwk9Dj71Xljl/9M8UaiwsjwvrZduXLsvslTKUQQM8n0m/wS0
	EdGWohmc4utPUulsT6cyqFNPCLzv/FopXtxrR483EC2asXNx/IYPvf0fOZllQZioQItHiVfzj+l
	iWAeyE3HU+cPdKX+JpctUtP++rjpb4Z/+snxN+Zqc7p/V7eOojc2SY2advYEXehYgfFH5jVI6+7
	xHY3yCBeY7kCewro8HGkFDwneSeSRKvSepK6i86KWkzUs8w4XzJaRcBPmayyzGiyaF1pQJ4LHYJ
	NQLN6nq83bxhpRZohVvDbJswUq8DvsqiIHZwRq4ZJtc7XxTSWVtxNpt3lEEtCp/K0A+X6vFdMG0
	Hh0wB3QuNDTm7dqhEptxN435KgC18L7eIkjG47BKjnYdMAmmg4tOL97bxhYbQsd+QJ/fpDbuQIg
	/Bs4U0Ty8w3c3Wx4grMCImZdFPhWVv7mzBeWPcm81kZiqKatowwAJEUSsNvzhQd8T6u6iZ4swem
	wZZk9pnnxJiv+GhH6FYsjnjjKR9b9Qa4QP+poUIY2ibsP1s6m21cTObN1aagsw5NnAxo+45Jd0/
	8K6KhPnqb4jE5ts6pCDFZjLipZoutaxdBFzkYkhCAECsvTbofsoEEVDzuLxY+CvmpfrhlZnhRu/
	oCoVH0HBTSUsqN/ns55jfrqD/TSUPkUh68xanFu5YP04WIAjz
X-Received: by 2002:a05:7301:488e:b0:387:43db:4d6 with SMTP id 5a478bee46e88-389bc42a68cmr5115031eec.5.1796917275796;
        Thu, 10 Dec 2026 07:41:15 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm40756459eec.3.2026.12.10.07.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:41:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Damien Le Moal <dlemoal@kernel.org>, 
 Priyanka Mani <priyankamani2100@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, 
 Johannes Thumshirn <johannes.thumshirn@wdc.com>, 
 linux-block@vger.kernel.org
In-Reply-To: <e5f0e45be33dc588cd8bb6f1bb02bd79b15775b2.1796880166.git.priyankamani2100@gmail.com>
References: <e5f0e45be33dc588cd8bb6f1bb02bd79b15775b2.1796880166.git.priyankamani2100@gmail.com>
Subject: Re: [PATCH] zloop: fix NULL pointer dereference when restoring a
 device
Message-Id: <179691727514.31811.6133384066055668606.b4-ty@b4>
Date: Thu, 10 Dec 2026 08:41:15 -0700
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


On Thu, 10 Dec 2026 05:31:58 +0000, Priyanka Mani wrote:
> Commit bdfc6433b2d9 ("zloop: print device that had errors") prefixed the
> error messages in zloop_update_seq_zone() with the disk name, using
> zlo->disk->part0. However, zloop_update_seq_zone() is also called from
> zloop_init_zone() while adding a device, which happens before
> blk_mq_alloc_disk() sets zlo->disk.
> 
> So when an existing sequential zone file is rejected while restoring a
> device, e.g. because it is larger than the zone capacity or its size is
> not aligned to the block size, printing the error message dereferences
> the NULL zlo->disk instead of failing the add operation with -EINVAL:
> 
> [...]

Applied, thanks!

[1/1] zloop: fix NULL pointer dereference when restoring a device
      commit: 8ef67db2781e3722441d2a7f26dd7440365198fb

Best regards,
-- 
Jens Axboe



