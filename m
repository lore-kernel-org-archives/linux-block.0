Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798342676;
	b=RDUUARzXp7UQUvUzdvNCqb2BuQVaL/UVCshQeXmWp0reCkwWyT1QOOgx5lvQjYMN/K28
	 fOSRQlmnXKYPkWC2h0HkxrvVECjvl+1kY+S/DAamHRg5sd25DPX1yRvq6rUaRjur7ODDn
	 qnNtA/zjp4sMaT2haWH1b73bS3tjPkmMyTW2eyZdGaR7F7RiUG2G4hr7PV3h7t4lbaD3w
	 1gJlskUjoPiAwDLeVn4h68oYprReFmePRMsSuAGu439daQZXXyVWgvIYmK7I+ekAKYJSf
	 7Ttv+o3EZKXlZq/LCzDeFVuG9K1mYSwFc56eo84EoWZOayYOCVlBuHAvzvDxGmNi0Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798342676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xGnB2uDSfRUqKOPITLGHGL2fFCIgIjiogrycBHlUCKc=;
	b=wINzVVNr6J1Jgf+Y4VFtbg1/uSFBNMx89i5MtwkJyZF42DxOIv/KpP/BvTcHEpjaRVoY
	 7BDX/PBF1aeys+rvwhtSO12JO7XoDurB1NGj4yrcFR3O2YosichkE9rKS4WNN1CXDxemi
	 6vSMaELihQxgGNdfH7J3OLFI0l5xFpRHHJKhvFk0CldLIzuOQH74RHUlmZAmv6JsF6QTT
	 0m/L9qGA56XroW6gsOuM7G0JdhiipxoADRMz8pSVmrNTFsmRodGvjLNoE99ykwPRD3VCW
	 qPVsW7etchIHwt5rMT3ItvzqQrFgsoh/t5wQ3Co6XR25QS8kGnnNmtaF/S5+WHuvAcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="v/92Mgp0";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F329606A31F
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 03:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F329606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=v/92Mgp0
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso8017964eec.0
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 19:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798342674; x=1798947474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGnB2uDSfRUqKOPITLGHGL2fFCIgIjiogrycBHlUCKc=;
        b=v/92Mgp0ajG3zc5h2U5N8w+71eq/L/Ykc/vKzvEzFqE3DGgUGiVWJuVmaiKWHGYdex
         BRscJa1Rd4DW6Gyd0eO/JXb0XyjtC7UgGUyAzx4is9JXw6NqR02X/4j7V9ckhViA1jtL
         zxTbbL3Yl8j0JYtStB9xIPuDIJD5cdiVC5An847FSbjtCs1sF14EI65c+A8yAc5Ui0Bs
         +9thCBzguQTLi7T96NPbBhteDOlcPZSFZIy8vLzkRtzz8xTFMhDDlPue0n7ixMee+oQC
         OqPadO7BYMuiS1YQucQioKF50Sr5byNfnFK6HslFr2QeXDEXQBosGPxvg5hA3h12go8Z
         mWXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798342674; x=1798947474;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGnB2uDSfRUqKOPITLGHGL2fFCIgIjiogrycBHlUCKc=;
        b=19Mmyi4NhkdzMYTWyYo4ZyrT0si4bEKLsWoEF2Aoq3T6aSjUWMkHMcREBNViz+u7oW
         AU5zvvzyN05m9DtrjYldwIA48A/6sK32g4F5H6eCdPhrrfjqid8p0Vyag71q7NEeIM/y
         tqIteT4BggZ16dI1buvKYsBS1CMm4QZHIla8lcDvofPEpxN+YHa6etVw9LbDYg7CBBQa
         mgXGejA8fK+bRvuRJQ1gb+gLb3JsLzCVUNVZ0uLc4ZEsi9xCDQooFIyobGZcZyaQ9SgC
         SaFfWqF9HybqbPEQnoGNb/iquxFvYYnz1/hzS+I3hTOkCtA5IgDXBeRr61RCIuRp3LKw
         +tfg==
X-Forwarded-Encrypted: i=1; AL+hErGrSdrwIl/Fs5UIoYO3weicRFXkwDjYzAwF9Dnnj6RuvunQTYWWS9iIf2veTgyE3tiH3abk7YAR+yrNQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvJLDWsvJVolcOVtqF8nbR9I0+2suui2/YWkXP08c+LN24oEi4
	8Pj6IiEOfUl0/E1zYnbj7WG3ip3QB7f3SgjvuGRSxPyk98tlahsYjeAH4xBkWDZOPEOTSjlQX7s
	xcSKwtoE=
