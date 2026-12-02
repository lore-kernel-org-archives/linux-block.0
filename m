Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796186972;
	b=bWmm9pOtD0QUlRP4Avhk8BcoWY1TPD+OLGtTJguywgsEi+7CF0awTqxVqFz2C8i/iIxi
	 rMywv8NGRVFiYGdZHY+vrDakjJHEZhqi9osmdx019i3DPtav6+zwI0H2Y3ZsdEMUtmBWo
	 8vRghypcZ2UVBFaPrr7I36h/4JbgoT19lSRXiNBsLGCK/APvm6D3e/OMPI45E94WYBSD+
	 9vWrLsia40M6Fs8fsFW7ycN+VoBCzNpBwdcN96uxf2Byl7PjGU15kOrm1Jh3qI1465RVp
	 AFcmH8m3BUK9T6Qol/60cnTgXwlEit+TCD/xDUG+OLBGgOHIoPojXs+f0IcCmbN8M0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VmxBSsS7opJ1ISWatlx58FX4zI0y/CKrOkkat25zTyU=;
	b=qdG46V8Fhx8pzCc9uHv+l+HBMqTtc3VXToXRlWE4ylr5FmOPF1LfFZElCh4AOvz9+R9O
	 FHTsHN1mZInmdz2plVdAJAv1IzVLFZS6Yvnviq2jV/LknVezZS1qVG+1ZHAijlnpMUlnO
	 vpmGFh5VYUXvKkkciiRbz7/A65aVJxfwTDYD6zMBwtMBpcM1fLsX/jptOrPY011DIG9nC
	 Lx50PwWmGU0GQKAaoKfrsqsU7mtBO822XcS4yQKijFC3qQE1MAzyLSQXS5GMaicpQKkpj
	 nv0IoUrIy84wKPLI6hRo3537JCxHfgGRpGiaD8ayZNVZCazYeMD5zZM+rDRSj0mxqZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=VcnOR8oM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CEEC606A31A
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 04:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CEEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=VcnOR8oM
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-863d8389ff4so88718a34.1
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 20:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796186970; cv=none;
        d=google.com; s=arc-20260327;
        b=Z63c+iglyFQEIEoBRRovTUyqhY84x9edZsbTZ6Pc8kzMlJpfREF+rBNC1Sv5p9h9FL
         Cs2+yJ5V/qhoyFcj995H1Ug2hsz2uq/3sGlv7OKY4bp6d3eeiOcfBD539EZXd+8Q/WXP
         hH4/sBVf1HWj2/NSjA96UrkSq+3MZMjQdd/abql5HNHxcfjvnHa2CCHW96divNQxA8d+
         kV91/CzLKSdFgGnhtb+BPO4G2ME1DkANawPOYmG2piO3o74WEiyIo/inQMk75UuOoVzT
         YQr0NBDhdOM2yBND0GDGC35uRVhwv62AZHq0fFtCy+qPt+7TZonPrcopvY4OurWcb4wt
         DPgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VmxBSsS7opJ1ISWatlx58FX4zI0y/CKrOkkat25zTyU=;
        fh=BO9+ZGOETD9eNfX648MVHwxftuzEfXoJaS1rE6uhL2c=;
        b=PXPvJYICI7TQwB/sLhi54+WM2RNMP6Tq1pjzkPghOtYpFHOc0wlXqf2yY2LEObeS/g
         xwbicXqRLiZc0Dnbj9Y8PtpOrfWtzFqYBSyjObkgQEthoeYQdjWy/jm0Lw2A3gRMJvWA
         vkXHwh1M456eKxGVISCnK/Nfbqe3rJruwfszdaiwivTGiLjO+baF3sgjyvkQPyOoS/Dv
         Op/02ehVEIyszXeDERymdszJ+rPboug+HOPx3eCTlk2UmtwKBI7s0u8mpJD5ipcRrGDb
         7lc4OhZNKR7S1waEwwH2ShJIjn/Cciw2ZI6THqNLtD4EECnTSxdHAGtL8J8mfwY/o8Ir
         JJlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796186970; x=1796791770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VmxBSsS7opJ1ISWatlx58FX4zI0y/CKrOkkat25zTyU=;
        b=VcnOR8oMbXhp+QTNC5LmRRoiU0bQd0BNlL6eN+8+fHWU5REtNVqiVadh0cuw2jKxwL
         Opqz1673VrcG9Tc7LYPlC66Iqka/cskiBD1KydioyxVT/FuKCYkx8FlM2yLa4FKzJQj9
         Vq3E5Cbz3Ej5XizwV5a6g9aftzGtpGMnck3UzLuZIGlrjZoNy3TobvfXjJQNn0UvxrxQ
         AH0LRQ3Wl3A+GBin7HdAGTFgzOX68A1G7KZgHJkvycuBxHZNZcRz3oITaj1qdNKGzfmY
         NQAvlwwwHeIUjA30c0BheKU119G5wz6fPXRq0b6Coz2ul2RGLySRXJpKOf3dkyiDRThT
         uP7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186970; x=1796791770;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmxBSsS7opJ1ISWatlx58FX4zI0y/CKrOkkat25zTyU=;
        b=dGwnWuXLmYpgdrStuoy3CNIoxaB1mFnPlcgF9iz3XN9qkgbUn8e6HRlMTmPE2FHbPi
         nzQms5cHIUQy2QzRceTqG8sKm6fNqD42D4hvxMr8Skc9pGMsusWAZcB9W1noLl4G20+q
         VObDrM3MjG3Ae42V/y1FGQXy1mQDTwuIf/HqXRrYpi0wH8xN34Mc9km7ng+2xaPxmFty
         IIK2WhBpsothVyykJB0Ou5CfeZmsHPapWFHNhYYuWsoQR8RmBDzZ2M2f+eefCZqM160s
         90ZXPvkYleYoS3xgpOhY0Ke4zfrZLGvh4Rh+f8TlJ35welcKLD+fYQuY7xDs76WVrk/e
         KAXQ==
