Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851003;
	b=JHdfZ58sMN+KyRqgdK4KOhHp7TBWs1ieIys7CbAqDha6BAzlz1fOmxh5D5Ci7GM38EPd
	 uXwRDz/JGPKsV2Og2sS05C/EmwC0HM3kyJz8ZsyNBKRimgjN4MUk36YLNL10givQoJUJo
	 MpfTOJO5931chpafJMjrAPu5QdlFaNSFw7f3IkU5MaJAwTFtMPllFotN85AoD+pOov5DT
	 i1hq8+r2X0ExhAPrVMePtW0Uqy0yLoopSjxCqXEzloCLtNTolfGVHQhkLyzaugjiVsAr5
	 TSmze9Jy8voOO/iSAf9Pig0j4iMIBKbacwDlBmtAZr0pMskxm0cOObVhtBJrbCuJkUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uHQvL0T+daCWPwxPB5ohAE5ABbYjKFsICXJ4t3BBgmA=;
	b=TN+EztwpCcWFmGewJFaJBoStxelWTgo9ZD0H/bw97wJU0QkWreeQYGqZjBv8qp6qlh7N
	 mGWdLsDnUJPVNytAtkskpSjutKqQo7bsgDmtOipv8SXs9G7QldVZD4zoehsEuUhGUsdOh
	 PHlpaSRWwW441O9ECW3JLUg3z2lTH3PFIAsY1phHHb8/vFvkOJ9GSkt/joFPBi5XlY271
	 J/9EiOcBOWDrPJcbR2xBzl94ArQhbZOoWlRif8yGNYuATrQK4lbU156fsOedmivDe9f1G
	 sJl7Sf1LPafrb1p66ArUUUDqjOGOaam1VQi5Wxv2QfUc3bSfw2JiH40eK8lCsLMnOUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=HgS8qDFj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07CA606A31A
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 21:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=HgS8qDFj
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86156081432so415116a34.0
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 13:16:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851002; cv=none;
        d=google.com; s=arc-20260327;
        b=r+nKn8Hx2mqnK8dxoJZn4fGR7uKUwV/BSW8LEu/Ni48wTM91uMRyqchRCfMWnEvL5q
         3wzWExxIc1UoRt73IjyI6AJDwf0fDkiYxTkqE+VBL+KhEv87GjchwdLmdV26RHGrwE42
         XhpYXVrqL10bBoL2nuVuipUdtyhkpznZ1bOy1ukwFuWAALZ4rIfVcjpwcOqw0yOY5fje
         pawpoVP9RWptsls47VsVn6vcQ/SS+hBQhFhzpULqDDx22oZ/cZov2aZw46kmZ7MwPUZh
         nJSh5VQf1hR7lPcc2KvE8lxYS6e8F18X5H2pfvHEUJDWjE+Bul2EIaG1pZmPjPjlHoAe
         P2Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uHQvL0T+daCWPwxPB5ohAE5ABbYjKFsICXJ4t3BBgmA=;
        fh=9VwtBLnDIqg3Om+2CQbYaVjye9nYcAZ7bHBENJJCDxE=;
        b=BSmRqm2UvC78/E1gCSTgSC91tkbI4tS+gyk3zQ9JE6e7vTgTSWG5a/IU1VERNf1HBh
         bB4cPgs0fyWYSzFwSrmDEQeivNWC5pjLrjk4Dwr3hWPKN51bVJ+yMo5z5m8MSa0xrT0N
         5ggCIIswWEY4t2JfnExM6rLciVdnfx9TCBqcDd0herW+rJf3lmNHyo0Ua3XCrc9q+gqy
         nXk7v5PbGSg7dSn8CDi15dD3SN06M3+E/dLNV5VXcuuHdyO+JyKx/LE3Y+dGyUmfFIO9
         yo2KJShMLUaAJUmON06lTlUejcUvjWHW+E4LMoyqela+4aaL/RgKshqBicCqiZlDLxD6
         9cCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796851002; x=1797455802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uHQvL0T+daCWPwxPB5ohAE5ABbYjKFsICXJ4t3BBgmA=;
        b=HgS8qDFjRCJenXuZJq+gdX7dRa5HGudHpRF7pzpia1Am+jBa+eJ6r782l/A9rHJi7I
         WRUwIkYjzmw4URBzKIkk3vUc0Tj6B6m8ERcROtvEv9BugQXxpjyZ0qOW+La8dsiSdNnf
         8ABROfOnJPsbsffygiigxoJ/bB53VC6eWd6lc/qFuWUlMk49erdAlMkInHJosBBmdeke
         kKlwsN8X24rvGYskRkrtyxYT5/8VLFYsDvBDLxTA2NgIXM5OdeupSt7iye+zcFONY6pM
         YVfoDOGbb/wysZr+VnMnan/iuvOhkHMY8Wx5r4BbrxMY1FJRMYRrp6+SxtL5e+ei6QOr
         4eIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851002; x=1797455802;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uHQvL0T+daCWPwxPB5ohAE5ABbYjKFsICXJ4t3BBgmA=;
        b=GnUZ9ztRt6NkqdUvMqe/RkCNu3XdbX9P1AVqYNLIBM7D/TDQWrmbTCl5cOo/ADTgsq
         wSfg0foz1fv87HY2UJPfuT84eJAxXkuepOC5jrNwvFk0W8Y+UB1Bycq/2IuQr2F7fw7v
         EXtr0dhHjLkufA3aRMHxCRwIgIAq6CWnJn2hsRbvpEPxT6O/MiRB9wD0rpYQ1SyWY24y
         1lbVZZ9pEhf4rck6Gjjgbn/QNRIwxqYpLn7E11SCdSjnysGxIRB7S+SCkPU/zfXj1yLN
         kAY9BZTWK4uoDXr6/TbHnk81gdHbxFjTKt/poYzZkv7H5T9ATur4sa0TjG3SZYpAlIbH
         zSgQ==
