Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796971970;
	b=eomr+hVFYPaNQ/skUOcw/w1DRVI7V6oEEESnuntwPsRWR6p5QjmKm4eq7O4pDIqnXb8p
	 xhdByGpZq/8G9oFTgG1fxRY7d64qiOVcCwaMemDMDk+D+nu5cwEIsTC9DJcp4Wuo6sWAS
	 vbuMeavimPHXpNUs33laFbTQlUdigbmqGQmFd6gyhzUdlcFKEY0LV0s/uLBpGwlGKxrk0
	 Zi36PURDki8Xr2UkGfWJ1bRppBW5XV81sfHS1g6KjI6vteQuP00feaF/bXcKPloM3cggx
	 j6ax9aPNYamLBn5mvigc9xeG1akNtBuNgbAw836OLQ13KlQ/aqkqev6jap38ewJHolw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971970;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=HBfxKyCjlqMBhgavACwafXwePRnrBX/NL4bGKbD4Fsk=;
	b=ENGAzHKkBIHgpyuP/8yf1UsHl6HWe+q2unIYiJFkKqb8KvBAlHHJhrOIK0CP/uOn9KiQ
	 6CyVdcXUgGGu18JEsQhrdr23eJT3Fztmd0WM2QkQRXkLmL1w/EXMiX97QlRHqzAfckWAn
	 VPcy8QwWJWWnD4WnwHJQYCzVzQWcs1MxCfa+Xc3YUXsrjiMHthvLWLuoc5e5uRmuyrLdu
	 nOy+a0BnmHfPDiS6Uz4gGVt1Ye2gNGWIzvoaebF+Bt++xExDSRa9VciL2f3mYVn6AzEpH
	 UcfQtiQYiJkx3eVuFnE6tyG/ky4xfWwq4aK9LXdYPRx88cxa0v6zmVfL4GzbVYL0vkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="dXytqNs/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="j//2yxwW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AB2606A31D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 06:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3AB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dXytqNs/;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=j//2yxwW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796971969;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HBfxKyCjlqMBhgavACwafXwePRnrBX/NL4bGKbD4Fsk=;
	b=dXytqNs/NxxJD6trQAQeHeTMT2yLdXfcW4lBUt+YmXZZmItuYcSQpp6ir71J49k7PiJM5B
	uRGPjEQ04a3uaqwN3e+g+CBtqzL41enUt3iYrBAlAuYTHUlMxIXVB7caK10IoXc91pw/3k
	6JVVzTmX7RyBlUgr2BKHSTLr2j8Znfs=
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com
 [209.85.167.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-671-rAdeTI5dNGCEK9xzLUFMqA-1; Fri, 11 Dec 2026 06:52:46 +0000
X-MC-Unique: rAdeTI5dNGCEK9xzLUFMqA-1
X-Mimecast-MFC-AGG-ID: rAdeTI5dNGCEK9xzLUFMqA_1796971966
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4ab4f652f9bso657272b6e.0
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 22:52:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796971966; cv=none;
        d=google.com; s=arc-20260327;
        b=Irxksz+NrJMFMXjTPZ6wTsDGgFnbn/UfiIxkaX3rkj55CnkXc4ESUwTFCu8VgIgb+M
         13jAygMexHBEjJUM1KBacjeKIX4EI90BWtVkCT8UOBpd9KtYBzpk01XTidSv9U6TeU4P
         bwLryp7dVrXi7MXulkMkjJ4sxaWOyZpm/kwlorS1i551zMM4CXChCu+OS5aEwMhMpy7E
         PbHpZDqnb1yHPalZN1YiFuOO3/GsupiBHhJoS4ojeZU4UHZMrEaiBmznYWy9VZ9A7N1C
         VIYh+MsVVnJzHfEnOm4iE8H01HtvPAfQKYxcE8EZzbkSKJCATGnO/w1c0FA51+WMOkBE
         R5FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HBfxKyCjlqMBhgavACwafXwePRnrBX/NL4bGKbD4Fsk=;
        fh=LDirSc22BPTzCk/KMYWhvVfidwKYCqQxwxVjx+0GWlU=;
        b=UGo8sa1/9GFzyhYcR5Pk4tY988oGo4XcsYM9FMmwqH7L1QBuI1E+SSqdruZB3UXBIg
         rj39qI8pNmEQDNoeLACclcaONAGRnOzPA+Woz5BSgfEFDgox/X/BITby9adYmuIRagof
         wQbSzPWw/dXyqn8T2HSl8l51ZHdeOxErE37udsrVPyqSefpEAHUvp4ZTlXoE82d356VW
         lhumY5GtUgBV+3L9gn4g9hwTAMl7yjG5262HF9eJcifxGxrf6DAEf5pLHA5Hj2bGfiRg
         oyTbIurh1p9aZcbbf+6tIbFDfnLGQ8uxuZnmC8+96gfkeV3oZwApHjQON0Qaiijk+P+O
         ln8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796971966; x=1797576766; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HBfxKyCjlqMBhgavACwafXwePRnrBX/NL4bGKbD4Fsk=;
        b=j//2yxwWi4Bs/Wg/b3A2SwrARolH0HyuF5PnRE36QCuZlbO/DHAR2bXQKhktYqsUjX
         1YdHh2fLjIiCRHU9qlHddNkiAADONFEV7NwlXyZvxhZHpUBZRojklNXNZ97AyNSknxAX
         xkMXOfXqP9j3p8TZ57t4aGMitY1vMzmNp4qUYN1ztFkVDg0M01xqRkNG/px0PchzVROb
         WQByoxJk8CAwxUu6GZ3YlxOuCNQi5whk4UFN2YhJ7NPUNf3OPQrbVRUDG/BC3KoDekdr
         B5BswBWygEF8oAF0kX+4elnKlfNztnC9jafdE59ZuKAlZsiyYPyNBfBYMOskuN4VNeMa
         gOzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971966; x=1797576766;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBfxKyCjlqMBhgavACwafXwePRnrBX/NL4bGKbD4Fsk=;
        b=A5FpjJ1s2NEkac+NKfGLBigeq1Mq6adXP4T50bS1Sj8g9Mm+t3RuINY5MtJIh64MZk
         EiwPu+1jR65milOLcF+lEIELByuzqrxZsxURl86u4Ba0kwfbTSTS8dEszTKilKRZrmfO
         44hvtR6kmbgcaKg5NuHlSH10jDfZkdJU+OTq5M/o7pDwn7RmyVZ2lGvLhkyuN9UlkHR/
         VbN8ge/U6QCqOLrcsjyCJ9lhJesnJeHVnYaqvkutZqwXdVldgkSz4mJHXkPtxv3PjAGA
         rj3tB2Oc55vOyZnsql9/pfKTMDkj0N+G7k89yTzUT8QgOzwWSuXq81KwiEunlb2fa2iP
         NjGw==
X-Forwarded-Encrypted: i=1; AL+hErGa6jYwU0o9lEJkio3IHr6WOOkY0j0BpXrWFoS/LB4iZOlKlz+yfMpgCe65VmFReZtHNeHV9rGu6d6YBw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+vztfQu0F4Dep43e84txwwo3wQNcJZbWWUNdbDPkMudX0L9a3X
	GdZVbyfJK3+XpK59nl90fh3McMPhYakTLz3TFwKHOVG4dkHGE7UFysqsmr3nc0EqIUTMOO8Jdlc
	fUqZUaJikSAyX9g4CeTmOK7ty+DW0jB4Rsy2DtAQfLW5CHvOSvdQe6oUMfa6u7Sm/1NKIoeARGH
	2qcykU9s8rd5IHVjjCUBg7wZcQeclHvAqdKWcOIhY=
X-Gm-Gg: AZFdTZfzO5sg7qDTeiqI6jrh+zMaRXwT9RLxzrripEHvbF56Qm9/N1qcPZ/lJcKtBBH
	4X51khEsdide3fpbnOPaM1ykQizmNs/6WCL/P4lrpaVyX5XO9YEGUx1cC6aczBg2rThQE38mGoO
	CzBX5joF9yiD/gBI520KbdhqMgMQ6JaHKlMSiEBgPbrdfJnL6wjn50CJ5ZO5rMVSUQnYT0cVXYP
	3P4aw5U8xo7p0GY
X-Received: by 2002:a05:6808:6717:b0:573:4ad5:7e4d with SMTP id 5614622812f47-57fc6321094mr1806733b6e.35.1796971965748;
        Thu, 10 Dec 2026 22:52:45 -0800 (PST)
X-Received: by 2002:a05:6808:6717:b0:573:4ad5:7e4d with SMTP id
 5614622812f47-57fc6321094mr1806723b6e.35.1796971965370; Thu, 10 Dec 2026
 22:52:45 -0800 (PST)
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
 <ad36d8e4-27af-4c6a-b3af-984118434797@wdc.com> <CAELaAXwH8-gn+nuD96gDSeKZMgKZjX22Q-hVywXbQL8si6S1Pw@mail.gmail.com>
 <6c33dae1-2f63-4583-b322-bc4c4139e25c@kernel.org>
In-Reply-To: <6c33dae1-2f63-4583-b322-bc4c4139e25c@kernel.org>
From: Alberto Faria <afaria@redhat.com>
Date: Fri, 11 Dec 2026 06:52:09 +0000
X-Gm-Features: Aa3M54pEVOoyxXrZof9GfBwMhH3zS4UOYrXzh2AxfZixL1YiLqUWJ5roZ4VjbpQ
Message-ID: <CAELaAXwVLR98E=YrpBpcgcyhb3-PGw6V7zrkJnf98sztHLR6fQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] virtio_blk: add fua write support
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>, linux-block@vger.kernel.org, 
	virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jens Axboe <axboe@kernel.dk>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Wang <jasowangio@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 10:03=E2=80=AFPM Damien Le Moal <dlemoal@kernel.org=
