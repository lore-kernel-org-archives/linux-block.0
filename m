Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752208;
	b=ItQLN2XnDO0eyh3aWKeLFIu2DY82FLv5TWlr0J3gpcP3zW2AYWexJccve4LMGm4UkPT5
	 ygfxRiZmWHVMidSjbBmUassMuY7pZ/U9yFBNX0tkxZmxDyi6LZL6LsyOL742esGEJMpn8
	 DhAmrltwiTSkgAIob+ViRctYZ4Kuzz+f8GTuje/rWSeu1034SC6E+1aplth4hMarQd4o8
	 AHxcaNHOLxvdHPYZno8RHAXpoOF7WKkRWyja8MGohVO3vRdLK7ZYG8MBfXYbAqJj2SIbN
	 hlAgitsu4i7HvRUgYLW4jO4Qq59x6tt102kUDqk9jxZ/blEZ+uVU7BPUBP0sGEGnX/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xDLnoqCHkonUr1ky91VkDpsBb7QX+/vkvGSxR/S8OYc=;
	b=DH2RGNzEtehOJdth9FvXCwMOXxHXSdPy9748+ADM+rAOOQhAolRvkq05JsD2gKwZpMRc
	 KLVIVBOhSPY9xWuB1njE0izBG6YgZkbEi7LAHiUAWe80tfnxTFh+A04D1NaaNHTF0QGBi
	 AyQ2JeEOqXxNTuwUbKjlQCIgDHU7h6DWel1UmdJ2W/IksuRY++6ju45feo7jYjYsY6j7S
	 vJK1SSALwxGvPFiamsXQbnkpfWbbCswpCng2QrNElusQy/AowzrNBb8MveE6h5afDA1ap
	 U0Bag/irAbeNe48Mt7BfZRdCtuHY2mFnDbXstyWz1k51/rwFnWC1h/VzfgvFPvChySA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=ESloOkBM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866A9606A334
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 17:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 866A9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=ESloOkBM
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4b2b01478d0so231b6e.2
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 09:50:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752206; cv=none;
        d=google.com; s=arc-20260327;
        b=QuKXwdmZKSbnawIqzeI6iuAuLB78HftjBCwCVkbA15WrZ0hb4wfi+GTQlBw7HWMH7P
         x3D9+D/pottMJhn71qITiSXfuxGwlIFC7NCXktXLT7nKaYXzpvZp/vY46DO2TlQxhm4s
         oBjScNjXxiGgVsMMYOdjIBfZdmikIkMk7Z+GVnb13E2C5nhUtZrwGQ2Tatu9DMgwq96K
         ShqnQPEUevrxgBvD20Gt4tn+GTubHfNDmie6g+h5heWeP9Qx6WHr46CeDZU9EeY5UtQg
         FV2iTKdDJ4r6Wj4uc26MsEjdD1yj0VXXKS3VMNuzcOCdbfHOryDzotjnfS1H3A/7OIpz
         8gqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xDLnoqCHkonUr1ky91VkDpsBb7QX+/vkvGSxR/S8OYc=;
        fh=mNI9/m8aSmFqU2sRwGS3Y3MLBUAhCHCR8IX5OjUUVig=;
        b=HPjiwPhUHsPcqv+3Yh/RNzNnJ8ok/uL8WcmAXwKPiscRAdq/UwoL882tuTekPnalo8
         IA2caQk0ZyZ93XWP96XBoY0sY/z+I7bEo/4f1hn3b43l+4imYfMvRwALSidBJzNd3AEF
         3D8Qx2dAmJV4Ap+UqzahQurlaJbkrtYIYElxMtUAuorViqQ0OdbzzCMXN3tEBN+ORJP3
         zdaGHg/Qu03EyclYG98oLqzBmMv2c5H8A5r6u0v/wMtCPNxeaCY+U9Lqkv7Y/NmnYQeq
         mbqqG6afirF1px19GuKsyJsAvLx+qeRCxdB6lAYCqdwnikMf+YtsHVemRZOOeXHwEwKv
         c6JQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796752206; x=1797357006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xDLnoqCHkonUr1ky91VkDpsBb7QX+/vkvGSxR/S8OYc=;
        b=ESloOkBM5BE+JJcuJwljBzUmpKAPKvB3XA24P1bv4hIIlIXbgsFDMNH6+jtKxNCDH1
         DIeoTvoER8JY2EuaMCb2xr6z84n8rI3KEdfEYLNle9qyjDgRqxegh6T2Bp949MEco7jF
         rKZU4CQNTyyDW72pWz/eIucYDJHlKl5iBlqMLxWT+kHATVEuJhhhGks66I042QvcwPnn
         nictZfN3AmHoVh2sUPH5+USRear8wKrV4W1feh5nDpYqHwewznl6XE3U8LXw7fBwcVEC
         AYU2RjBe0RLOsZIVrxILEQ6RvlSVqGh4b0lqs6Pl2YDsKhlAJJAb6Rrkgdl7dEVvnHxT
         VMhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752206; x=1797357006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDLnoqCHkonUr1ky91VkDpsBb7QX+/vkvGSxR/S8OYc=;
        b=SVVdpFlD/Ys1Qy5kJ/VAMHhmPLAKlHkG4E70YvUL7qnTiL8hnxytl1MpuzhXJzMbVf
         EUbPSOjHwieSq1qIX1IxZI+dVcFG8oF2rcfGanAw0DVDK6EWs+kEINQf8gPlky6P3UUw
         Fv/KPwCiM13kk88O98TPPrfg4Bx85DKFSCvRREQD+YsO8d8Ee7k90bep/wT0hccaYiUy
         2e7fFK2+sT4Q69cHdcP/iPQiyvJpE32HE9aO9K+gmfB9fbidzX8EySzyvT8RU2DwhrY5
         rwg5O57ct0L1vUX6Tt6qrvbi76nQiT8wOxDKf4aTknnspIqnqci+5PcZ97a0fIwpGAwy
         /3uA==
