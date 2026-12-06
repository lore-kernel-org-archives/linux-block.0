Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538150;
	b=kT3BCOeczPuEGO+qf4IBKqtukdBdyZHDFM03DGPODfUdtqNaGp0XSkMoFErqOLVt8fFN
	 TxI+6aHO83eorN0Wnc76raa9/CfcL/gYWV1uVbD5vFgY1RxPfL4sf06kRMr9x4w2pMoS4
	 4mJ+/ZyBN9JWTlil2+5ISHytvFkJrIibhP7H7SZD1jP8SSGoxFT/lSU+eCD0YUjt1pksL
	 fXqJRtysxc6Qie+FFoDHZEeiK32znCzB2sGnbvwuUSomtS+oDimGIPo63xzUlKeOi3Pee
	 YTGaIFBETzzjhW+l/W2filx2TquGa43iXtqmBr9MljVCaLO+dggSilwJYX8tUb+5SCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TzvzWKOdgXwzciM7bRlgmM/7KhVFCqY5QBtLQ6ctgVI=;
	b=g/D4HdRlARZTRIV0Iv9d3XLN1n95KJFP3LXsWPRvqa0IN8l3RO2RVABnVwsEkfBvnzjs
	 jfijLaQNUsw+GydFCAq1aHc2BY+JhGfOkX/HlIj/ulbLgpQGalLvwdS8oiMULDLzMh5Cx
	 BsJ7/kGUifjfVfPIvBgsKXPTN3UnWRh21ooWwfcHHZn/w/M48piS/zBBaW7730trA7k5d
	 R2CXnwj0MW/7/p7XtMmMqZ2LZ+od/dHmP8V+UfVMcZXJfAVNbFkRLuqzI2X3sKHblsgLF
	 2HfRnrT/bawgjs67yXAOpt3LCOVzvXZ+/5h5wPC2RnYbXDuRZ/1HPkeVi0dsrrXy7rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="WQ+G3y/p";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457CE606A321
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 06:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 457CE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WQ+G3y/p
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1156858c88.1
        for <linux-block@vger.kernel.org>; Sat, 05 Dec 2026 22:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796538149; x=1797142949; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TzvzWKOdgXwzciM7bRlgmM/7KhVFCqY5QBtLQ6ctgVI=;
        b=WQ+G3y/pR94f94yEscxB7SQie3RKRrG8P7tv8QPOZaMfADLRqUy2Lm9rsAeyfysWTp
         RoJ8LAnstynCYoYkuSvxBevnj9XPQXofLhyqg5GTCity8++cz/yF1UPSSTCurfSTpQxo
         4gzotsoGDCdDknsgBRhnEnx9IALEh3l5YlNW0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538149; x=1797142949;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TzvzWKOdgXwzciM7bRlgmM/7KhVFCqY5QBtLQ6ctgVI=;
        b=iv3V9Cjzs5HotSFFnnnMSANOiqmYiFVUoz8TTdJ1li0gH045lb/MwZ4mPyZg0kV7ES
         Dz8X8N687SVz2YlGHEV+1/ZOgyAgHAgyC2qhXia2bVA/7Vhq1oH9n0wlxe/+gZ9eunXC
         586Xn0QfTtmPlqTqOeke1gBj+hXUMw2SsxSTl6Jvz6RRIy2qm5CzcVZ2uq1GF6VahEC3
         YksHOT77jI+fkWxD/5sDMQCHpejI4EsS45mENsfmC3yboRbGutjejy6RcEdsMkEPIGLr
         tGYFPiszOL++T17xrFnwxmUnY3vLaQrer7HA2KlblhGso4B33rnx1rTXgoWwR6Ft3Sgv
         IyyQ==
X-Forwarded-Encrypted: i=1; AL+hErEL/BFZGKEuUlWelRQ0lJnQSYmfCcNrV9FlsE3ONe1kjvg3P3mXj16C+FgTPkN4AHGVNfCgQRq2BtCPpg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/D/UeW3eKMY6ufazlZmuJnAOYV+NjWxgDskredDzEizrx06BaM
	42ARRcc6jya6TqTAOAk+S0cw1lfFQvavBPGQIbND6Mov+SdIF0bfcEMUVpzlEufysQ==
X-Gm-Gg: AZFdTZf4KnAjU6FpQGyeVHEdLDN5qfgBtsBMm32xvPPcxQovtmuOGOjFlfLGqk6881c
	bHgzRrzHw1lICEAlaD0BkBtMiQa860tO6OCi289Y4TeyYzM6Ic6rKKlZW3PXUaKwWeLLLt5talx
	S05UulmZltyybK1QrSwjh2kwtuuQQa+vK5JH7dLrREIW2rXDz7Qz7ozQLulHIxRQl8O0ieWjajd
	7DUXjV2F6jGmZYLZRpOWIbaDsaMwY6pyresZFX/zo5kUVkH/fh/Bm8BYfP9mI2nyXA4ljbzV0Ru
	sg4fukuiobMEbYorX4smqQto7nGGa701yzhyWPgt4/u2A0jXjY6BDuAQgB6p4ebpzwnGjXH5H2j
	nBKMSUSexsjKujjlsWWG+lPFxf+5jUCo3V1t4Pokb55FkP1dy/mZ9OJS1ZiLpEux/M6cIyMEEb7
	xws6rxQTMn9Nf3ZkS0p0Yz2itzWl4DYs71hSE56gqG/yeQSRi7+FQVNHJbej6GI5wxSrcQQApd/
	m5veuEpFlZQb/YzqA6Cd79LrHeCfbALL5EFlqLMNLIUUmEntTGJAPCUfqNbTQ6ofzo/D8//j3Bj
	fX29jTqTz8nGL7R7CbATbDtyKWUf0FBbv+2s0WloKw7ty/fA60lrMZ5DlOjnBarhEiUE
X-Received: by 2002:a05:7300:dd04:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-38752199c01mr6529310eec.37.1796538149331;
        Sat, 05 Dec 2026 22:22:29 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm28423206eec.4.2026.12.05.22.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:22:28 -0800 (PST)
Date: Sun, 6 Dec 2026 15:22:24 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Hongfeng Chen <chenhongfeng0212@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axT_AeA9CDrvtmW-@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
 <axTcYGKlBli05jpe@google.com>
 <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
 <20261206052928.1523132-1-chenhongfeng0212@gmail.com>
 <axTzkF6jZLzhC9aP@google.com>
 <CAGsJ_4y8c3+yvMGqFYGWvmRTzTxLm5HZQ5areqX+z36osgmwjA@mail.gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4y8c3+yvMGqFYGWvmRTzTxLm5HZQ5areqX+z36osgmwjA@mail.gmail.com>

On (26/12/06 14:19), Barry Song wrote:
> > > diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
> > > index cadce71c2d2a..820e693f0593 100644
> > > --- a/drivers/block/zram/zram_drv.c
> > > +++ b/drivers/block/zram/zram_drv.c
> > > @@ -106,7 +106,9 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> > >  {
> > >       struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> > >
> > > -     local64_add(amount, &stats->stat[item]);
> > > +     u64_stats_update_begin(&stats->syncp);
> > > +     __local64_add(amount, &stats->stat[item]);
> > > +     u64_stats_update_end(&stats->syncp);
> >
> > I did a combo of syncp and s64 [1]
> 
> Nice, thanks!
> That's exactly the approach Hongfeng proposed in his original RFC:

Yes, kudos to Hongfeng.
