Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796182443;
	b=vCoce97019LtXNJ2hShEr/L9mItrY7i7cnqcf/t2pLoe08XySn7YSk1BHwg0pJBfH9J0
	 Kfq4260pA7T0o4K397vVzn7HWrwJ3Kj9GsTq8zm0cCrmYJXBUGzd5tIHPCtL4rD1xBE3A
	 A+h2073V4yIuanGNxmFyCA/cMBrmKbqC6JylWelW4N2PqCVSdyCBBoLP4ByhprkERR8k5
	 f9mfAzgKur18h8rOcnC67NM2a+hkzbOEu/UpnV24Hb4hOn/u9+FnlU1SKUZJkUi3suLJp
	 RtAm0OCS4PcJqm1GipfmoMnnW9Tn0ZH7qqQ1KTUV29aIEhO/axAIPdJabwrhbd+pR0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=di9M2nzAbIjceRo58AZMjLJ7Kht85YxDlOwtRfijgto=;
	b=P9DoitO/SUHgj3xsR/hTEy93FJ3vv9bbcv115DJjjhP2rrJcS8Xz5R8gBQ3MClajXGB+
	 fidOmQZSP0WNKU1NMAthtJMBMFaH2Gv8p/xXGgic6lYGy50aHvln3B9DqQkMVB5RxXFcn
	 JL3IupQSglr78E0uq3qcfORi54LSKfp8SsTEkMnECMcmqUZrM+MQ8BAXhwjRndHA+4ZMf
	 C6/wtasAZw12QvAmt6h7MRwYXGq1T3FzWWA43TcOx9JkUN1rVJeXo5BQ5rCT8NZifGVJo
	 pdwow9jjwUP/o63fDWYLDI2iOMMwklgBV7QZ8LqF3/lHvFlY3CMMs2qkzIfW5CmFNmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tbMdFD3A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCD1606A327
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 03:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DCD1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tbMdFD3A
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-703be215729so5583996eaf.1
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 19:34:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182441; cv=none;
        d=google.com; s=arc-20260327;
        b=AmdtV4ufWYy23f5YELRIvUOz8FW0960JsnVVSHo5uvAWHZsdp6ABXW3qn6jBuakY1Z
         yzscEi3GPKlq8gEbcCBa4dTiNj72LLFAjL+9gYqHlIJDNB3A+PtUyZNyi+IoOqNjAXIV
         MVAcTc/3dL6pCb+YWVCUunintxRaoVmYsTnwlnoHDRE4hH3HOjVrM9hONEY1AdjasWvl
         4ONsDUB0y93OK7T1IdZKDGSYvwlhL2ogzhoQrJr5Jh5c90g5v4YAUshQXAHIfIYg0vU+
         b31kh/pz2Jl52VAn032t2LIksH3SzX5llFcVWiFpTKBOQpSUfocZT+XrRNBpf0BVR7Vd
         eu+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=di9M2nzAbIjceRo58AZMjLJ7Kht85YxDlOwtRfijgto=;
        fh=MeEm4ETJNyatg3xJal/HnqaJssdN/AWs95zwEmritx4=;
        b=UAl3urmVG213UAHfP2K7vjn2QbucG03nwKlRzzUWTOgZ5YqhDaqu6j1MFJauTFmQji
         uN3ULYG+uOAIt5Ok3yjA0JxtKYHbvRWK+yYJb5CVw+rtIYdbJ5WVe1KZx6NBSsvcVPWZ
         tMzA3ooZNobRgEkQcZtk1qT1MQdgFqXKG8oiAukseY6rAP10iN0bVOWi3hM8f46Nl6ET
         /ytufh2X3mEPMRlK9pfd0twvTmNp87RL7u6+qbNaoLp0C8TrwqvJH3sBnmqLj2mejQZF
         hVuuP/m8wSOmgZbXHUkSgDOm74TgUQWEbimnxDzPsesJE7wf7mXaz1SAIvEygz9CFYeB
         raxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796182441; x=1796787241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=di9M2nzAbIjceRo58AZMjLJ7Kht85YxDlOwtRfijgto=;
        b=tbMdFD3AAOTtoR49v6/SSgTnq83+00rXavyuZz0KmYzbxTc8njPPngVlorJ63E4lw9
         4kMEVoq3PpOJmOvJREriTC/nSC1wEJPiHVBF5ZXEQD/ICGTxs9xkQp+Z6sYCU1UWiveb
         fan9alRUNO+XwqB+stcrfJbsnE0LMEQhTZ1GPZK9co7m+WXbU1JlnpT7r73eg+c9r4Zu
         8qSh2LUoc8zEPlkI60JhXsdYvpAQV9mU4SpNC3DrjWShLRhAPLSVnCpiwUFGJCDVv1lu
         wQBYufXIwr4PBxJkQKHm7gjZKgCaq3npXyUFLbzSm7JX27aySHClszcoBRJ54KclJZr3
         ou/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182441; x=1796787241;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=di9M2nzAbIjceRo58AZMjLJ7Kht85YxDlOwtRfijgto=;
        b=0WZvWRFEUCF1trPlfw0PdPwmN4W38o89KGJ6piBhjMPvKV+z/OOiocpBskAnuo8Ktw
         CSe5pQLq3qk0cLB1ObkocjruKzQnEjr91Rb+BoQBKQJgngbSe9IslyBq0U4gEENPJifY
         SibBqjHg8vAGKvfkJ6Pq0YDwW2Mx6FrW9fZBNFvA78Y2vG3HXG543ph0pO5Ln9sC+8Hq
         qmZPZbZUIQRK6TxiHGzuMH8619LrI+A5jSa+Wdofn+IROByc1QS0OZzS3+yeSEc3cBxs
         RrgHbVzFe4FjCLbZ67L49MguVcR6gPyC5vVbeslgV9JJu3iPl1vE+b8CO7Wu+iqINDBA
         FFYg==
