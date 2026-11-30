Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061656;
	b=VkNwIGsb8tL9FCQ6NHDFr6/5Ddxc9mc30hLL25uBsbJ1KWA/2MNpFMgfZw1NLLnDJ7O0
	 PfKgN5ECxIyObTRtS25DyHSuSN1HnEI7YA5olgXD36CCz3haAUzt/jyTmSfYGDkdRV0XW
	 dVnve+32I1TRfNP/bJkUSJkiBbEFgv28Bp0EYG07UdN9jo5g7IzE9ClISpYVG/DwzEwjz
	 NL+5LBDH3C9nhKzQgQbGPG+Ne9h8OJo9TcxPc/u4pv62up2k8Sxbn04CAXKmpbgQ3yQC7
	 Mnr4SbhtyHxqWK0bjsFriZ05qyXzfbAAKCkIR7mvsTL7K0HktEd/gkozB/nvTQGHQVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tAegSQvCw3SWJ1kIcYmb3LLVwdoXYJaF901YAxOB87I=;
	b=rA1YVOleQ8W9HoF8/cqao+uCtJ1mlQT3DzmZnr4r+BukRilaRePHiPh3Q+nb50otKiMS
	 9haPqcurnqaDnJK+rkifgiHKP1no4JeeOd3BuxuPYW7W58v/dxKiJyruzSNwAFVVilQnc
	 3UZwvb5U9Q2GAqkIxiM0krqPQMlK3yXMCx3cxsyr1pmvY7NRkZGbis5Rsv7m6kPOFQppj
	 BN0UXpIXq5ABn9+Jdu2NnQPydyJn4x5cqYyP6xwK9j+dhQsKuEpCBBofxoiGzh+kej2LY
	 0hUOVqyjHZf0qUSUQ717tfC3+buNalQICEzq0tCjiQUH60w0cXnloF2x0v5ACV/MY7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=PcYyM3ac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D825E606A31C
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 18:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D825E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=PcYyM3ac
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-7f4dda21facso967483a34.1
        for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 10:00:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061654; cv=none;
        d=google.com; s=arc-20260327;
        b=snwVwviLthgBHtc2H7EH3VnXa2rQN9q/JRhuvGE2GvPZ4c8oEiI6T0HmlB1I4e5yqC
         6t9RnNhKoMzWu7zNyfgLCoIDtYqLRWq8R3wa6FMTV171bjHg6zxOFnaQ9KngWDJvCSlu
         /2VbyYOjYBU0OYKpNloPukaLKvSnQtuu6pDuY3Q/tGSFb+AN5lT+w0AS0BYj3DsorN/7
         jHCTHAx13ctiMhQJxmkjpyv7KKpoL/12ClY9YHEuDSgEcE+UeG7FvoxBWDT00uAe9Ekg
         EzvlTrsNzwLt2cNxANzKQjWtgsjMmBTQEpZdf5UK0Gw3wptv3Jd8UpVxr7TMQjIZSEbr
         TRRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tAegSQvCw3SWJ1kIcYmb3LLVwdoXYJaF901YAxOB87I=;
        fh=6hT0SrJykHpU9SZflR9wcSHKdzM3P6ITKOQgzCIbJag=;
        b=j79rIP17ZDAi2YlwWfhjExWHvPvlu9+KfUU1v9J2r72b1UveBUww6o0FTBfUZvhKR5
         0QCTGMK+Co0fFKkm8TN6Mm+xky4gp/mlnw7QvGhYcD4YoKbd98Z+NUbNMN3ah3Zvc72q
         5pLeXIWaxgfU1QFZKZypLJ/z7bE1rOUukr+ZN1s6AllCnbdtxRgnTYcryAoPramRJN3Q
         0cwgTtEVP0eySN5z/++Y9SCnk9/OUxsKM3uoIQ5W1bDUiuTQbc83nGvvRHOWrwNLPwZz
         eHaeaVcWA3CvZuSNHt0brajqdleahc70oVVf7PRz1q5972nehhAGSBhr6Xtl+QNer/69
         JyTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796061654; x=1796666454; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tAegSQvCw3SWJ1kIcYmb3LLVwdoXYJaF901YAxOB87I=;
        b=PcYyM3acr0IaWFHNcEJ2bq82gTQTei2O+xfvbobVUhhPcT+5qnnfQM72wWH++Xnz2A
         xiDIIECQzX+TEvXipQS+rB5xehyvXo4dFjU+UOMTdOydDqx8amwirVIl1Mtord+pwYQk
         ZZINftCEHTMXuWEjOfE7Cr0lzG7Kalh2qIhcD5Mna97Y2xMoCsWh125cTCfCu2Aj2dU6
         0r1M9l5c+R5erHtE9pusNEiCCOGmg+ocRt/q7fBPn1KD27t2vnxbeAMYMUv3fxxUSKF9
         QKI9YW7MqnhMReRJqrfewgBJ+PomFdPWy2YmTFR6LpSWXPlUF39LrGFlfpHiXFjMwI/O
         2bJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061654; x=1796666454;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAegSQvCw3SWJ1kIcYmb3LLVwdoXYJaF901YAxOB87I=;
        b=M09GUzlmGIbFwBJek8SBAaQUJG2N5/3HjVcrbTmJVGzIiJ8um+NOtCfyc1nyaYbL/A
         s/gfspDsvoNg7Oyeq+bq2vM6yKZcugky1OObuDjplgkjOg+ddj4hWyGshXLlbTZ1CC34
         v/C2I5imCtpcHBrzn9pOICxoSOZWhvKav2K8r1ycxKdGY0O8SOMElNKo5iqX1HOIj8/D
         6H7flxnLvMMa5cb0LY9Y5sKvknDJQ8afzUkvwf3m65FG/9CZL6ZKwUrPMIwXpXV45uFy
         upADa5PTAZ2GO2W3L3/ac0e0I9gQlvlPsKQrg3Mac4xVpo2/8R7ZAmXOJV2XxJJgAhUW
         Ie7Q==
