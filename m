Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224736;
	b=hHTk4Do4smBIFS7FM9aumAM0tnMgmTiGtFu3bu1yrapOgi76LcDRPBkj6tqNZohPMPoE
	 ll4hMBGajWoedFfDbxEAhj6FrM2YGqO/o3Sp5nwDx61WzNwooYJDKNNGKZzcizTqdyr/0
	 cFBgjbNqqccLTnWXjlprpvt0ddqaVAeinR8uk+nsL+n4OCAFakIcNPcKLbVIWnaqpKExz
	 6mG/LzV0nZZ9Wo3Td/K5EzTHK8DzqHgv8/gYoHoWZPewd7yebNpEcJxdUXI7R/mYs9xN9
	 8ahYP5GxHMKkv+ydbdOQw3+LiUjaA+2v+tpSFkMC67a6JSewy014JTnJ1JdWLYny5Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
	b=hBzq3gygpddilpWQXkSUrxSecpikvTJj8eLzJ7L/r9dybGKPbl6OIqIY5hPE8OjppZ2H
	 3FXQg1Fd91+oxYktYkQ0HleeOGBiT2uxXvhnd9GChpqsAk4gJqLv4+jSwF1I/uXA7hzPL
	 whT/VfHWUMRloaykLGg69Yh8BvkfTOFbaRpo3f7XqdfqlmWXJC/455qwtUXGaPacFudBr
	 sEJWsbcTPvS+yDouSFyvl5YVHvTQBlbUVA6vc3drSEUUosO91P+y+juYbjyC7BlMI0Ikn
	 T4XEn4I2jDlsZv2JrEu1X9qm3MRtfbEwqTyrY8IoTpxLbDdULpHOr1JfeqkLUpQtw/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyN1meaF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F375606A686
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 15:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F375606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyN1meaF
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94965745d92so1287447985a.2
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 07:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796224735; cv=none;
        d=google.com; s=arc-20260327;
        b=QJhp0T8ogY8K6fK7LeLyeLqK/8LKOGPH702X449AFLDMTqeBJRBta7sJZk2SyFZlbJ
         ok301m/zz1ck0KVTpNbAnq6eIxgABXo9+A2T4tZyeA8bIwU+XCWZeko6WpUImgc6tk6q
         SfMvVa7uXN14XYAZygOTxMateqTkyB5jCrATCMDoDDIDZhEmG3wGae6cBCl/eXJ4tSq6
         /ypRTYF9tIuEpAaGW1k9G3y1g/X7lKsMGyF4xwEx9eCtDTAr9hUCuSPG3JVuibR8f+rw
         F3XEqy7QvKKNtiEyF3S+GUJv7tYUhPgNcpTwq9pdYPnD1x4SZ1sQ10BquNU+DI51gNQf
         9F5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
        fh=z1bN8pqgqE7iTpOAVc+zBVgT070rb8evCGZ5ztrGyEU=;
        b=d3qK+8gIFQXMFrcyS5r6mE+P0wMY7SPHyF5iRXeLB4Ch+q1u/v3f9iSP4O79o0yQu1
         I9PzZC58oTPDMgHeiD8/vYA5YjklFCE7mqhZEiJvmMag3fO+s2qY7sU8We0eEvpNciCo
         vYnE2bgV4d4lLacX1DqQC72iLabCwSAlsVhPTbQFGo57ZpXKuoZuwpLE4Q3fMN+LrscA
         Q2bCQ3+NXqLCcm3d8qfXfHcVuqXEkilICLc0TFl/jE2jCDFGqQLITZnf+AWq3Ojsucet
         o8YScJAGOjPXQgWnnl1RHVM0KxU9kh6GO76BEc7WaGYWa4WcC4iQbuK572Xml8LGc62d
         eT/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224735; x=1796829535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
        b=JyN1meaFEYdekoxCT8sUj3JLDgGdTAjn0UD4al/TqyeZfoUbpZC6qoTrRmFTQ8+/vq
         uQ7kGmVux0Qic5hf/Tcus+xknFmwwqG+YceiOc+G+yo1ElBhNCec1n+9lr7bqvTOQWaM
         /gVTefgaxZJqd96La8Em2XyBo3A7ErWy1/6dsz6z8w05Ou08fKYeT+8ySeYOwWVOmZwI
         ina1SXvBNmosrxlalTxDj8IyKadsJd+0OBDVHGwAfz+m/QV2JSCXcQlYf+QSGAsewJnH
         95xg/xLyytvNOTpA6fJ181oBUhx/aGlNq9cMT4NUALmMlcabGBTwPS/T0XWFPTDLytVt
         4ATQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224735; x=1796829535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
        b=O4TB1DBtTK3tLom+9BAxCZ70hMn2tpMQTktzK5x2kBDrWPv4aSVWGDUwl2IKpejk7o
         jurDJnydosTai4FUtGy7k8JBdBEvYIzcRAi3n8OO+c9QgyocOaATA1yXctYihEblC/qG
         0bTdeX/lq8nM/Dx3WyaYnegj4q5unIAoCl8ZGb5OZErjZrImPkyLp2D0v6YuKnBIP0zH
         2g5OOfK/VHDHTyoYCWnF1YvQsB9+okQRv7McKL6Y7r/IbBjadjAdA97OfligtfqdF4lW
         4KJ3U+yHPtJjEdfZnqcqZKGv3N2f/wR/yAxsB4x/0YXyfqOtpnfXc7qorBInxaF+JuR4
         4MTw==
