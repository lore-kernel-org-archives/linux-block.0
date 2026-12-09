Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792316;
	b=bpSEhS8vKMbMn7D7skCIj9xhIO5q1bhEc3Q+23fFdJ5+syQqfEZoqLeHNHcG+zNQ4uku
	 i4A7jazcx+iTKiGxwEeGDsnpU6lUGfTCXZ5eegauPS6uFrokzwVBIzbqR03LEYQiatQXQ
	 pN1zTPC1aJ/Zl5M3b22CTROF5hCfyMbsac9K8zWgxdmOFqV6vUMn2wxDm4XIPaLDAZQdA
	 CuR0UEbI9w0je18x5rhJMUEE36MlPQRUJ2wcexddeV99mjs1dZ7RoW8QNnogY/UolUlsb
	 UBJ6QmsdQ53WOD0HbXEeckrOId13NQaLSJHa5Nm5ynWm3Oun+0rbhaCVEdEl+gc/KCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=jf2Xm/snG2WxX2FQR4E+vzUUZDjvifXrNFL9WNRSXuE=;
	b=yOHyWCILHRPSZ9suqU86CoUPZ77sC1aEvQvX2/YyLmxavRtWDEKurT1YA7AqnWDyAK9t
	 itTEztMhIneEb5WDv6zWN2uQNLdRR7oj88IsL2WFN0srdOkO8TXj6W/APbX6Crr9TsMgh
	 WvTFzTZszwql8qk9/o1hyQgm3v8UmbLE6a2PnEWiKNgxknFH2UJOpZmPp7qPA9pJkLl0b
	 YYNWmIkdmDhMSARfU09sJ+aqCXH4ChQKAO2YHxeU/oH40CuB9xGgD3PAGjaU5wpzYh2pf
	 i7w8MDI/exJ6HS5+UDL6sLfBDL+j/wGTkRIGDomzGtM60oOfxRiVVSQl0ue9+/iPP7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PuCW+4le;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4DC606A320
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 04:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B4DC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PuCW+4le
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so287097a91.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 20:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796792315; x=1797397115; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jf2Xm/snG2WxX2FQR4E+vzUUZDjvifXrNFL9WNRSXuE=;
        b=PuCW+4lepZZrekWAP4NuGn9r+GRUWkWJSnH7geve6CJo+rvwzXbKqk5M5qP407spll
         4Sa2kI5ekwzbpuu1AFH44aLmAVYyNp2/FfhqXv/PW04NghVCvurivrrUAjvSVIBiZlo+
         k9ozMBwNL7uf3jEgLZfS0NpSIjrJmKzNVJ2Xg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792315; x=1797397115;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jf2Xm/snG2WxX2FQR4E+vzUUZDjvifXrNFL9WNRSXuE=;
        b=A5tD2IkWpq6NTJ4GzQZN41p0FhKZrLn27kHDxqAC3MIf6fSGAwvA8CaI9bg/stFct9
         p2Ffqgt4Z0/g1I08ZmBUZRlPZb2JCdv6CKLtHLxRvK8J5YZT39L6Jpk6TcI5wFP7n7PJ
         P8jrcmv1mF5hAYKOLZidAKxs/QId1QuwgU3YxhDDDzdZSL2TlZpS6ov8/kvtTTJCmmqX
         tf6jyDpysxyzcgm3f5Twi2D4FxC69hK0qYS3+it0E3QaDdVh22WLVuKxh86lSx4JCk7o
         l/UZhfopXE/9kHvprU1veyOAjPDNoSW3oSlj7N0yOixSvm9o0OjfAmqO8nDaK2oe9mpY
         jnXQ==
X-Forwarded-Encrypted: i=1; AL+hErEyp8pzHlPRL/77A/d44fBGus7uo5p5CPY+f3YMUHqpXvMd93R8fdsNTSGgnbwCwSC9rPM+xHkCr+wf8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkOc8COR73knpskdsNWLD/cK7nYHnNykhDoryjJiOxWubu6YrN
	xQfXlAx5SYRI8DJXkQN1xHnOtfoYy73aALGibsQhMBhDm0z1nlqxmoGsu+nGIuygdA==
