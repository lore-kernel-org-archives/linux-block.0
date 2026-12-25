Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229951;
	b=DNja0CsnnQ+37bAp8fKmif4GboNZHA/AxfPeHbLestS2M7urQ9CeZKGpU27/dYxGLcW5
	 5osQWWvC53chB+SlHcp3EOvuilRg72v4V0+ReAKAbkoeU944ssUBrAgjFBN1pdqq5C4XA
	 CpGNS618ZNS/UslIyyyHy0kQqwdZyRtdJurqhtQHpBF8VuxPkp5ykkHstyVWPDLpooNLF
	 xcNeRIk7li3MTWhQrTbf3eknem6bu0RGoWNw9g41vY5f8oseS6yJqA562JLaVPAIZ/jL7
	 Ckd1aNTSgoB81+CobTnTUE9YNYaMLaMDPWJrJPjiGeqeheX/JfbJjzuEsW2MWoSpvxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sEwOb5sI7To7DWPXKJu4V57QqUPA2IQ9bFowQilyZfw=;
	b=Z7U+zb6MOGLqpgLQ/mYsdHFpNWEkNMM/XrCq90LdpxfMaI5rg2IWdfnMzAW7+JEG6XcK
	 Xy3HKYgTZHbGZGxbf57psYpva2i2wRcr3mAYfcjJImIv3CIZTP4M+1/8ImJTqb4hz07cJ
	 aPuOrWxtWNEV4osXvuth09ppeyXW/xoyoNHS8pKtqoLeJLhuofcW3OOKzBimHRzVSrfDz
	 yhsVpqFwDLLpDjuRuOgGZ1DyFvwXqh6WKmqB8sesgyxrCcBFMmoQ7XJ/RB1Y8CUpBPO8b
	 KL07oXIQ06NIs37q3cHAt4Nkx4tX2bO6wV7yilB1zt+k+8VmylMmHcEgVaPDjoD3MAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tx9+UZ1Y;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4AC606A320
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 20:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B4AC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tx9+UZ1Y
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38d387cb0a3so204837eec.1
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 12:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798229949; x=1798834749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEwOb5sI7To7DWPXKJu4V57QqUPA2IQ9bFowQilyZfw=;
        b=tx9+UZ1Y44L+5H682gn5sbPI7f87nkxECGJhNRN5pFplzNbAs//AxP+0jAAJ4mdeDB
         cBshuwSWWhqiQqFD2XeikuqfzhfKRgQgYC9eGDhyOnKuU+3K1OT2XMtZwjToQdlR4jfF
         kPv934h24CQPcIu/h1nizR8rzPzd0irRRb/DtXLlqc9w+txsIUJDzaI3Y6Ky4FVMy0UH
         0C2Ah0TSjBPfx7r6ecGM6vLLZpNTUpRzXuY7jFHL6igfZPf2vajN7fa/OMJDO2kI2TUk
         mUnn3DjDbvv2sAesc/okVDKjVgf0fqnZkb2pl7RWyyEAG6MCPMTzkFaPZVaTF9a9FrjL
         3/iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229949; x=1798834749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEwOb5sI7To7DWPXKJu4V57QqUPA2IQ9bFowQilyZfw=;
        b=dA9Wi30WptWoJPOZEHBNqFDF8BdjoGNSgnFZh2k2FBtD8qQXGOr70QgNVMDQQXmMwb
         LOTjiJfU/LiQ80+xH1s/RyMMlKU7xwA2if4699M6Tg3vyinbtoDTxCC0aaJEbaXQkiob
         qUKiG42v11hzfmh3XmF/RB6qfnMQ2vHM4ipg9oaqWW3G/xxA5tVwPg0szURjmIX76r/T
         F17gh01MnVUpxX3pkXxxjuWd4X/LO6zskLNQmDjZRC8JmLuBPMnp6usSl20LWkSCd4dn
         FNszs2B17sGDyMAFmuTzSClFC/1kODFXB8B2MuFaslyFzAltZMfIDmGzE6edyYA7ufJM
         Xjxg==
X-Forwarded-Encrypted: i=1; AL+hErE4sBcbU66TWKMaUBlIXQmswtuvkPy9AlyogadGgSl3dBl/xLe0I24WTkKGOtQ1qXLd8cUBSpknfh/XnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIBPRkGXDy08a1vVUJZ/LRhAfJAuwdaXeSWazzGZ8aVS3BkjJD
	YJBZA23g/d+uBJkcdHhfOyUU2bSL0wxIrMc/hL6k6FZyRnWhMOSOZY3gCkrGvJ7MJKmQCc0wkCM
	05bUGP0Q=
X-Gm-Gg: AZFdTZcI/l/erDiqGfj8k2ufaJx5b2uhKknpTVZqmW7QbCTbmlJh5ACsFl2XWYqE7Jn
	siUKQpMG+BGJ/eWA9l2//529jf9pw8kb4+CcfhjY/a8Tpgl0bi/NS2NYe2IRNv2Pvk9NsWkhtY6
	U9Zllnw4S2Y6+Tas/7YhxfPd7FMJ2KaWhEc+Gd4zlBgw2NyvFxECWA0276US3pcxelGegwjAgZq
	8EnCjVc7EsbpN+odsdY9sPTAArp4QOcnyt+eq6fjoaWqipPZEG5s5mrd4tU9n0+BigsyNvAi+pu
	I6ixd7LRrrJXTfav0Z6BopyhDeAFl+QV3Z6SWd/0Oupeawmtn09wrphcDBZYBRi3KK4fbg5E295
	sXc0fkBKYBKrykkIFW5x+y5T0nfNCLdbJ3l18QwzuBGNR2xf+G7xZog8obIEqATYSVCE6izF0KK
	ih+xuaBFPRDmAUis51dCiDNWHRuwTXYFfS0/z/qC7i0tpS5hxBCE/JneVQLl6pNkeFiXbtjC2uA
	FLCwiMsua3QS6Zu3dWtt2cEwS5s9Y/nRn5Rx+bGLOAUbzP1Q8VZ6oE7QXghRHVQzghdUR+mXDAf
	iAeOnarK8YsSBEM2qsn1Nemo6IV173v/AHxC1LIz3gI/f2QyFVTCXktXQQKZiSsmt4oYTqd3ygE
	Z/20/6roMe6rfVvgZ0jQFWDe/TwaBXhj0v0AJjbQNP8JBYcxlfNUh8zDP52/6ijXBqpW3U/fkiC
	mo741zERnKDNCIgbfW+g==
X-Received: by 2002:a05:693c:a8c2:20b0:38a:9d80:b4c4 with SMTP id 5a478bee46e88-38ad34a9506mr13595402eec.0.1798229949157;
        Fri, 25 Dec 2026 12:19:09 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm12166616eec.14.2026.12.25.12.19.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 12:19:08 -0800 (PST)
Message-ID: <04c2b2f2-5120-4b92-8b7d-e63b3184009e@kernel.dk>
Date: Fri, 25 Dec 2026 13:19:07 -0700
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
Subject: Re: [PATCH v2] sbitmap: Fix out-of-bounds access when racing with
 sbitmap_resize()
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <tom.leiming@gmail.com>, Bart Van Assche <bvanassche@acm.org>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K . Petersen" <mkp@kernel.org>, linux-block@vger.kernel.org,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261225201639.1058200-1-malhyuk97@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261225201639.1058200-1-malhyuk97@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I keep telling people this, DO NOT respin and repost so soon. Let it
simmer for a day in case other people have commits, don't knee jerk
react to a review and repost.

-- 
Jens Axboe
