Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972442;
	b=uQDj64wAMnDkTP/BBEL6mrnpPJIZMpKYr460YalhvOIlljZT77lp/I7zHci3mxCytuZD
	 dV9lQBRg791EZ0cmnw0nC/TYhq/KZJMD5vxfu63FVBpMT8J4J4I1ldn9U3OxhQGIG4zYQ
	 njf+YxqQ7+jzBCBgky2CQwfKnCJ+1P38HJRaO9TwLFI8gi3PgfK+OtmVHuGt8dPkhT/Xy
	 ajzzVJ4bPTrdSKPgIezjfkYyQ9DMHUgfrPMxGKcyxJRWrxOhLET4ius0bsSRzIgLwpae+
	 RGYpcGQKwa4yOWlVxCGQPcQDXA1SGd4Nv3cgwaY5mPiTJqsM4lqDMy5PmiEjWdwL1ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972442;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=x8ftAYRaJoO987bHhirfIyFUpyPiAjzwZQSPxh/0Z+U=;
	b=dbyIyUus1uYNmsYa72fOlVkqwZqxNuS0aSiX1/donLb4wO/Phv51DzoekjZsuoNhRNHf
	 1Ec+9MxLzWWkhSGcxkhvRsrQ6u9zzLQMg8Ws0CQ0nanEaluMqwAWya6R1glCzTfoknvKb
	 n9pgHvTXx2JrPD0FYC7So1QxBe+852xkNad7UwX/aIR5hofCTEIKBeNWJRJLV/bViDINw
	 PR/UlOALDAJLNFh393szJPhCpr+OkG2aE4X81zgHPsq+tGw+4j8VLsROp2VFt3hAx8OpK
	 /1oxbA3WlI4ACTxru5LdawKF0kLEhgbsrheeZBhiQg+BdMsLIi4iKsAxhuDNzUffnPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bXckeuQL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H6CjCaTT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3045606A31D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3045606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bXckeuQL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H6CjCaTT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796972440;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x8ftAYRaJoO987bHhirfIyFUpyPiAjzwZQSPxh/0Z+U=;
	b=bXckeuQLh17t/8z4UD8yTO37pBvXX0W3TCZi9F2x3DvN88nE1/7OWUn+ZCzCYR3K2XVgB4
	t/OqmPGqxQ302ny0Xu3/0K5aIz00CKA9jNpn13TuKhhsfMH6aMfyrSTzIZnVQ29lrxul1W
	MjSgH1TTFgO3ogXyLj09vgRyjwWc+DA=
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com
 [209.85.167.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-277-FY1RVTfhO36vQeSjxd5emg-1; Fri, 11 Dec 2026 07:00:38 +0000
X-MC-Unique: FY1RVTfhO36vQeSjxd5emg-1
X-Mimecast-MFC-AGG-ID: FY1RVTfhO36vQeSjxd5emg_1796972438
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-574f8578e48so844104b6e.2
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 23:00:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796972438; cv=none;
        d=google.com; s=arc-20260327;
        b=WkDEtWDZlkHGJVWHSJzlk4tEmwowhP/FLKfGV6ISEXlBkYb5SpaIA6Qw7CNsEGx4Xy
         Fh5j5DAlIHXPcdJ6v2yLJ4pZlIN6ZxyKESM8AEqFKt04NPF0EMr+R80stJUtFz5YKtGv
         vmJV8Vw2p9q6uqM9lHsB8p51t+MMl2aC2HwkOEjNq2Tpzlj6zomJMPY/CSDAzyhEIfwT
         dJmr55uYKZhDnmrNpW222IS8JsaKwW/IxtZbxLM73S0jC9809B9npyHs0QezJzJ1+Nz1
         8F+IzuLmSykhErbJiZZvCjozGiQVTFftwgNqbvEpZumqdKaXPBdg9CbcaJ3fMY+p8DXT
         QSCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x8ftAYRaJoO987bHhirfIyFUpyPiAjzwZQSPxh/0Z+U=;
        fh=ib5WwmAJMefVOf8ciN09L0qZTjhL76yHBdSeaIq+eCw=;
        b=RnJpmBaBYIXaM4daKI7UA/CBS9zWD1++nWeleW8MfxGU7YkchA7JUpX5toDY7IRiEL
         xhgCtp9mT4eVUVVsEqMlUPAePL70RGWkSxP1zC5nfss2vuG7T3eq9SpBvGRjnoHXbAPx
         9pp5zuP09fotYcZFvUrX5amH3qOT6TPyWjrW47Y/YfvzX4jUWE2DIXGiFL+/RhPb5zjj
         krm36b3/P3mmL70+DXk5F+g4HMEadZA8AN7EoxYOu04tbIWz9KVgHV/Bz5+9BG8hSTLK
         XwvIYW7X74ztZNrGwnnM+y2iAwkDjvTyCwFKJn7fdt5yHUcj6ckXYxk1Jcj6McM6FxSP
         NMvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796972438; x=1797577238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x8ftAYRaJoO987bHhirfIyFUpyPiAjzwZQSPxh/0Z+U=;
        b=H6CjCaTTmj9X6mdmdAYFcCSpuksjBv/ItVGKPafCiUR4GCYXYurCpBE6FQ2uWuTdHX
         kSQso4h8Oe3Njde4kQL0qxaSxjsy1JHwk6iem4Izgh2C0ziqMJScSaR8cLQ3UgWgCrGP
         3TIFTshXly68X7VphF97PQomLsx+UBbAWACcKO0bEsINl1hCJzZ9G/r7dcIi/tTbODyB
         One9TYUNQz4MpwJkI8OJUyOkWID7A1gatuVtf90jix1708kTfBvXcJVqakbrmGNm453V
         vPd6d+tzJNO9Gwde31mcAUWL+x9znSk3rgwbGGRrVUePbJmTLOFHzV+XKCzpHi0j+JZo
         HEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796972438; x=1797577238;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8ftAYRaJoO987bHhirfIyFUpyPiAjzwZQSPxh/0Z+U=;
        b=VMvpEAxMptTmiZV18fYs1hpAuc+hFjUs4MtaTm1ZTSFz0EDar6YPRgY4eUjc7mf04W
         h4Xffps1VinYRc6MxptFj/ta2GAZ2scprna3ENLXL5REUNyasMPRi5C+tsfehuKy8aoV
         2P5Wgw71jojeaeyoMbD9LFNKb22Jx7p61YQQaVPg0h1YQ43dCJJpPakIVJkbcOduwU8a
         vkRzy3WurI6NI8cfj5SAx44qO20ocA7HHYSGhTAbkZNu40V7oN9HwLvkBOFqGJVC6pGu
         omxTUlF5oo4xcEGPwecKPVm++eMgXeBO6jlTxfsieP0sdy7HvI46cq1W7v3x1ccAPO8q
         rX2Q==
X-Gm-Message-State: APuU4Z/Wat5rmUfXEzJbFzj6ZvEAGpPqCedIHqBeYaeKQCYEh5EtuPtC
	STzBKVTaNnYvXugwYnexi1yK8qCc3QWeKYohF46CPg4EeZZ24cP5SgTMVwPaNkyJ9UvJluKzX+B
	aYxy04AyYKqlNK9XNfMV+x1POh/9hx5RfUPTb/rvza4nRCBqs8Yi0s423XOssgXorqG2bsLQgzY
	buR94fZlvw9yiiGPJIz6DdC971YR40Vgfh9YSXjS5yn/S4x9yPxA==
X-Gm-Gg: AZFdTZcK61xzSaa+uhtw5tAhaF5yO0tBbMOyO3d3G9HC/KU1tgfHN3FVywWfKcA0abB
	/5dez982BRy8zf1tFXUSwMfcnb7Ym8XDrcjLdnISIXzYEL3heGp4lKJg5gT8eItjJ552YWQT4RG
	/eP5u3x7rczfhucnvikMSMv+3+ZBxiKzUWBlRrhyEJ9BaAfuRSWk/XdrovZ1PCwaJD8FFWtVkCz
	0L9vEDH/lGfU7mY
X-Received: by 2002:a05:6808:19a5:b0:55c:7ce:cb77 with SMTP id 5614622812f47-57fc6310dc7mr2009994b6e.36.1796972437952;
        Thu, 10 Dec 2026 23:00:37 -0800 (PST)
X-Received: by 2002:a05:6808:19a5:b0:55c:7ce:cb77 with SMTP id
 5614622812f47-57fc6310dc7mr2009974b6e.36.1796972437470; Thu, 10 Dec 2026
 23:00:37 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125083947.263216-1-afaria@redhat.com> <20261125083947.263216-2-afaria@redhat.com>
 <axcP1YaWJJ-6UrjX@redhat.com>
In-Reply-To: <axcP1YaWJJ-6UrjX@redhat.com>
From: Alberto Faria <afaria@redhat.com>
Date: Fri, 11 Dec 2026 07:00:00 +0000
X-Gm-Features: Aa3M54qOEAgfxIJCSugN7DQm35WrxN61pT_N7ed217iy7yWYlClR27iCxhj_NZI
Message-ID: <CAELaAXy52=SP_gfkyRA4CFwQykuojE9VdTVszMed50uCbL5Pyw@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] virtio_blk: add fua write support
To: Kevin Wolf <kwolf@redhat.com>
Cc: linux-block@vger.kernel.org, virtualization@lists.linux.dev, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jens Axboe <axboe@kernel.dk>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Wang <jasowangio@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 7:58=E2=80=AFPM Kevin Wolf <kwolf@redhat.com> wrote:
> Am 25.11.2026 um 09:39 hat Alberto Faria geschrieben:
> > Add the new virtio-blk request FUA flag uapi definitions and
> > corresponding virtio-blk support.
> >
> > Signed-off-by: Alberto Faria <afaria@redhat.com>
> > ---
> >  drivers/block/virtio_blk.c      | 29 +++++++++++++++++++++++++++--
> >  include/uapi/linux/virtio_blk.h | 13 +++++++++++--
> >  2 files changed, 38 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> > index 2b462005cdb68..7ee2e6a6a591b 100644
> > --- a/drivers/block/virtio_blk.c
> > +++ b/drivers/block/virtio_blk.c
> > @@ -248,7 +248,10 @@ static blk_status_t virtblk_setup_cmd(struct virti=
o_device *vdev,
> >               return BLK_STS_NOTSUPP;
> >
> >       /* Set fields for all request types */
> > -     vbr->out_hdr.ioprio =3D cpu_to_virtio32(vdev, req_get_ioprio(req)=
);
> > +     if (virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS))
> > +             vbr->out_hdr.flags =3D 0;
> > +     else
> > +             vbr->out_hdr.ioprio =3D cpu_to_virtio32(vdev, req_get_iop=
rio(req));
> >
> >       switch (req_op(req)) {
> >       case REQ_OP_READ:
> > @@ -258,6 +261,11 @@ static blk_status_t virtblk_setup_cmd(struct virti=
o_device *vdev,
> >       case REQ_OP_WRITE:
> >               type =3D VIRTIO_BLK_T_OUT;
> >               sector =3D blk_rq_pos(req);
> > +             if ((req->cmd_flags & REQ_FUA) &&
> > +                 virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS) &&
> > +                 virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS_OUT_F=
UA))
>
> These two conditions repeat a few times. If you have to respin for some
> other reason, maybe worth having a virtblk_has_fua(vdev).

