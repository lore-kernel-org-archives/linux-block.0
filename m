Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840367;
	b=y+7CftoNiuROwqjPXWGa1QIkoPjuIuzoo73lEUT7zVhO0m0dEClWaXG9HMFtuscI1nug
	 GlT5uR4sO3TcSnwe7QfezG+9cpy0vK9Uv5GqE4NPeYdNnk15ZqIVHGuhBU5lXrcfqhG8j
	 cOuL7ssEnMTdHJPkQ0sVneFI/pdKsC/so2k+ZUjiEZrzRt5f1i78mBDbeyMRBTluT86EH
	 BfywbHhCZHjfA1K79/tPQPKDLywQfvI0wg8OkLFJDBsuo8pdyUBO18zb7W/hKPJWzM4S/
	 ARGFwrMym0zgGcGuGFZzGnXId3lwxlG+awIlYoF+ynB2YaS8WnqLYZMhzYzSxjD+UHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840367;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aeyDVh0sxCbrlUOvsaAIvb16bZYxEqL1825xmxXycgA=;
	b=lZZ0m9PSUQlRPPFOUwG3DmfVsxPv+DQbwSnuV1tKtGrY36EwPIusYD9TkJWRezCBggMm
	 9FtICmL81CLtIHXUhjDer2YiWcjxxOYXVk1xAED9hx2BODdwQdd2mIJs/Hp0FqLLE4MdC
	 5r8WFCEe9su5AahZDyK+omOfZNu7B9mQgHR7ss9jXQBm4dFEfjBy+BtAOa9wnR4d4E3gr
	 V+huzLf0YANU2hONUaWJMHZYgXhAgYikxQrcCbz+bT8VIcS2DSmoKbbXoiFXZ02THFSg1
	 SZgIIECUDSz96ILTFB5lt5yXhJSlz09U0nm0C8yU/9vxAqEa1TAcTqICNBwG682gb/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fpndk8jc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F61606A329
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 18:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fpndk8jc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A7C61F00A1C
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 18:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840367;
	bh=aeyDVh0sxCbrlUOvsaAIvb16bZYxEqL1825xmxXycgA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Fpndk8jcFVfq0oRq0UXvCVzle5c0M+bn+GZfB14No+v0eagOi9wT6ecWNRCvVmWY+
	 TNSQRNseVjJNjvCEYcqLvgwpYLZjHkTah970D1Xp46UiF35c9eWHGKnpzLFMSb+CQw
	 ek1vwsEYvLQv/li6NqwDQKQXwZfk/U7vBp3QB8fMuVIFDpW8qzqeUoNUoSPEPZJqmi
	 iDOr0OTVPO+V/SvSwgNgj5F7BO16fW5cgYu7Ybxm7Gwo8rn9+lzFFWhNhI12iJ80cQ
	 7MrRjRZQKsXfNBTwP9ORDSbuNqdC+fGXSCKIGB+ZnbnoASKJHjoaEiuhsk9aldKb8m
	 8VEhIY33JVVMA==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5273da69b9so186490066b.0
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 10:19:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF/KdGGa1byBahB6PqUJXr0N5nhH2+ssWY1Lu1zQqRKgXTD+8TNt3Ve1iU8XTbNQsClsKuJEw34+IQBqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFm2iZWkzE9f8PrElHaDIVuLgD6jIlaOKr2cukmDkxskBU6J+Y6
	9R+L2jGFVGIlGIxfjSic4crzfB4KFkN4XgUv58PjHpKKPzJypRajzMg/QzmzuB4ARGCqNR5zW/R
	n3lGRqEYI8t1A3AJQ4hUqGejNj+/KA6I=
X-Received: by 2002:a17:907:3da3:b0:c31:fb29:a137 with SMTP id
 a640c23a62f3a-c55965f282fmr272460066b.21.1796840366333; Wed, 09 Dec 2026
 10:19:26 -0800 (PST)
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
 <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com> <axjegZk9ga61L2n3@google.com>
In-Reply-To: <axjegZk9ga61L2n3@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 10:19:13 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>
X-Gm-Features: Aa3M54oOMAWbFuWNMpcwYS1O_nAEIFxXWopRMxGZygfr8C2_PZ8q_KytLY5xDxI
Message-ID: <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>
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

On Tue, Dec 8, 2026 at 8:58=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/08 20:30), Yosry Ahmed wrote:
> > On Tue, Dec 8, 2026 at 6:03=E2=80=AFPM Sergey Senozhatsky
> > <senozhatsky@chromium.org> wrote:
> > >
> > > On (26/12/08 22:47), Yosry Ahmed wrote:
> > > > On Mon, Dec 07, 2026 at 08:58:37PM +0900, Sergey Senozhatsky wrote:
> > > > > This is a follow-up to Chris's shrinker removal patch [1] and Bar=
ry's
> > > > > Pixel 6 fragmentation numbers [2].
> > > > >
> > > > > Removing the shrinker avoids mid-swap compaction stalls, but with=
out
> > > > > any automatic compaction we risk regressing memory footprint on s=
ystems
> > > > > that do not run a userspace compaction daemon, and on systems tha=
t do
> > > > > proactive swap-out without hitting memory pressure (no shrinker
> > > > > triggers).
> > > > >
> > > > > Replace shrinker callbacks (now removed) with deferred threshold-=
based
> > > > > compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> > > > > configure or disable it).
> > > >
> > > > It's unfortunate that we don't have sysfs knobs for zsmalloc to set=
 this
> > > > tunable there instead of doing it in zram/zswap.
> > >
> > > Yeah I also agree that zswap should have sysfs knobs, just like
> > > zram does :)
> >
> > Zswap already has sysfs knobs. I was talking about zsmalloc. If
> > zsmalloc has a sysfs knob for the compaction threshold then we don't
> > need to have sysfs knobs in zram (and potentially zswap), right?
>
> Sure, I understood what you meant.  I need to think about it.
> Primarily the concern is that maybe a completely different
> sysfs path will require some SElinux, etc. policies changes,
> but I know nothing about that.
>
> I am not opposed to the idea.  We traditionally had everything as
> zram knobs, but maybe we can fork out zsmalloc-specific ones.

My main concerns are duplicating the knobs between zswap and zram, and
if we somehow allow another backend in zswap again (very unlikely), a
zsmalloc-specific knob could be problematic.

What if we start off putting it under zsmalloc's debugfs directory?
Then we can promote it to sysfs once we hash this out. WDYT?
