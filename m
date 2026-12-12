Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797049069;
	b=HD7/27BhlerhKtmqOs/8xuAc9Wy9nXH/RAk4mA06xYlxuoKTnFT5+yFW+Px35oXgtqPq
	 VYU55gwE+VpbmWpYX/lQUMKbhf8HUqd3lvQ5FcJ3cNTWQtf1TLk7irYVy+6FATP47BTew
	 FXW0np4WsHXooq8ALOEIeYRhFj2sF6qqkP/DDsEsgKhzV6geEfg0D7Hhl9RJSlkjc/ko3
	 PGIu1ZKgnN+6y8WH3k5EOIXQsfOBUHS8JQsLgqT3u6Kn1MJi5xWFuA+Zgbd/89R5bJOka
	 6EZTEhmIL+FbkqknYRQgmnBQFfm3DewwD/OnYeFflcWjlOl1X4Eoj7INyyZucGP12wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jiKu1cVxwe8wYykVYVwN1rmNzKLIy02Ve2EdN1+OhVY=;
	b=0oe1szfNrerbmzrMqSPeS7eNYG9zJP5/jQ21Fp4mgHJws/KEo6aAifz6wCo7B1EkSmvo
	 ZVCvpPC77841GUuf0sMDW2rXJx/ACVF3DrEpgggqpLPprLcFnMaUEuZgRvt9WE6DmWnUy
	 UvyYCuG5Hbu1vB/8eEvJ6AxkSaThYd8mkMETnNwsi/o3TIzx0mPHwr17tKzwsmNXNRh9e
	 P2vM+TyT+0yDNosd7ov4z+uSatOPKsVvjm+Z+RhW5UqIbsXa2BRKO9O2GBi4nDqGnyM0d
	 OJ9s/oZz9mTbYVUEhdlyZdtfbmxGZQLjufG8+lgMGfb20N+6q2ejvbWqcqTj6++2+ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=UOtpmyDO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8F6606A327
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 04:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8F6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=UOtpmyDO
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86320a60314so298812a34.2
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 20:17:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797049067; cv=none;
        d=google.com; s=arc-20260327;
        b=AvbdaFI1vg3q6iCnpceCKpn3iaKIg6b+VWKIx0A+RJRVg1kpIa7IxOhWiPxj624inD
         T8CScssoI4UgpwEeekPUsXRYj0KjKDfErdiHph48jPdPDP6VGoYbfmRxnUwFAzKtCfXi
         MB9LcIymBGwB9+sNOY0V1YcM4JGZD7YwVngpodVsVoGhSNs/cDuSJiVQ1bSZ0DZzzo4o
         Okcgf8PWoOoB8VTtdtBK7+phdf69BbkeIHWSJc1kdtMv0kk3Uw8WEaQrzJtLuWHBp9qX
         4a5ucEbge5GcPIj6fwsrAZfVji9+Cg7LaTtjoY0AznSmjSJ5nVWVsqdLFbLzfLo53uqn
         m6fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jiKu1cVxwe8wYykVYVwN1rmNzKLIy02Ve2EdN1+OhVY=;
        fh=wv0NvI9y+bc+yrFoEgTwIUxJtKhkPb9rTi1j+zIseo4=;
        b=hJxyZgQQwpwWMgAEkWUwagv4D4IQDvCYse27+kdbx/uy8S8gk3wNmfUCEwlH1eCRBo
         PqltPoiloKWdhGovkU+yf6PKQqdCtGzIsJFeRhGAVWDtvsjngeUPzjAt/4fm5UeB7z/4
         BzfRxmd5woR4zWDTLN3ll+7ZVh7gnEzN70DrTzDTgFIjknegQC97yJJ9mCcsUZiVP7dH
         tm/Q8FA+LrFRLvX6VEyO/2LVt5GxNwjDHmC+l5Ng4WhJn2w6vWXdT9XETj9gURf5cpe4
         fdEzsJfgzrBc3Ck2b1ytMnjSkjOOBWnUoexoTApfbKWizmKzWe0rGH4lFFoG3atSRWmy
         DeJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797049067; x=1797653867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jiKu1cVxwe8wYykVYVwN1rmNzKLIy02Ve2EdN1+OhVY=;
        b=UOtpmyDOlvJTbQT14pnKMwTOHHx7Y0e19bEHh7sZef6BG5vQnfPQvmMCuQNs3GLu6n
         7lA4d5ajpSUA2V/oLJj/Tau1oGmp9iBLhdYBndsy6utV0H5eQFDvaieFXAjeIralRPlQ
         lA7aPO8l9rFozrXbXZ/6+VzjU3f9px+Cn/i0CUf7fzEJGYUH3NoI5sDXEGnkrI2534e8
         qlRUmBuSzIrEDEJcsGWcvrYZvDaf4f7VwvKplxDJsmR3c8UZVbO0KbYXGN7BJDLay/1m
         j/cVNWAffUiU0cnJ90hZbCg077uBxAmXtlT6ydIg2nVdFPF2QXF92/D/kOrb7fVQv9su
         +Zuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049067; x=1797653867;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jiKu1cVxwe8wYykVYVwN1rmNzKLIy02Ve2EdN1+OhVY=;
        b=ae+UpInqxGMNQ79vamk35DbL46GfRgIgirIC0ZWugXils/2AT3Ys/zDv+7hgsCB768
         BjRvOQqjYqbAPobNTRWTHxiNSE5836Nzqp9parG1TDLpxJAv6AKTymAfFg7zQ7lGqwIF
         xvB81ukC8vk1SNQAbyCvJLAzy7hAgkkz30FPgZjqhc/w9MNzwDQS8mo6JmgsLJpJUvh4
         hEwo6/jAisbgVHqVSMAH+MDdV/4UFt7ToCXg3Gff3Y7c5yrcACqCNDfssAzlXvwUuZF0
         uW11wwNEqLXJBKRZsdVA4CIbMy+JABHFCrJzpGScF2gtGJcE5Ac5FrSW29NES1Uh2MjZ
         ttfQ==