X-Forwarded-Encrypted: i=1; AL+hErH7BQC4WiA2Ad5vvHdrqSy6RokhmAzV6mGO4sqD381DKUWwp1GdHtMWTPs8Fn4lqBWcD0azISkrV5df3w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/YvcijhGTng694CIv5Lqx85uIgjesZ3E2RDldBBxY2w09GwPE
	fOuwtJ43dc7LNOQMPdKNcLCkVd/9NEFgbrdu6Yo6Zydqe2Y7cYjV0OeY3V1yZPwksATq097ePyr
	0dbFEuMMV7boSWNKJSWPkFN4jVmNQyuuGNSlfEPKATcsCOkQLLE31TQIqaQ==
X-Gm-Gg: AZFdTZcyOadFHv2n7RCHIkO487cjrjAbwssFTOXrhSE2HxKCY6irIh8zFaRP8RFz3Q0
	h5gHVgjhSI+n+/wt8iMb6rJmjuL6ioP7qGTug8R+eVwWynC0+Ay24RdP1vFgERO5Vn9D9lH2GX/
	cfrg9HpD8auEWkL5potPaX1NjXO5IzePgxm+SscIcp/wcbmzls23vg2aQO2y9vwzvW1WF+/zWpi
	uCOgIuFI/OWc/YAp4MWrNTmIduvc9HxlzL+pR3mJrLZpjhxyM3IxchiahBDwAKp1Guqu0n8fOGR
	mLe43ei2y34Fp8Q7zI0zty6wCEsV/CkZ3S2xbsMxggsQldA2s79IzLDjuUGsif/VzIheqRw0NKm
	fgDTgZ3+ZC5LoSct0J5Mg2cTx7ML9PCtpHSQ7
X-Received: by 2002:a05:6871:ed1b:10b0:4ad:5f41:5257 with SMTP id
 586e51a60fabf-4bc8219c94amr38900953fac.4.1796186969979; Tue, 01 Dec 2026
 20:49:29 -0800 (PST)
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
 <CACVXFVP2=wkqtgw7x_LY4Uogwqm2fCVF-R7Q=a8HZBj5eVYy_Q@mail.gmail.com>