X-Forwarded-Encrypted: i=1; AL+hErGPPpON8VKJPhgS/3CBN9G/ZEIHitouWKVeJFA+51peNXr3zI/kz/Y0jxQwOQI5Ru+ysFIaxlGieixlKQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/sZHe3YQ3Tt0U4ki9C/786qQeJi2mzRRycSkzHkl3Dv8kkrSJ1
	u9EqDfmOyhCtdmxWoXTuD3B80iapqYnz0StsLhsi0VQeIrEVUZujhFp6BgnBPkANFlljbNgyLPc
	1cEckhDEpDVT4pxBbg0seN3Tlc4ZulpA=
X-Gm-Gg: AZFdTZemrzg1lh1wLlfomv2YPafbBVhUOAXoHxw5morPcsnJfgwPwlD9bqBdBEUiZWu
	XWLB6UaxjmpEQufkys2uJvM9TKzc+l1QvMVdKTCyzd6mz+5iow54xzQl1MGVl3Ofu9TMJ4+ZI5Q
	0OxwBbkgWBlBSdqfA2jqp9PpzvAZgmjOLjUFAg/y236iVr+8ePKov/01rl+6zh99/2luzs/QW1Q
	H+csjrRi/KVpt29n1lLs1sEgDMi0oPED+BDNrFZeDZzL0N3/Kn3Wfhp6wK6VC2xvsSbzpTypQqS
	mcotw+u5eavLLOa4ayOR6y3zfIvSTLf4RQJWwElqNbjmnuWm2Qe89S3NC85jbuIrVtEzwcp7b5b
	mnztlLhWlaavMoLTTKL7LEN7b0NRd6UjBHyo7NJLAVn89sLcrtqpNKKA4iljUMhDSFnMqI5la85
	nNKpXceojaR/I=
X-Received: by 2002:a05:620a:40c2:b0:949:5db7:b32a with SMTP id
 af79cd13be357-949ba9be85fmr7395258785a.43.1796224735428; Wed, 02 Dec 2026
 07:18:55 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 10:18:54 -0500
From: thanhnguyentuan2007@gmail.com
In-Reply-To: <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org>
References: <20261202041507.603-1-thanhnguyentuan2007@gmail.com> <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 10:18:54 -0500
X-Gm-Features: Aa3M54pULijQ6pC4Rbj0yt-yRP2HCr0nunv3l445GPz22V19Z4KupPAY4-gIHro
Message-ID: <CADjmwVVbxqiZg1eQcCVfhDSJ6u+df9q13TRQpMACfNYPdR3FRw@mail.gmail.com>
Subject: Re: [PATCH] sbitmap: reset alloc_hint to NULL after freeing
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
	linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bart,

Thanks for pointing this out. Your patch is indeed more complete =E2=80=94 =
I
missed the dangling sbq->ws in sbitmap_queue_free() and the
init_alloc_hint() failure path. I hadn't seen your patch before
sending mine.

I'll drop my patch.

Thanks,
Thanh

On Wed, 2 Dec 2026 07:02:33 -0800, Bart Van Assche <bvanassche@acm.org> wro=
te:
> On 12/1/26 8:15 PM, Thanh Nguyen wrote:
> > diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
> > index cc7ad189c..620480e33 100644
> > --- a/include/linux/sbitmap.h
> > +++ b/include/linux/sbitmap.h
> > @@ -185,6 +185,7 @@ static inline unsigned int __map_depth(const struct=
 sbitmap *sb, int index)
> >   static inline void sbitmap_free(struct sbitmap *sb)
> >   {
> >   	free_percpu(sb->alloc_hint);
> > +	sb->alloc_hint =3D NULL;
> >   	kvfree(sb->map);
> >   	sb->map =3D NULL;
> >   }
> > diff --git a/lib/sbitmap.c b/lib/sbitmap.c
> > index 4d188d05d..59879e27d 100644
> > --- a/lib/sbitmap.c
> > +++ b/lib/sbitmap.c
> > @@ -119,6 +119,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned =
int depth, int shift,
> >
> >   	if (depth =3D=3D 0) {
> >   		sb->map =3D NULL;
> > +		sb->alloc_hint =3D NULL;
> >   		return 0;
> >   	}
> >
> > @@ -132,6 +133,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned =
int depth, int shift,
> >   	sb->map =3D kvzalloc_node(sb->map_nr * sizeof(*sb->map), flags, node=
);
> >   	if (!sb->map) {
> >   		free_percpu(sb->alloc_hint);
> > +		sb->alloc_hint =3D NULL;
> >   		return -ENOMEM;
> >   	}
> >
>
> This patch looks more complete to me:
> https://lore.kernel.org/linux-block/d8da37180d44f60c0d4345683bfa2e3a2cfb8=
335.1795999192.git.bvanassche@acm.org/
>
> Thanks,
>
> Bart.