X-Forwarded-Encrypted: i=1; AL+hErGBMdjOnlBCQteJHXJl9wtJ5zT1MMGUc7ouPPteY+Pky6a4VjD5vDA7jjsqkMnP+gHhV8NsDmdmUo0Vfg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVAxPtpcJp/pY7o1iP2QUd7RvGJ+dYv6uvvLUUeLKMXOIPRa9b
	DiP2iMro0pzkQ9n61n+AkvIfoaIDeSfIh4fTpaiaK0dUvgBAz8W2hnLrNmxEA9D8iNHyRJgvH96
	tgP4IHm/XUNdcKsdoYSF6f+sSApWf31p0f0r7saD7OA==
X-Gm-Gg: AZFdTZcoROog2IcvJbC+qYqmQpu+S7EhlnxHwTOtBMAMjQXJp1KmO+iItrq/TyoDsEi
	9iRWXUcqI1GAW8coZ+B30g0Eg6el9z9pg3fHTjtWjdxxh3Lbz88ebftstZimCtCB1GjyggKDfzF
	E6M/bVMSK+4sc/M27FhoNMLuGIBtVSdQX6EqOUsiTrzTQtdHay6EnmnRYgyJu1Cdh23apLEHI05
	U35tyR+nrkPLp8f7W2+WhvPDG4+7vAspv03EvHxvWOHZ6d9SI/vZ6cLJvCRWd3dHEsQyDpT40aC
	sJgCT95PHwdThdB6sACv3bPyTJJcivFV+t9myMwKBn1rg8rrGjCmUVBhWfuy16fyqHbmNXeCfN3
	NslgVZ6L5dv1xNa+oGAQYsb3q03rR+em/nEHV/g==
X-Received: by 2002:a05:687c:43c1:20b0:441:21b4:c9ee with SMTP id
 586e51a60fabf-4fda3caf41fmr1403658fac.1.1797049066918; Fri, 11 Dec 2026
 20:17:46 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-update-hw-nodes-arg-v2-1-e07646834b0c@kernel.org>