X-Forwarded-Encrypted: i=1; AL+hErFmyjmmMOtPEBO4M3/m0xAzYSXnU5R42SKLi3GkAbYW2856o7mXFieLPtaitQpMxL1LhZX64sKoT7b+Kw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/lQXmJ8YW9uEUp+rQkSQDO1SJowlGyI9oZADrEEKC4V1frcxFp
	rSivl17bzYYWowzBcCfjQHWqzMx9lIN4qZXCPB5HtqDGlfpu97hG9sCIUOk+/9jMSph7Hm356Pe
	cOs5FhNnHxlkdW2i2Wqk1ghkk1xJdRfA=
X-Gm-Gg: AZFdTZes1wrBifVMgc+nTMfFfGFqo0/YVF10xPUivNfT1CdITQQM+mGOjQls9nc63/p
	91XVAffePme1e1ihtRSclV8Ld+CffGphSTNwfwio1VqIV+LcEZD+jeNIrRhs9rfosPumlRFnIs1
	RXZmmUhIaF8NP6pLqDqx4fKCuIlcCUWQ4H1OhmY13mH1C6VW1uhNHmm4FTwO1BM9FgqXP5hyLeR
	DGMlrgc8hOKRZlAhPTykNX0tLYBmLbOZBq0oXGGyaKaSTI6FkzWMjSrjXzjDQxOZJq4ELw2uqpQ
	+ZPF+jgxCyutNkfTAWnuXkMKNL13K+YdCb0S7WAvikEPtt36GKwHVhAxwcA92XRVTjZuP8tMukb
	kXge/rOiJQv1aCbjgIu3MntXAPnLADY6kW84YJ9D7JHUXthbJ5lqdh6YQE0l4FEPtvgQtMyjcTB
	8Y1hQRpQkFRADR0UeMwT7d9bRy2qrDudBV5qh9
