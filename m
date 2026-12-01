Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155058;
	b=RfqEaqw4oR3ackw4ePxxe+UnZhRjJgFx5nATP3CeiBCFj6ZXhTAS4d9EaEIWGs6EmSnc
	 5Ru94uE/FjQUpFicGOHvyHqns7DsZATvXcCR46UA9/NAvW8UVwCxvEKUHPi37/Z6N6ebg
	 UOBvXntFP1K0jVTEHyRKwn64xcag9/x73MIrID96+DCyu28sx0eBL20ADYwkXzhvsQiM0
	 6UNyMflKeEHes/RhbhxukpKDdhE8FNmjMhU+x+m6Wl4yqL0RlzEQSJ05Zdem12Jk/ELiw
	 54jXmKY2gd4HovKI9elRbGZwhBsGq9YMPzePDzE0S39ICp20qvl7t1ii/JhYqpXdaeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wFnKVzo1cEWR/ighyDI10wi6swTupgW4hqn3H4V2mDc=;
	b=LSUAjZOPO2tRHW0wEWQD4sJxR+0mrP+4iGZPo6WAJpL3+3lRX8XPQCRKiFHOg6/9XhvK
	 7gipk4CJS39Gq8RsU1SERcDrDs/g36oqjCBIwvXi3xj1rBRkaNX0pkUzvoUkL4UylIj87
	 C8QlCMTmc5yZjt/N0KErXDd6J/0q65ynPkHDAfBg/RaGGY3sGGzXrvpuxEBk3Cirlq3gX
	 OvzcULzETDYl1H+DUWZsNXw9gRUxnXep+QhjgRnGRJeGopZAp8jv0638cISbTxfTt7JM7
	 e/Ve9ldFXJZNaHPR4mvcfVkHaXamniA6/ZcmYvC8JxSm7Q/Q/MLgj3C68hfk2CFdOxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=NRh39e6g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3EA606A327
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 19:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B3EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=NRh39e6g
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4680a0a0552so234976fac.3
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 11:57:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796155056; cv=none;
        d=google.com; s=arc-20260327;
        b=kXcO4qmaFlbg2K62mkPvRU2ObDMIvH2srjp4Xkhh1imljQxiP9lEfkJkbDa3SX/hz7
         ARc1lgLi6YOYTO0dfHkumXO+UcV6/rXLNpD9z5P16R6a/ExNFP7C+qrpOfZfa1ysbDUW
         mj59aHlB10CcjobZ1Gmh1Lotb2Bd+vZ/LHzfsf/HtggTmKpzvKNzft34HEw/4sHkEFWp
         OeKxFnFL3Ic+grpWduVqr3+PxUZ/ev0x/t/ivdFqIWg6a+LNahGDVzhF9ey/M96zOrrd
         DFkMdVmLbElQZs3M10GD6oiyXML0kylWR8yoRHQbdEnEuiAz3P6BjabBjhnUmUuC7YZn
         jP5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wFnKVzo1cEWR/ighyDI10wi6swTupgW4hqn3H4V2mDc=;
        fh=7zj2x1LAPJUX7kCdVUbrrLdnM/fQQLwpTQmx6GCAVEE=;
        b=g2rzuVrFTiD9MmDnmGwmNil6S5THp5w5zW6Bq6EQQa48HBujJ3N3Q61A8PJaZU48OJ
         N8PZSbjM3GPaEtZMKwfthifCl7T00vWLMXF8/GRhOg+sCf8mrZycxyOVY/CIk5w2kbTw
         n27WlSyPzGRkERuphNUJERpOjfuyXcMB4uIj52nRI9ErWBYSEpcnTESBcpoDK0o36TLp
         YlnWmHkVY/wAf4PSK7JFDHUAGS4Pdn4PM0bbIs+BA6kMHjwcVZAT02CVOV8Mlsn5d+KK
         QZuOYU1l2SCmhKQ9x0msHw1cqjZb6bL3RVmWPtnMq7lIHpKZQahxVLRD8loPmwUcRV9e
         ozjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796155056; x=1796759856; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wFnKVzo1cEWR/ighyDI10wi6swTupgW4hqn3H4V2mDc=;
        b=NRh39e6gqyoDWnqZuw+fj/6KGJyNQZUbD0ZgsrNg81sdbInwAVXl1XvHRuSXhiuVSd
         j9TahQr32M38IhMzGsR5+oa8D3ZcTdubUL8B1baI7vUxtgDzy3tOjRYqZBnGd0O84N2a
         uXGYNGiLWufJb9nxK5YMSffQPO0YHON0OoZQjNeE8ztFsnqVzxmysSW9LYJ5xdxB1n4Y
         keN8OwaYGV4him1/RMPrxxZEyRRAlhWdWbkd2mQJF27Vg9G8bhONXWCOQsR/VVmJr4EP
         E8sk4ZlviC3Lo3bYwWSnt1qCN+rhxESznYfjgJocylClQCvCy+DxUcYXrrkldvNIhZiS
         WEVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155056; x=1796759856;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wFnKVzo1cEWR/ighyDI10wi6swTupgW4hqn3H4V2mDc=;
        b=j6ga6F6AWwOLe5s3PJyO/qR4n/4Aj3SXlUovLzAOH0ZDx0Oh1CbsfLmowbPkmpfFtM
         RE6B4tfBYZ3zFdgfybSSKt2tbfVq9SyOwTAvTDFc0E8hJIVZpPjmOv5sOl0/HdpMKuW0
         xbxDIg4KZq7grbhpFFFKpedKcVFj9B+HAJj8VMNdbTQ50qf520MJusI8eb0BkKeqo8YU
         70DSJ8LU3lu2+Y99lBrBLnwphMGtDgZbrrsTgPAXYIWzrbHDWZf0U78W2rWfcfSMnv82
         j2LTVW4A+HirKeEs44O5XtFMZSLVWY36qNI7lbLZPbcVrhETrWZP1tv79Iiaj+/Ja8YY
         0Fug==
