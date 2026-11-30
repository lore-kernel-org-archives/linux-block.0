Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061866;
	b=suNVM/NBc27Vcy0fCrBeznjkF/4qEfjPLaZnsOsEGuxSuySNBQ29ecc25t5A8Xny8xpv
	 JcnZ6oNEtdMrvmNW9PIVmuvLEC875RcQekPalgNKOvSCXppAZUOBLOHYd0zUcsHev/FAB
	 uoxdxnIQkeYp/s8USdLN4gQbZ2RyBNXjFMngs1kveYNoktZc/v4s6b30htKUbHM7OCuTO
	 6Emp3Bjs95ld5s21LM3EqbyRXsNz63oYUkzI+k2tt7MzeiRWTn7qDGUChYs7wiI5xBzK/
	 i+O5ygZKe3ZXDg+Jpui0183xmKxx/5VY2NRet9Q4wFJpsv65AmdktCLQ6FLS+uCk8uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAmPUOAZLkZiO+Oc5g6QCAd8Cwx1KT4ZkweusnhguXs=;
	b=Biq8XzQ88zH93NsB1hKsHhy4neik5EpuPpgwxnq4GBNv65Te3KZ2ANV+JJXEaDJMAbXP
	 VTvi2Ptrz8KVEuHo0Gr4bCwvZgVNpEsEU6hpzoDRLSd+MmpHreJ7bt5lGEJfQEfiAo/eF
	 aI4gdRUJiRn7C7YsJO4gW7LqRAdMaNP97uaIcwkI4nmmN9pIgO7JobOqiLp7jJ41R4YLn
	 OMl3YYLM2mjiCrz9x3I2eK89jaBXSkRR1s0psWdQT74nktI+Cqox1dtDgQuS4FIZSArWB
	 8Howfc6XCPjfAeUpn39rfLeKP+J/gArMiEgZPji8mYAwT5my8u1ZDxq2ucWK54+NfxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=EufefulY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569F9606A331
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 18:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 569F9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=EufefulY
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86156081432so2915736a34.0
        for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 10:04:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061863; cv=none;
        d=google.com; s=arc-20260327;
        b=iJZjSH4z5NgqZ7u4uwea3xZFNoStk7dmvXHI4ILPUNydimsMif9um88PtxJu5S69Ll
         nVykXdSDYTFMGmxXjNKPNzOxDDCuzXng9UUZqD4NOCAZhtTB+Si61BbKndeJSKyMFsDu
         3fvWCzSBRcLQJnL/Q7ciVuovtVJbwBsrXbCePsV6sQqjPYG2Sx8mYHNAMtPz1P8YqR+L
         mxkLpsKAZeFMjE6xYx9HyySBeE++zTuRcPg5yUHNQH9gR/2L8zbcZEFQF5b80kfY2xX+
         nU3w9fiEesdMSQFkqxb1z1CbGhcb006LAcDMkJPwkO5UNDrA++dWRMPxNXaRxDjYkpZD
         Sigg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PAmPUOAZLkZiO+Oc5g6QCAd8Cwx1KT4ZkweusnhguXs=;
        fh=U5/bnON7aaasXbV2ZzjK4mapNVew2EViYKseDl7i2dI=;
        b=VWWPV/5XkzEiE94YaFk5bFrBMBQfcJsn6bLlvmzFX7g1k07q0LurkQY9h9d29rd+Le
         q4ZuqwYGf6sjKkrTFxQUmpm9xLNf+AJ75/tJnWi19BcJd0+gg5W+Kp3CJLOW91Q/Udei
         SAp5hQpiTFsI9WoBq5OQFvP4n1LErPMcPd0KVrgwqLGEXr65AqLYvO7mq15Z9zLKYOlN
         Ma4AFFEYNvZLWPeQdU5XejGzCB8tshzjDqTFAVVq4OkA263QSUKDRnb7doh7ift3vAZX
         6H7Pz61cGZqss4kKZJNtVLuc/tWxBKn88BWHCb46CG6hFndDHDZc7IYrc1RjfJbD2C1j
         u1tQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796061863; x=1796666663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAmPUOAZLkZiO+Oc5g6QCAd8Cwx1KT4ZkweusnhguXs=;
        b=EufefulYkyBCuV/SYKThK56k/qa3htCzQW8XW3aWnh/ju9SIqugJjFhBEA1I6S4YIo
         gjosSAa9iqnttI0RyOkfzktUlIfVEizNraoohdW0ILP2VLGUe1GDFYylZOeUQm+418ft
         ASV8CBLmWY6dzs6bElUYZE0MFm8WfDB4KmiwzDYGduzek80Z/5sXtEUQUSHm0AQfIJN+
         z3rbS9J1JFHt+keCTmuINWMfupvVmTLy/LxSn57Q4q2iGJrve6ZVlzbTNbjtysATotI2
         9B3snPdh2ZzYqf/hxJjUUAvMqvq9FqkVQitQt0AdUF+R7VnQEd+uGJJNMjPJ00dDrusk
         Vzrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061863; x=1796666663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAmPUOAZLkZiO+Oc5g6QCAd8Cwx1KT4ZkweusnhguXs=;
        b=h/n2CiRlwdswZf5YoATP/GC+vcOFCeiHNhW6Amilip9zcNABTU+hegYtq1cHtTzNMP
         zPR6iEbt4+KXMkbAtH8PcHNlEC61XiTtFRiaK9altDFWxVe+YLGAhgF82YyST2yalCod
         FAS4ILvCsMKUS8UQAH0lJlS16/qTLzgR8seV3Y4l6aYpYsE0p5azr/npvxP8uM0sq8eD
         sFOgdUKLCdDZ2lXtV3vlJcAER18NKho3lv0q2YYhofnuYI/cGJhhtrhGwGSy1Q5SIucL
         S+Z9XZG/zV2PwKJpoOZ3P59G1YwJ2+/kw76NOAPpJ10viWqyEOlNqVIc6ujIrv2BLOWP
         zzmA==
