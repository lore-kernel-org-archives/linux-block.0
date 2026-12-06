Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796537995;
	b=NfA/7+tz8o2MnYlSEhz/LG8WAoZEzAKkWG4cClsWO4GMELNYeByfe1UNZguXZzzvqFHu
	 vSTt8n3IAWQx4ndh60OPe1O8pIOQQNsmgchtsVCcAKSLcKOSrJZ5eqJeGwF+llFu4G2Lm
	 4lxDNnFElSsT19NEGqdwOTzYOW5DTWvJHTAf/A3dqf5sZGCclZQH4bXO5huwlCyS64UMr
	 svYw0Txi4eNSCn8AcnPvrFRAPww0PIty3nMoMLAHzqjCQ1cjIcl29i3swAoBcwkVMJpIM
	 6OMvMeI5jiKu0ucyx59K1MwRlQ/1KVKBTfqyYkgfFKvUGAGs97e9fbb2CM/xC6hPscw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796537995;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wlhLfGBuVYghxX5+1GoXZIT08/6k3fGvBwiEW3JWbQM=;
	b=fzM4otc9DxuhJjMsWBrK6t1cv2kKmHjkoR6JJHHeKRfAEFYxZ64skyHaQuU2ZR8zPows
	 d26JaA2u0Yelk6I3KD0Zd2p65GVH/VC90h8EVNGLn6CeAfhDSpcx4F3++WWTeiswF16ND
	 ZqPh12EXXvuGuCKid79SHzsQk8SRxpcGwTVEi93+pvlc7wzVLRqU0aSuk4l9a1tmSGS51
	 IgCLis+JWrW4af2KSDObbPhaRqp4JEVwR322OSeGY3Ij5Eg8JMDtjhpZ24Vu51HNhJtDy
	 na5Ky3e2k5BJbiGugyMUsZ7deWuhUCYjwWnue8s+e1iyp26MYGq/ku+MOfJHCB6qmsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWnDq5YL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF66606A31F
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 06:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWnDq5YL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235BD1F0093B
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 06:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796537995;
	bh=wlhLfGBuVYghxX5+1GoXZIT08/6k3fGvBwiEW3JWbQM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XWnDq5YLkX/i5VX70n0L8XyyeV5a75c3gOAhMhlDd6JP0FhrzPpcQvzhmkueuBpyV
	 +gqlX57kWgE2YyfDgHV8kJL+6Qo+dcnU+klC6jlM2znsU9UicHsaNB2egAhIujs7+c
	 4cijCHqmdsHvpsnH83IJfjDDHxZHp8FaQi6SXLZzRVl1+3+i7x6PjFt9gH5/pvoVFE
	 +oKmoM0NMFGYMeFHSDGCLy1dqFF4lgEkYlW7ceZ2VDifSRgV+rmPfAsljamwWFZGb1
	 N3su5rb3YGNKgKvEEhnWhKJw/giq6+xlSckOy3qJaYG1TSIaLBglu5mupOnbXGhp2y
	 GyGHrtQI+DmrA==
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921d253bb28so23498216d6.1
        for <linux-block@vger.kernel.org>; Sat, 05 Dec 2026 22:19:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHCAHavy3qKeGHMykRsxatTD+H8LPGjg/Y9IkRnDzwnjYJX8M2iGIKta3Z4qltBDRdwxWWPDLvg28bkEg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8SM355kWnKRuGe+O9pz3NsjwsSKoDHWqG9DjQKLR77wyZRzK7N
	zpGHjiiJgJucnUJslDcA6Thwgx6SM2B83hP526u1rsqlUmHcoV4Bt4k+h4DEwNxoMQ+PDMkPKD+
	s32c7DKK5vFweM1IvUU35mUzosKPsfJ0=
X-Received: by 2002:a05:620a:4809:b0:93e:95ce:539c with SMTP id
 af79cd13be357-94a8268dc3emr1023846985a.2.1796537994587; Sat, 05 Dec 2026
 22:19:54 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com> <axTcYGKlBli05jpe@google.com>
 <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
 <20261206052928.1523132-1-chenhongfeng0212@gmail.com> <axTzkF6jZLzhC9aP@google.com>
In-Reply-To: <axTzkF6jZLzhC9aP@google.com>
From: Barry Song <baohua@kernel.org>
Date: Sun, 6 Dec 2026 14:19:43 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4y8c3+yvMGqFYGWvmRTzTxLm5HZQ5areqX+z36osgmwjA@mail.gmail.com>
X-Gm-Features: Aa3M54oLuBpD9_Y784cGaPzV3ODBy3VIOOEbfkXZZqIzxx0KR_Z4OmhEIXdP6oE
Message-ID: <CAGsJ_4y8c3+yvMGqFYGWvmRTzTxLm5HZQ5areqX+z36osgmwjA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Jens Axboe <axboe@kernel.dk>, linux-mm@kvack.org, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 1:34=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> Hi,
>
> On (26/12/06 13:29), Hongfeng Chen wrote:
> > On Sun, Dec 06, 2026 at 12:58:53PM +0800, Barry Song wrote:
> > > On Sun, Dec 6, 2026 at 11:55 AM Sergey Senozhatsky
> > > <senozhatsky@chromium.org> wrote:
> > > >
> > > > How about __local64_add() / __local64_sub()?
> > >
> > > Makes sense to me, thanks!
> > >
> > > > Is {WRITE, READ}_ONCE of s64 is going to work on 32-bit arch?
> > >
> > > I don't think so if there are cross-CPU reads. get_cpu_ptr()
> > > only disables preemption on the local CPU and doesn't prevent
> > > other CPUs from concurrently reading the counter. A remote
> > > CPU could still observe a torn 64-bit value on a 32-bit
> > > architecture.
> >
> > Agreed.  How about the below?  It reads the counters under
> > u64_stats_sync.  On 32-bit this keeps the 64-bit reads consistent.  On
> > 64-bit u64_stats_sync is empty.
> >
> > ---
> > diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_dr=
v.c
> > index cadce71c2d2a..820e693f0593 100644
> > --- a/drivers/block/zram/zram_drv.c
> > +++ b/drivers/block/zram/zram_drv.c
> > @@ -106,7 +106,9 @@ static void zram_stat_add(struct zram *zram, enum z=
ram_pcpu_stat item,
> >  {
> >       struct zram_pcpu_stats *stats =3D get_cpu_ptr(zram->pcpu_stats);
> >
> > -     local64_add(amount, &stats->stat[item]);
> > +     u64_stats_update_begin(&stats->syncp);
> > +     __local64_add(amount, &stats->stat[item]);
> > +     u64_stats_update_end(&stats->syncp);
>
> I did a combo of syncp and s64 [1]

Nice, thanks!
That's exactly the approach Hongfeng proposed in his original RFC:

https://lore.kernel.org/all/20261017031542.3504947-1-hongfengchen@xiaomi.co=
m/

>
> [1] https://lore.kernel.org/linux-kernel/20261206052927.2499698-1-senozha=
tsky@chromium.org
