Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155442;
	b=C3Lfa3zPXHFisYxJdLeaOrbMsNUNiIvURmVerAS+Qrl6My4nh5wvZyiX0XFu4RhdUP+v
	 6YxLhjCaJDoUCBUdjN+gmkNbCXNukztOsWQzjyn1omSppWKIlXiS4qSXj4yRs59OmZijW
	 hFex9LTQxq9IX00wPzdedwnkk3GvETi/ePs0TZlFGh8LxQNM+7I2AMqSjGzwFONnGaLnk
	 WGghnudgrwZjXKmdnhnNJFTa9/6S4T3JtwV8KfTcsyriB3q8KK7D/0ZxzLj1rPKQT4TNA
	 /WjxXl0Kfb1/JKUI13Wt8l5VVKd5ujV+EubGHlmjXH4vyhPyCorC45lF71UsyMEM17w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UL91ie0tTDhUJsk9XjWtI29VnIa9wskmyCvsE5HtKWA=;
	b=XTpKwzehDpyGFsCsnsYeyp2X3a7LC6QVwtvj0n+8b5/aWD4C+Qt8unvGnnRuW8HIWy9s
	 Nb1wS5Miz0mnNe7q6GFl35rhfjw9gUupc/+d0Hs/d0vH2nBXtkZO52+mbRGZ41cXXEtlU
	 o3+V82AhYppsvIvMSM7U070HVEApl8FaW7nj27ECeaVS0yTrBoeiN1QWg7+hbC5ERHXY1
	 +S3dQIXGBF9WlcoV5/AxqOjzBaCi57MfyZNGcE1PU374NYR3AyebMUIlyqiPkM4rSjwiO
	 KNQMuLdC+0Xl8JCViVElls5AHr6cgdYvP65sK3i+g/NtdxOhhhOGPXRiV6L+PEWK+lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=X5k0O1ny;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D32606A322
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 20:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D32606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=X5k0O1ny
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ae8568d90so778155eaf.2
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 12:04:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796155441; cv=none;
        d=google.com; s=arc-20260327;
        b=i2WS8KcVFeoTPpD0igr5EZOcQb5Q3LMW8Sknh+JI6PRcrQlOxJM7wHzXj9jMv6YsSo
         oX/JIDLDSgbAWbFZ6q+n7MCAT43M4iZKaBcvucu7kkJDw624BqV9Cg4q35uMU9A9oGK/
         b4ZOLTud536utjnVDoL7ohieicFfyeseJB7LTavalY8zHyZtSOnDMTI/OzAwN9cpdtGz
         E5Yw6/1QW4cxNEhaatDeKL813DZoZSmRsMypgTjUFsmGN3niNE3uvX3b+9gdGCML7P6D
         2DvZtOhMxRea+kUNR/C3b7N3rhpbbgxmsvPf+ybgI5jdDSKzPUJuqR/q+S7oY77tv3ni
         GXBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UL91ie0tTDhUJsk9XjWtI29VnIa9wskmyCvsE5HtKWA=;
        fh=6EEaum1FWBq0em+YSkl/3fz8I3+7U9kBqtoe8qeIpJc=;
        b=LgI4gr/JBjUOey2wYkMGrCXOcUCbKD6r7gEDSJpMwgNahe9MoO7IOSeFPrUHEK1y/h
         WOVbpa4jxLr9S+dkA2YIvFxQDjnMhSCY462Brwas8mH7gudM0MWrmvFIOFqzoNABz+lO
         2jdYSL41gU0uTL8AXtWlyIFbWGihBTCw9GsmW9XILZIdvZmRmW3Q5hQiUbe9y3LdIxFv
         cibp516hM725H16TK7gP9CW1ioksSJWC0ZW+aXCVPqrq4Kcb8jQPi7SbuPmOBkdqFKI/
         VngParm2tvEp0mp8vIrN8W7RvcDsVHl2TH6K7gzIYBcB2LPIf3LyAhIukSPhw2ygjEaW
         Otgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796155441; x=1796760241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UL91ie0tTDhUJsk9XjWtI29VnIa9wskmyCvsE5HtKWA=;
        b=X5k0O1nyhUjAp4HESZpEsV7PVFK8a0udpvAKF9BQ18cKKcMOj/Tid1TdF6i4BSOwl4
         WIeAoEXNkWGdieew/8fKHQ5xp+gMBcHZgUrEM/eK5KsDQBt3ukJqhkNcjsHUBqkpjNOV
         wZSKyap47AMahxLGWGiNObtL1B5i0aJ4ahAffP5YT154NNkWvao/L+sSmjAsLpRG2H6x
         kLpSLHq7LSQmsDyGfK+M6bCofNsmdPVvmCocVr3UCt5OWm/lIQHy7FejMrkN4WbVetye
         3F6PqebaKrKbsJYpii/wCQqPhfKNUBHFkKZTAo6IulvSer6NDDEf0Y9oulVLnrZCBfFm
         Xtwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155441; x=1796760241;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UL91ie0tTDhUJsk9XjWtI29VnIa9wskmyCvsE5HtKWA=;
        b=1frTk681KREKcX1BnRN025pFNyeZkuq9XNa2PEtljc5DBGqSW9M7EbYz8BNGQOO0o8
         Aq7/TjIlxPpufmUBrYuT64PNbWfXYaUxHO2q4N8JnmmyBARIR0aJdLzWpTi3fLXrV+0Z
         ThhYO2sK5eFnyJDxevBoHkwn8vdTBD63+7kBPqLFaWdYREXyT4rQPb9W0GMNSvQHoERf
         uMbX763PNNTdoyJSYvTTz9rT+OtjB77/Goov1SvxfK/5fVijFTXVJUwZJNn9YHiiQkKD
         x8nvXh8VH4dWh7L96vaQrVYyHLpT9JhCUCSpHKK507UZZAsdcQlIiFK2yGk9ebsEsBfr
         kPKw==
