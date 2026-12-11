Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006134;
	b=1Jyh46+ds2aJ+qoDMGTi7RwasNc1SVhfD4+JN4h0ubnYurug/h36U0mzR2LIRJuIuKkK
	 kJrg5FmeUP3r8nL45Auwi4MTmBGXw4HflwInekEizs3fMSki1sJjhvHo7/4cfYrCfAL4k
	 L02uhJQU0NBOMEYHniNH/5vP1rTvn/pHWW+3KgGf0I01qLNJS9IcjK4QIJaACLv4ELym2
	 hB7Fw1dSiAFtFzllMO0BgidjecfvPkAxt3Wf2FIKp+UUdrxPgd8DP1rsavTP5jzh/H5b8
	 UCXdb5HiOjV89to+rRWO01meyCn3NUfmEob7iUHdy3xGkP50n7FY5rUVSgyY7gSwGYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/zkSZ2VzutjEbzSyggEuSiMtJTGVaiKddWMBqHoEs2c=;
	b=eTSnVGOTZhHNlYSAp6RV7Z+gPkMooD6QSEV1Hsq8zEOxk1EubF7npLuE6m4vw3+fx88A
	 MShsZ0qd40HGx0uAI1kJAAnMIiDT80c9+DEMePJ9Kc3Cyf0P9Wm1v1vDj6wJl2Fr18IUY
	 mTUlhkIVeKknkP7MA0cSf02ZKAphVe2Qhf7CbBPuYxvRb+CiinQLknEi4R3PcxVHWL/xb
	 WVb/2Ho2q2I5NZxK5B/vHBPwx3fg3xCMst98CnytofuJdL2UZ4g7QWGdLE+Zu/JTjP+gC
	 uwA3tr/0kqekSFC9MQnWZs9XCvcq+0MUInDAgaJeQxsKjzj5FFxQpAdOA7FkfMuM66w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NCEpK6aM;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70951606A31D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 16:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70951606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NCEpK6aM
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2efe591a1f6so4393935ad.2
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 08:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797006134; x=1797610934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/zkSZ2VzutjEbzSyggEuSiMtJTGVaiKddWMBqHoEs2c=;
        b=NCEpK6aMKGdVvK4YcNzOaliGZ5MydmDn9G89jimxMrI1K9TK6x/uT1py5hSVdoUnPs
         Wa7Pu5ODazemoSD37ZvbaMgDOVa74Q0htF2A43Vux1EoKvGtKBaMiDO33VNJq0ysJkaI
         IDQ2y2XWjSyzmXP0LqyIP6LKJcWUGI5uXneP5QKiMQtQioIzvwfxbTu5D8PQ0x17KPeg
         JdxhvaDb8wd2faTfJ581pJi8BPpEOFrSnMVaVDCGaP0/thw3qTAGcUBr24z+IzP47VMZ
         rWBStr8or9i90FqmASEDEBjRa3Z4m9lCcVgU+mTN6kRqZQ7UP0hcpFkYN35hOaSRqdt3
         jSug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006134; x=1797610934;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/zkSZ2VzutjEbzSyggEuSiMtJTGVaiKddWMBqHoEs2c=;
        b=wnY/qZ1OthdKpkhC0ULKKqtLqAZQ5jMQCO42uWvTFMrsQq8WNuhps6YKQiT4rrq4Bl
         WH2vRdd+2o3A7IBH1K1uL+GTR0A0pShSV8TP9CI1/qnpu+oSl1ukIjur43ipMvqULdYY
         YtD3DvhFlOKJcZ2sX6lyyn4tExxjneF7FCkQKBH8TkaTH51F/rSKQoWcuziVgvS0qjII
         MANCvEZzwIe1VZ1N2ZiB7E1yxBpti/nfv1xeu7UB5e7GS8wQf+H9FBxEN3gDQ1VJQJVw
         9N+Dnj2XGOCwZCjGDVVsJYJDstCpuxuy9ynHxryJcaJ/jtdoP02ICczY3NKKP8RklkET
         wyCQ==
