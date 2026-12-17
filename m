Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476970;
	b=aknRIvtOA64kGV5/EkcjlUJjGK/BcJmadcJGsVqhlciWV9L/EZgkru0stPmHurAhTVsJ
	 /1f83hf5IHBhELRbGgmGlZ6qKo+OPfDHR/1QOPg/kUqB751ygEYjLHv+IBycu/z5+9e/w
	 y+gUVlyxVG6gUeuIZsItzOL2GYqHDMLBvZ9gnHL3wjT/1x7KHDhAzPAjj/29W39WABopq
	 H7eZFbiz06OIoQzIIlPz0A1Wnl0cKe4qUdNjNcu/pcE3zEA9QSafu8MeLTsKQDS9CUfwd
	 W+JGYYDBiNoTGTwvAVIXOkcD0Grnz8d4eGgdrHi6nRuVTJ/rg7xLzu4VmRzWRPa3/+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DunivYlBM09OvpHlQ/fZ4VaSvLTUVZavUuN04/JN/js=;
	b=ntve0ji1FZb5IMX+YlH40aFbAuRWm6hddmt22PYUxcFj3nHg2jaFaYJllpzk/lbhblwU
	 TeJE6Wk5XxKNd8/HKm+s/rsQxPWzL+Rxp3OwTHMUYKqN4KEk5UMTBOiIvFpQ9c6N88YNQ
	 mMzS9YCQ6Yd6BEk4Ddu1ze5tzbE4YdHxIaox3s2nX2X6RRbWyun0hm9VCjcqXn7UAb7ym
	 IiUiQkVSiwsKNxgV8XNM8J1+rbjmvSB1wDa+VBTHAwobdgyzkVBqW+WRLyWVkCSKmXGd3
	 7l/Ax8tHTjYzSE4wdc8T4p+4n5vMi07POj+mr39fg4xhHvgr3cffCUyuUuB/S1ubveQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c7ugtD99;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D5D606A321
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 03:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D5D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c7ugtD99
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-58041c193fcso132447b6e.2
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 19:09:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797476968; cv=none;
        d=google.com; s=arc-20260327;
        b=YXvl5rsWIrdjIc+W8Ac+baX3ybFbm/EXSmoLIZHWgMUBlP+MlZoasJ0TF77LnROv5C
         KT5JeAu9irt/oP/EOue7KDtp1GAeSqEwbRBtYqf2Qk5QeZDO3EPMV+RYRaaOdmQCsFD7
         F3jifPGeUKI1FIfu1Z5QYSPFvFFTDhwj1gxmRq/xqybX2WP3ltL8jNet53lp+4W2qH0V
         SRDhX+jnOCCqJnX+mEOtqZ3qJkX1F+AO3yzjNobYX9O1C8vTJepa4A/zwQlEAfSwwiic
         x31aqxcMMy6xbQt2KA/5hWrK2rRKOTnQFNovbofuwsKoy44F0EqRUlx08zOaaT4lfz6m
         i/UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DunivYlBM09OvpHlQ/fZ4VaSvLTUVZavUuN04/JN/js=;
        fh=srEG1v+5HjDYTGSdGCocX7+Sd0oSW2KIFslEvQu7wUA=;
        b=SZWadJpIKHVwliySnjkmufSn5FGOsQUUXcIRPg4YWBYjeI21dzNO4oo4i+gn1v1a8C
         YEfi48fCEpnWvxlYSX6Zo9n369n84FsNbsnC3E/+bCU47pwyfLm/eEaWzhimb2dQAXBe
         6bVq2KWW9ziT+aFV2l0tZsDL1RxX6gzY2iWO5qrbuJjjSm5y2YWRNDgaO+dmcBCk/1IQ
         iFoNB7dV24yxoJybbQN4F+2NoIzTdH7TF3onySTzeI0emC8J7gEQKxuiECerWSGwzSCk
         dua1qdSufup80AFLRQ7i6vIdHK9B+7tHoWCxecBcvqQfOwXMcuDjsuDkqJP6ADSH4gwY
         jaZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476968; x=1798081768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DunivYlBM09OvpHlQ/fZ4VaSvLTUVZavUuN04/JN/js=;
        b=c7ugtD99voVRNUS89BeLGbS1keSciKCwCVr/1n90LC+JyrSzF3yn2bsUvMlvsOhvIn
         5h9nyFsnVt6h+2XsiCRwbYftS+M4RC25arE6mZpaI6TUKvyRNCu2roDaCqajfKaNFgs0
         gsjIPsVrIUpc8XKR29VZsPeylnqbs2o/ssV30PSbhYGryVzDI4tDJ11DVJdbuBAs8bSl
         65nqUwIbM83s0JoY++yazRtLpluLTiPWeyX+vk/LcWQWWI9kH+Jg/0T5SPTBaXb18MQm
         PNEq+gYdM9g1ohMI07da1V58+2f9sd1p/jMXcvK99u3QFwcRd3cy8MZNU54MHtjwaXu1
         FJzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476968; x=1798081768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DunivYlBM09OvpHlQ/fZ4VaSvLTUVZavUuN04/JN/js=;
        b=BddGbOYrOMefgJe0+jFveDlT1wD1mbtDf6DN12T1MO8r3xsLPdA8JmPmTIr3Z0cMpz
         jbAE6hZY55rkcE8/JGjBVuKqZ6z5yrUJ+qiDwdfmvkXHFy24wy8jWDsoOC4A/VIM6vd/
         fFqOqKRfU0mE3qc99j8vGof7hCbE/HR5vnbkL/cPoElAV4zvVZN363a2YtqYy74zpDo3
         sUdag/AD62KDMA/c2S80cSIFJvPTyI1OY8av8GOTkO/qnAoYsBam45EQ2nx01y4bDEUN
         f3vKcnHJctbwKqu8G4rwgXc3XHW9hYzhL+6XRRsCMkd/Mco9oMd6hxivH+63N2H3ksw6
         cQpg==