X-Gm-Gg: AZFdTZd37Rjg5ie/fNz13gNjvMkqBAb0p88m373mnHbbsw2SO0ZLcCBWJ63kk12L0qW
	2ujQqcAbn4ARu/eMkzeydaF1DxutgPtnZHNflbSfeAYeZz/kXvPotBWTk7BpO92vQgbJibHhjGi
	wMOzgQ5LUc2xhgCy67PDU2w4IK4wPVpyqqbe0SR2ygoup8FQw9/b1KOgKLBBHVPdE9KjdRvnO3x
	PjVMe51Pszd/XTyZPahiBiMIHtzLp/qGdDl0GRUM5hfChuubGPtr+TpCh3JMwphizhZDP0qwjGE
	VKIoG+u+e2euWdVJX5Pxp+O/rojoHvch33FtwMePR0EbnwHH5SohZo8sOy8AFlf51qbKyVgWYf4
	DvlBEILpf2EpAFbnlJT7fmGm9SoVJn0XLOpJd4mYu2tx9zSzJyMp+FvbePaHkkb7NEe7c/tnyMr
	nfjzeEutO6lZ6m+GaTIGhYH7ORFwPvZFHKOHck1XLTi7c81RQ/3dV8ZwRFLkJzCtWK1OZRKRDcg
	2LulTdBddwn604reEKo4Aomii67KO4FyY+grQ0+aiCKmfYbQxJA//sR0sc7ZBLAtU8LwL77RoTk
	YoUHFBITOPsnxaLQT1JMTVcbL0g8mRFsBiakgJpxJ+IkIqW8zADY5vwNMl795jQduYdtNB/Db2q
	2C+xnlxTu8CJfublfem/ORkxl59gnVVqkkTtQQAOlPPNZa+Mxh+G6RKQ26TggXWMhfetzxouCYu
	UFtnG5H+VJAo72uKA2eQ==
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr25989925eec.3.1798342674539;
        Sat, 26 Dec 2026 19:37:54 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm13953918eec.10.2026.12.26.19.37.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 19:37:54 -0800 (PST)
Message-ID: <69b81b2d-87f9-4cf2-85d0-4987685314dc@kernel.dk>
Date: Sat, 26 Dec 2026 20:37:53 -0700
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
Subject: Re: [PATCH v2] drbd: reject a Negotiating peer state that comes
 before the UUIDs
To: Aldo Ariel <qwe.aldo@gmail.com>
Cc: Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 drbd-dev@lists.linux.dev, linux-block@vger.kernel.org
References: <20261227005227.2027811-1-qwe.aldo@gmail.com>
 <4e403afb-27d5-4caa-b4a5-fc6c060c8d9f@kernel.dk>
 <CAP48Hfu3DyV1YFSifZQAs5Um=_OwWvhkqNegVTLEjxcw6r9-gw@mail.gmail.com>
 <5acc30a1-38bc-4979-87c5-dc7354c283b1@kernel.dk>
 <CAP48HfvCVzYS0CFwBejZWRrTvvsx3a3-U8VED9nQ_E0dz56-TQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAP48HfvCVzYS0CFwBejZWRrTvvsx3a3-U8VED9nQ_E0dz56-TQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 8:26 PM, Aldo Ariel wrote:
> Who are you referring to as an "idiot"?

I didn't refer to anyone in particular as an idiot, I referred to the
fact that even a moron with an LLM can find these issues. It requires
ZERO skill. And pretending otherwise, or being dishonest abot it, isn't
a good look.

I expect a modicum of understanding of how the process works, which
includes how replies are done on our mailing list - not top posting.

> I understand that it bothers you when someone finds a security issue
> in the code you maintain. I won't bother you any further; you can keep
> your flawed code. I won't try to fix issues in your code?that?s
> something you should be doing yourself. Any idiot would be capable of
> reading a KASAN report to detect it.

I don't maintain drbd, other people do. I have zero issues with people
reporting issues, in either my code or in other code that I don't
maintain, but that still falls under my umbrella - you may not realize
it, but it happens every day. Has been so for decades, just more so
these days with LLM access. And unfortunately the latter brings in a
bunch of people that think they have discovered something novel and that
clearly is super important, when in practice the next day someone else
will send the same patch. Because that's how these things work.

I suggest you think about that a bit, rather than play butt hurt because
you got caught lying about it.

And since you keep wasting my time, you are now blocked.

-- 
Jens Axboe
