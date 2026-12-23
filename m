Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798048074;
	b=d/i6eSz2UullWWKUhpQK5uFMkq5wsKcmREfoFpAvZqb/llHG0zihlcs/jDl9ubwazhz6
	 dFO3gF6+9ea7xTQOYJcsY4vLz7qLAPuJ2kK2gGnkSOLS4uy4fOSPSy+xkNEB9GRPtfgtt
	 7z6fBRh8vJVP/rF+wmiS2fj/VHceKbMmEZy2AUr6zOwHTDgkCGR/SzY9yoiAK4Agc5ti8
	 Owg718dsaFd8QjF2XOl9/sigOBubDYA+YnPdR4BRCT+lorjv5CY1Wu+xsojXXNLtaq/bb
	 hDlWj5UQt7NsjheCx1nGIexf77IRGuZGQjqvzc0QDu0NyoW8OITjHmrJp9WXU7axn3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0sOV72f/31XPhxAV9tT6P6by0CfRUeCDvBeJeFP61hY=;
	b=g00YL8splhFbsXEPPYb04uVTRmQhpnIe3r/RRh15QyodQ+91S+mbG3rDM5ANIxjSqP4J
	 Sg5ql03JdUuH35rF0BUIzjFAghZzsStiQEt8yZrz64ve5B8amd2wjcp6HpP2wXlZ0H9AM
	 nn771/eSP/Y94qmQYMJmWMF1UFiMGwtT5q/TCzAuVYHj0EuPXPWbBsc8RdsfBhV0GzqTt
	 l1enflsGXNjqmhU6uXpzB+Q3C7sjAJSbT4/sT3kc8YxSypo4nQI7WDdZDF2VyM9yRJLg3
	 8LuQ+FMljmncK8AwLaKkyvG8KZTlIaejV0OSAs0D42Tk5MiW1y9Oe9WDU/zEpBhX+0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=C3ObXthM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B28606A31F
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 17:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=C3ObXthM
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71c5c2109c1so35159eaf.1
        for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 09:47:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798048072; cv=none;
        d=google.com; s=arc-20260327;
        b=XIlaGVQPCfSu99JOk0Y42dX0HUqzbn4XUYwkjI67VvipJpbzR09bGaKYfX8DNxjBw9
         AvHoAdNGm9/TJptLhACNzTZopBksGvNWiF1XK2c4jjx3PidTsy8J/8DSD101zbu5V3sB
         aSjI+HO0/m5hTYCJvN6fO1FRnDXfXrbUjiBgaiQUa74qdprxgmokWZQY21/xXmGc/CbW
         TuYYwJ+YZSsnvy5x+YEgLkBpDbdWH7Iajb10bsHvYPV3Iq+1USrFyltU4J18u7CpNuLR
         VZEBDQRSU+v7reFbKYIfUrKlDxH6gKGT9/dS8pyHj8ru1wDdwdP1xNNVJL7OWHJySu15
         +gfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0sOV72f/31XPhxAV9tT6P6by0CfRUeCDvBeJeFP61hY=;
        fh=dZzhNRykoDTLT6H9MLQEAyiSSd25f0ZgKgTId3XYHrg=;
        b=X481HZTC9oEwsyAyE6sxB/XrQ+n+MuXXtPRml1LQOfFYUEqcR5l9sunOqzt1HnHhsY
         hXV5+aOHB39cnLflnG0mOc0weZHze6/JTfWiWmyQiB29MbsmBTTs7MWERPWpqc2V1HHf
         R/AvSVoyYMRqe9M1g2vU3B3Z6icgZWSS8M9Auc5tcgwN3mDqXDHR5yjgE5WPgEh0Y4X/
         jr6nMMIVyT3X8zgoFAzWCiJaFWopt23yXNTPOZ/A0dxojPMUI6KQRF2tPjbr95jJqwW1
         fTsN3r1pB11n2rwpkhr2LirvPrTdkvjrcTVnXjSTRBI47vP5FlSg2MnsdkQzmwYwOFMZ
         zYnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798048072; x=1798652872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0sOV72f/31XPhxAV9tT6P6by0CfRUeCDvBeJeFP61hY=;
        b=C3ObXthMzEHwP42flGhpBqBj5IR3h/ng6lD1Jj6yx/rrN9fLzEUTiHSyIaXOq8+M4Z
         5kUtSdqE8LNBZ05elpcGk68Hp6XqcBHH+gyxTbkBTKB3Owzzsn0raB6WFjF4EOFV0mAf
         LO3spK8CZSP0PHSSlRDvLQ0Os55tIqWLPqrgfgOsnwzLzSqywg01pH9cewgsEfBtTht7
         vjwULw9F4Wsk7jA0zDzmQcWdOoEvVcLEKMSh05+A1cOh4xjTT6c8BvdbmdhZZRwZ4a0J
         96vQyk8GXdiV5wn3KJD/04F5M/HfEPnQI1uTxL2WXRu65omIXjqscCNVOBaGQc5deI9O
         10bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048072; x=1798652872;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sOV72f/31XPhxAV9tT6P6by0CfRUeCDvBeJeFP61hY=;
        b=ejZ1wMg2uwJ3gO0AOzztmEVaqar0K/8WU/QmN1AU1m5hn1KZ/uloJdCkutseK1Swrv
         meI2d86joB4TNoiGvaR9W1vFqUHg3GRYJoJsw01iXB53Aan43FCK+oR4DgVM84rQNP/g
         ofSe9O0AmUqPAjCQ9hIB4ueSUNyVKciuR0oVZeVasKDXMeRdtivm4ZJJ+oumY0r+vVEB
         3Ek0tTHTag0luNauf+5pzmwPt4Xo4YHST+VY4khE+YiULGMaBk04tPzue/Z8V/823Xoi
         nYPneE2QMWdFAKT8CvhJvP3/VK/FjsKjQ6eL+yk/3HQ693h97bk15I2rTZ0A+eFt7PGr
         UTQQ==