X-Forwarded-Encrypted: i=1; AL+hErF7mR57gbCFbLTzqWp08yCqJYbXGaggbrIT647YGFl+/g+iOI4jELQWtBz7tz0k12LTAt5vSwMNI/GdyQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+riblYvJyYXFqOqklU+Df2mdBkFCw8oCpK76oiEuNXKkAdEkHR
	jMQ6qdOliNv5otLPJvBNCGCV8EMrm1F8m1YeTF9kH7yRJujZDAjsdSn/8R0K/xtlwk9znlBC6m9
	65jvE+eB4n8nGY4XcGivD3MCMFBvef9vuqEF83Wu7ZQ==
X-Gm-Gg: AZFdTZcD0V0WnT7zZQGlk/4HTgaQHTAE9aKZTWNNIEDU1mMQHI3ZSNEHYpy2A3CkP3E
	OxxtHh4S5tLMCuOj3MP7vUzrP7m8IA4O7uW0sUShR0LwTOEsdLKP0mLhxU2dQ7nSdLS3CMJrdbD
	cqoAiXqUhCq3XeDnmGJvgQ2zBrPkq2gGIOSqMUWZRFCg/a2Goy8Vhi570PnetYD50V5DU2p3aeH
	o0jyRMsIpAxMoby2ZnhpbKquuxLVjXNDHVz5hKyGNEC3zFozaLv1r02OXu/JNvo22tr0+fwqv/0
	wQZDGJJXJWHgyzKzO/ZqwW8cFdMgGgBaxrhS9Ryv4JvmT/1H3/QqEjfQeRVBUfh5yde57opmyW4
	+V5q5Tby60UgSXrDjRCZTioyDB4C/V+R9AHGf
X-Received: by 2002:a05:6871:2cc:10b0:4a7:235d:b346 with SMTP id
 586e51a60fabf-4bc7beaf18bmr42800943fac.1.1796155440772; Tue, 01 Dec 2026
 12:04:00 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201095153.1012606-1-tom.leiming@gmail.com> <20261201095153.1012606-4-tom.leiming@gmail.com>