X-Forwarded-Encrypted: i=1; AL+hErH4fgCsRLCD/fYxmA2hdvs2YWHkGYj7XaiyMSqpljbWSMtHLWoOkejUazr9uASsSuPF/sbKJYLyEESIAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGcp8YyzIJk/MALKr2DtdncBl5fguGzY/sNd8r+QPcWW8omvsAA
	qbe2h9NoL6H736+reN3Q3EBg8sAuLktjXHIUWgOc5cWrPVN2dGNdH4vbXB6H+eoCFhONsFfFC75
	vZHXVtDYZ3JGqeL3okQMok2YG+psiHkGmJh3MCF2X
X-Gm-Gg: AZFdTZc32AUT9/YzHQ76irmrKwDzYnuGAuXk99nb82N4t5XH1yxEBS9jdrlCHTRqgnO
	hAiSuFQp5EUzA7UBZAy3Cc5MwQckmITLS15Gi8ZucRy7g9nCamY7gu5XnHVh1rpX+h2APYfR1xt
	AD4hcb4FHHWlGR0TjXlQ6XhYywTFnxu5H2x5TSK5N85hTvpPoek0JMJRxBy9teRosTEcccQ9v2r
	cCckAyWXEYav8n8C9LzG5u66AqayBI0d7k58IggtSzC3po9cxq56K92N+EYe2a3DojC3QiD8tiS
	zwYkjyC4WhbsVtyJavTIYDbuT0SaAG+Z26tnpIE3N9i1fhg7Veinmc6+oXbJt+ISot0YrzKIXVs
	5XP3LLaYm7w98Hlru5N7Vivcvb+6Wb9Aji9OBNOk5KVAIhE4wLTjh3Xnr
X-Received: by 2002:a05:6808:1a28:b0:573:bf91:b218 with SMTP id
 5614622812f47-5826f2a764cmr315908b6e.2.1797476968484; Wed, 16 Dec 2026
 19:09:28 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216061803.397-1-dangyuyan0427@gmail.com> <DNMIBLXD904I.U8A1UQQ92SQU@linbit.com>
In-Reply-To: <DNMIBLXD904I.U8A1UQQ92SQU@linbit.com>
From: yy d <dangyuyan0427@gmail.com>
Date: Thu, 17 Dec 2026 11:09:13 +0800
X-Gm-Features: Aa3M54rqWTPZv41W_WfJCrYjlDdsvn2RYR7bLdabJA1tn1OA8nN8eAHjO0PGn_U
Message-ID: <CADCevRYxDzpgnnq=AENpYnuxkdPpfKU+TGnKx24PYUJza6Xpyg@mail.gmail.com>
Subject: Re: [PATCH next v2] drbd: fix peer_device conf and rs_plan_s memory
 leak in drbd_create_device()
To: =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: philipp.reisner@linbit.com, lars.ellenberg@linbit.com, axboe@kernel.dk, 
	drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

done

Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com> =E4=BA=8E2026=
=E5=B9=B412=E6=9C=8817=E6=97=A5=E5=91=A8=E5=9B=9B 06:23=E5=86=99=E9=81=93=
=EF=BC=9A
>
> On Wed Dec 16, 2026 at 7:18 AM CET, Yuyan Dang wrote:
> > In drbd_create_device(), create_peer_device() allocates a default
> > peer_device->conf (32 bytes) and peer_device->rs_plan_s (128 bytes via
> > adjust_resync_fifo()) inside drbd_create_peer_device_default_config().
> >
> > Tested on linux-next (next-20261211), corresponding to the DRBD 9 rewor=
k
> > series ("[PATCH v6 15/21] drbd: rework module core for DRBD 9 transport
> > and multi-peer", Message-ID:
> > 20261211175147.688458-16-christoph.boehmwalder@linbit.com).
> >
> > Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
>
> Thanks for the patch. This should really have a "Fixes" tag for the
> mentioned commit (and also the netlink commit, since it fixes something
> there too).
>
> Fixes: 0375d719bbc3 ("drbd: rework module core for DRBD 9 transport and m=
ulti-peer")
> Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")
>
> Otherwise, the fix looks correct.
>
> Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>
>
> Thanks,
> Christoph
