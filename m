Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785600;
	b=MiIzmo5lKK+PAebIwfbJYc07rx7S1FvomiRDt+jFoccQaKH+azrLEWr7BLhwXFfDnpND
	 0euXTuViX0Rxp9iFzTMGbpABzxkCq2aY2CWZiSFBqmsC3MhNlSDM61Vyxe87A0d2mZ7v3
	 FWMjZ0V4HJNNw9jV40APNcuyu6cdbxUY2icMYr+2kXPxEC7l2JONTLRB8JJr/wAVULKDt
	 U/Czqpvb4KCDpbCKOhfGQdJ0PxW6iX1DvdPYFVDhG9j/BG4RGC6QVF/irzBXsOUmb4fNY
	 HqCC3aBu7qZzxK8TrXAtPFzK44DvxWRGr/G4TeuFrb5LTPw6ZJ0qfKAKvNVU3EeuF7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=PnWMYZNwNmSodDoz8aITEmiTy3XiZVuNJHEm/8SVB28=;
	b=UBJbS5b2ARhu//4uWBznvXfof5KdqnqV5sPVjuKWKgcHGj8b0K445Gqy0vQjEVaiAVqw
	 0M+dJ68ylkzv1VfQTxWbIlUq6jZczqoaoCe+NNz+jzYrX6i+xkSlSpj0CKsgHYFxVGykz
	 fRCN4wIyPEtePCDMM/koYthNzEadwWmnxvLncUIKSDTKO7YSJ/DRvmRH6TwRuCeDMLp+Q
	 d7ZcrXVQD/gYI43ckwfzCzFM8vwB7Ers2wYDPEiOt6CUNxnprPzKMl+hfEMIyxB/pN4ED
	 IlgSrWDHApKyNPJNfTVL9e8qwjAo5eBu4UAV1EEousO3sCIYpDaOiMx7DtbFTglJ+mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wsGoycjb;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42B8606A320
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A42B8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wsGoycjb
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4877837890fso266341fac.2
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796785598; x=1797390398; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PnWMYZNwNmSodDoz8aITEmiTy3XiZVuNJHEm/8SVB28=;
        b=wsGoycjb21JZ6K1vwWDZKTZNSmFcBaAt2p6RabZb7AcRj2ymWWgmLtZV+0Jc1PyfKE
         oriI2XjLm7PnpxmSz8PDTIadVt1cogfJ7rhnjDQ47t4XkTquMKApFZpMCT9TWb+RCod7
         fWPknLQQfSDYQaHAPNy9C7Ey64/4Wh6QPKobuNv2zI3c34++SuscBKSZ/3acvZKI3cdG
         RB9fcE/t+zq4AtmgcKvMCwdgo3XrQahKKovPA+HF4kwqUz9IDNFRIJvKqOYeEtobcX78
         meIfw/tMu7AKmfUHSKDX8BFbr9O/mhmxUPX7a4R2ppf5gtskF2vt8CDqjA7Sc9UCt4T5
         zvZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785598; x=1797390398;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PnWMYZNwNmSodDoz8aITEmiTy3XiZVuNJHEm/8SVB28=;
        b=m2OAiY7LLczZChUZdhkFx9W2xfanYOBMpUY2EbtxPIAHbTOkUn/kpgNF/NZMqmdmWv
         1B3BkcvymbE0K4Z5mT8VLmB9oXxXbbzEL6wYkK6cmU8s7qIDJj4wimHmksGwuhI9hA1b
         ot+n4g7k7I/6o3DF9L0wm2esWq4mzkw+n7sla12qzC35m5yESLh7sMPLbBUwuVmZ56MI
         ciTnZy1yIQmKPMn3S1DCUegId78JaY85xzwoBGJj+iOa+fXW681JML2VjBLND8gLOlEA
         U9C2FEbKA2Cv7t4I9vSaDMsXntq/YJliaaC02PrlPCnk/Mm31btqB+OTpiLiHouo3aaE
         /mpg==
X-Forwarded-Encrypted: i=1; AL+hErE3gC81BKkpzzepFxGH9CyoEsXR5YuFxVZjDhYtdr7OmobR39BV5ZoVEX+leBILy+LN5Q1X6NGrpDHjOA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9BN5rSuNT6YgQq8Z9FRXKBBQdNYksXjW1bXuvH31NzWo0u2EiY
	oZccYx4OSZBQ6cCXW7L/LNcI9XTZf0plPelnqVTyw/t45JMqyeSiwDNd
