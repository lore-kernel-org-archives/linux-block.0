Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155488;
	b=ho4aiprvzcWhNKuB+jFSEbbCzdrm/ACxYmZITuuPlXPEw3AYXkVjR5+vANKIGr54EDy7
	 9mzVOOfg1vINw7ygw8mxc/WAbK3H+iRx+POTfYKJ6nBjLjfKPkP7ksgP7rNAq1t52CotI
	 zNmqFgm6AzjqcRy6ScXIlum28jdLKTcMvn1GQ5J3Hy8gjint+AX5SoU3wxHYT6XWM7ado
	 3LSkAN4lsYTPn/RXEukMDNCQZXydU7Klp27RvMB8xrWKYatyRF8h0/fd8G44NqWfpPGgT
	 uALVQ+C7fcRy7iXIgA4mAGhxDf5Iv+hFPQHGRDS/3bYxPT4dWiooqwfTQlv7PVff5Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YwANZPsr/CocnJClQNr3hE63XhkgPil32nMBLQp2xvQ=;
	b=isbjK8IbjtQ7aSW9QCuu/mU8/dQlddvXGGdysaCzAPH7/d5LpcGTt/P3uyoLAV1BdG3f
	 om9A93CTaq8NzSKr+gGzhj0wXa7/tQxOy/ABf2TpRDk5LLrIqILumrB/uMTCXfoe38f5A
	 SRzwrRUxT1X4fqUU6mDCkDnO8RXu0tbb8sMEWSvrvD0MMqXlyCeEMhfUcnFhRUaBu4iv6
	 i3mZKQS5V9BwLc9NnRlHcRp8S5k8AolU4hpzchs0I4orIPstNoL1jJjvXvPc6R7jtcxEH
	 GPkM3sfOT8+O4qXBb4fZD+Pdoown61SeLTrO1JsGSuM56spHWxtaXRy/RnYHoXeJfvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=e9vHdgMh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C6B606A320
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 20:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C6B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=e9vHdgMh
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4b51fa0610cso642974fac.3
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 12:04:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796155487; cv=none;
        d=google.com; s=arc-20260327;
        b=YXmUxXJbLz/QcBu++SeqA9M2qJlASZiuMHwzwIyzgOX48W8OZSmNS1Ggr5oD0cMSbU
         f/KPT4Lv+sIz7CGYTmZhKw93BdzVWEVBbntq+G7hcBXjCq5Dahcb/Kp4VMz6ykD9Q0to
         tD8KZpCAKsG9Z+IlwbhwK6gWxW71CiBCCef9ck7df2TdmHrlBn3xIbUYJeXRM5BMgvqd
         WLMjbiqTmmDjw0BNWGXb/s+Ll50KOEKQCnBwOUYZ18BdoeRvkwSPhJ66mw7wMRa2jEYc
         atLxIlAkqzAkeLdKDYzgc9avSiH36FSgQazuNq3qSCoovacpfsiY4tkRwC8ZjDa8lDkg
         BQFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YwANZPsr/CocnJClQNr3hE63XhkgPil32nMBLQp2xvQ=;
        fh=k7tE/XY8RdIR/gIqXhmsItqX8VvJfIlrFoMOA0uEQtk=;
        b=NRkcTWAQTlZtiq9gfuyUjkcvdQKQPO7FhsFN54NNBRLQ6FuCqXVn78eGYJZ7Oi8/kS
         CNa/24DvOuAJa0+Yl8NRp+yDKeTWRHnFMNapJd701wsMT0YKyEm4/zUsvGQwSu2Nw4+T
         m7gnNSyv135diG9B6jEAJ5XX4q9Z/9DPJT1AG748YNVu1vK3daJ53Yv9GvCVNxoECDmT
         Nde+ieyILgR6VlW+8zqPNacqgri5/r+Q4KIFcSawDoDmEgHwXzZcPtHS3AEHGoollX/l
         /UcagrP3KFkoFv2ZacFLHa6IaLUSiNnw+3mvBNnGhkHeMZgudwJwlK2yd6Hz1Dd6+yfU
         wrnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796155487; x=1796760287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YwANZPsr/CocnJClQNr3hE63XhkgPil32nMBLQp2xvQ=;
        b=e9vHdgMhONok8nUlsDWsZsXfoYMYzw6/6DAkbNj24wPHpN4Uh0BzKZTKRwoQ6As7Vm
         /RcHmJ3mYN3M7MOn77XhOe6w5imet1FJOzfemZFFxlZNZ9b9G8br6zYJair5m3sCmCgS
         ujZSjAb/HDnjhfZRga0m1L/JJJp9opyQBDvIaYQMvvuOhHjZ4R8kBkdar1kErE8ftwf5
         H129L8IqpXTyiRHmPKF0NFVGT1YirYXkDpyQC1bmGRJv20GMdXrp9O3IjZilBguoyqQB
         0o/Itp70BEsbGkk8SRo3dlvySIrw8HAwQDdBxTL9cwNnurRYUOLPuTEG02kOz58+MvdR
         IN6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155487; x=1796760287;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YwANZPsr/CocnJClQNr3hE63XhkgPil32nMBLQp2xvQ=;
        b=U5vX1s9q28sjlB8zYQvv0zliliOmIr3xqkkbbQsOxhpmUL4OznRemP5yz5Y/mqJS5W
         zgF/Gr9xDdJteqpNqUyUkBm654yigSeemTng7YMTn5RsWj62MNc4gIv/DWTfKEvB0Z7M
         wmzef3ccedBSIE5L8MSvz3oepetwXPSiJSdFkLlAQYRo4ikoSfGNpHYnEUYZ5gsBQe7n
         0q1SPgmWMLlEIQSto3HNhpyYacs6pW6jx/OQBzrdCFTQOua4hM1CDaT3ruRVCTL47hyr
         NGQNOMLDgGC6uD4/gf1vSyQ7YwxRh1oWSwboQ850CqGoJ8zjVCKiom+/CWMXMsbHAEW2
         bWHg==