X-Forwarded-Encrypted: i=1; AL+hErHaBGnldtAPNVaLxkVP6zOZn9xmmRUtG57eKW/8faC2JOphK46OQ4WP2oEGaYkOoLizyg44Pui8QC/LdA==@vger.kernel.org
X-Gm-Message-State: APuU4Z86Ji3krYvhiclCbRrFZqceZpTGQgDQn6MgI9s7Glf2U51WCxyb
	+I6KGlUrwAOyTLT9DSjqvPpfcPPZ53xRkMYaSvjeJ/uroz4u4DgXX7N6fwMV4guoyHh4YJ3vp1X
	XTaOTsVdNZt32Rk1R3KcslymXuVTULKRR0hMfgU2hfw==
X-Gm-Gg: AZFdTZeAAQIZXNi1pdRTFyrJz/JGJtBhSMQyimniuEoqisohvtlHqzxFfDBPH+dn4WS
	si652pCKMG8TeXo5d4YL8PEK6uMmG2xnBJqOJPPdqCTCjAL+OZDq4r4n/cJcXbj/Ot+N43HjSMO
	x5VKxMB98yb8YO4PrVocx73gX/1H8gMolXhW+yJMnyv1m5U3E4FbIeEdj1X+OtrlxNZFm2UZES+
	liUDmtzonCVHOoqqap2TUS/vDAgOhhxtw6mcw+FJoSJbdrKoy199G7oymAOdFWQfVMPUcphEzWT
	BD3kmHsgwk+CcLqrHFbH2nO5v8vOzY3bJQY0qdhGL8dCmovwjNF+EhksnxRStSMICcr5qp+HV+d
	/MN0FnmGTSt05hmZ4iZuf/4r9HdQOtskTDDBXGw==
X-Received: by 2002:a05:6808:30a8:b0:4e8:b729:3ebe with SMTP id
 5614622812f47-57f93d81349mr171470b6e.4.1796752206131; Tue, 08 Dec 2026
 09:50:06 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208102350.744321-1-tom.leiming@gmail.com> <20261208102350.744321-2-tom.leiming@gmail.com>