X-Gm-Gg: AZFdTZcqOJ5H+HixWOLOu82x6B8M7VT902XvJumEIdUiWGJLA1nrBbX5Ehfxp0qLCRL
	OLS/gI7TwzGtgl6gmDLDNW1eiQKqgh6jHTt4gijiOuJvzvpcCH5l4Mgl1tXKbbcoaV/s0q/4gon
	711PX7l+uWreTEyjoQrRmT4MVzw9/a9ZNCKuRUy74mI2WTxoXs533yDCtYS/m5YSM4h7Eykng0C
	B4o4lorwXNgMTRQ6LFNOY7Mv2sjDr6MnHFzDU5tkD0K+oKadwk4VOEXMXrNZADMnZ6c5ooFO/BO
	gGkNFNkfMWegzIof5FjhCHEvUj8MwN77+gMwHCZ+IEeQfTne2VJzhUx5FKhpmRD6aV1K2CrS4xm
	gxBjNC+5MdLv5NzpMI4LeSn76Y6XctCWJbxNaguxMWO7SooyEGph7miD20/ZFaoWeOATenzM+ER
	SkDGfXPvqzX1cyreBRmWr2N6QbSazMRqqn2NcriVJhyb1MUZZouNOnZfEzFucAc4Ey8eMqYTgnj
	N2Xy04ya0FAcHCwJTDzT819r/4liGWip970r9TIEb9uxmnZPVkuD1L3iRrKs608lpHybCd8X6Mb
	zeTXiEwUH2X/j32V/VxxWgMoxw6Y4PyzMXzyARjrMeRbatm9wjyMGwSpbaeSpkEeSF9nuZa5jd9
	/f+aR4MY8CJv0X+wxTMvb7Ncoxs5w2TAm
X-Received: by 2002:a05:6808:1985:b0:577:2255:61b5 with SMTP id 5614622812f47-57f93db22cbmr1389889b6e.30.1796785598553;
        Tue, 08 Dec 2026 19:06:38 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c19296f6sm1090534fac.14.2026.12.08.19.06.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:06:38 -0800 (PST)
Date: Wed, 9 Dec 2026 04:06:31 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Caleb Sander Mateos <csander@purestorage.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/2] ublk: allow logical block size up to
 BLK_MAX_BLOCK_SIZE
Message-ID: <axjFt6EPCcW02YIw@fedora-laptop>
References: <20261208102350.744321-1-tom.leiming@gmail.com>
 <20261208102350.744321-2-tom.leiming@gmail.com>
 <CADUfDZoxqDV0XqyW3qjGuTU+n63gpq1Xq4XvnUoZQ13cM4Tr-w@mail.gmail.com>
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
In-Reply-To: <CADUfDZoxqDV0XqyW3qjGuTU+n63gpq1Xq4XvnUoZQ13cM4Tr-w@mail.gmail.com>