X-Forwarded-Encrypted: i=1; AL+hErEXr2TX88zXBjDmtWP0Nt1LblOnLgCH3drPLbWYMzXWt81dx8BDT3BgRofWOcPE/KRIIjJ4Vs+5iW8KPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG3TFmkEuSqJWffjWE1CuifIC1puzBmHL/W9qT/q71YlLw9qtrN
	4db/9uEV01hneIJfO3Rg8/o31jvoQlj56rVA71rJdFa6uHAJwldSQiWPhSlO+quSWmM=
X-Gm-Gg: AZFdTZdfQvJoWooSGGCA6Kia+WhW6pt+q/uNlcQHmFJ3uS4vjQJvglerTAg2XQ3XS9+
	CRbh/pS3SZhRj3/GnuBclEn+njWtaBuOQ7+p977t1LDMxMGKx2Q6bll9YSWPKSG2gE2WCk8e0oa
	NSa9t6Vs0lg2dO1alRPMzBScMjsxHVxCqy8XCAlZMi2S7nw9HNMqenk6XguyeMR2iiskeyhj4V6
	UuWzuOyE0lWZe8l9LXGgE96NfkvxehLUkAp/o4wwhGkTDYJ8A16Z9dQ5cMfs12LM8FUBUayVHKu
	i8Fau23GLJCfgri179s8697Sz62OMJJheXFWP5mvHrHFDGM1jEkgt41u25uI9Wz9qMDfANZ9uch
	s29a4BUAvmJlD5O0GNm/czaAqlUAUyUlCHTV//aa3BoEHJ2vaQXSB4J2kaKNvPumwJSxiADZtRh
	bTD6+9LQFx8DScSnysx+uQUwVDO6hxu8sl9+OzjxUh6oxV5DdPBCVuHh20A86djls7HNmyru8bO
	tZMzBcNrqvkI7B/xhTleBdxJgErwbuXEdHxCq+BKMrFjaCPEABR1IBXIUtXJee3vUMDxo9yaXdj
	CRUuN1MOn5/zbIS2hNtscAdlo+KNJZjg/knQ6gZfQEUgCU9BZxk9z6zt8Zbb03naEgiIsCUEgky
	yV39eaGAPjuHDwPg7LLXZh2KpeDQgOdxel4ZA5X3O3952kBga
X-Received: by 2002:a17:90b:2886:b0:3b8:a67f:995e with SMTP id 98e67ed59e1d1-3b8ba1c5554mr2792079a91.1.1797006133612;
        Fri, 11 Dec 2026 08:22:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm4369147a91.7.2026.12.11.08.22.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:22:13 -0800 (PST)
Message-ID: <7d4b258d-9d2b-4e78-a8f1-5c74cf2f9a03@kernel.dk>
Date: Fri, 11 Dec 2026 09:22:12 -0700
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
Subject: Re: [PATCH 0/5] DRBD fixes for 7.5
To: =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>,
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh,
 Yehyeong Lee <yhlee@isslab.korea.ac.kr>, Bin Luo <luob87709@gmail.com>,
 Wentao Liang <vulab@iscas.ac.cn>, Linmao Li <lilinmao@kylinos.cn>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/11/26 7:46 AM, Christoph Böhmwalder wrote:
> Hi Jens,
> 
> here are some old DRBD fixes from the list that were never reviewed
> and/or applied, collected into a single series.
> They fix the in-tree (8.4) driver and are based on for-7.5/block.
> 
> These will conflict with the DRBD 9 series currently in for-next.
> In each case the resolution is to take the for-next version.
> The next revision of the DRBD 9 series will be based on a tree
> that contains these patches, so the conflicts will go away then.

I'll just drop the for-7.5/drbd branch, send me a new one
based on the updated for-7.5/block branch and we can stage
it again for test purposes.

-- 
Jens Axboe

