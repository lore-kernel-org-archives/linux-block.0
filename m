Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790661;
	b=LOTzu8OaMMOfhceo+tBG9hPxjX2cJDjIUhFfOn4dbsryusG0yZNy9kmg96WojCkwneLV
	 ZJ1L8ykoNyXgQ3NKTiHnSXK5MTs0jC6nppGjhsfjXMaqqwbw0COocOu51zwsE3KyDX7Lm
	 uizDvJjlTd1N0d6yKHAWv1sJqKDO9OP6wPzDC7qKwJkG6rGF+97o/um1e8lre9eZfzJdV
	 InaYJBT6fCPDkRCo/TXA/sPYKSvIPFOal0VvmEwZOq4QqMYMQ5F2fApusmylEPOuT0jg+
	 OqDp6tQrd9WZJHJuAhzCNcUm5p8BkDb4DWjp/iqwUs/2IcjvxQiJSb7+brjP+SlpJVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790661;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2Cl/FBSqhjrYBT1gMHYlPikNqyt/ZlqlKHSbsLyTeGs=;
	b=UnMYwo50fUkBnPz49nEuRJq8z+i9SaCSriNCWZnIralwYrr4+RWCipKWxoMd59ZvRLhg
	 uesiGfGy67BFdDbgBB1NQ4ZR74xhk61YCJpzC2o+Qq+Qsy9F10IinU3sF0xuXsnLbsXCe
	 umqnmmdoTwkKvF2bX1Qnn7C+U15AdIDke9Dp6FuuiBkdgqnjuC7o2IPPbfDbH5HZzA8ne
	 ssSlTMzKDYOY4Kzlhv1sHuZuO5SbjjEb8evUB154S1K0m2O2bBvyeN67m+K0K68hXzGgS
	 znMkSEGhJBa282irQREWDKCnCE1/5x9AIiGb51pY2E3RtTq3snNg27JFy8m4ik783XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFA+4EDn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDD4606A320
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 04:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFA+4EDn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96F171F00A18
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 04:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796790660;
	bh=2Cl/FBSqhjrYBT1gMHYlPikNqyt/ZlqlKHSbsLyTeGs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=EFA+4EDnIkSvnaqyEMDJ3eb+G8WwO2qgUnIARhHzU7pa9Kq6l1vWn8e8tw+tLclmT
	 iXw9RXB7HOnV80wQUFY+1LOlht9PpRTef8ktKXDTJnbVKyLE59W1bnsOs6hP6kgmCk
	 vjcXjIFh3bAjI+V3Zx33NQdABbhAr7OMT22hw/I0iabtru0l6A/TZLSUamspnKerp7
	 hT1TyMj3TwvKRLGrUd4Q4uYzjBPY4n2y4MM722bNUziZ+Nti2ZoovzY/h3O1JH0XqP
	 bDbX+QfEUVEFTCJLsoULS8Bjxh2gCSO+YiC+yR5amgHCAFBl3kRp919AKl9L0/n01o
	 bQAu7v4cSXSYw==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a192844so60574666b.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 20:31:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEsb/tFGxUDNVm3+L2vECXSq5fEzehM2rSmjWi9RfD3XqX0Z44dUqF6V+pvXP0nIqX+LHJj4goIc+527Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwgD1tP/LY+ZHMdahNHHptSeCSh1/b8n2TZindGtdqhtye33aa
	1jB5fOHzoIUMK+aCVFVX24WFazjZ/r/A8YmORtrYz4kaw5wD+dHCtPrGuzJxhkGJ/xGIK6VTbSb
	dDs48K+FWDOD9DoRZvyQu/HV57/Sq+cA=
X-Received: by 2002:a17:906:4bd9:b0:c55:4eec:57ef with SMTP id
 a640c23a62f3a-c55964478ecmr69485966b.34.1796790659503; Tue, 08 Dec 2026
 20:30:59 -0800 (PST)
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
In-Reply-To: <axi2jKUf0NQkPjeR@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 8 Dec 2026 20:30:47 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
X-Gm-Features: Aa3M54roqghTKOfu-as24Yh3EQmmEoHcpX2NRIxpH-gcypAQx9d6RXEmUS63pr0
Message-ID: <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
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

On Tue, Dec 8, 2026 at 6:03=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/08 22:47), Yosry Ahmed wrote:
> > On Mon, Dec 07, 2026 at 08:58:37PM +0900, Sergey Senozhatsky wrote:
> > > This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> > > Pixel 6 fragmentation numbers [2].
> > >
> > > Removing the shrinker avoids mid-swap compaction stalls, but without
> > > any automatic compaction we risk regressing memory footprint on syste=
ms
> > > that do not run a userspace compaction daemon, and on systems that do
> > > proactive swap-out without hitting memory pressure (no shrinker
> > > triggers).
> > >
> > > Replace shrinker callbacks (now removed) with deferred threshold-base=
d
> > > compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> > > configure or disable it).
> >
> > It's unfortunate that we don't have sysfs knobs for zsmalloc to set thi=
s
> > tunable there instead of doing it in zram/zswap.
>
> Yeah I also agree that zswap should have sysfs knobs, just like
> zram does :)

Zswap already has sysfs knobs. I was talking about zsmalloc. If
zsmalloc has a sysfs knob for the compaction threshold then we don't
need to have sysfs knobs in zram (and potentially zswap), right?