X-Gm-Gg: AZFdTZejLs4AsS8kczvMn16S5YlWx6Utpk7vcwBSa9gwKOVVST7rdg4vIm2q+pPc8LU
	3aimtCLgTV3LBoX2dBB5zSA/VD8rHM/t+tTfl+OSUe3qVXSkIctpwZCXQQK6LKI/h4xMNNY0srm
	iREXtm+fwm6e9iAlSe1C0Nc3FEJ47nkoWCeecB6mheQIKXyMBGUErzixpN1rfjTNjslgOlgtXKQ
	vY0wUcpl/IT71i/Ap/n9MsRc4A58642fppDNfmnI1niiq/dPXhTQ2KfbrzVK3zBWFZ77ThCRrpY
	xrQRPSBsKkKuEOXleZjP+Ey13teese69+lh51QNtDAkDvOTLABnKTdFppeYzI93SwgS5RlmMV0G
	0jZn74/1a9lPjex51FsLKhcelOWiWSu4J2xZhgMZH8czJSAhGyGlnje7eej52PIoGbP75CpZDp9
	1JdFxuPgOt30dadfRTFllAa/5ymqWb+BlyOnOSRomsmkpjxQjuvAo1pY0IgS0OQMUHwjt8A+iTs
	uIS0npf7/XODqfEJKYE74ZgQ8Nky78GfQ4WhsHN+jLzzLu+115CzB/QksMc/3lxB/ck9P+oaKmM
	btpK+rLaY8vFyhvEAYcYi57vbumRbXuM39CJMlPFALjkZw7pWv4EVCavBTFzIpTVkrvp
X-Received: by 2002:a17:90b:5886:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b86f52fd95mr1738730a91.54.1796792315359;
        Tue, 08 Dec 2026 20:58:35 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87162b3fbsm1056343a91.0.2026.12.08.20.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:58:34 -0800 (PST)
Date: Wed, 9 Dec 2026 13:58:30 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axjegZk9ga61L2n3@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com>
 <axi2jKUf0NQkPjeR@google.com>
 <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>

On (26/12/08 20:30), Yosry Ahmed wrote:
> On Tue, Dec 8, 2026 at 6:03 PM Sergey Senozhatsky
> <senozhatsky@chromium.org> wrote:
> >
> > On (26/12/08 22:47), Yosry Ahmed wrote:
> > > On Mon, Dec 07, 2026 at 08:58:37PM +0900, Sergey Senozhatsky wrote:
> > > > This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> > > > Pixel 6 fragmentation numbers [2].
> > > >
> > > > Removing the shrinker avoids mid-swap compaction stalls, but without
> > > > any automatic compaction we risk regressing memory footprint on systems
> > > > that do not run a userspace compaction daemon, and on systems that do
> > > > proactive swap-out without hitting memory pressure (no shrinker
> > > > triggers).
> > > >
> > > > Replace shrinker callbacks (now removed) with deferred threshold-based
> > > > compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> > > > configure or disable it).
> > >
> > > It's unfortunate that we don't have sysfs knobs for zsmalloc to set this
> > > tunable there instead of doing it in zram/zswap.
> >
> > Yeah I also agree that zswap should have sysfs knobs, just like
> > zram does :)
> 
> Zswap already has sysfs knobs. I was talking about zsmalloc. If
> zsmalloc has a sysfs knob for the compaction threshold then we don't
> need to have sysfs knobs in zram (and potentially zswap), right?

Sure, I understood what you meant.  I need to think about it.
Primarily the concern is that maybe a completely different
sysfs path will require some SElinux, etc. policies changes,
but I know nothing about that.

I am not opposed to the idea.  We traditionally had everything as
zram knobs, but maybe we can fork out zsmalloc-specific ones.
