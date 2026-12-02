Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796176688;
	b=yD0NEpc7jIVnswHFOspLnYaN3raO415bebRP3e9umCHcpE6HHeX5p6bmKYuRvTNf5oPB
	 Q58IdiRlWaO/BFdALti73ku4RwAFeHvRF9SZ7gLsicij5oiDN7kU6JqepD6J2JM+u9dxo
	 EMY7PrqYzPVxx0NUDN0USJBC1WAmDBth9NE20H4uuH4xDG+klU8wUXjcb1E4k3ZmG+P0X
	 +GspyE68KWkl4eSAxIsdMDDjqLDL2aQZz+uNsKOkBdTlQJYZr3ybzmWMODKnXTqt/eL7J
	 OBG/1B2cSpCDqC8bTT12yP68dUIksQn6nV63RTf8ysGqBOW/6KBh6kGEuuOF2VQLtXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=soMxYNVANi1SFEv6b7s+KyV2En9qn4VvNzuw9b0okcg=;
	b=Qdza2HR81gHhZZPPWmMmQD0mrY1StIBtLnRgFz35FMue9klQ9RAVioaY6Wz9oMlCj+QU
	 dLn1p1HKBxjpCqTR/3nu7f55n/imnML52S2xCTo5DuL/B7tU2Gj6Ip9dTdBkux3luR9nR
	 YfFkNc5zRrTkKSkq0qni00PEQXKwDaNrSZ2LKmVq20hAcIZxcOAw0vYyDIkIFNQqU4h3r
	 pWLYMfHezYZ5hdEtpDIxkG3nMzIXntpReAcq7tdU7VrFmNIew2n163sYo87r3LwlrBZNH
	 56qV2CMh+C6LEyHFQm5O238UuIzsZr90XODAS98kxe3JpZTK8PPNXbRyKqypEQkLZhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jh375mcm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69443606A31A
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 01:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69443606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jh375mcm
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-716c0217635so14795587eaf.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 17:58:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796176686; cv=none;
        d=google.com; s=arc-20260327;
        b=oDHJEUltQYo+G4JautgL+Dz1Vxzq8kJBeFq3sK0O1T24dzYB6/Z1gnlk9ipE6k8H8D
         XVtWjRTc1pbexRk18cfGz5Zez3swUJVO5fQY2+V6OGaNyeyA3eYwYICvLlWFh9HMMql7
         NArhL1q7yqnXP4YFIlebBjY9OVLrMUlsdHbnbC6As9tEO/Uk38RI5cA3F00vbFhjdZY/
         XOhNna9F1Xw7K4Z1SwfzpFojVx6ZZwhzCaRJrV2O96+sz9+oDnwUtapbO2Bsy328wnq5
         TjTKXy2Fc6IJQUaNfvl/iWBzSbz/itK9h4gysKfQyPXv6afOAsfYYqWrUJwI8LNaMUFH
         wN4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=soMxYNVANi1SFEv6b7s+KyV2En9qn4VvNzuw9b0okcg=;
        fh=2QIsaTNj158m8zWi5aowKdTvp7vaMpUEFqU7N5NW7Eo=;
        b=UK6zIP2C2l5tGZpWK4G0ali7KWLC/VatXiHozMkrbEaMW8SHRk3pY3HBvLX7/jAUYH
         GC6z/ApNpN/B6IL1bMtAPGzI582XA/77iacxV1O0xzqUQraZQ5GRIHEcUlkhtI0X7mXm
         I9SRi+fNE4ZHX1x6FSzmik8WV8+EdCks5JozHOKX92cCoMBG2Aq/TVVt4OpqMPqoE0Id
         N6d50F/Xj80HWmzfA7018UCU1MtHOftipZS15RE+fXuJeyx7wgBNT5OFLl2s4n/4e2iK
         kDZS2sSbwHrg2eC0dflHUJmKugLoFJ8xZcRZtInmmHzEcEcJQCOR1IHLCwL7P1rUXwCs
         wXnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796176686; x=1796781486; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=soMxYNVANi1SFEv6b7s+KyV2En9qn4VvNzuw9b0okcg=;
        b=jh375mcmRiXMhpa/ySmNZjQiN6YIaYyohxpUOBbskPbLSGL09WINP14bYMMhDZeNlH
         2pbECSldOcqSSAqHFwPB+P76xGVaneLsoncFDQ46nYg8wXNmvV+nknaz9EbFXM9TAXNO
         g3NKW+yULkarLQrOd7UyWzoOXEgjUKv/2JycSXjCE/tdZKsQVWjmS6JlfgOI1Uu27kKe
         bI3bR1I+qPAQnVqEbwWnLN6Kkdc9FYDt50vdO8dTC2y2oTheOw5oe/lDThMYVXE9yBdh
         OV3p2QO/5bE6HEsHREWznnmM3WTkDudcT0ug3rfWMeuJjqRCs23iBkxNJl890Kt/KhMT
         JtUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176686; x=1796781486;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=soMxYNVANi1SFEv6b7s+KyV2En9qn4VvNzuw9b0okcg=;
        b=O03tQ46bclkVaBJcN1citp2Yt8DJZ6jiMnEvHwtd1wtusDQyGDZG/jMUKEtU8IbVRc
         hjyxqlLAhIOJ1FU7h9Wx7PfRQqAl+zaWgou7Ymrm9UoKNqxMTq7PPKzPjScO5DmTqcmo
         VZV9H3uUO8bzYQ2D0lckJjU/AHZmgtf6gx+Twou6lHjClcea1ejKU3JN0XWApSnJhK0z
         tpra/t2eU3xVZhjZqkPjEKUfT9km9uM+Bg8WT8HoX0GyMVKtnMhuiLzhrWLSmipVbr0j
         GE5QeI+svOPlGYSEHyLeCFZJj3orEO4Kin+XfbjPCwulBoBZ9NbJom+1EW01gTX6VJNf
         hKRg==