In-Reply-To: <20261208102350.744321-2-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 8 Dec 2026 09:49:54 -0800
X-Gm-Features: Aa3M54rCiyxTvz-zbp_utAWJ7XcFei48eZ42dn7434ripgRUVaSYlB3SiA48nw8
Message-ID: <CADUfDZoxqDV0XqyW3qjGuTU+n63gpq1Xq4XvnUoZQ13cM4Tr-w@mail.gmail.com>
Subject: Re: [PATCH 1/2] ublk: allow logical block size up to BLK_MAX_BLOCK_SIZE
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:24=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> The block layer has supported logical block size bigger than PAGE_SIZE
> since commit 47dd67532303 ("block/bdev: lift block size restrictions to
> 64k"), but ublk still rejects logical_bs_shift > PAGE_SHIFT.
>
> Follow the block layer limit instead. BLK_MAX_BLOCK_SIZE is never less
> than PAGE_SIZE, so nothing accepted before is rejected now.
>
> 'max_sectors >=3D PAGE_SECTORS' no longer guarantees that one logical
> block fits in a request, so check that explicitly. Otherwise userspace
> can trigger the WARN_ON_ONCE() on max_hw_sectors in
> blk_validate_limits().
>
> Add read-only feature flag UBLK_F_LARGE_BLOCK_SIZE, always set by the
> driver, so that userspace can tell if the block layer limit is followed
> before setting parameters.
>
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> ---
>  drivers/block/ublk_drv.c      | 19 ++++++++++++++++---
>  include/uapi/linux/ublk_cmd.h | 10 ++++++++++
>  2 files changed, 26 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 642b2d14b599..f05023bad6c2 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -90,7 +90,8 @@
>                 | UBLK_F_BATCH_IO \
>                 | UBLK_F_NO_AUTO_PART_SCAN \
>                 | UBLK_F_SHMEM_ZC \
> -               | UBLK_F_IO_DESC_SIZE)
> +               | UBLK_F_IO_DESC_SIZE \
> +               | UBLK_F_LARGE_BLOCK_SIZE)
>
>  #define UBLK_F_ALL_RECOVERY_FLAGS (UBLK_F_USER_RECOVERY \
>                 | UBLK_F_USER_RECOVERY_REISSUE \
> @@ -962,7 +963,13 @@ static int ublk_validate_params(const struct ublk_de=
vice *ub)
>         if (ub->params.types & UBLK_PARAM_TYPE_BASIC) {
>                 const struct ublk_param_basic *p =3D &ub->params.basic;
>
> -               if (p->logical_bs_shift > PAGE_SHIFT || p->logical_bs_shi=
ft < 9)
> +               /*
> +                * The block layer supports logical block size bigger tha=
n
> +                * PAGE_SIZE, and BLK_MAX_BLOCK_SIZE is never less than
> +                * PAGE_SIZE.
> +                */
> +               if (p->logical_bs_shift > ilog2(BLK_MAX_BLOCK_SIZE) ||
> +                   p->logical_bs_shift < SECTOR_SHIFT)
>                         return -EINVAL;
>
>                 /*
> @@ -988,6 +995,11 @@ static int ublk_validate_params(const struct ublk_de=
vice *ub)
>                 if (p->max_sectors < PAGE_SECTORS)
>                         return -EINVAL;
>
> +               /* one logical block has to fit in single request */
> +               if (p->max_sectors <
> +                   (1U << (p->logical_bs_shift - SECTOR_SHIFT)))
> +                       return -EINVAL;

Can this replace the p->max_sectors < PAGE_SECTORS check above?
logical_bs_shift >=3D PAGE_SHIFT, so logical_bs_shift - SECTOR_SHIFT >=3D
PAGE_SECTORS, right?

> +
>                 if (ublk_dev_is_zoned(ub) && !is_power_of_2(p->chunk_sect=
ors))
>                         return -EINVAL;
>         } else
> @@ -4954,7 +4966,8 @@ static int ublk_ctrl_add_dev(const struct ublksrv_c=
trl_cmd *header)
>                 UBLK_F_URING_CMD_COMP_IN_TASK |
>                 UBLK_F_PER_IO_DAEMON |
>                 UBLK_F_BUF_REG_OFF_DAEMON |
> -               UBLK_F_SAFE_STOP_DEV;
> +               UBLK_F_SAFE_STOP_DEV |
> +               UBLK_F_LARGE_BLOCK_SIZE;
>
>         /* So far, UBLK_F_PER_IO_DAEMON won't be exposed for BATCH_IO */
>         if (ublk_dev_support_batch_io(ub))
> diff --git a/include/uapi/linux/ublk_cmd.h b/include/uapi/linux/ublk_cmd.=
h
> index 33b25dd13965..65095931c875 100644
> --- a/include/uapi/linux/ublk_cmd.h
> +++ b/include/uapi/linux/ublk_cmd.h
> @@ -420,6 +420,16 @@ struct ublk_shmem_buf_reg {
>  /* ublksrv_io_desc size is specified by ublksrv_ctrl_dev_info's io_desc_=
size */
>  #define UBLK_F_IO_DESC_SIZE (1ULL << 20)
>
> +/*
> + * Logical block size isn't limited by PAGE_SIZE any more, and the block
> + * layer limit is followed: up to 64K if the kernel is built with
> + * transparent hugepage, otherwise PAGE_SIZE.
> + *
> + * Read-only: always set by the driver, and what userspace passes in is
> + * ignored.
> + */
> +#define UBLK_F_LARGE_BLOCK_SIZE (1ULL << 21)

Wasn't there a plan to use this bit for UBLK_F_SUPPORT_RQ_AFFINITY?
https://lore.kernel.org/linux-block/20261028131829.45803-2-yoav@nvidia.com/
Not sure why that series never landed.

Best,
Caleb

> +
>  /* device state */
>  #define UBLK_S_DEV_DEAD        0
>  #define UBLK_S_DEV_LIVE        1
> --
> 2.56.1
>