In-Reply-To: <CACVXFVP2=wkqtgw7x_LY4Uogwqm2fCVF-R7Q=a8HZBj5eVYy_Q@mail.gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 1 Dec 2026 20:49:19 -0800
X-Gm-Features: Aa3M54owNe-KH5SaM-wbCA__bSUjkui2NShFq8BtYAg6gTWEplcUvL4qg-moKhw
Message-ID: <CADUfDZqnPE1rjC80OA56Z6KEZJXx49tmY+NRejo0EKJZ-hi=tg@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] ublk: fail a short zone append
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:34=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> On Tue, Dec 1, 2026 at 2:04=E2=80=AFPM Caleb Sander Mateos
> <csander@purestorage.com> wrote:
> >
> > On Tue, Dec 1, 2026 at 1:52=E2=80=AFAM Ming Lei <tom.leiming@gmail.com>=
 wrote:
> > >
> > > A zone append that the server completes short is ended in full, so th=
e
> > > caller is told that the whole bio was written while its tail never wa=
s.
> > > Requeueing the rest, as is done for a short write, doesn't work eithe=
r:
> > > the rest is sent as a new zone append and written again at the moved
> > > write pointer, and blk_update_request() then fails the bio anyway.
> > >
> > > Fail a short zone append with BLK_STS_IOERR.
> > >
> > > Fixes: 29802d7ca33b ("ublk: enable zoned storage support")
> > > Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> > > ---
> > >  drivers/block/ublk_drv.c | 13 ++++++++++---
> > >  1 file changed, 10 insertions(+), 3 deletions(-)
> > >
> > > diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> > > index 5cffd8c4e0a3..3afca4f1114f 100644
> > > --- a/drivers/block/ublk_drv.c
> > > +++ b/drivers/block/ublk_drv.c
> > > @@ -1597,11 +1597,18 @@ static inline void __ublk_complete_rq(struct =
request *req, struct ublk_io *io,
> > >          * FLUSH, DISCARD, WRITE_ZEROES and zone management requests =
usually
> > >          * don't return a byte count, so end them directly. So is rep=
ort zones
> > >          * (DRV_IN): its reply can be shorter than the buffer, and a =
requeued
> > > -        * rest would rerun the report. So is zone append: a requeued=
 rest would
> > > -        * be appended again at a moved write pointer.
> > > +        * rest would rerun the report.
> > > +        *
> > > +        * A zone append can't be completed in part: a requeued rest =
would be
> > > +        * appended again at a moved write pointer. Fail a short one,=
 as
> > > +        * blk_update_request() does for a partial zone append.
> > >          */
> > > -       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_W=
RITE)
> > > +       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_W=
RITE) {
> > > +               if (req_op(req) =3D=3D REQ_OP_ZONE_APPEND &&
> > > +                   (unsigned int)io->res < blk_rq_bytes(req))
> > > +                       res =3D BLK_STS_IOERR;
> >
> > I'm not sure this check is necessary, looks like blk_update_request()
> > already checks this:
> >
> > if (bio_bytes =3D=3D bio->bi_iter.bi_size) {
> >         req->bio =3D bio->bi_next;
> > } else if (bio_is_zone_append(bio) && error =3D=3D BLK_STS_OK) {
> >         /*
> >          * Partial zone append completions cannot be supported
> >          * as the BIO fragments may end up not being written
> >          * sequentially.
> >          */
> >         bio->bi_status =3D BLK_STS_IOERR;
> > }
>
> I recall my last reply, sorry for that.
>
> That check in blk_update_request() only triggers if it is given the
> short byte count. Zone append is ended via blk_mq_end_request() here,
> which passes blk_rq_bytes(rq), so the short result is never seen and the
> bio is completed as fully written. So the check is needed.

Ah right, I forgot the previous patch made all operations besides READ
and WRITE shortcut to blk_mq_end_request(). I guess you could just add
ZONE_APPEND to the set of opcodes (currently just READ and WRITE) for
which io->res is checked and the blk_update_request() path is taken?
But this approach also seems fine.

Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
