Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796780591;
	b=ota4iipl3Rs1cjMp/y5LYvm7pEKRpoo/am+p80ocYtjT20QzcO3no1y3tGVM5eyiNKTr
	 mpf/7XVxKDy6CqjPIw0C0AD+L1DCL9l/h0w7iZsw1a8bMsgooPouvKnnJ1yjETaUDK9MN
	 y6a6jg+2vooGlhHMuHsp65jnEXBeQQ8RqIb+nkW7kNFHa0dmQH0c1gOUfza/DivcWTPAJ
	 0S6FWYblYEplBdf71m5+Wmy9EQCN4REoXRYt+f0Zfk6jzAi2Mof2urf3l9ODgnP1gVNuo
	 +KQ/6jOxjRnhZUXJLaEIgpbLmlJCtPrqWdxcpDe4ggNSWzRgAnDgTuMfW+wR5U40B9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YeN4wY8dsWtKp8E7LXqiuyTaU1YOuVIkgSptKnb7h/s=;
	b=2OWPqo8Z+IozHIwji0/Jct1OLQU0Kx965CI60FVD8mGg8Idln0pHzhP4Is68Vp+Y8fMe
	 kXVO//hoPws3w2GOnqY2Dgwh3VaYBDAnJkqh02mPqR2uz9VQCrumgNZR9/s0WWQv8By3/
	 GKJDWNQTA/ICLfIf5kdDcVVcM99q6q/cGUeAdGAJn/xh79b0o4rd7Z5DlYQEFbEM0yKdK
	 qNy5bw2XFPxfL7fYe2SP5+bxT73xgbo0+eK1vaFJ4fngXadx+6Qqcf418xeXzZl5Y6I7x
	 uRwlz4ragY/AfozjMBqnXb2iJaY3BNmVJeN7j/e7NZjdOPLU0m+zvAd3Xhr0mIu7+Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWUh2Aig;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27177606A31D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 01:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27177606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWUh2Aig
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so264878b6e.0
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 17:43:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796780590; cv=none;
        d=google.com; s=arc-20260327;
        b=DnH/nah8xO1NxFWdveabV4042dlVRimYZ4DXBz2l5ewGJVqeQUA4NzQ/iy0yChP3qq
         klzb3WPS2Abx11tFeY3rpGKOhUHT05tYNsGlKoGGSn6OJS6ifQzEFEtaes6SiwsfKqp8
         9BLRn4gtMVlid/+jqRb7kcs5DVwd7MqNXXtvDkA2hm9OXUhBgDtcIu/M3GMAJrFNNs63
         NqTmWFOh69etNRD4C3Lm54TrE0PQ383RRR2tyF0QxDy/1yoQPwYck6Gch27B7AyZlBnw
         LcdXE77RGdakX8tXlHeiyuuiueOcgqOdTtjoULBSCBjK6cKXsnZOTC+M3zHPf45u2KpV
         JkUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YeN4wY8dsWtKp8E7LXqiuyTaU1YOuVIkgSptKnb7h/s=;
        fh=Oq2Jwz5BvlMzedyQejxDT/7T1vniAzLEbfvkqx1CS6w=;
        b=AZ5PxDYMVZHXnB2+O89vJNXcw9jAHvGgdgyEGZFJuq9KrYErFKt+0uOD6B8R3yR/xa
         BId5r2CkjsqU0tFLR7PZNM5Zw9ooG1Qx6dt39H8RB+KzzpED0BUY9uVoUDkPcEq9eT0q
         2Gg9x7rGrj7FZoClMQ2BttMt97eUXGlm3ESIlj+08nqasWp1Wv2ffF4NaiNu/TZIJIYG
         hvkofevbwim01LqeCOS0Nu7sW7jC/CejUJIQFW3ahsiuUmYkYZepfT3an2+gZwlQRzRV
         N66Z2jEtw0miDqXCw8X1VV+MXXy8gfH/1gXY0pQ7J/aQjObzcsN0DAYx+zCYlixdiHO8
         ik5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780590; x=1797385390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YeN4wY8dsWtKp8E7LXqiuyTaU1YOuVIkgSptKnb7h/s=;
        b=ZWUh2AigBhnWCxZAV3U24qD1S52Vxcw2SGjtEc5/oIh9MSHpTIDoyoc4W2l9lqauYt
         Whp3kDOqbdqkwSuAIb0PfXe0hosUNQJpEVIM3FiZ3o6kMBSrZofCfZp6JJsH25LkqxMs
         ZhrhH2pLPLb3H8Kb6ZFKU00wgztLUJ4SYTeVia3+GsXIsfk8XmBriDt/jvciYUxAR61O
         FgROnfjtuXDa+7r7hM6B/Rcb15e7vVJ0BenpjaN96JWFQXZn/kxJeB2qQMbtyp2P+Bac
         /E3Fk+GfXXRKY2MT8mzm0m6WC3dmVNZk05nqzdDqljv3zH42+ee4IlsZj5Wr0ByZbWRU
         YCJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780590; x=1797385390;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeN4wY8dsWtKp8E7LXqiuyTaU1YOuVIkgSptKnb7h/s=;
        b=nRq1FsDkPlBW+G2/wTyKclmHE11BiPNLHmr6DEFNUqiFtx51z47/5ThKKfiIFZJyo4
         PzSbgOb5SgPsfZ7Pmk7LL3BLnAmcj+eSaEVdzUO8jAg2u7Ymua52NIZYOTDL/IAT2BM9
         uwPnsPXuoBSkt+N5cdbB1JwZkw0p3YplLEbx8A65100eOcr4wAumMbJYsiRpXn5qY5CW
         kWQOML3UjHnS57M0FQlLYWkqEym5zXcoQUc8rGrOxIzifXBjccIK1NGjdTktQpJpxsBT
         ULnhn7+kZHcIBjMObn5yZ5VtLX150p6TY/fPlxyddR3s3VKCWhkgHOi8mR9zY7AA53Xo
         VGhg==