In-Reply-To: <20261201095153.1012606-4-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 1 Dec 2026 12:03:50 -0800
X-Gm-Features: Aa3M54r9_UOegxBqvxzHL9MoKwVNUZvZPk0Wjs7HEsPYwIDeMHMVNkSy3ZzD8is
Message-ID: <CADUfDZpPFiicOpcaGOCgj-3yeFfyuxYUM3zprjT=a7wwfV5e8A@mail.gmail.com>
Subject: Re: [PATCH v2 3/5] ublk: don't complete a short request in full
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:52=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> Since commit a8a79eba22dc ("ublk: lift checks out of
> ublk_{,un}map_io()"), __ublk_complete_rq() ends the request in full and
> ignores io->res when there is nothing to copy back: every WRITE, and
> every request on a user copy, zero copy or auto buffer registration
> device. A short write or read from the server is reported as complete.
> Shmem zero copy requests have had the same problem since commit
> 4d4a512a1f87 ("ublk: add PFN-based buffer matching in I/O path").
>
> Skip only the copy step, and complete READ and WRITE by io->res through
> blk_update_request() again, requeueing the rest. Other requests are
> still ended directly, including report zones, whose reply can be short.
>
> Fixes: a8a79eba22dc ("ublk: lift checks out of ublk_{,un}map_io()")
> Fixes: 4d4a512a1f87 ("ublk: add PFN-based buffer matching in I/O path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> ---
>  drivers/block/ublk_drv.c | 20 +++++++++++++++++---
>  1 file changed, 17 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 1a0cbaf5690a..5cffd8c4e0a3 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -1569,7 +1569,6 @@ static void ublk_end_request(struct request *req, b=
lk_status_t error)
>         local_bh_enable();
>  }
>
> -/* todo: handle partial completion */

Nice, I was wondering what that comment was referring to :)

>  static inline void __ublk_complete_rq(struct request *req, struct ublk_i=
o *io,
>                                       bool need_map, struct io_comp_batch=
 *iob)
>  {
> @@ -1594,10 +1593,24 @@ static inline void __ublk_complete_rq(struct requ=
est *req, struct ublk_io *io,
>                 goto exit;
>         }
>
> -       /* shmem zero copy: no data to unmap, pages already shared */
> +       /*
> +        * FLUSH, DISCARD, WRITE_ZEROES and zone management requests usua=
lly
> +        * don't return a byte count, so end them directly. So is report =
zones
> +        * (DRV_IN): its reply can be shorter than the buffer, and a requ=
eued
> +        * rest would rerun the report. So is zone append: a requeued res=
t would
> +        * be appended again at a moved write pointer.

"So is" seems grammatically awkward. Maybe "Neither does"/"Nor does"
would better match the previous "don't return"?

> +        */
> +       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRITE=
)
> +               goto exit;
> +
> +       /*
> +        * Nothing to copy for WRITE, user copy, zero copy, auto buffer
> +        * registration or shmem zero copy, but io->res still tells how m=
any
> +        * bytes are done.
> +        */
>         if (!need_map || !ublk_need_unmap_req(req) ||
>             ublk_iod_is_shmem_zc(req->mq_hctx->driver_data, req->tag))
> -               goto exit;
> +               goto update;

Could avoid this goto by flipping the if condition and moving the
ublk_unmap_io() call inside in the if block. I think that would be
more readable, but a larger diff. What do you think?

Aside from those minor points,
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>

>
>         /* for READ request, writing data in iod->addr to rq buffers */
>         unmapped_bytes =3D ublk_unmap_io(req, io);
> @@ -1618,6 +1631,7 @@ static inline void __ublk_complete_rq(struct reques=
t *req, struct ublk_io *io,
>                 io->res =3D unmapped_bytes;
>         }
>
> +update:
>         /*
>          * Run bio->bi_end_io() with softirqs disabled. If the final fput
>          * happens off this path, then that will prevent ublk's blkdev_re=
lease()
> --
> 2.56.1
>