In-Reply-To: <20261210-update-hw-nodes-arg-v2-1-e07646834b0c@kernel.org>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Fri, 11 Dec 2026 20:17:36 -0800
X-Gm-Features: Aa3M54p2Z8M2XA_Hdrb4PsEoMn1q1h9RvnAdEc3swHKh9l8rh7QNjVsykrbVvLI
Message-ID: <CADUfDZo5kdDQUQj84LVF02+v+W0Otpwhbx3emOUD6b1yAxw96g@mail.gmail.com>
Subject: Re: [PATCH v2] block: change arg type of blk_mq_update_nr_hw_queues()
 to unsigned
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bart Van Assche <bvanassche@acm.org>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:22=E2=80=AFAM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> The parameter nr_hw_queues of blk_mq_update_nr_hw_queues() is a signed
> integer, while the field nr_hw_queues of struct blk_mq_tag_set that it
> updates is unsigned. A negative number of hardware queues has no
> meaning.
>
> Change the type of the parameter to unsigned int to match the field.
> Cascade the change to the static functions
> __blk_mq_update_nr_hw_queues() and blk_mq_prealloc_tag_set_tags().
>
> This is a cleanup. It does not change behavior for any practical use
> case. The result is the same for all values up to INT_MAX, and a
> hardware queue count above that is not realistic.
>
> This change is motivated by upcoming changes additions to the Rust block
> layer API. Rust has no implicit conversion between integer types, so a Ru=
st
> wrapper for this function that handles the queue count as u32, the type o=
f
> the field, needs a cast or a range check when the parameter is signed. Wi=
th
> an unsigned parameter, the value is passed as is.
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> ---
> Changes in v2:
> - Retitle the patch, it is a cleanup and not a fix (Jens).
> - Reword the commit message and drop the claim that the signed type is
>   wrong (Bart, Jens).
> - State that behavior does not change for practical use cases (Bart).
> - Describe the Rust motivation in the commit message (Jens).
> - Use unsigned int and %u in the fallback path of
>   __blk_mq_update_nr_hw_queues() as well.
> - Rebase on v7.4-rc2.
> - Link to v1: https://msgid.link/20260608-update-hw-nodes-arg-v1-1-19aba4=
40b32e@kernel.org
> ---
>  block/blk-mq.c         | 17 +++++++++--------
>  include/linux/blk-mq.h |  2 +-
>  2 files changed, 10 insertions(+), 9 deletions(-)
>
> diff --git a/block/blk-mq.c b/block/blk-mq.c
> index 5ae22d556540..65835caa2922 100644
> --- a/block/blk-mq.c
> +++ b/block/blk-mq.c
> @@ -4857,10 +4857,10 @@ static void blk_mq_update_queue_map(struct blk_mq=
_tag_set *set)
>
>  static struct blk_mq_tags **blk_mq_prealloc_tag_set_tags(
>                                 struct blk_mq_tag_set *set,
> -                               int new_nr_hw_queues)
> +                               unsigned int new_nr_hw_queues)
>  {
>         struct blk_mq_tags **new_tags;
> -       int i;
> +       unsigned int i;

Pre-existing, but looks like the while (--i >=3D set->nr_hw_queues) in
the out_unwind path could underflow and loop forever if
set->nr_hw_queues =3D=3D 0? while (i > set->nr_hw_queues) { --i; /* ... */
} would seem safer.

Regardless,
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>

>
>         if (set->nr_hw_queues >=3D new_nr_hw_queues)
>                 return NULL;
> @@ -5171,12 +5171,12 @@ static int blk_mq_elv_switch_none(struct request_=
queue *q,
>  }
>
>  static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
> -                                                       int nr_hw_queues)
> +                                        unsigned int nr_hw_queues)
>  {
>         struct request_queue *q;
> -       int prev_nr_hw_queues =3D set->nr_hw_queues;
> +       unsigned int prev_nr_hw_queues =3D set->nr_hw_queues;
>         unsigned int memflags;
> -       int i;
> +       unsigned int i;
>         struct xarray elv_tbl;
>         struct blk_mq_tags **new_tags;
>         bool queues_frozen =3D false;
> @@ -5232,9 +5232,9 @@ static void __blk_mq_update_nr_hw_queues(struct blk=
_mq_tag_set *set,
>                 __blk_mq_realloc_hw_ctxs(set, q);
>
>                 if (q->nr_hw_queues !=3D set->nr_hw_queues) {
> -                       int i =3D prev_nr_hw_queues;
> +                       unsigned int i =3D prev_nr_hw_queues;
>
> -                       pr_warn("Increasing nr_hw_queues to %d fails, fal=
lback to %d\n",
> +                       pr_warn("Increasing nr_hw_queues to %u fails, fal=
lback to %u\n",
>                                         nr_hw_queues, prev_nr_hw_queues);
>                         for (; i < set->nr_hw_queues; i++)
>                                 __blk_mq_free_map_and_rqs(set, i);
> @@ -5274,7 +5274,8 @@ static void __blk_mq_update_nr_hw_queues(struct blk=
_mq_tag_set *set,
>                 __blk_mq_free_map_and_rqs(set, i);
>  }
>
> -void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set, int nr_hw_qu=
eues)
> +void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
> +                               unsigned int nr_hw_queues)
>  {
>         down_write(&set->update_nr_hwq_lock);
>         mutex_lock(&set->tag_list_lock);
> diff --git a/include/linux/blk-mq.h b/include/linux/blk-mq.h
> index 1a2f8d48adc4..57b113e9da43 100644
> --- a/include/linux/blk-mq.h
> +++ b/include/linux/blk-mq.h
> @@ -977,7 +977,7 @@ unsigned int blk_mq_num_online_queues(unsigned int ma=
x_queues);
>  void blk_mq_map_queues(struct blk_mq_queue_map *qmap);
>  void blk_mq_map_hw_queues(struct blk_mq_queue_map *qmap,
>                           struct device *dev, unsigned int offset);
> -void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set, int nr_hw_qu=
eues);
> +void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set, unsigned int=
 nr_hw_queues);
>
>  void blk_mq_quiesce_queue_nowait(struct request_queue *q);
>
>
> ---
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> change-id: 20260608-update-hw-nodes-arg-940ecec0380a
>
> Best regards,
> --
> Andreas Hindborg <a.hindborg@kernel.org>
>
>
>
