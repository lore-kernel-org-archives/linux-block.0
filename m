Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534845;
	b=xBc5vLtRgvXE1kZzc33J5NxcY24Qy9GuIrZDMqBS/ZbP6hVbpmR0aCgLLnawLQPQyeRk
	 mY8sL7jC2O7vRmv0NM/d+UwCrhUkKwRAPtOsITF/JYd72N1DM2vCYKptnWZnReeHDyt0c
	 1q5fg9CNwcdk9JHABh4zR09QyIRUur2S8VS7NoJfgaZv/UfWuSWc/oXyfIo0SuIjBGekg
	 +0yuR/B1plUcbLoWVhjghyEzHDOLYq+oRTit/5evIsdVF8/UvHwLiBxc1rak7s75+UMd1
	 a1IDaECOxMehHyytnw4EsIsUkk+IbMg/UkMC4/Ol0KKGvnBCBYDTnu/VvBG4rXuTYQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=x9X+s3rKDoaQnmN/18PHLg0hUOFRjbFC+4mWX4inTwk=;
	b=ZJFiRAJa/7GTPq0f/CBVQfnTLtKSwoWcAEhRkJXcdxwEkXeQgI1aduqWxCOWTLxBzHlz
	 ayxZiVp3vH9V7yWkzngY5Aso2vhQKBgfIooTopYP70i6RBgUskEyJ375cgRa65SCq0lkH
	 GmBCAICaPGYViALUczSgUhUILy7ulfE7sJbb7ANw0iQp8O1Xu5u5hhLMc7hgcQygXUkSX
	 davOCkhTjby/489pW0aMhtTKuFo7jBh6o/bnZbGNpwoZn9PURupeNolY+nMBSapAx+ixK
	 +kcu6xcaQg3fsi46gFOTgK03UZFu0DAvyijWyziFeJV73O0RpgvoQPsMmRIc3Qu7yvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Vvw77yqb;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79912606A31F
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 05:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79912606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Vvw77yqb
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2611263c88.0
        for <linux-block@vger.kernel.org>; Sat, 05 Dec 2026 21:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796534845; x=1797139645; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x9X+s3rKDoaQnmN/18PHLg0hUOFRjbFC+4mWX4inTwk=;
        b=Vvw77yqbf361gThqpKitFzQF0otj7Kak7nNb6Na4AGsZ4TKOWpNc4QKMG82ZTD9tDN
         BpjMA6f26bDVzLePe+XWsXiVK9bYAuEndBUZ/GKeQFx263tZkQI+3tRvozqucWAQgEJl
         FaR0iZVYzRFVeRib87m3x4NjRbNywgeAQb4ig=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534845; x=1797139645;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x9X+s3rKDoaQnmN/18PHLg0hUOFRjbFC+4mWX4inTwk=;
        b=q72sfw/lEYE8hrc+7crRnv8AXa/j1eO4Vdp1Z9QVCr0EU/rHYw6IDXqYJfbLBO9dqj
         LHm/YtTLLYhUl/5YthvH3SIxI/XnGJY13bQILBibaFbJUcsPIoHB4q2aofn144Ihz96D
         DMq6LmLaAFv3VAmnoA8nrBbaYAUhtIvUCK6pR3I7hS8CiJaNvJYVnLL8/tMsrikAZ9p8
         Qla6VtpR6iv6ixyIdGC5EBWrYd5vf2kzlxeuDZwxOAsTJNZWvQexkUqaGTTIecvKghqr
         zeLgYoWUUXoc/vcPOnmVnoseYdO/NCAkhM8a1drKL3Es5VIdLVuJxAH8ymPyqrpOV6+e
         Il/g==
X-Forwarded-Encrypted: i=1; AL+hErH7iZ3kLCti63evR7hY3IqEEam0NZRhYk+AUx4//kLTFKu45cJZxe2fwBua8w9TP+j2T60Umy33bLldag==@vger.kernel.org
X-Gm-Message-State: APuU4Z/QOXQAgjoLs1l0A0OKmLN9yX6NDabVDrxZku16LjbYygydn098
	lOsE13RoibPb6ZgLghK9bNdEugHwNZn9qo1OmeuxYK0f2I3mW+5nAinijab08xipfg==
X-Gm-Gg: AZFdTZeZQQ7Mit4GjfxtqbTBcmxNgDq2JBbf1vONMxasL6lA4wlY1gaHl740KN7A0X9
	lDL/tt5vnfl0S8Inc9s+L06qRv69ofwRFsoNHe+Wg0Z+ORTSXhtqFmfrI4hu1svG0BcmCLoDBu8
	k/i8KryHmJrgeCaw/B0WiZ/r9lQA7mrOO6ssWDP/KRotICUZBZW7p1UCjs5vKdoHNlo/QAtfOfJ
	HmduXNIe8fPXvUcvXy9hlEKNWFBW2LcTvvtb/I/DEKq6OTMECj+rxz3CAVv/Ij+UtsS3McThXLq
	tSMPEfuS+WmB+KQsJmXdPIwFR3aeT22/p+F4nzlpNDgtfvV4bHkqKyFtaAC1cjBJuj3HKEJTfNT
	+rTnRc7VrD5ISCgjlmkR51kimSyGh0yByJ78qu+CK0BksNd4Gndlm5XiAyHVjAula+sFb6Bi6Ef
	am4LkqGEmRPwpL7078hr8UZHTh+fTIOnRCYlKCtpfTODJlRlnCvm5UVmVXiPzgiFEmBnR6x3bfa
	d0KxSYGH9wgHGOT6L/TR2XVfmX5QyHcxqgnPUUnRSjYl+0I8jPijOM+QWrE65Qb3iK5c2bdNwq/
	42q3VwXC64ucrop8tFI0orMuHuUjVLk02RPyMHfR1vS8h97oJfm9iOZoEWTCqm8O0peR
X-Received: by 2002:a05:701b:260c:b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b5d70ccb6fmr6115356c88.11.1796534844618;
        Sat, 05 Dec 2026 21:27:24 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm23822229eec.16.2026.12.05.21.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:27:24 -0800 (PST)
Date: Sun, 6 Dec 2026 14:27:19 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Hongfeng Chen <chenhongfeng0212@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axTxmTgrBiVDMW0x@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
 <axTcYGKlBli05jpe@google.com>
 <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>

On (26/12/06 12:58), Barry Song wrote:
> On Sun, Dec 6, 2026 at 11:55 AM Sergey Senozhatsky
> <senozhatsky@chromium.org> wrote:
> >
> > On (26/12/04 11:56), Hongfeng Chen wrote:
> > [..]
> > > @@ -106,7 +106,7 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> > >  {
> > >       struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> > >
> > > -     local64_add(amount, &stats->stat[item]);
> > > +     WRITE_ONCE(stats->stat[item], stats->stat[item] + amount);
> > >       put_cpu_ptr(zram->pcpu_stats);
> > >  }
> > >
> > > @@ -115,7 +115,7 @@ static void zram_stat_sub(struct zram *zram, enum zram_pcpu_stat item,
> > >  {
> > >       struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> > >
> > > -     local64_sub(amount, &stats->stat[item]);
> > > +     WRITE_ONCE(stats->stat[item], stats->stat[item] - amount);
> > >       put_cpu_ptr(zram->pcpu_stats);
> >
> > How about __local64_add() / __local64_sub()?
> 
> Makes sense to me, thanks!

It seems that on arm64 with LTO enabled __READ_ONCE emits ldapr/ldar +
"memory".  So I ended up doing s64, with u64_stats_sync, basically
what Hongfeng had in RFC patch.