X-Forwarded-Encrypted: i=1; AL+hErFifBP8cYkdiC+EPO9IIk5OHZT41S0E22FTCQw6kKMVFkghiHw8x16duWnuLX64oo6qZOO401VCaEp80Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEf+OL9p/If+Hp6vm2IgAl8oOsoMXeQxVfmcYN3wEzo2lyHW62i
	u5w6Tmcaq5yd5z5i+phnjl1rkKubmrfIRHcaOt96CyFIfg47vK1an2VrbXWS6QVDIlU7ENSZtnt
	+AANzdGsEmdGtaeZvdVyETcHL28RRWjQ=
X-Gm-Gg: AZFdTZclPUmFGNSzpTN8KMPVA0ntRlzyA461jKtb8+dbTfjuO9KyJ3/7RzYoH0L/uhB
	OZrzh5xnvykEt0b+t0n3gww6q3+ccgAQfi+oY9jn7a+tbhRNczoXzsFf45e7V6a6SYVFUL0wQ9T
	hwzAaYV8ZT5ZmWribNB30eGiIHhOGId/SpOI7AT7R47ZjTYY9nDvnCmcuMBc4n/aQTs0+tD+UzU
	MhvMQh7755JimiPoMaFcDG52xdAmEEpY8eCnV/u/2ym7pTezYU8zikYTeijZPixDe58JDKaxsTS
	n+6y0esr7fCcTvXGy2x3ad2THrzJnPH8r8/qdCv08bi0W/xu86sn2s1j2VnDWPR0UW2+brUfKY6
	5t0lWQU4K8ZsKPTIJlLaHX0S2h9Bhh86J8NjCw83GF8j9f5TzQWBelQc6sHzVUFyFzyUQic+Tdf
	+tJQK/C6W2xk7z/m3kB8VAb9bLTQLNvS0fejXA
X-Received: by 2002:a05:6808:16a4:b0:572:d0fb:ae57 with SMTP id
 5614622812f47-57f93d9ec38mr971857b6e.28.1796780590045; Tue, 08 Dec 2026
 17:43:10 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203003236.1514775-1-tom.leiming@gmail.com>
In-Reply-To: <20261203003236.1514775-1-tom.leiming@gmail.com>
From: Ming Lei <tom.leiming@gmail.com>
Date: Wed, 9 Dec 2026 02:42:59 +0100
X-Gm-Features: Aa3M54qa0tngBXvWWV26sCJ0a2sXYAvgUtXiaowTbqXXzIOZiw8cVccnGtaGd-I
Message-ID: <CACVXFVNqNTMOh2Z68b+w82bpz3NJm1VO623-2JPOR+BfHigevQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/5] ublk: fix completion of short READ/WRITE
To: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
Cc: Caleb Sander Mateos <csander@purestorage.com>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:32=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> Hi Jens,
>
> Since commit a8a79eba22dc ("ublk: lift checks out of
> ublk_{,un}map_io()"), a short result from the ublk server is ignored for
> WRITE, and for READ on user copy, zero copy, auto buffer registration
> and shmem zero copy devices: the request is completed in full.
>
> Patch 1 fixes the kublk stripe target to commit the full length.
>
> Patch 2 fails READ/WRITE with an invalid result, so that partial
> completion is safe.
>
> Patch 3 completes a short READ/WRITE by io->res again and requeues the
> rest.
>
> Patch 4 fails a short zone append.
>
> Patch 5 adds a selftest covering short write and short read.
>
> V4:
>         - fail a zone append whose result is larger than the request too,
>           in patch 4 (Caleb Sander Mateos)
>         - add ublk_req_is_rw() and ublk_short_rw_valid(), and check the
>           result of READ/WRITE after other requests are ended, in patches
>           2-4
>         - narrow the scope of unmapped_bytes and fix the comment in patch=
 3
>         - drop Tested-by from patches 2 and 3 since they are changed

Hi Jens,

Could you merge the above fix if you don't object?

Thanks,
Ming