On Tue, Dec 08, 2026 at 09:49:54AM -0800, Caleb Sander Mateos wrote:
> On Tue, Dec 8, 2026 at 2:24 AM Ming Lei <tom.leiming@gmail.com> wrote:
> >
> > The block layer has supported logical block size bigger than PAGE_SIZE
> > since commit 47dd67532303 ("block/bdev: lift block size restrictions to
> > 64k"), but ublk still rejects logical_bs_shift > PAGE_SHIFT.
> >
> > Follow the block layer limit instead. BLK_MAX_BLOCK_SIZE is never less
> > than PAGE_SIZE, so nothing accepted before is rejected now.
> >
> > 'max_sectors >= PAGE_SECTORS' no longer guarantees that one logical
> > block fits in a request, so check that explicitly. Otherwise userspace
> > can trigger the WARN_ON_ONCE() on max_hw_sectors in
> > blk_validate_limits().
> >
> > Add read-only feature flag UBLK_F_LARGE_BLOCK_SIZE, always set by the
> > driver, so that userspace can tell if the block layer limit is followed
> > before setting parameters.
> >
> > Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> > ---
> >  drivers/block/ublk_drv.c      | 19 ++++++++++++++++---
> >  include/uapi/linux/ublk_cmd.h | 10 ++++++++++
> >  2 files changed, 26 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> > index 642b2d14b599..f05023bad6c2 100644
> > --- a/drivers/block/ublk_drv.c
> > +++ b/drivers/block/ublk_drv.c
> > @@ -90,7 +90,8 @@
> >                 | UBLK_F_BATCH_IO \
> >                 | UBLK_F_NO_AUTO_PART_SCAN \
> >                 | UBLK_F_SHMEM_ZC \
> > -               | UBLK_F_IO_DESC_SIZE)
> > +               | UBLK_F_IO_DESC_SIZE \
> > +               | UBLK_F_LARGE_BLOCK_SIZE)
> >
> >  #define UBLK_F_ALL_RECOVERY_FLAGS (UBLK_F_USER_RECOVERY \
> >                 | UBLK_F_USER_RECOVERY_REISSUE \
> > @@ -962,7 +963,13 @@ static int ublk_validate_params(const struct ublk_device *ub)
> >         if (ub->params.types & UBLK_PARAM_TYPE_BASIC) {
> >                 const struct ublk_param_basic *p = &ub->params.basic;
> >
> > -               if (p->logical_bs_shift > PAGE_SHIFT || p->logical_bs_shift < 9)
> > +               /*
> > +                * The block layer supports logical block size bigger than
> > +                * PAGE_SIZE, and BLK_MAX_BLOCK_SIZE is never less than
> > +                * PAGE_SIZE.
> > +                */
> > +               if (p->logical_bs_shift > ilog2(BLK_MAX_BLOCK_SIZE) ||
> > +                   p->logical_bs_shift < SECTOR_SHIFT)
> >                         return -EINVAL;
> >
> >                 /*
> > @@ -988,6 +995,11 @@ static int ublk_validate_params(const struct ublk_device *ub)
> >                 if (p->max_sectors < PAGE_SECTORS)
> >                         return -EINVAL;
> >
> > +               /* one logical block has to fit in single request */
> > +               if (p->max_sectors <
> > +                   (1U << (p->logical_bs_shift - SECTOR_SHIFT)))
> > +                       return -EINVAL;
> 
> Can this replace the p->max_sectors < PAGE_SECTORS check above?
> logical_bs_shift >= PAGE_SHIFT, so logical_bs_shift - SECTOR_SHIFT >=
> PAGE_SECTORS, right?

Agree.

> 
> > +
> >                 if (ublk_dev_is_zoned(ub) && !is_power_of_2(p->chunk_sectors))
> >                         return -EINVAL;
> >         } else
> > @@ -4954,7 +4966,8 @@ static int ublk_ctrl_add_dev(const struct ublksrv_ctrl_cmd *header)
> >                 UBLK_F_URING_CMD_COMP_IN_TASK |
> >                 UBLK_F_PER_IO_DAEMON |
> >                 UBLK_F_BUF_REG_OFF_DAEMON |
> > -               UBLK_F_SAFE_STOP_DEV;
> > +               UBLK_F_SAFE_STOP_DEV |
> > +               UBLK_F_LARGE_BLOCK_SIZE;
> >
> >         /* So far, UBLK_F_PER_IO_DAEMON won't be exposed for BATCH_IO */
> >         if (ublk_dev_support_batch_io(ub))
> > diff --git a/include/uapi/linux/ublk_cmd.h b/include/uapi/linux/ublk_cmd.h
> > index 33b25dd13965..65095931c875 100644
> > --- a/include/uapi/linux/ublk_cmd.h
> > +++ b/include/uapi/linux/ublk_cmd.h
> > @@ -420,6 +420,16 @@ struct ublk_shmem_buf_reg {
> >  /* ublksrv_io_desc size is specified by ublksrv_ctrl_dev_info's io_desc_size */
> >  #define UBLK_F_IO_DESC_SIZE (1ULL << 20)
> >
> > +/*
> > + * Logical block size isn't limited by PAGE_SIZE any more, and the block
> > + * layer limit is followed: up to 64K if the kernel is built with
> > + * transparent hugepage, otherwise PAGE_SIZE.
> > + *
> > + * Read-only: always set by the driver, and what userspace passes in is
> > + * ignored.
> > + */
> > +#define UBLK_F_LARGE_BLOCK_SIZE (1ULL << 21)
> 
> Wasn't there a plan to use this bit for UBLK_F_SUPPORT_RQ_AFFINITY?
> https://lore.kernel.org/linux-block/20261028131829.45803-2-yoav@nvidia.com/
> Not sure why that series never landed.

Good catch, I will rebase V2 against above UBLK_F_SUPPORT_RQ_AFFINITY
change.


Thanks,
Ming
