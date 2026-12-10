Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862284;
	b=GBUVJl84EBUHv8vKd9PM+0Nx9iFDZWFiuL3VfJ23b8NRPTwl2Ag9/qzePDKJlDVwpQP/
	 WPT0aET2MLRQ2GdXk1jNpzc0tS15GWHl+yten5PXiKp9qNRRp5ayzuLzqWuf/hdcc8ZiV
	 qvf+F+IjnYISh+GlDzOOYy0z3Y1tHIri4QmOaOVFWXJmSXkOVzZYoUTbQdAsw0RStLLhj
	 MegPxrpdxCsAGJjEchAWTurguA5gGTcKGEm83znamTikr00/Fdg2QLSpZUJad1DWCOHKI
	 zIuo3B6yQi1rM2FE+KQUZVWNv65+NCJya7NMSXhbL1qnyKb+amTPEgfPUWi1zbBAizQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862284;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VhA4D1AmeiG08H8bwNj3FlZ+GkSi8zG2WLfOJWRsWt8=;
	b=gZkt9lPHGiGIUgHZ6VQLgaAunIXVRjuf40ih5MQWaHTNb0IaePZVXlPbfq+O8L5oyD4B
	 TAloLe/amrAhNuhq3XhV0YYQg2TF3H3lTKL+wowydp5/0LHiQrho/c+Me3uJo8p31GOzM
	 Ky3FueIDekwfI7l6nPUyzvAk/C5+PaU28JpXpzxcSIH5WYHIvrxi+QR57LvhYslYt/K7K
	 Zzi/YmMyWLVL+7rm1R4Cx1jR0kus6d7h+tS0gsX8PVr2x3BPH+klUGayttxP2DoJsK0uy
	 yUDH/b9fVeHhXQIvKxJUFBdhpyys+swyTHtb5WIqhy8muhKe2mwbWrnS279ED2roefg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdOKpPbP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FD2606A323
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 00:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdOKpPbP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA74F1F00A1D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 00:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862283;
	bh=VhA4D1AmeiG08H8bwNj3FlZ+GkSi8zG2WLfOJWRsWt8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bdOKpPbPOSUv8TNrFmo5Jf1MjKieQVkmioQtkrSYoHqAIsu9wsS5Q2HMGvKFJnKks
	 2G9881nlve1hRWRFgR2qVrN6M5loRBUZy8adQsfWZzeh1vO3YFryeQbR/fTKMf32na
	 WOza8NOnzhuOtLBZDQz3LjPiej5TIFxSMgEVhJk26griWkVu5aERWeyJ7Omtv9DXci
	 1v/QFycCXYQfVJZc7HhkG7N8ZipsLokzliBVSmwGz2zd3I6Y9dfvFoErQCvdBiC+gz
	 t6rH+jVLI0paa9L5O2+RIom2Y0avofG+GFN+WyIPEUvrizHcicqd7kYV6Fu28G+TWh
	 uYcM7epG/UOMA==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94961d90b79so137876585a.3
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 16:24:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHxO6XSPaEykSkcNmH5sO8k6WdzoY7pGYJoVHPcRvAMOEM/VBoWE3BL3GNBYkON5eiPjMZPgpq+n65fXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHslnbFHgxHx6Z6/C/klrN2iSJJEgphJm0ro/rl1i58s1/aYJ42
	vI3IzceyxEA/WfXYVKwhzvEM8MKrnfHL879szw+Zr2hBGowV+6a6dW3gKFv1luGvQ3LrMp8vL2r
	QNsXMKaVSXMf2PbzTP73A5X0F3LxA+Gs=
X-Received: by 2002:a05:6214:5541:b0:923:b451:b3f3 with SMTP id
 6a1803df08f44-923c3714360mr72429986d6.42.1796862283088; Wed, 09 Dec 2026
 16:24:43 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
 <20261209132432.2367261-1-nzzhao.sigma@gmail.com> <axleDobSF8-UO4Ve@google.com>
In-Reply-To: <axleDobSF8-UO4Ve@google.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 10 Dec 2026 08:24:31 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wc+kGwqDuQDb7ZcHdCzH0T01PRZiM5pg9XOJsPzkn-8g@mail.gmail.com>
X-Gm-Features: Aa3M54pym-1U278VrGjLUifJi07PEQnnjSvGx6Gi4Ln4yeDRTi5LqkrJUd7eWdE
Message-ID: <CAGsJ_4wc+kGwqDuQDb7ZcHdCzH0T01PRZiM5pg9XOJsPzkn-8g@mail.gmail.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Nanzhe Zhao <nzzhao.sigma@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Chris Wiseman <chriswiseman@google.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org, Nanzhe Zhao <nzzhao@126.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:59=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
[...]
> >
> > [1] https://lore.kernel.org/linux-mm/20261205085745.12736-1-zhaonanzhe@=
xiaomi.com/
>
> I have never received this email and was not aware of it.
>
> In fact, apparently, SPAM has a ton of emails from you.... gmail
> doesn't like your email address, for some reason.  I'm surprised
> this email made it through.

Please note that Nanzhe has switched to Gmail this time. :-)