X-Forwarded-Encrypted: i=1; AL+hErEDhusU72Gd0d5tKFHCKn05Cv2WwR9+ba5WFo0DqQNVhlJN1BoMfbJ7RgQdZhFdrPWWESI9YiQVvYVB3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjj1NqWI3QnKMwHhts1t8EIW4UNpna/VoblCZidv0ZwddOpDbg
	93RevXzKDgWzmwIOp9JBVjj1Zcj6Qrelyt0w/xN31k9+jtO6VqbbBez8jMjzwkGu3WzwDDNGDNP
	wx4SuW2bls3r+RCpNlKFCtzvNf3jsnIB5id/e/35GGQ==
X-Gm-Gg: AZFdTZc/zG19wsMe7rio/PcfdLSYSAr+ctd8UW52soqv1RAepLBH4FLdPw1pUKZlHOp
	l5pNq7GeW8tyaw0fzMSyGECzEDi5MUCgYwPl5qisM2v1q5sFuKr9Lza4jSABmJ2B50Am8hUMlzy
	s5a04mndT1mZxmVrmDWdZyHAZYNvDP81+610H5hWOPXOmHum9En8wEAqAPmNBl4qnbdjSt+Oeim
	2++OYbsap60ixCnnnYKTglhmewGJe1InduLu5glV/EW62zGqLzx2OnN5OYCtK/l4fGYWYvCux0O
	cUVdwOzPuJHEMXhGcooPHMcoFsYLzNUzJcGug8FTOOd35KKXDg39U5LuWOnNjKM2LqlWvvxlrJx
	b+STz5RenVQy4scTu8mq/jFlsCyBWNnIAik+5spUSuhM/a42PYtNgaF0aPQ==
X-Received: by 2002:a05:687c:2384:20b0:4a6:fbc7:4d0d with SMTP id
 586e51a60fabf-4f62804a260mr2214680fac.4.1796851001477; Wed, 09 Dec 2026
 13:16:41 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209044821.1293652-1-tom.leiming@gmail.com> <20261209044821.1293652-4-tom.leiming@gmail.com>
In-Reply-To: <20261209044821.1293652-4-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Wed, 9 Dec 2026 13:16:30 -0800
X-Gm-Features: Aa3M54quFtI_dJzYxApYWqkApJJzLUZAPsWpTkVo3Yn0n1kFwKEW0HXfQ8o1xOM
Message-ID: <CADUfDZpqgGzSnZ9iHVjHUtZ_=L=c8Yxua-9JpWUgg5PTM2xxiQ@mail.gmail.com>
Subject: Re: [PATCH V2 3/4] ublk: allow logical block size up to BLK_MAX_BLOCK_SIZE
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Yoav Cohen <yoav@nvidia.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 8:48=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wro=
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

Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>

> ---
>  drivers/block/ublk_drv.c      | 21 +++++++++++++++++----
>  include/uapi/linux/ublk_cmd.h | 10 ++++++++++
>  2 files changed, 27 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 2c592346bbad..38c057912af9 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -91,7 +91,8 @@
>                 | UBLK_F_NO_AUTO_PART_SCAN \
>                 | UBLK_F_SHMEM_ZC \
>                 | UBLK_F_IO_DESC_SIZE \
> -               | UBLK_F_SUPPORT_RQ_AFFINITY)
> +               | UBLK_F_SUPPORT_RQ_AFFINITY \
> +               | UBLK_F_LARGE_BLOCK_SIZE)
>
>  #define UBLK_F_ALL_RECOVERY_FLAGS (UBLK_F_USER_RECOVERY \
>                 | UBLK_F_USER_RECOVERY_REISSUE \
> @@ -969,7 +970,13 @@ static int ublk_validate_params(const struct ublk_de=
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
> @@ -992,7 +999,12 @@ static int ublk_validate_params(const struct ublk_de=
vice *ub)
>                 if (p->max_sectors > (ub->dev_info.max_io_buf_bytes >> 9)=
)
>                         return -EINVAL;
>
> -               if (p->max_sectors < PAGE_SECTORS)
> +               /*
> +                * One logical block has to fit in a single request, and =
the
> +                * block layer needs max_hw_sectors to cover one page at =
least.
> +                */
> +               if (p->max_sectors < max(PAGE_SECTORS,
> +                                        1U << (p->logical_bs_shift - SEC=
TOR_SHIFT)))
>                         return -EINVAL;
>
>                 if (ublk_dev_is_zoned(ub) && !is_power_of_2(p->chunk_sect=
ors))
> @@ -5043,7 +5055,8 @@ static int ublk_ctrl_add_dev(const struct ublksrv_c=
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
> index 47b5fba9519c..2d0430d3f998 100644
> --- a/include/uapi/linux/ublk_cmd.h
> +++ b/include/uapi/linux/ublk_cmd.h
> @@ -428,6 +428,16 @@ struct ublk_shmem_buf_reg {
>   */
>  #define UBLK_F_SUPPORT_RQ_AFFINITY (1ULL << 21)
>
> +/*
> + * Logical block size isn't limited by PAGE_SIZE any more, and the block
> + * layer limit is followed: up to 64K if the kernel is built with
> + * transparent hugepage, otherwise PAGE_SIZE.
> + *
> + * Read-only: always set by the driver, and what userspace passes in is
> + * ignored.
> + */
> +#define UBLK_F_LARGE_BLOCK_SIZE (1ULL << 22)
> +
>  /* device state */
>  #define UBLK_S_DEV_DEAD        0
>  #define UBLK_S_DEV_LIVE        1
> --
> 2.56.1
>