Will do.

> > +                     vbr->out_hdr.flags |=3D cpu_to_virtio32(vdev,
> > +                             BIT(VIRTIO_BLK_REQ_FLAG_OUT_FUA));
> >               break;
> >       case REQ_OP_FLUSH:
> >               type =3D VIRTIO_BLK_T_FLUSH;
> > @@ -1151,10 +1159,17 @@ cache_type_store(struct device *dev, struct dev=
ice_attribute *attr,
> >       virtio_cwrite8(vdev, offsetof(struct virtio_blk_config, wce), i);
> >
> >       lim =3D queue_limits_start_update(disk->queue);
> > +
> >       if (virtblk_get_cache_mode(vdev))
> >               lim.features |=3D BLK_FEAT_WRITE_CACHE;
> >       else
> >               lim.features &=3D ~BLK_FEAT_WRITE_CACHE;
> > +
> > +     if (virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS) &&
> > +         virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA) &&
> > +         !(lim.features & BLK_FEAT_ZONED))
> > +             lim.features |=3D BLK_FEAT_FUA;
>
> I don't think it causes any practical problems, but in case someone else
> knows that there is in fact one, I just want to point out that this code
> can in theory result in the unusual configuration of advertising
> BLK_FEAT_FUA, but not BLK_FEAT_WRITE_CACHE. The pattern in other drivers
> I looked at suggests that they would make BLK_FEAT_FUA dependent on
> virtblk_get_cache_mode(), too.

BLK_FEAT_FUA should get dropped afterwards in
queue_limits_commit_update_frozen() --> queue_limits_commit_update()
--> blk_validate_limits() if BLK_FEAT_WRITE_CACHE isn't advertised:

    int blk_validate_limits(struct queue_limits *lim)
    {
        ...
        if (!(lim->features & BLK_FEAT_WRITE_CACHE))
            lim->features &=3D ~BLK_FEAT_FUA;
        ...
    }

Thanks,
Alberto

>
> Both of my points shouldn't lead to incorrect behaviour, so:
>
> Reviewed-by: Kevin Wolf <kwolf@redhat.com>
>