X-Forwarded-Encrypted: i=1; AL+hErEYSOMCaqn26tpFbCSe58mJLg2jXlv/70Jssq+T1Jqa27TSuRIJZZ9e0kM0Mti50Pi5v1stkr+oAOPpog==@vger.kernel.org
X-Gm-Message-State: APuU4Z8xcv3omX8DqgAa+06S7i9kpn+psZX4oiqIvOUnpE164DI2xtu5
	oRVQ9F/2VKsrankmIjmsOCDiyCUwroMG7LJUjReOVrF8Wv5kkwDXn3dofW1zQvknGxJAiozHPc/
	WQBi3xY/SH3sT5h6XxrhdZSzk1yUbwIK0tAMq
X-Gm-Gg: AZFdTZexxNSIMEsiwkrnTeNo3ud674qoRlgi3/G7d7FsDstnCTCQN8I4W8DLFwR0sBI
	VLzP856NB3Nfj58BUsiPy8W/U1TyZWzhlSCz2OMsTs5IXEtbnQsvspqBH0BfV9ea2voKV4x8ny6
	tPM8KEmfICtGakLihBYP0SZZ3+6sxvYPPtiVLbc/mvvmBATF+JytHcpwMj0dWvbxiLvpam8sc0j
	XKTqsBKGwquAR1oMCAzpMekPDAeeeEkxnq1fmQIEbkKe5+WeVZXYrZtRdd/d9dhoaEicEIomhX4
	0v9xvINK7AesvK+tUBCnagN6JXuYtbCr4rbrKukfff2DJ074/hsz1q+ru54T0LEfLKBrIjkTaau
	eVVJXWIp+ALG/cRE2BUsDWa0SQvFhd2RkFZAN2mvgalMrTs9YQ/vHPoBFuLKiqWGGciWc4hRQcU
	spDmvUUNKnY539iJ3vnpBSXWrfYEInt4xyaDBy
X-Received: by 2002:a05:6820:350d:10b0:71a:f167:1cb0 with SMTP id
 006d021491bc7-71b39619ffemr16433298eaf.45.1796176686356; Tue, 01 Dec 2026
 17:58:06 -0800 (PST)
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
Date: Tue, 1 Dec 2026 19:57:54 -0600
X-Gm-Features: Aa3M54pOn_qmvmXq7DSpg9J7DWJEyYPfEfe-0Jsgh5doKgWVWuPiBvjZZsafDFI
Message-ID: <CACVXFVM_w=Z9+AM19zU_q5BYjRgt78-3H-cL+GPanbi5CdfoDA@mail.gmail.com>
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

Good catch, I think it can be documented here or dropped.


Thanks,
Ming Lei
