Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028932;
	b=w50eekrH4kkUnSInWrB+qqWJDuU41c507ycoeB8K2pPQfrbpw42A2/Rf4IrfYbgXlTXh
	 jkzE/MgofpOzzkF77W4Z4bR0QnXV718c0zPOBOqcwvOBwi+InPynk90Qq4P2UUvh3Rd5J
	 jscvyR22Z8GEm6DX9L7kewVhytjUAJXhysEiwgpvCOt2HFDiP7Jusgdme5ianhhG9LedY
	 KsuocFreIfbe8gT8Tmx6XFbuUmlUm1YCBaeRjsPKW9ey2v30fT2fYy941g9s1xsk+tJkJ
	 BK9M5BootZknbFKC5PWp3ZVU0y9MgI1H2G4ykHI6AwbjUranzz+hHYta5ISQ3ic6fig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AnaSl1GOzD85DFu70bmPym1ObuB6XuZesT+TjPjGuaA=;
	b=UtpoGCcb9yj6Cq82/ps4d+ThrNkGsr/JQF+1J53tabX00cYcdL7L5U9rPTj3LkytVkBG
	 5cwr7O5xJk7DxtyGJXwhGjxXOfxaM5ylyfLN3Ut/ebjsjkyeYVUZYFbavERwME7IA4xkY
	 MIeGm813c9cdvzE2IyCwElFChonTo7BOXCuVkmAAl4GwVcraHp8/XX7DQwXs5qTLn/X+w
	 ra9cthNWDi2o5G49mXgSKmApGSQ/QhvoC91Zd+b3Ex1S07q+m+cuIYXoJq/CMRlogWQFv
	 uR5u6u05w4MtABaFqe9PbG7eqDdpFytU9Qo4D1HUvHLDt2M+t7u0HDCHStqn+tcsXTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Qp4jE7Ge;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D126606A31F
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 12:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D126606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Qp4jE7Ge
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so10985715e9.3
        for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 04:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798028931; x=1798633731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AnaSl1GOzD85DFu70bmPym1ObuB6XuZesT+TjPjGuaA=;
        b=Qp4jE7GeAmy25hbiaJKgkhz6cw0BfNqJKt14juai4jrASvc50kI4AYDxSra1gANPDP
         oG7fX89LzWM4gtH+fq934E4WWq6hpdkwCBaIIc4jJoYFKxw6eIjPhlxfZFgJB8cmGiiO
         c4j0B4cVVmJDKiP4lrZITsJJwbk5oFVzC6OcMSXMdLf5Oh9I9wzxFvZWPQ4LzcYCyuF0
         ZXHGls6VtdLbDArlK2l5N0/RbRsasWDc3LVtuROyaTHSsvbqIc6Q6/cGw/UdDifxS49Y
         7IS7pd0JbZOv5afrnLZjU2JYxEYvowQXndiApYi/72IV24VpJits0HnXn47q1batmYId
         a0OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028931; x=1798633731;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AnaSl1GOzD85DFu70bmPym1ObuB6XuZesT+TjPjGuaA=;
        b=ihzE31wQuyTPkXPSnKtEveisaxAz3kI0oIpzbNR3CUQdqgt/gXw1evsRCwdeX4kaA4
         iz6FFV5lufRd/eKLY78olmGjHNePTTIsqMPJjicyLjQlJWZFRUCMLCuiD5Y90evduggd
         KZ/OmCBvRkRXYHRiMh8QBjzSfxAY1y9kZc4v4fWSH9CVzvDk5Nf5Ey2V+nWtoKHEclDe
         5XQxrapjgZV5FNU5eefhhNbQ6WImHJgLMyGVyOhz+T1RewvDCTacC7Fgrc8F517Bsi+U
         i0rBHkLE6t2eVWGcWLaCQ9TcyTzv2j9MycQeg1D2lMT/C0XNrMyyEkg6JQrzXDZJIGyM
         PXIA==
