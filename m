Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798340669;
	b=Zwc7w9hehjubuYF+0I9C/jyTl+uCJxFvnn5zLNDk2OW68O62AuxeCSPNtfNX20UJiSP5
	 T1vpZ88GSneSAjSqxp0cj06T+zFJSmBAdC1T/apHSbD6DgzTzrUSxJjQnhTGWm2RTjHzA
	 rbgkvuThFSO5aI2ot+naPr7eU+oa9zlO5oUFZatpMtlCyfIlWHb8/iWYfhu/p8xEbRyJm
	 t1qH9DRZFA7dX3TXOMkOZYhTFsP+f3IVDI7OdS7vKbepO0TDFzLw93dFt/tzpwm484zUt
	 dRKqVB78IpqNdiMRKlyeE/FuiHlP9Wp0fO5/Dmv3fLTLxE42vE1yFwM1EbJt5nSDxLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YLe1KK1Gh2P7LpwyE6HeMH9CsR5fraws/Ehy+24zCEA=;
	b=c/hnFyz8jJzu4j9QqflaI/guggoT5agXs5ejdWOb2qivG7CwZPCfuC4Un/+W+K1OMHLL
	 gTdlr+wDcOSyzOINgdsT+abUSVNi9AhAKWnDRZhgNzJSLTnAFg/otQjmrDE5mI64RqFGh
	 ++JGn8XBBYBqszhBaRmsaFXZPvYQvZMQKAHhFfvY5ZYNsh7s29Xo/qqxFgMCHIrqocP7c
	 eDTfZuQ2/tvTaXLPaLo9IigsDrSsjav7fz+SS2dcshggPVJAGNxbbuRomLdAtXfzAewjr
	 YrfwpLVBLpQ8Vp2UlSeGCllVUWTmtZXz8R2ig/pXik8cD/DUXxd7jT42mU3ZTHWcGsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wuu00BsR;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E274D606A31A
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 03:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E274D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wuu00BsR
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so5763613eec.1
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 19:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798340668; x=1798945468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YLe1KK1Gh2P7LpwyE6HeMH9CsR5fraws/Ehy+24zCEA=;
        b=Wuu00BsR6zTDz3lS4Iq0bkFjUKL5JvIGluWM8pQwi6huJRisprj/wGn/Lw0+IBwW+d
         /LKX6ZwBqXnA0syXpmeA6E+Rb7bbpYVZwaL1Yj5WZ4fhiZb9p12bXC4X0IV/1/WdmiWS
         P3CJGkfeF3kYfMVZIJYiQmMrsik4KVvTYgYqP05nNCLhfarWfExGknyI+RKPHPHqJHJq
         HEXaMdUr+jEKeTwT78DurjjhgEH/kbU6tTptSJWs8c4/2AjO4VZ90yz94S70LjHgjWKS
         3juZscRnJ7kaMqdo7JJ8Jp68GASYuPTTxPRpowX+zKeDkPQj5RfpN6cslK6TnM8cjBA7
         ZbJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798340668; x=1798945468;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YLe1KK1Gh2P7LpwyE6HeMH9CsR5fraws/Ehy+24zCEA=;
        b=oeoEnkcgXDCibwevjJ1mCdUPH9k6z81gS5sBfqioh6A/bB+LefW1CLEouID+CnCJOH
         +AUKxJBo/GbCufO19DXs7P9s40x43YSw9YMb7hJgFNgbeiY67XrT3Tl2ucPdC036gXMw
         8D+TB7A/SyzgAJKTc422q1d05OaPs8iY6CaqN7B5V0CYBDzLCelglAbElKjl/RE2iLYC
         0VRKwCRt54bLo8gKP6fqmoDBmFyff9xSvirZFn6YJZnjklKaOR5KVhVVYMERyncE0aKm
         TVFGAhsE8RbAnNILtPQh2y9so9NKnwPPk3rQGyQC9xfAnyjy4eQDnG/oKI3snrDUzSy+
         jwIQ==