X-Forwarded-Encrypted: i=1; AL+hErGlMO8Fn6JbQEWdF8Uc0YwVI+hzj+auZpl7d5uU2SGzhYJfLQfcNQcHquGUc9/l1vF6rZdtU8n2+d/VHQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8UfnlD+bQuO7iH4cMGo//eUj7ouEdDh00WO86t4V+Nj53NDstC
	O/bgk6EOj6Xe+oF0ynAcqgXZyZpf75E7sURukyWeUngEemzTNJsOSiQK4HlK511Xux4d3uravNR
	SDQO3oQIBRMW2h7rChY4zpIR4b/Zu83cJR4OsgmqzZg==
X-Gm-Gg: AZFdTZeCfraWDgpbuTdhNLXsISr/5N7+sIWLRRHUmXd1U5bXOXdc7IGRvmgkTTjuxDs
	B9VrK3j3HMof5fdAjOGNZxwTKBwaiZ1gN9Ztm/y8lWiws4BQKnYDF1jqddU9DYwhAkZ//wI4TFV
	3VUppvFQnz23kZE4U9WOa+9EzXsDalZPOvMf0fNwUPcAEnMv5hewR/7j0NudecVJJIT1vOP0x2I
	mMwcGPUPRtnQl9ON1TSnWmvxXqSPGNCVIMlSdO60qTgGoA7tHeX8ihM3hoL7cslUMLVUs41wp4D
	MzHC98RIndECGxDs62kGhcPkFcXkYg8LWnOcFKZ842gLrKYKzXwGEwFXzh+OTN4P3fpLIGtUkQo
	yPEzUEdtwfGXF5E6i5KbP+qNKhzttsOMvpKI/
X-Received: by 2002:a05:6870:d111:b0:4b6:e0e2:858f with SMTP id
 586e51a60fabf-4bc7c888731mr53915987fac.1.1796155056463; Tue, 01 Dec 2026
 11:57:36 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201095153.1012606-1-tom.leiming@gmail.com> <20261201095153.1012606-3-tom.leiming@gmail.com>
In-Reply-To: <20261201095153.1012606-3-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 1 Dec 2026 11:57:25 -0800
X-Gm-Features: Aa3M54pzKmNqcfiQUQosKaGxxYzphQvCgjFWKm2UqBx2laGqain9mdCIiAJrA3Y
Message-ID: <CADUfDZpDepoV-TxJZ8=j4+Kd2ounpg6FWckf3tRwZw9NR5CYhA@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] ublk: fail READ/WRITE if the result from the
 server is invalid
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:52=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> __ublk_complete_rq() passes io->res from the server straight to
> blk_update_request(). If it isn't a multiple of the logical block size,
> the data moves by io->res bytes but the start sector by io->res >> 9,
> so the requeued rest is read or written at the wrong place.
>
> Fail a READ or WRITE with -EIO if io->res isn't a multiple of the
> logical block size or is larger than the request, as is already done
> for a READ that returns 0. Fail a WRITE that returns 0 too, so that it
> can't be requeued forever once a short WRITE is completed by io->res
> again.
>
> The byte count of a READ's data that is copied only in part from the
> server's buffer has the same problem. Fail the READ if that count isn't
> a multiple of the logical block size.
>
> Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>

Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>

> ---
>  drivers/block/ublk_drv.c | 16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 0699f22714fd..1a0cbaf5690a 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -1577,8 +1577,16 @@ static inline void __ublk_complete_rq(struct reque=
st *req, struct ublk_io *io,
>         blk_status_t res =3D BLK_STS_OK;
>         bool requeue;
>
> -       /* failed read IO if nothing is read */
> -       if (!io->res && req_op(req) =3D=3D REQ_OP_READ)
> +       /*
> +        * The result of READ and WRITE is the number of bytes done. A sh=
ort
> +        * one has to be whole logical blocks, so that a requeued rest st=
arts
> +        * at the right sector. Fail anything else: more than the request=
, not
> +        * aligned, or nothing done.
> +        */
> +       if (unlikely(io->res !=3D blk_rq_bytes(req)) && io->res >=3D 0 &&
> +           (req_op(req) =3D=3D REQ_OP_READ || req_op(req) =3D=3D REQ_OP_=
WRITE) &&
> +           (!io->res || (unsigned int)io->res > blk_rq_bytes(req) ||
> +            !IS_ALIGNED(io->res, queue_logical_block_size(req->q))))
>                 io->res =3D -EIO;
>
>         if (io->res < 0) {
> @@ -1600,7 +1608,9 @@ static inline void __ublk_complete_rq(struct reques=
t *req, struct ublk_io *io,
>          * Re-read simply for this unlikely case.
>          */
>         if (unlikely(unmapped_bytes < io->res)) {
> -               if (unlikely(!unmapped_bytes)) {
> +               if (unlikely(!unmapped_bytes ||
> +                            !IS_ALIGNED(unmapped_bytes,
> +                                        queue_logical_block_size(req->q)=
))) {
>                         res =3D BLK_STS_IOERR;
>                         goto exit;
>                 }
> --
> 2.56.1
>