> wrote:
> On 11/25/26 18:16, Alberto Faria wrote:
> > On Wed, Nov 25, 2026 at 9:07=E2=80=AFAM Johannes Thumshirn
> > <johannes.thumshirn@wdc.com> wrote:
> >> On 11/25/26 9:39 AM, Alberto Faria wrote:
> >>> +     /*
> >>> +      * Do not advertise FUA when the device is zoned, since we
> >>> +      * would not be able to handle it on REQ_OP_ZONE_APPEND.
> >>> +      */
> >>> +     if (virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS) &&
> >>> +         virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA) &&
> >>> +         !(lim.features & BLK_FEAT_ZONED))
> >>> +             lim.features |=3D BLK_FEAT_FUA;
> >>> +
> >>
> >> Can you elaborate why?
> >
> > The virtio spec currently only defines FUA for OUT requests, so there
> > would be no way to pass on the REQ_FUA to the device on a zone append.
>
> Still very confused. What does OUT requests mean ? Is it the data transfe=
r
> direction (device to host)? If yes and an OUT request indicates a "read",=
 then
> why single out zone append? Why not all write commands?

I meant VIRTIO_BLK_T_OUT reqs as defined in the virtio spec, i.e.
regular writes. I'll improve the comment.

Thanks,
Alberto

> If on the other hand this flags indicates that the command cdb is one way=
 only
> and cannot return data (e.g. the written location that zone append return=
s),
> then OK, I understand. But the comment should clarify that.
>
> --
> Damien Le Moal
> Western Digital Research
>
