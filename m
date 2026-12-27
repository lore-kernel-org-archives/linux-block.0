Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798340368;
	b=EgrIAZwz9opBv5ebGJNuUbll8WZZ0YyTmYQGwgpjk9SrSvfE0UxTQz0NKivWuZWEudvG
	 BKS7GAnS4ROiwHIp47W7FIsVUOj8tBeKT7U3iL4Hgr9MVghINpCNRO4MWWfkLGtC9m0tP
	 f6IlJQVR2iVsOCvGIowllHUFERcbZ/x8GxYnMPpAJF77amrB72DDFJtzFlztwCFaAU7vv
	 dvI2DdLZ/CeX3QoGiuCvwxIO48coT7cvVqnGnSjjRT6qw/Z8MoB/rrAeTbfA2reOJOeEj
	 QAbRvwM8ZlJu8BpK9i4SUQk9ysnc3DTPaUONzyvwcqYRmklz0Ukrx3b8zVTtp8gz/qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VovPwHcjpIyPkyc1poI+x81RUc0Wsfxc085lk8/LYgs=;
	b=XwAbk0vs+TuZn+3zOKotoU5oHm+e4CHwF+c4f+dFwGC1iOYCrdc6Go1tQRbHOJIaGRJG
	 AQItaDT176LxYprdSbchblrfRdH8ciRurkZl1wpEeome/xnTbT4HdgqdU+k0Q5tNI5E9m
	 4b5Nv1mOEgoK+MbUOvkWzvU+Emki82tbssPZyDvsibMfrbd7RErRnc1MqkQFM4GB+jR+W
	 r5DaGTctEITY8FVK0bp5/xSnS28aRZpvse50MHpjJV0CjyGdy9Ur2nd5nOqKv2NVtdk6W
	 A7y4Sv2eMlRM4G0CcD1gS805BoBoZYc86GPkOul74eGxvYRH59kt9ypiGcm31uvzHoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=e13p6pOS;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2586606A31F
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 02:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2586606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=e13p6pOS
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b546061d58so4342983c88.1
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 18:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798340367; x=1798945167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VovPwHcjpIyPkyc1poI+x81RUc0Wsfxc085lk8/LYgs=;
        b=e13p6pOSrPHckxrqPAutY9T2+fY8iqBRGqvyTaDOYf+5ceMjFt1yIvL1GBvKvc9K2U
         w4YBpdKTkIj1o2FIqTAE51Mwd8JiUjDekZuVnd9wZPh636NYI5X0/itQSjTnzubDyzxg
         CF89k/Je9ayPodv8vrlRihOP9oolwT9LVy9Qg9Cd1h9f01e6lwGd7XSw3T+LG8VtJHFW
         q3Ltalr9RxJdO52Ru73rjN/+WGwGG3b7JtukRjvWvZWeb/GeJzr1MtaVz5zEVUteMpC9
         Agua2D+sqX3B3PGfuyWYNabC1z//Gz3PwBqPc0tE1qZjYfESxjwNN7sV0SLGFJ5dxDef
         hg6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798340367; x=1798945167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VovPwHcjpIyPkyc1poI+x81RUc0Wsfxc085lk8/LYgs=;
        b=anlh2yRndSt+bbHZlfjZDoajeittzlamsUmy6snAGa7jXufP1gtPAA7j+xbAQEmNld
         aYX+ekj/l7S0o0S8z/4sJAcfFtCtdI6pO68QJgXRACOZ8iN+0Z8Veq8sRAutOlr/r0IV
         qRTxDpsfPxzDozFgP13TP5Ql8S0oswyS6ivJQwsJLDkTqUW0EzYaIMkt/HgRZIPvs0Wa
         zJnEi7N7wl2/w6Jvcnb5lg8h58mBi03+stHcvd22rn4FoT3CgtxK3jWyzc5pNHh6KmbX
         HQS9M+foT4Qq/Ya4pqrKZmDgjWzy/KdAJcEmKxQ1TwfeRd5nYPHsiRtyb+1BkJ5UmNAX
         RecQ==