X-Received: by 2002:a05:6820:2485:b0:71a:ef34:59e with SMTP id
 006d021491bc7-71b3952f122mr26907094eaf.60.1796182441232; Tue, 01 Dec 2026
 19:34:01 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201095153.1012606-1-tom.leiming@gmail.com>
 <20261201095153.1012606-5-tom.leiming@gmail.com> <CADUfDZowWKF-Gw90UpX-NnE+t-5mzpVjcgdzDoxERAu_u46-4g@mail.gmail.com>
In-Reply-To: <CADUfDZowWKF-Gw90UpX-NnE+t-5mzpVjcgdzDoxERAu_u46-4g@mail.gmail.com>
From: Ming Lei <tom.leiming@gmail.com>
Date: Tue, 1 Dec 2026 21:33:50 -0600
X-Gm-Features: Aa3M54qpPZhguaJsoe4rAtX2I1dPyzzZHua9FMqVMnpO7yB01BJYOVCvvP5C2NU
Message-ID: <CACVXFVP2=wkqtgw7x_LY4Uogwqm2fCVF-R7Q=a8HZBj5eVYy_Q@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] ublk: fail a short zone append
To: Caleb Sander Mateos <csander@purestorage.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:04=E2=80=AFPM Caleb Sander Mateos
<csander@purestorage.com> wrote:
>
> On Tue, Dec 1, 2026 at 1:52=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> w=
rote:
> >
> > A zone append that the server completes short is ended in full, so the
> > caller is told that the whole bio was written while its tail never was.
> > Requeueing the rest, as is done for a short write, doesn't work either:
> > the rest is sent as a new zone append and written again at the moved
> > write pointer, and blk_update_request() then fails the bio anyway.
> >
> > Fail a short zone append with BLK_STS_IOERR.
> >
> > Fixes: 29802d7ca33b ("ublk: enable zoned storage support")
> > Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> > ---
> >  drivers/block/ublk_drv.c | 13 ++++++++++---
> >  1 file changed, 10 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> > index 5cffd8c4e0a3..3afca4f1114f 100644
> > --- a/drivers/block/ublk_drv.c
> > +++ b/drivers/block/ublk_drv.c
> > @@ -1597,11 +1597,18 @@ static inline void __ublk_complete_rq(struct re=
quest *req, struct ublk_io *io,
> >          * FLUSH, DISCARD, WRITE_ZEROES and zone management requests us=
ually
> >          * don't return a byte count, so end them directly. So is repor=
t zones
> >          * (DRV_IN): its reply can be shorter than the buffer, and a re=
queued
> > -        * rest would rerun the report. So is zone append: a requeued r=
est would
> > -        * be appended again at a moved write pointer.
> > +        * rest would rerun the report.
> > +        *
> > +        * A zone append can't be completed in part: a requeued rest wo=
uld be
> > +        * appended again at a moved write pointer. Fail a short one, a=
s
> > +        * blk_update_request() does for a partial zone append.
> >          */
> > -       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRI=
TE)
> > +       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRI=
TE) {
> > +               if (req_op(req) =3D=3D REQ_OP_ZONE_APPEND &&
> > +                   (unsigned int)io->res < blk_rq_bytes(req))
> > +                       res =3D BLK_STS_IOERR;
>
> I'm not sure this check is necessary, looks like blk_update_request()
> already checks this:
>
> if (bio_bytes =3D=3D bio->bi_iter.bi_size) {
>         req->bio =3D bio->bi_next;
> } else if (bio_is_zone_append(bio) && error =3D=3D BLK_STS_OK) {
>         /*
>          * Partial zone append completions cannot be supported
>          * as the BIO fragments may end up not being written
>          * sequentially.
>          */
>         bio->bi_status =3D BLK_STS_IOERR;
> }

I recall my last reply, sorry for that.

That check in blk_update_request() only triggers if it is given the
short byte count. Zone append is ended via blk_mq_end_request() here,
which passes blk_rq_bytes(rq), so the short result is never seen and the
bio is completed as fully written. So the check is needed.

Thanks,
Ming