X-Forwarded-Encrypted: i=1; AL+hErEXeuJw8k71JGmOTp5vJqeXi0r67FE1pWVrBfBzEXQcSl9obVje0eiBJF8ulUmCqE1AnAHfhj7J5vUTBA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Mo+acmbZBKAotNxLvlVLD89o7J6aOhqQWS7tB0H//MxGLb9yN
	BMlP18duxo7e59d2PU6/iFcPAsSvaEhiOAgae89gFaqM5MwahaPa5Z5x7AmvtCdsopyX8Viw09/
	eAAXoeaH+UHR/yrX2zs/87/pQmAn/33jiKfma152tmw==
X-Gm-Gg: AZFdTZchClx/C0L4I5FgBkez6BnaPXCckFP+ZLkF4SxMJM3TQIgCo2aFY2GQoS9bFQJ
	DgSxDhlw4Jqv8zN55YmAIaNvwQlDJ45pT9F3Rxx1D1JEgNaNN4v/qhDiRcfMyuGeKdVwZzS1X8Y
	gScX1vEBOQq+mkW3awPCtLwspJKkC3QspXTnCJ0eXvMci9zCh1iiOcsZBcBQnGk5ZgZRkj2igld
	L09FOMc156v8ztPzwDUVZI3TYii9CBTyy1ls3OjFpl5oPsQUBaXoCFd0/mmnEmBSA9nEge5T3aI
	xF2gIrvffwkDvArjmY5zZcJY11RZ3k3TzHUk7MaIDFoMkrLv+UBhhIKRFHuMicAtBJ5F4413kxr
	GX2ESTEOotDa1980FX42EJJ8N/x3HDJndXuJfAA==
X-Received: by 2002:a05:6830:25d0:b0:862:cef8:338e with SMTP id
 46e09a7af769-86314ee7698mr50057785a34.0.1796061863066; Mon, 30 Nov 2026
 10:04:23 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130023937.606428-1-tom.leiming@gmail.com> <20261130023937.606428-3-tom.leiming@gmail.com>
In-Reply-To: <20261130023937.606428-3-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Mon, 30 Nov 2026 10:04:12 -0800
X-Gm-Features: Aa3M54qiO5482GbJO1wn-DJTyjonTz9mDb97-kjw-OheL4CT0g0oVpX178pyNNo
Message-ID: <CADUfDZoJ+orQWd1U6zdifTkYNrS9MsKosue3vBrOZZ8FVmq0Jw@mail.gmail.com>
Subject: Re: [PATCH 2/5] selftests: ublk: complete a striped request with its
 full length
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 6:39=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wr=
ote:
>
> ublk_stripe_io_done() commits the result of the first CQE for the whole
> request, though the request may span several stripes. The driver is
> about to act on a short result for WRITE and zero copy again, so each
> such request would be requeued and its rest redone.
>
> Keep only errors in io->result, and commit the request length if all
> stripes succeed.
>
> The removed check of UBLK_U_IO_UNREGISTER_IO_BUF only let the byte count
> of a READ/WRITE CQE into io->result. It did nothing for the unregister
> itself: its success is zero, which never changes io->result, and its
> failure is still recorded.
>
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>

Should this be reordered before patch 1/5 ("ublk: fail READ/WRITE if
the result from the server is invalid")?

Otherwise,
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>

> ---
>  tools/testing/selftests/ublk/stripe.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
>
> diff --git a/tools/testing/selftests/ublk/stripe.c b/tools/testing/selfte=
sts/ublk/stripe.c
> index dca819f5366e..63e3e9ba3608 100644
> --- a/tools/testing/selftests/ublk/stripe.c
> +++ b/tools/testing/selftests/ublk/stripe.c
> @@ -240,11 +240,10 @@ static void ublk_stripe_io_done(struct ublk_thread =
*t, struct ublk_queue *q,
>         struct ublk_io *io =3D ublk_get_io(q, tag);
>         int res =3D cqe->res;
>
> -       if (res < 0 || op !=3D ublk_cmd_op_nr(UBLK_U_IO_UNREGISTER_IO_BUF=
)) {
> +       if (res < 0) {
>                 if (!io->result)
>                         io->result =3D res;
> -               if (res < 0)
> -                       ublk_err("%s: io failure %d tag %u\n", __func__, =
res, tag);
> +               ublk_err("%s: io failure %d tag %u\n", __func__, res, tag=
);
>         }
>
>         /* buffer register op is IOSQE_CQE_SKIP_SUCCESS */
> --
> 2.56.1
>