X-Forwarded-Encrypted: i=1; AL+hErH1jaaCsfZfp9wDrFUgvxapgxNsEB3ZsdQtiMqFHsOXxcM/8P0xS7GvGWUc13yZ/B62vo8S94rSjxfLHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGTIKrRTGjdBVITjeXMk4tSyaj0sB+3eHrnQsoQkxxGM6FMijQd
	beaAwTe6HTJWmx1HszmKE3sdZSv36NWIufn62g5P7023W9IJ5ESWLDGN9mWThROwNCaJvYVdGm+
	wrBUzLx3lI3mf8h0kHRMgnjz2r5lOMGE5/oT/uFn/JA==
X-Gm-Gg: AZFdTZevWRWlFLPVXzU+HwQLLLWNJ0+ajYbgLajunDkrvBcRl35gIf8Ea7stl10+oxH
	BZuo34DOZuLcsh+bNhyeFY/dklzbbHfeTcWv2wJX5/kfz4lKVU+5HdtZlrS/II5ZJQGPvyvMnyE
	+xc5Hbmc8GwNkzlceJnRbZ3qOOOzGp7JljL8hkFIPUWEjcb/KnwVXdQlKy/N6VrBQxL6H8RPi9a
	/TOD1WqBGYkwmdHh/TL2bMQbd5rxdgzkMSaEh5V+kGP/tMmwPt8yChl9G70FC5o8jcDQ3mZr1Yp
	TZ6o8N8eno+yKneNrgMCfXwM1U1xj/dO6iwSgVf7nO+n9ZkUO3bY+RKu7esJ4v6nctwGtkwWt+r
	wyFXVBvJsGEBbI0bZKh8dhDpzSMc+/GQSM/XRVNxFaKtkYAUZWEtxhsYpug==
X-Received: by 2002:a05:6820:a284:10b0:71a:ef18:ef3 with SMTP id
 006d021491bc7-73ab46a8bbamr5386675eaf.0.1798048071838; Wed, 23 Dec 2026
 09:47:51 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121042743.1139584-1-csander@purestorage.com>