X-Forwarded-Encrypted: i=1; AL+hErFHBHvVEt8ratDcIsUFxd+i1zy7A33L0YtaQyw2PwTA9x0iodY2rBEuaLElU+/oea1p6DCxAz75SVJASg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGveJdf7l8R/bSbz8OG++iosOMT/t+cIYUBnwzSisvNEkE2YVNG
	a3WmuODr06gojlbNGTVmO28NeitobOyYiHJCcfQlbl3obcfkLlXQIM/3u4HP/2tyhHA=
X-Gm-Gg: AZFdTZeDgGYOpekIRthEnUN9yvskZU6Lw/04fHNnRozfBFuYNLDTWTiQ/3urjm2FNh7
	VD0rYi6x7G92jjlXJD+mcaUhmORM7SpeAe39rYCw3yHW9/SrzRGXvqZ0vnOXv0pI8zzzIIb/AXa
	m+JF5WqvmtR53+Owu/4iZRXKmDaB3gDmQgzSMen/HnuuvKgpfjVq9V2cEZE2SucoVg3LiO3hsbE
	UYP6J7DXuT+nnltCrjsEYyQ2IrKB4aFdoF3Mq6E6J2wugc+cVngBVQZZkzFSr4YP1qH/xDA/H1s
	pggYGG/ThzRaTR/gM+JVgczYiwTwmm2lpRwm0mdKVVYfnIZch2rLEsak9Kpr+oo2SzvnVRwK46P
	q2OK1P7Q/sxzohmrfRezKm1/+YrDCKibcIgMFbBg8N3/R7e4tUVKSgUI7AcgC2rbd2g+yPFsqYC
	4onKF66lrStF4vyT72kNA1YEycoit4zJXpOC6y8WxSB5ak2PvAJTm2s5hzygzbeQLAajbx8XMoF
	bU4CaqP/dZTiQeyt1UpL+NsmBtMWiYFg+ojBxxfr6xyaJ7Xv/zDG5F6kNho+3KB0NTCzjwSCH/h
	okMx7gpJVJq+8TO25m5uDJDXqZ2vt9BzRxHQ+F7uIyHx1w19IG0SAI89ZOnqc5fRsAKIvyzPFig
	mlBSYcTKlWSWg8h6V4HXgJdiQWZMfIEG4ecP1qSh73K86fWMIr9kUFGz6MGfMPxdT+aDd5bgU
X-Received: by 2002:a05:701a:cc22:20b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1c9b7db27f7mr17362170c88.18.1798340366741;
        Sat, 26 Dec 2026 18:59:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm77946975c88.8.2026.12.26.18.59.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 18:59:26 -0800 (PST)
Message-ID: <5acc30a1-38bc-4979-87c5-dc7354c283b1@kernel.dk>
Date: Sat, 26 Dec 2026 19:59:25 -0700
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
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAP48Hfu3DyV1YFSifZQAs5Um=_OwWvhkqNegVTLEjxcw6r9-gw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 7:51 PM, Aldo Ariel wrote:
> Hi Jens,
> 
> You're right about the reposting cadence. I apologize for sending v2
> only a few hours after v1 and for creating unnecessary noise. I will
> respect the one-week pause and wait at least 24?48 hours before
> posting new revisions in the future. For the record, the KASAN report
> is real and I reproduced the crash locally with the userspace DRBD
> protocol peer described in the commit message. I performed the
> investigation and testing myself; this was not an LLM-generated
> finding. I made a mistake while preparing the first patch and then
> rushed the corrected version instead of waiting. 
> 
> I?ll use the week for more useful things. And tell your LLM to look
> into the error before writing nonsense.

Excuse me? Whenever I send LLM written stuff out, like reviews, it's
clearly marked as such. Your bug report, patch, commit message, and even
the email above this reply is CLEARLY LLM written. If you're going to be
lying about it, then welcome to the block list. Patches and bug reports
are a dime a dozen, literally, these days. Any moron can do it.

Bugger off.

-- 
Jens Axboe
