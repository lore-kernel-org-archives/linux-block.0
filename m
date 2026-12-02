Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197188;
	b=U04YLpDu/DWdZG3l6i0TKnfncztB0IDm6TIqpssN8w1GTFPbyVGpkcZCVO3PxeCyTmz2
	 0PMyBQXru1Q1W8CX/xbF5xw1Qa3w+7Cvutv5mLkj47PMdy6D0yQ2WGbmsQdreC1eJoA+G
	 V1e8VtRKx8fxersviBI19ejRY2puTBBLUKHZ4LH/7i4QLdzXAi1ISx3Ugiq/vfGQg7dBq
	 NIID9m9Pd9uqNYVAVuzlZDOW659chlhCsA/X+F/JSdjgjRLdaJu3S7cKESHCUETXFL58h
	 5gy4kpdK1nPlOw/YaFCHycPhyzGgroSWXFLaR+6EyEFkqeejCxk3sehWyn0ICm7hm7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YaP6G1+l3Wyzejwfo+Dx2u11Bj0+14gJr3xLW90st9o=;
	b=LqPBv60V04zHLpZBX/gkxMdUKb/GozhDAmOpOQN5Jm/ELVr+cNIZXMftVJ3qb/rMzhrh
	 xDNlOV6MYsJh3JdXWyk4VkdIMEQrOee2NU9ENeuYI1/S3cECv8jfCvcgKvquRbm+agLwb
	 r+nCt7JMCFPwZtVWTvbu6niyER58BKVQLspcVSyPAXEr1rXJ12nPRFHR6Kx5fgO3NSa4l
	 IyP4zDbeZGEYp0AyYpXk5CZZJk1lm0DKUzXCQxkltyDizAgPpx9lMWsCen1neO+yD9/7B
	 cMrhfbnlX/4/ObnK9FwHufKLkrDiE9ur1GCmxXhwFORfGe0yRXzxyukNmGy1t+90TSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=QJ66gBiE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90913606A323
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 07:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90913606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=QJ66gBiE
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86287bb539fso1069613a34.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 23:39:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796197186; cv=none;
        d=google.com; s=arc-20260327;
        b=cOS35e/XirOWfdUwGsaoZvoSB0BSmyRtTJBHDJ/0Fk3Ug35xz4t1E6UCefQ7m9Oap7
         D+HE5bxmK7c2/BxLMBiq0rZ2XCiKiD6W0iL15crghIP/DJNlaM1P3i4QeBl2mHuS925o
         eIxcKLHaW+heKWehsMsT76nNaj4ZwRF3Jk9gtZ30QwQJ1Qnr8jypxCl/wzy+/DfqFFqE
         co61KrpkEeAbELKTF+KzXuL+kakaOu2Bn4f1SDVXDIlzsgNvJkrKtNUdJMyUwZ4ySQRX
         Dm2ZQYLcVVCs/VDs/jWKJDYtGqqnOIUxsOIDv8gVQLuildkoYUBkZ8AysHZyNv2yWreA
         YprA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YaP6G1+l3Wyzejwfo+Dx2u11Bj0+14gJr3xLW90st9o=;
        fh=xzh9M7R/6ZZKwRJgt7cvRlNy+dB/jco/XW0DAcuExbM=;
        b=e64w7jt4nGkhIbBEFLopHoPslSP/N70UQ7C9OnTnCxi5PUmplTxYpVCNQyIrF81KPm
         meT6wn2qLZeUomjUAOsQbua2UIECXdvB37jprMVxsnhmqyp8pg2r8U2E0r8tunj0baNW
         NaoZcmbddGEUS8Q+W6To+hCk7sfiGZ99pICqmjDU5QYY1NryRJ1yhXDl8vZat81ZW1OM
         8qk8HLtC4fChjcHJiEmKpZ3UmS7BXA6/yEEVKZqVYYL13sLiUdS9LP1fu66BYvDQC/vc
         56AZAKbHvCYDIwMVZ/CGoVY5w5JNjg4/87uGokn/Ok3tjTrPJSCbv+5F5o0Kd1gmdZOM
         llrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796197186; x=1796801986; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YaP6G1+l3Wyzejwfo+Dx2u11Bj0+14gJr3xLW90st9o=;
        b=QJ66gBiErqbg2pCBfxSvkQ1RTwhs1w/AGJT7zwuglIr+/9laWONiXCMw5FuhmJRwJ5
         qZ4Ib4QkObzOdmLyjNdzz4/ikuHhRqXPNOxMatXy14h4+3CUb0rp6Wf1qU1FT91rAEL9
         OnjTrduuIR8xSf/FM7xvdBC6OIxY/RxCM/uLqzUTJo5oJuwANmTEaNe+C538G0b5f2Ev
         tPDur3o3FJwUqigRAXxLRrY6IALwZIjmjjvq620fFVBnl2NwHfa01mk+buePfbR0SDnd
         9OI1qKdfQeU5ida2Kzv+lprDPC9+w61jf4DGRf52H3X/Etnzbj+9DVRs2tm8eIQ8gI2W
         Xm5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197186; x=1796801986;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YaP6G1+l3Wyzejwfo+Dx2u11Bj0+14gJr3xLW90st9o=;
        b=2cwZpb3vHdjVSpMH1ZqYJrKuPNSZhNIz2H0KgfomLQSw4YqjWsy1y08dIzGBoP4h3n
         CovdPl3AEcLlIcEmCP5/lwehesh2H0g1Ta8WFLwqklafpoeVTG7RQfjWB/LprHbaOorT
         cgGJlYoamaoLLQ8n9Yn1ObEVkx8EMhA9n58za8V2i+mGcOAPFURgs/1AxIabx10xIoDf
         dLJFicUeiB38Tzz+bRf5DICvKVyMwJgXSzpJ6HMzIM5/LjxdBQDLQmGFbjOu646xfi6p
         wQWWvbrgJ+p9mtGXU2USI7fOEQZ3OloYw3AamCrvNP0jMA144dcrwIIvMgOb5OnwKTvu
         6sOQ==