In-Reply-To: <20261121042743.1139584-1-csander@purestorage.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Wed, 23 Dec 2026 09:47:41 -0800
X-Gm-Features: Aa3M54qB7PoVQn300uL5jJgXE5POHhoCiH_0atxNZ4gh0wZrNRVzqW1zEDdAtMo
Message-ID: <CADUfDZqBdrpOzL5rqx5G6Bj86-Ssm3XNSkwY85zfVJg7_sqpiQ@mail.gmail.com>
Subject: Re: [PATCH v2] block/t10-pi: deduplicate blk_reftag_remap_{prepare,complete}()
To: Jens Axboe <axboe@kernel.dk>
Cc: Christoph Hellwig <hch@infradead.org>, Keith Busch <kbusch@kernel.org>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jens,
Christoph has reviewed this patch. Do you think it's ready to merge?

Thanks,
Caleb

On Fri, Nov 20, 2026 at 8:27=E2=80=AFPM Caleb Sander Mateos
<csander@purestorage.com> wrote:
>
> blk_set_{t10,ext}_map_ref() and blk_set_{t10,ext}_unmap_ref() are
> identical except that one updates the PI ref tag from virt to ref_tag
> and the other does the opposite. And since blk_reftag_remap_prepare()
> and blk_reftag_remap_complete() just dispatch to the corresponding
> map/unmap functions based on the PI tuple format, they too are identical
> except for the ref tag update direction.
>
> Combine blk_set_{t10,ext}_{un,}map_ref() into new functions
> blk_remap_{t10,ext}_ref() taking arguments "from" and "to". Also combine
> blk_reftag_remap_prepare() and blk_reftag_remap_complete() into
> a new function blk_tuple_remap(). In __blk_reftag_remap(), use the
> value of prep to select which value to pass as "from" and "to" to
> blk_tuple_remap().
>
> blk_set_ext_unmap_ref()'s check to skip setting already correct ref tags
> also had an extra lower_48_bits() that blk_set_ext_map_ref() lacked.
> Either approach is correct since the check is purely an optimization.
> blk_set_ext_unmap_ref()'s tighter condition would skip more redundant
> put_unaligned_be48() calls on a theoretical block device with more than
> 2 ** 48 integrity intervals. So keep that tighter check in the combined
> blk_remap_ext_ref().
>
> Signed-off-by: Caleb Sander Mateos <csander@purestorage.com>
> ---
> v2:
> - Avoid ternaries to compute from and to (Christoph)
> - Rename blk_reftag_remap() to blk_tuple_remap() (Christoph)
> - Rename blk_set_{t10,ext}_remap_ref() to blk_remap_{t10,ext}_ref()
>
> v1: https://lore.kernel.org/linux-block/20261120064806.752251-1-csander@p=
urestorage.com/
>
>  block/t10-pi.c | 73 ++++++++++++++------------------------------------
>  1 file changed, 20 insertions(+), 53 deletions(-)
>
> diff --git a/block/t10-pi.c b/block/t10-pi.c
> index a19b4e102a83..06d4eaa6d292 100644
> --- a/block/t10-pi.c
> +++ b/block/t10-pi.c
> @@ -434,73 +434,36 @@ static void blk_tuple_remap_end(union pi_tuple *tup=
le, void *ptuple,
>         }
>
>         bvec_iter_advance(bip->bip_vec, iter, len);
>  }
>
> -static void blk_set_ext_unmap_ref(struct crc64_pi_tuple *pi, u64 virt,
> -                                 u64 ref_tag)
> +static void blk_remap_ext_ref(struct crc64_pi_tuple *pi, u64 from, u64 t=
o)
>  {
>         u64 ref =3D get_unaligned_be48(&pi->ref_tag);
>
> -       if (ref =3D=3D lower_48_bits(ref_tag) && ref !=3D lower_48_bits(v=
irt))
> -               put_unaligned_be48(virt, pi->ref_tag);
> +       if (ref =3D=3D lower_48_bits(from) && ref !=3D lower_48_bits(to))
> +               put_unaligned_be48(to, pi->ref_tag);
>  }
>
> -static void blk_set_t10_unmap_ref(struct t10_pi_tuple *pi, u32 virt,
> -                                 u32 ref_tag)
> +static void blk_remap_t10_ref(struct t10_pi_tuple *pi, u32 from, u32 to)
>  {
>         u32 ref =3D get_unaligned_be32(&pi->ref_tag);
>
> -       if (ref =3D=3D ref_tag && ref !=3D virt)
> -               put_unaligned_be32(virt, &pi->ref_tag);
> +       if (ref =3D=3D from && ref !=3D to)
> +               put_unaligned_be32(to, &pi->ref_tag);
>  }
>
> -static void blk_reftag_remap_complete(struct blk_integrity *bi,
> -                                     union pi_tuple *tuple, u64 virt, u6=
4 ref)
> +static void blk_tuple_remap(struct blk_integrity *bi, union pi_tuple *tu=
ple,
> +                           u64 from, u64 to)
>  {
>         switch (bi->csum_type) {
>         case BLK_INTEGRITY_CSUM_CRC64:
> -               blk_set_ext_unmap_ref(&tuple->crc64_pi, virt, ref);
> +               blk_remap_ext_ref(&tuple->crc64_pi, from, to);
>                 break;
>         case BLK_INTEGRITY_CSUM_CRC:
>         case BLK_INTEGRITY_CSUM_IP:
> -               blk_set_t10_unmap_ref(&tuple->t10_pi, virt, ref);
> -               break;
> -       default:
> -               WARN_ON_ONCE(1);
> -               break;
> -       }
> -}
> -
> -static void blk_set_ext_map_ref(struct crc64_pi_tuple *pi, u64 virt,
> -                               u64 ref_tag)
> -{
> -       u64 ref =3D get_unaligned_be48(&pi->ref_tag);
> -
> -       if (ref =3D=3D lower_48_bits(virt) && ref !=3D ref_tag)
> -               put_unaligned_be48(ref_tag, pi->ref_tag);
> -}
> -
> -static void blk_set_t10_map_ref(struct t10_pi_tuple *pi, u32 virt, u32 r=
ef_tag)
> -{
> -       u32 ref =3D get_unaligned_be32(&pi->ref_tag);
> -
> -       if (ref =3D=3D virt && ref !=3D ref_tag)
> -               put_unaligned_be32(ref_tag, &pi->ref_tag);
> -}
> -
> -static void blk_reftag_remap_prepare(struct blk_integrity *bi,
> -                                    union pi_tuple *tuple,
> -                                    u64 virt, u64 ref)
> -{
> -       switch (bi->csum_type) {
> -       case BLK_INTEGRITY_CSUM_CRC64:
> -               blk_set_ext_map_ref(&tuple->crc64_pi, virt, ref);
> -               break;
> -       case BLK_INTEGRITY_CSUM_CRC:
> -       case BLK_INTEGRITY_CSUM_IP:
> -               blk_set_t10_map_ref(&tuple->t10_pi, virt, ref);
> +               blk_remap_t10_ref(&tuple->t10_pi, from, to);
>                 break;
>         default:
>                 WARN_ON_ONCE(1);
>                 break;
>         }
> @@ -519,17 +482,21 @@ static void __blk_reftag_remap(struct bio *bio, str=
uct blk_integrity *bi,
>                 *ref +=3D bio->bi_iter.bi_size >> bi->interval_exp;
>                 return;
>         }
>
>         while (iter.bi_size && *intervals) {
> -               ptuple =3D blk_tuple_remap_begin(&tuple, bi, bip, &iter);
> -
> -               if (prep)
> -                       blk_reftag_remap_prepare(bi, ptuple, virt, *ref);
> -               else
> -                       blk_reftag_remap_complete(bi, ptuple, virt, *ref)=
;
> +               u64 from, to;
>
> +               ptuple =3D blk_tuple_remap_begin(&tuple, bi, bip, &iter);
> +               if (prep) {
> +                       from =3D virt;
> +                       to =3D *ref;
> +               } else {
> +                       from =3D *ref;
> +                       to =3D virt;
> +               }
> +               blk_tuple_remap(bi, ptuple, from, to);
>                 blk_tuple_remap_end(&tuple, ptuple, bi, bip, &iter);
>                 (*intervals)--;
>                 (*ref)++;
>                 virt++;
>         }
>
> base-commit: 6e6d4b23e92742a9f56008beb35c20ed4902611b
> --
> 2.56.1
>