X-Forwarded-Encrypted: i=1; AL+hErFDNCVKq7aRz5WFTxh88XatLDKJsomOtjSyX3ZuYPhw+OOsPNs0g42UiFeGuC1jvkaby2Q6cCoc0wu5RQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYzMHAnZ2Cis0maJr356GjIfc0yiA9p666ULPfVMXl31WerK17
	6O51W/lyZzgGzYldP1PdpRhc89x5Apdx2T0q8EYPybFDvA3eJzu558gOkdB2H8qjNIY=
X-Gm-Gg: AZFdTZfJEEtyyisdnVBPiuL9OHOQNkx0mBlbYNwAtGSP6kCucr9XxiI6MWDue0DhT37
	aH9QH8/6Lg++lw08U4bUUDn1o4AYBwUwJmsGppSIkjxhP3zQvl/bJz0mEYBEzHekopsmxo9dF8J
	tEGG/qjRT0VpmbI4KTGSzTW6acHXyLe8jjhYgb1wDku+aF6a3FXRC7fmhV4lHWGGRa7xJ0AcGtG
	SSv9DqByhgyGE3zVjgIsJMWwjQq9PuuqWCYG3cMWjQwqSGMyVG+P/+ApNhFN7fUAmvWXr9FiV/J
	1zLHVCnXRtfmZwa6dw9tNQAVk7DTpE+n1E2GXZfRAgPXIvJU5p94oYYQzFZcd9tSxB0VOHSJ0JY
	T2W6mMty0pbrEJ0fm+SqQdHogIk9fSG+DFIOplU/Mw5CCGPjCNTC6cEOHkN+EqMqba+eUFA0WkK
	Z1hjDgBAdZ72//dJ0Xv6QBbnlyzMfBMSleFgS28/lGrM0TnmdHJVEOrQlW5AI71QJn2qPNay5hu
	uW4G9Lbz8eHmJ1+T+qPWFB85j5ksoveyL6P2oNUZeGqSwoQ17JosHINydzJdL8jeEc+pLkhsGGd
	VtX6Z2TKKEClpGAmFmUzfIgyUW1Zg0PyIdiDtdgqs0+BmgjHJm4HVjXDySc4Z08OaWOs+UK4HJy
	x/PYpNmdD9CBqenW2E7A4pHOOJ1ay+MjZw1YH0w6k5+jgFzo+CSSxXtDlvKrGyP7lSazFZk/+
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr25997983eec.4.1798340667850;
        Sat, 26 Dec 2026 19:04:27 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm28295665eec.11.2026.12.26.19.04.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 19:04:27 -0800 (PST)
Message-ID: <7d250c1a-8a60-4b1a-a7b6-1672cb54d1ae@kernel.dk>
Date: Sat, 26 Dec 2026 20:04:26 -0700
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
Subject: Re: [PATCH v2] null_blk: don't let overwrites bypass the write cache
To: Miroslav Cimerman <mc@raidlab.org>
Cc: Zizhi Wo <wozizhi@huawei.com>, Nilay Shroff <nilay@linux.ibm.com>,
 Damien Le Moal <dlemoal@kernel.org>, Bart Van Assche <bvanassche@acm.org>,
 Nilay Vaish <nilayvaish@google.com>, Yingjie Wang <x-professor@outlook.com>,
 Chung-Wei Lan <zwwe1f@gmail.com>, Niklas Cassel <cassel@kernel.org>,
 Kyungchan Koh <kkc6196@fb.com>, linux-block@vger.kernel.org
References: <20261226233709.2815886-1-mc@raidlab.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261226233709.2815886-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I'm going to stop writing these and just start ignoring people
that repost the same darn thing within hours of posting a previous
version. Wait 24-48h for chrissakes.

-- 
Jens Axboe

