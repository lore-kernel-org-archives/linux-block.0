Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866469;
	b=4fSD7CYrcOQ7gCDXySieHQ58vyjAJpmmeAmb9FHa7lI7HTywLB38VZwlgSFKBdKpv6W1
	 YI77bXc2W06CQGEuQ3YlutTURkGf/wQ2OukTsRoh19a0oIyRzIT95QhPZayIc0D6vyJZ0
	 wFfs2SQmkDuq7xC8VhBiUQuZUKUJJ+oh+TwTCGtSE2V1v+rbZ18wYTwNXRYqnE3tDAnx9
	 f0eukfw01DrliXh/2vLf2bizxWt46VObyMYSLvSMYx4mY8IYA58MxANSeubJWlm6uuomJ
	 PDE1RpA03pV0pYWOyKH5tcAgsfzJP2mz3MOjGQh17mQYcF/tJdjRR3R+bxp4ijgR7Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866469;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7QTBU1PqI/bPtDcJH0HMMZ7bWJ/tfFRujVcBalMnujA=;
	b=5TBBjROctl0Gc4dfgU3b/ZF39m0+PagJzj3xjJECGHkjl+QXLigh+18Fq7driLZuTTkQ
	 burM/pMKvUj9DW0CO2H8EHaU8SMzBgWcNxVuSWhgvrZhBIOoo+jAT173RVrDVYSr5RWE+
	 1hfMwFwZQ/bOjtet9Mov8HcZ4HX9/oczy2fk6FoGpk3ZCZwaaF1tQgejCFRzom0ouw3B8
	 GEaa1Dx8jjzLBJhQH2zZ7qD1GvbY+vqHFM2ZqqNPvGJgULmYKqpUmsqdd1AYflk3hC1j5
	 QUMm6Cb2BZWm31VaIaIKQVuvXg5X9aSW/V+8cYChD/L/xOaphgPEeojiVEhwgToHQuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIbYX1Yq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF88606A31D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 01:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIbYX1Yq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631341F00A11
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 01:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866468;
	bh=7QTBU1PqI/bPtDcJH0HMMZ7bWJ/tfFRujVcBalMnujA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DIbYX1Yqe/TWfm5U6XDyAXfpUsjM4eGPBZweObBuTc6Y72IGAQyRyuIuqpDVFG34O
	 q9LbDidFrFjHOb/QN8pUl6FP0CxpNfv3qUqC4gC0Sl4Rj5Tjbmenc4iokkVuJxKkyS
	 dMwTORnN70y2IqTsQbNdD3yebIyJ54kN59qO3pAlRxQ1t6K+qEioalQC2DiM2iRf08
	 MG+raQ7PZf2ep5RPHr/xStOQSXInAdi6HeNL4pZ9aaxVQUjaL32IYO0VAxriAxQDt8
	 CDO/dwrh8Eug/+XvGfYHkEPOe4zyMNLppg1rlwv/acU/Rj+Rl45keWpVsHOWX2yoed
	 fWwpNZTUhbi6g==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5545be0390so233884066b.2
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 17:34:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEKgRGUA+WyaeA+J+cXT5u3xeGy2sSILWClcPZc6naWy4PgX+ahDW2XE6woGjwGnmf5uWQIpUp0Oy+LUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGYjEX4yx+6J0S//kDPRLR0BhbRh0KUdwck8T6C9s43QJDNE3x1
	/udwROp4sC9LH0wmfGwaP+KGMSHltk6bCI1KM/8ajU5oLW3vZM1MZWaOCntjiybdu81LCJJ8zJh
	/EbBeaxnz6alOg4XPZ085gGcm0Ceig4s=
X-Received: by 2002:a17:907:7291:b0:c52:53ea:2383 with SMTP id
 a640c23a62f3a-c55966e7e93mr342285066b.42.1796866467341; Wed, 09 Dec 2026
 17:34:27 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com> <axi2jKUf0NQkPjeR@google.com>
 <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
 <axjegZk9ga61L2n3@google.com> <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>
 <axoA8280qlc5-gcN@google.com>
In-Reply-To: <axoA8280qlc5-gcN@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 17:34:13 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNh+jqk0gwUq8n=W8OE8McM-MJh-Wr1zP=Mqo+=DhttvQ@mail.gmail.com>
X-Gm-Features: Aa3M54oa3-tl6NQuDWYlQ20Jzfdju1Y04O8QVsuR-g9NEM0GmGlEZ3_uqlHwTzY
Message-ID: <CAO9r8zNh+jqk0gwUq8n=W8OE8McM-MJh-Wr1zP=Mqo+=DhttvQ@mail.gmail.com>
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred compaction
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:33=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/09 10:19), Yosry Ahmed wrote:
> [..]
> > > Sure, I understood what you meant.  I need to think about it.
> > > Primarily the concern is that maybe a completely different
> > > sysfs path will require some SElinux, etc. policies changes,
> > > but I know nothing about that.
> > >
> > > I am not opposed to the idea.  We traditionally had everything as
> > > zram knobs, but maybe we can fork out zsmalloc-specific ones.
> >
> > My main concerns are duplicating the knobs between zswap and zram, and
> > if we somehow allow another backend in zswap again (very unlikely), a
> > zsmalloc-specific knob could be problematic.
>
> Sure, there are some benefits.  It's not off the table yet.
>
> > What if we start off putting it under zsmalloc's debugfs directory?
> > Then we can promote it to sysfs once we hash this out. WDYT?
>
> I think many embedded setups don't enable debugfs as such, so it
> likely is worse than new sysfs path.

I assume not everyone will need to tune this, at least not rightaway? :)