X-Forwarded-Encrypted: i=1; AL+hErF5m4iEWqBfpgoDfQtXrHctMwl33WnR8fAQXDghZnrLEkluJNv34c87Jm/ktOlfbzaU/PA8MSy/SgVdfw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9DqsbDX5hBN4KF7di7tF2ktZid9veynSA2Jz0nPGy72G6VJRIG
	QzkhMnoJEbZYVbif/smei7HDAPc2RE7TtuXtlDgbLg0CIX9tgKgesOzPPe3UsrG1dGuvadMmkD3
	bWqOGc4lpzuWyY5+OrWFESEv7WLd4Nc8zIc8uZtg8cw==
X-Gm-Gg: AZFdTZeIoH/158lEKVn10cM1oVF+0U54pugQF57Gwvazssk1l2TurlCLcOhj8DPXpk/
	gwji8qIhsYYNxOUf+K+YlcnFPqN3HUk4o/EfaRpWfOZ+a0l87IVXfAXt6ex3eec+GRB3OXkqvMC
	jXXx2fHmTnUZT5UAKgv/FZ5o9/yN7WS33DU9cazPdz/6AYZgu4Ut7g4gX63jqO0b+h2oLy9WpUz
	qDfh6v8TcNPYyLQlvOSL1oRM/7HPyfjvVJ0v9iqTzPgFdSm8j6SABLW+PmYrCQuMM42TBV5/XZ5
	cD060tubqACTFSf3lJSy25i9jsx9HDfj8dN2Ckz8kY0EZFPHZ1UGqFq+yX4X1t3jyG3gn1/Um6e
	sHM6sFwT+xx6PAX7egCjdiXIEhW4kzpc4igPt
X-Received: by 2002:a05:6808:1a0f:b0:4b5:7883:34fe with SMTP id
 5614622812f47-57a09b162dbmr55696739b6e.5.1796197186488; Tue, 01 Dec 2026
 23:39:46 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202072705.1288588-1-tom.leiming@gmail.com> <20261202072705.1288588-5-tom.leiming@gmail.com>
In-Reply-To: <20261202072705.1288588-5-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 1 Dec 2026 23:39:34 -0800
X-Gm-Features: Aa3M54pChSOPo3wbDUPVevvL-ZIrYXOCq1VrhouXhHHZamBHxWblQ_OrPkZAG9U
Message-ID: <CADUfDZr4M+24Jp94EhAnfN+dQd2YVEXOooGYhcaVhhz4rQwsRg@mail.gmail.com>
Subject: Re: [PATCH v3 4/5] ublk: fail a short zone append
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:27=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wr=
ote:
>
> A zone append that the server completes short is ended in full, so the
> caller is told that the whole bio was written while its tail never was.
> Requeueing the rest, as is done for a short write, doesn't work either:
> the rest is sent as a new zone append and written again at the moved
> write pointer.
>
> blk_update_request() fails a partial zone append, but only if it is
> given the short byte count. A zone append is ended by
> blk_mq_end_request(), which always passes blk_rq_bytes(), so that check
> never sees the short result.
>
> Fail a short zone append with BLK_STS_IOERR.
>
> Fixes: 29802d7ca33b ("ublk: enable zoned storage support")
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
> ---
>  drivers/block/ublk_drv.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 61da50dcc298..ce4a5fe67b34 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -1602,10 +1602,16 @@ static inline void __ublk_complete_rq(struct requ=
est *req, struct ublk_io *io,
>          * - the reply of report zones (DRV_IN) can be shorter than the b=
uffer,
>          *   and a requeued rest would rerun the report
>          * - a requeued rest of zone append would be appended again at a =
moved
> -        *   write pointer
> +        *   write pointer, so fail a short one here: blk_update_request(=
)
> +        *   fails a partial zone append only if it is given the short by=
te
> +        *   count, but the request is ended in full from here
>          */
> -       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRITE=
)
> +       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRITE=
) {
> +               if (req_op(req) =3D=3D REQ_OP_ZONE_APPEND &&
> +                   (unsigned int)io->res < blk_rq_bytes(req))

This allows io->res > blk_rq_bytes(req), treating it silently as
blk_rq_bytes(req). Could change the comparison to !=3D to reject it. I
suppose that could break a ublk server passing a nonsense large
io->res, but this patch already breaks ublk servers passing io->res =3D
0, so I don't see a problem with making the validation a bit stricter.

Best,
Caleb

> +                       res =3D BLK_STS_IOERR;
>                 goto exit;
> +       }
>
>         /*
>          * Only a READ on a device without user copy, zero copy, auto buf=
fer
> --
> 2.56.1
>