X-Forwarded-Encrypted: i=1; AL+hErHkcLZNWpgcvM2VUMFj7r96ybBJi8kupD5Vb2eopsP5WFxy6dnfrPwjjnJv/w0pCi5ZSs79dMnEP1mWAg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8x2cJKGri3Sy9eKgoKGEYpwNcuBz+zuMqT/w7W+fhirjYUrBAW
	KDh9KpVd8fpHak0ho8JNTRibTs//Six65VehyPGuz4KgsIRSuhhY3p04Oug62ULWSutHCghOEAj
	nskvSclnXBK05jKsrg2/spQ6TjPjFA9Dh3sWNI+peBQ==
X-Gm-Gg: AZFdTZfUWWfz84mt+wMwcON85WuDn5jDkZXo7jPiNB6qZNm8+jbKxSCU8j3ZQeNBQpy
	aDSqEoU6MdwDQ5bifx5oTaRcFrp4Y2O9ZkXyOLfnIPR1b0uB9lm0GeH2+Mer4/+g7ye0L7Bs9k6
	nKK24rz3uFT9blKm/lD+IsV6KfoWUSqjRq+EF+p9fPp5i2pJGjP1Y732TiSyOFuRMOCaMGjLicP
	PiRBcDok91h6zFFe+pCpi4xp7OKaxbCHhLBwu0mBDTcPXkjMIQBfw4u3HKXd1m3K1tZu3DYXdvb
	dLA1yUBn0i6iTtnY84FHGi6rHY41Ds0K6WH+EBwxXAhGUAqf7Avq1CA/+3kPoZ1yrX6ShF9sFHL
	SZPBIZEwuLqRQ+plKE3IiFLWKa+iKLUe0epDW
X-Received: by 2002:a9d:7448:0:b0:863:6bf7:c262 with SMTP id
 46e09a7af769-8636bf7c46fmr22017400a34.3.1796061653395; Mon, 30 Nov 2026
 10:00:53 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130023937.606428-1-tom.leiming@gmail.com> <20261130023937.606428-2-tom.leiming@gmail.com>
In-Reply-To: <20261130023937.606428-2-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Mon, 30 Nov 2026 10:00:42 -0800
X-Gm-Features: Aa3M54oq1foQOLeTW0UJcyGqoZM5m2zKYQVr4n2yla36O5UP2UJZvrCwsN4WkHY
Message-ID: <CADUfDZqB2rAQFXH1FgLbUpW7g=h80ZVYaeoyv_EDQn95rrVYoA@mail.gmail.com>
Subject: Re: [PATCH 1/5] ublk: fail READ/WRITE if the result from the server
 is invalid
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 6:39=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wr=
ote:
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
> ---
>  drivers/block/ublk_drv.c | 16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 0699f22714fd..db1b049b7ac0 100644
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
> +       if ((req_op(req) =3D=3D REQ_OP_READ || req_op(req) =3D=3D REQ_OP_=
WRITE) &&

Are these the only I/O types that need to be checked? Looks like
partial ZONE_APPEND operations are failed in blk_update_request(), but
do we still need to validate that io->res <=3D blk_rq_bytes(req)? How
about for DISCARD, WRITE_ZEROES, and DRV_IN (for the zone report)? And
what about requests without data (FLUSH, zone management, etc.)?

> +           io->res >=3D 0 && unlikely(io->res !=3D blk_rq_bytes(req)) &&

Move the unlikely() branch first?

Best,
Caleb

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
