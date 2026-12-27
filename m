Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335147;
	b=klsLzonmwh02CFvZCzRwxrEmYZ9DfzOkLHbWebYnfsVQFeCDrwkSyzjsxivnvAptj959
	 brXiPLR1tXQk7ui8Au2MRUFlrXtrGcg2V7QjgD5P+ILtMErW+/8Ohnnx8i8BCtBas1I9L
	 4hxn7s0d3oBXEmWqMDxUJcdPtFmHBpsu6NuBMtTVVipsmjgs2Bto5otREHoxfekwkUZlI
	 YU8XSKCPwtzrjYg9rZiKPnhnMgD/2T7m0DPxyP3zzhJxmMTS8xT26QjvXzGmNyArby5MI
	 ZDNkYsXn23HBPVGITX08eKXE5WUymJHMcqct6iiAA7Vfn51HP6fpCo0bFwBVDCjEP4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3yHN43PwvyBK5ZjqD6lqV/q6XWhCdSYLTQQLD9UHVHU=;
	b=ht3SwAkMHK80XJbItL7MENuGiXpx0vIYCeM733hl3egskykfNS3hRwP6XdV1UTzdtuJM
	 0q6o4qoR74eZWGfhNIVQ/XbgzOW0w0Au4QmMPHU9Gwy2NLD/Vgcs7tVHpTNP+NOPB5V2R
	 r+hNuIFGRCMMWVRxOHuw7QVIIDgrpb97+zH7+Ylq4yGDSWC8hC8ZUmvYz1xcDZlV3m4w5
	 FJipG8wT92FSdBhVQWkvI+SGMpeoUw1ekoJdLrDvTpIzrnvwLDMTVrVtGRw5q5Zsmo67x
	 vEVgV2LZj/yjCJXHtTzu3swSW+N6otc2VRvpAZItF1oU9CPsT2nbsV6UQxeQiotr8ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kZiI8O4J;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E09606A31F
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 01:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E09606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kZiI8O4J
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso8509132c88.0
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 17:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798335145; x=1798939945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yHN43PwvyBK5ZjqD6lqV/q6XWhCdSYLTQQLD9UHVHU=;
        b=kZiI8O4JnR6I9DA7tJJPio39OacWKcEwvdD9R+81WW/df0tFcDLWUOfHwkyR4Pp7ok
         uam94Hva2K6ssCyfbDtCO7H4Fze/GlsWrqPD8WpqOWK7o2hVSopAPeI/zsIvlyiVfHTJ
         eQYsVj1AcfFH68phmArVN55pnu2l2recLTaWOFLzkGfn6LOMd5kabn983xA53VhzKqUL
         TZY//VXVr0jg7bscOns6p854JDDA7aBqHMhAWfvIg/fceNscPzunhE79rEEELTW1ANjG
         ooLeiSkjxEYY+ZjE4fGo/+meqDDfn3vyG9n8H3vyjtDjJfJUzOav/2wDLGuSNu0uwO+Z
         wuEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335145; x=1798939945;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3yHN43PwvyBK5ZjqD6lqV/q6XWhCdSYLTQQLD9UHVHU=;
        b=TDqdK4+EzUMy5kuzLHLjkKibK9UGU3KqF0JKFxIGnfi77uH78slzpgQoJNlVBpa/2F
         1+kSbjpH0ezZilPIP+JRp3N3o/PmdRe1+UpEahwI6mJDt4hkQCAwybbmWIrVkmT6bv5s
         rMT6GwAeF1kFGHELflymlhX3L3FWjTk/+Atgbnp/5C6PISocEMLBF5S6t/HZ7wUeHT/y
         VG6LJIxV2mDyIdIlvyGMzfCOiY87a/832VY8qZjEjH5jMSBF+h6SiWFCKp7kCx/vxAyt
         E0ycAevQ5TPBiuIOat7OM+rKNkGmCVspoouC5I4zonrv+Ue6XhrDZn+g3CPoXb28zmpz
         7plA==
X-Forwarded-Encrypted: i=1; AL+hErFJsdiSsd1+uqnf5gErV75pSTvTS4ZKxLBz7S1CQXq/Rnw/bMhKFzuyW74DXbDBE++HOhGT0DYPwKsyJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF2B8mSYgJNxSfWwrLfd/EuG/bPXw1ffZ/aYmiTHujWEzO5Rg3g
	xCUVWWfSgA7pxNnhyhtbEPychrEcQ7ewyOuNcixp6e8zBJE69EM8xp2Xcwzxq4Hmih8=
X-Gm-Gg: AZFdTZcEFDS1d49xBEXqU5wQLGtKyce+Qf6h4L8uhzwy8SlR6bEyQKhmYTol9LFKkVE
	KB4JaJ/GcIcN44adqEHtBxv1m4Ycby1VQvNCnnINVOFSpE6MU9xBaTqS73t6+skjlTwcwa/IGfc
	EoWrUCW+y4S8/ozCYNQrMgmYbBgVZiS5pfOMGM+Bus703k3lNl+vT+f6A7ZzLD69COfgjdwmpK6
	Pm17mryyMJr8R65Lx3pUY0Jn/RToaMR/2+HqEqe3SVVb1LAF/qOO/JGXR8rgtXy8lUm8OtIwYXx
	nopILZSTc0h8RUAJEid1fBG6wc4A4IpPtQ1ctVfEhl2Ec8cBUEU7bAVUwaqDPJ8q/BT5i9rFcB5
	1U79EzEtY34EF7guQON90r0HzmFRz2NU0nQgr94TxGvRKjqEpHro7s2IRzXpUEE+BgNpdd5AaZm
	2o0/rP2j7cE5rhkB7IIBCmW0Aq9nz1Xah/d1gc/IO3VufgZLsWndIx3skkzVUuiOAVY3DJVZmYj
	r6l/pvHbEom5OlgN/MXo5zYLoqipQKEsG2hmOUWaVw9l1W1h2bVv2SUS6mvCiv0pNSRD72VxTRD
	0+J2LgAp8VUKXpnbfQuGrpoo82MQQsZo8Tem3Vi4os6Myp57wiRr0Vc+U8hdXFZTmZHPdPgrztq
	3BVPEZeEyZoEJ9qkwtG/OZmOtXwZXLhQpCWZySsyKqNj21U6MiNePp9zLrNQtb8eexLzkknqk
X-Received: by 2002:a05:701b:4591:20b0:1b5:d483:8351 with SMTP id a92af1059eb24-1c9b731b746mr15180922c88.14.1798335144701;
        Sat, 26 Dec 2026 17:32:24 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm81267506c88.11.2026.12.26.17.32.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 17:32:24 -0800 (PST)
Message-ID: <4e403afb-27d5-4caa-b4a5-fc6c060c8d9f@kernel.dk>
Date: Sat, 26 Dec 2026 18:32:23 -0700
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
To: Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
 Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org
References: <20261227005227.2027811-1-qwe.aldo@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261227005227.2027811-1-qwe.aldo@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Welcome to a 1 week ban on any of your patches, ffs stop sending
a new version within hours of the previous one. I know it's all
LLM and you're not doing anything here, so maybe tell your LLM
that it's always prudent to wait 24-48h before reposting a new
version of a patch. You're just making noise right now.

-- 
Jens Axboe