X-Forwarded-Encrypted: i=1; AL+hErGaPcuZY+UOSOhNNW8t7MrvXj77RyEom485/nIG5eXWwIA3TNQIj7NoK6iNfd2I88pL5Ob6Lvu4lIjMiA==@vger.kernel.org
X-Gm-Message-State: APuU4Z88OWgr61HBXpFhslAXfefj9QdslATwZr93hPO34znWZLXOeZo+
	WSI8pfstq2/yjCTyC0XjobLsLNVDeEW7eeWnENc6LuPTiVTZUkKOjBQ+fjjG1MnJWUnBvdNp34R
	okJrupdiSMx55gR7v+D8NOH0Mi2IzGLne46XPkwG4Jg==
X-Gm-Gg: AZFdTZfaP0vtqEPV8mkFufQQHmhfh4Y6qQgmpDIA5ugFVMEHZ3WpUN9yPdn0TN+erCB
	gjNY9u8+yd7Se9jfwl/Pw8BU8Uyry564PlN+gwqIQW+HHZb6zkrEo/LURktmGLGqap5oSAI0Zf7
	CEh5JDX9TSXH33Y9hyRcP/u54/nVvliOulh7dtqm63u5USGpnAgvzlIyyf82wJajs871jZVS0zt
	ijeGFN2Yk/s/xHKiqw5UNVjWKAPwNyPE/C+4R94Z69GEmnxjKcSrKYON1yhm+MvM5T1NSoD0cfp
	06wRugVmU/yl/fkyGtcb1M0BJLFM7RG4PD79ySozJH1y5indPSizc6dw37e5K7Qng35tVInzWN8
	JaCFRoDnwkLc06w1l3XnJYjJPmoo4MNFwy8K6
X-Received: by 2002:a05:6808:1301:b0:55b:f88d:baa5 with SMTP id
 5614622812f47-57a0bc9a63fmr63806433b6e.6.1796155487041; Tue, 01 Dec 2026
 12:04:47 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201095153.1012606-1-tom.leiming@gmail.com> <20261201095153.1012606-5-tom.leiming@gmail.com>
In-Reply-To: <20261201095153.1012606-5-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 1 Dec 2026 12:04:34 -0800
X-Gm-Features: Aa3M54rT8npocII-nxcanqRg0eSbNKuKEFD5cE2-wC6urtQB3GK_TokNlq_lkFY
Message-ID: <CADUfDZowWKF-Gw90UpX-NnE+t-5mzpVjcgdzDoxERAu_u46-4g@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] ublk: fail a short zone append
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:52=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> A zone append that the server completes short is ended in full, so the
> caller is told that the whole bio was written while its tail never was.
> Requeueing the rest, as is done for a short write, doesn't work either:
> the rest is sent as a new zone append and written again at the moved
> write pointer, and blk_update_request() then fails the bio anyway.
>
> Fail a short zone append with BLK_STS_IOERR.
>
> Fixes: 29802d7ca33b ("ublk: enable zoned storage support")
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> ---
>  drivers/block/ublk_drv.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 5cffd8c4e0a3..3afca4f1114f 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -1597,11 +1597,18 @@ static inline void __ublk_complete_rq(struct requ=
est *req, struct ublk_io *io,
>          * FLUSH, DISCARD, WRITE_ZEROES and zone management requests usua=
lly
>          * don't return a byte count, so end them directly. So is report =
zones
>          * (DRV_IN): its reply can be shorter than the buffer, and a requ=
eued
> -        * rest would rerun the report. So is zone append: a requeued res=
t would
> -        * be appended again at a moved write pointer.
> +        * rest would rerun the report.
> +        *
> +        * A zone append can't be completed in part: a requeued rest woul=
d be
> +        * appended again at a moved write pointer. Fail a short one, as
> +        * blk_update_request() does for a partial zone append.
>          */
> -       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRITE=
)
> +       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRITE=
) {
> +               if (req_op(req) =3D=3D REQ_OP_ZONE_APPEND &&
> +                   (unsigned int)io->res < blk_rq_bytes(req))
> +                       res =3D BLK_STS_IOERR;

I'm not sure this check is necessary, looks like blk_update_request()
already checks this:

if (bio_bytes =3D=3D bio->bi_iter.bi_size) {
        req->bio =3D bio->bi_next;
} else if (bio_is_zone_append(bio) && error =3D=3D BLK_STS_OK) {
        /*
         * Partial zone append completions cannot be supported
         * as the BIO fragments may end up not being written
         * sequentially.
         */
        bio->bi_status =3D BLK_STS_IOERR;
}

Best,
Caleb

>                 goto exit;
> +       }
>
>         /*
>          * Nothing to copy for WRITE, user copy, zero copy, auto buffer
> --
> 2.56.1
>
