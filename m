Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398619;
	b=LLJY3DayrJxy7K1dzBLCZX2+e/hAiNxnXgwb/YFotd3RCBRTZVgt6je1rDOa1Mv1EfbN
	 hEL7hiS3p5vwu/2Spoc+x1jWAaK9SxhTF/4A8cSsYvCbkXFrarsidMrDvmVaeFEQXHtbR
	 rpWVDyjS6UAE1xoTluUP2iCmLJf8fxpf5KiVFhm9OhFcEI+pape/qI9We9sUOLtUixlXn
	 nfI+llY+nC1Y29ofexlfPsjCQ2trktmECX2JzDzrYhe8lc/M23C09YBFUvdiTJEuex7cq
	 2KYkvFjnEv6ih8ZkDRR68QWr9Lur/vKdbkJjIWrI1285+///L/+JEhmp4I9hiVchQ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=6Fq+yq2e97xg3U4YUUJHwWxCiY7lGdFu1VZbrkbu93E=;
	b=bshBC01MqJHgTwXq9bipyqwGXc15G9FvC3Y55UtP/n10BYaJxXyeUhWvVwIdOwi945B+
	 zjjkK292OEh0YOsSwUJ6c3nNQsqojxsmEUyEpeucnoezxCtuWjqdnJoSXYc2lB9gEBCxt
	 nmSNiiK+WUwExn1NFMHYa14lpzWfYRoG5yKSfhKs0rDjDQBDDbS7NqqlUDjTBFLXJHrV7
	 nEpra+DNngAT2i3CHKE3s6LrmsU9Vw3j6jkeF0git1eKRooYa70YWFXkJly3aqulpmPLk
	 dO/9DGgbnyDkzqV7eHK31qkdvN85WynGMEnptBKW+ltyZaCBnUEvaJNLpgt0EMv4JbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZYygUIuc;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A431606A31F
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 05:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A431606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZYygUIuc
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf7625cso2220826eec.0
        for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 21:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797398618; x=1798003418; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Fq+yq2e97xg3U4YUUJHwWxCiY7lGdFu1VZbrkbu93E=;
        b=ZYygUIucfvkPFno9Irxkk+/LroEheNXnKrUhWWuqDNtMhtCdDVdMtbZu5UGXJj4psY
         YkqSv4/0NeHLrCh+jZ9+9DX8MB4aLCgLURcGFIOirJp+Tg8Q1J9y0lsw38TXjkejirKZ
         hHzzdSuElKaHQedBv5HE2Ze744KUhQ0DFYO8s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398618; x=1798003418;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6Fq+yq2e97xg3U4YUUJHwWxCiY7lGdFu1VZbrkbu93E=;
        b=BZRKx9bha00vv1TlZjLorr4DsGa9ZpADaiPTbgd5vR36m0PCrkv0KILvJdHvYnBIl8
         YBX4xpArMkD1PiiFvq5Aykf6lIwgwCKOX5DEFL88dipcyMKBdwvEkDWdUBKexin9VGQ8
         1D7m5K3Tr6rLkVTz4wtyUpVJeo2TkGRDFZJwLC8RfWgtNxuKm/kuCelWCPwFnwBnKmJr
         5HNzNXjk2l6REswZaUllI3ud3FxYSKK31V7YaXt4g3TuzbqGS8BHd8RPHVpp5poNmRUI
         LXlGwKRQf80DLEPcqj2FNkJy09N1CBVD968U0DmVkRTRZQ8g4/nKSPVEF9rfoi7CKMOT
         efJQ==
X-Forwarded-Encrypted: i=1; AL+hErGI2v5P46MDUFsb2UnhYaxoqaITK5GlnTRo3dNbxSJmtIvBHiMAyRFddkbYMPcOZVRmgfA+raMmV82Drw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwQB4fLvHc3a7d6AGO1AxzEOHh54hSXx9nLON3kOxMrqAtpNqN
	xNk26zgbi42bjgGrVnx3/IJcgqnWn4bXE4UBahEPrAxs/NjQZGUbEYeiJa0+msUunw==
X-Gm-Gg: AZFdTZdLbvgUwTK8doBF0F5ZhI5mCoJ0NC2UTtzlnIRx1IbDNZPhFYZs3j1XkYNILhP
	92yDOSKlDustvb1DPzPLrsGq8w96Nq6krR5npSMivvhcvchLGk9/HrIBKfU052R8UdgaFFPGF+B
	1eFHHjR1qeLVPrpUfNCh8oOzq749lASnmmEC21BtbyZVyV5iF6dmM6PedY4jfh6PMuoZreNg7Pj
	zUX1Dl1obHHgqV7sKGIBROgS7ZNE7dcC5qjddbhuLTHn9YKMXJlPWljHF/5osKVZ8LbIAxJeb3v
	pT2TfOqFBwaqQupyLjD696YN3MqDpHL2BL2N0AV47XY7ZML4hL/J2pOMKT+V7oGGtg6lcQYyANP
	fd09/ZJPz5IIBsfI+WKsQ3s68TnadQ6VcS9AvU7mieEQvGQdzmEpG848PhmiJhLrCSq26yE8BbK
	/Gh85LFaAsdJYhl/wT0s++XAqca44q8QlVJ34MHQ7eg+UUzO2Ihc+CuBMeCEB7GhuelN4tnBC1C
	6vFhjlUOXNkVjI/IW8Hwi6owcSEMbOCV8WQBCJaJq/sWlF9sQnIFNyjKJSpqeVOXtFhsb94j9vT
	52CXOMbJgVUu8wRn/4MD5/WfghyJgg9Q3rJSnjob+xkVwuON7YYoV4raZfNpfgQpkJ45NMcFzKx
	CDC1/RiNdCs9fhw==
X-Received: by 2002:a05:7301:5f04:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-38a576009admr1364330eec.5.1797398618382;
        Tue, 15 Dec 2026 21:23:38 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:ae99:68d9:847:1034])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm10087341eec.27.2026.12.15.21.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:23:37 -0800 (PST)
Date: Wed, 16 Dec 2026 14:23:32 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Jens Axboe <axboe@kernel.dk>, Johannes Weiner <hannes@cmpxchg.org>, 
	Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Yosry Ahmed <yosry@kernel.org>, 
	Wenchao Hao <haowenchao@xiaomi.com>, Wenchao Hao <haowenchao22@gmail.com>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
Message-ID: <ayIfzGPpvuSbJUDM@google.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
 <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
 <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>

On (26/12/15 06:29), Barry Song wrote:
> On Fri, Dec 11, 2026 at 3:21 PM Hongfeng Chen
> <chenhongfeng0212@gmail.com> wrote:
> >
[..]
> > +       obj_to_location(obj, &zpdesc, &idx);
> > +       prefetch(zpdesc);
> > +       prefetchw(page_address(zpdesc_page(zpdesc)) +
> > +                 offset_in_page(class->size * idx));
> > +}
> > +#else
> > +static inline void zs_prefetch_obj(struct zs_pool *pool,
> > +                                  const struct zs_handle *handle) { }
> > +#endif
> 
> Please avoid this kind of microarchitectural optimization unless you
> have separate performance data to justify it. If it does provide a
> measurable benefit, it should be a separate patch.

Yeah, LLMs really like suggesting prefetching and I think we should
just ignore such suggestions.