X-Forwarded-Encrypted: i=1; AL+hErFcgMauhQNTx0F50rOC0Ul997T03jfRcnWbJqyItFPaDyzod9qz1mDh8sGwXNJkrMp3CfrqNkQJFxs09g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTs9dZw6rYu5xlOMSjM495zgEsc2sUFzTZ9PAeEbFp+fc2jlzg
	BMz03nD1aZReyIlgOIwiUDsVXtZNGoqm+sxCET/61coeDp+Y7PH0pxsA7jqELptCD+s=
X-Gm-Gg: AZFdTZd5VRqpOm8bEBETXzq6qoY6TLcmOkyC9lR3rgCJOj/Lakk5QmFJ2KaNDVOnueC
	HuQno3g5vBSye5P8f8c5sGl2SRk0lOm/JTQLJly90BZhRmAQhTHWdrrBdTN2RwAH5kali/1UQBW
	NbhRaupJmPK6TLeSBPIJgZywVyOWumRjS1RpHWYIrNPuPcfE3ZXwOFz0IV6ntgCHSvZOL2GmXtQ
	wFX2Ix1pQs86Znj8+CW9zeJ1J+wQIww+sSeCRHDNVOZrZA6WXmbuitxXTM1QF8cyV+P2BJduiLH
	Tj2YhrLtiSFceH2jnbrMnRzJRaLlFzAk72lpm8iwq3yqDef3M+SEAphDyQ7YaWu8N3FWmVkdrIS
	eEZot/5o1OdAOI7Qv1lNO1AyvhKVACVSWBHUgFABmgPuW1Kj1yTET3GpuXO6VarmzCGjKTdt8/A
	AJmppKKr4mvapuCjy7kY87Dpc1LxQGrQ20iXSlCiUx3lAKa286SmQljE4JuIbs2yNuRRAW6ZeVF
	4YZXYAzR4nJ6qAJWKUIsxjcNtKJww50ymoHzn9fBTHEqz2h0Qdu97TUG/3joij/xnzIKH8zp2hp
	u5BHGRG8Pq8mWATheZm0eJwP3QS24w7/duB65HQ0s1HY6XKqvAjB8ipJSCrzscqzw6rK/P6jSOd
	Y6HjzsVhxfPRwl3K0Ke4yGHnbj9vHGfPsVLWsnr++fVksbqoMNbOtiAkI5Pn4UKOABRZPo9FaDo
	VoogwoXe4=
X-Received: by 2002:a05:600c:c16e:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bdcf8e49f4mr95888765e9.31.1798028930715;
        Wed, 23 Dec 2026 04:28:50 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm1533932a91.3.2026.12.23.04.28.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:28:49 -0800 (PST)
Message-ID: <8cec5288-456d-4b5d-a110-f2baee67c54c@clyso.com>
Date: Wed, 23 Dec 2026 13:28:44 +0100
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
Subject: Re: [PATCH v3 2/3] libceph: add per-owner abort context and abortable
 helpers
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222005849.455903-1-dlzhangak@isoftstone.com>
 <1797901131.6B29CB49.002.4jtcFk4sFGz23wJ@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1797901131.6B29CB49.002.4jtcFk4sFGz23wJ@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/22/26 1:58 AM, Daolong Zhang wrote:
> Add a refcounted struct ceph_abort_ctx so a caller sharing a ceph_client
> (such as an individual rbd device and its parent chain) can abort its
> own in-flight and future OSD, linger, and MON requests without aborting
> in-flight requests belonging to other users of the same client:
> 
> - Add ceph_abort_ctx_{alloc,get,put}() and
>    ceph_wait_for_latest_osdmap_abortable().
> - Add ceph_osdc_abort_ctx(), per-ctx active watch/notify callback
>    tracking with ceph_osdc_wait_notifies_ctx(), ceph_osdc_cancel_watch(),
>    and an optional abort_ctx parameter on rbd-only OSD/cls_lock helpers.
> - Add ceph_monc_abort_ctx() and abortable variants of
>    ceph_monc_{wait_osdmap,get_version,blocklist_add}().
> 
> Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
Hi Daolong,

This looks good to me. The test results are in my reply to patch 3.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
