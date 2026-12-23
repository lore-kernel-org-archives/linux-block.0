Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035228;
	b=XzCe1HAy0eAnDysEarOYPGEX1g1/DoSVSM0FIKJMXLwRcw7pEdhZR876Y8pIDtlKbMR/
	 F7I9/gyfMlE7Y+/eww95K28eK/FX+EGhSH/9/0kTzxsls0KnhNnYsZMvVVirrOttVBzUh
	 6FZjhdx/9B8drQ0wmOXnGOaduYGRZA+ay3qWVBs8FhobDVCDx3CP7HKOJuzgNXCuIKrd+
	 MWK9uC0hBf5HfgCRErXvA10H1j0h3iUiuhVi++9z6purL0RlSJwUkCRqP1GZFr89xyg12
	 bd4lEa54Pb1BBG+YQuS+piTx5EELiPE9gKyoVLOXuVPJz9CmTKBNHVVFljD3GVJA1fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tcFoY+Qzz8G1qU6uDQhfvSvP0A/ZJXkOyoV9a4IKJ8o=;
	b=T5NzKj9GYQG2kVXAbH4UPy0DDoXqY1rJoK3h0KX5yxmV3qBV7G9ujyQKaLPhmHC2nzEx
	 isLUdj6OnYYzkYajPQOvVx57shXD/7BWSOTRm+dELlflm+OV0z6WZcQIGwwUbDnPJSIke
	 SDpnytY3ZlYKFzGaVelaR2grijEk98CZ6DnfdBwEoQeXUVVsCT7VfVvRanTFzoUlm0B7T
	 3DUHHFbZubT2j0H8ObWfpmxWYvaTbW8yICWwBTZ6SxqOeAxDIWYbVHShfKXM4l04jVWde
	 a0TfF+GQ47rzf2XfP953S+ECA/0iUbhwWg/IViJ2HlbYK+62XcyFs+SL/fev+rLX/7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ml7toxol;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA34B606A333
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 14:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA34B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ml7toxol
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso1415391a12.1
        for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 06:13:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798035226; cv=none;
        d=google.com; s=arc-20260327;
        b=hmoQko3/valf6MyOODlSEW4J80EKJnItMjwfMNm2ngIaqhvIr+f3Bud4YS2YNiCmpU
         G/7E2vj5Anb7k9Q4c7fBvqPQYao5xJLeNPW80QObsdAhWdzuGOj4O/WWia/cgR4mz/k7
         X0XISOxDgkxbW9vEreS1vH90rSkPgXj8k/cRO456damWctkwC9RtqiUHLvb0MNaAfC7J
         2kIBAca2kT88mgz5l9Z9NaFtmU1GpIHxiCNr/6e5zGHi9eq1gjzejnbPwoArrpkIJ+EU
         uqP5UJyqVvx2MO+bvavyxZsVKVBZigxbQ0XD8Vw68yGxVCLcIcItjD9qCSoZyorVcww6
         aYKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tcFoY+Qzz8G1qU6uDQhfvSvP0A/ZJXkOyoV9a4IKJ8o=;
        fh=v88qzvpNT8JvJk+Z9YkjlU2NpF/4iXGB+U/kgK271TM=;
        b=eBb1zmLd7hUVYJ8F4f2hUW39WMfrRvIvAFDHAqZpLxrO7Eew2Nu8Nu30DwURUz/eS1
         DXwq62j4PpgP1yDlz8S/pEdGMLTQDVmcUELDK5QnXCYoADxTEUEqsVpRgPMbL39Ikffx
         gTKIZ632y8Cgk3xNmd2OnzOkZLKOKNkBAaXMAEDSPbYkybF1FZw57wDBN+aQAJSeadc0
         bfGkc/HfYHkLRD5NyE+3z0g19NYqpSpMVgjCkMBO4bNErtoANOsbGDYIaAamE1qgoJVe
         4w/Yt6bqUAiC0NOAcGfwI4y89I5NrTgYoQa3/GngenOFv2/08XC9nma6H11iW63A2Ey3
         9htQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798035226; x=1798640026; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tcFoY+Qzz8G1qU6uDQhfvSvP0A/ZJXkOyoV9a4IKJ8o=;
        b=ml7toxolzThqIu1lTZLsqIC3NGqgLUSFeATe+povm+mVhIG+aOL/xO/Qvm4mNGDQp8
         QM1C2Ki5Nvtq4qv2eNCTFdTW67XPID8jwV2Meu4+b+YoYD70i0hszupCpUG3O8zdfBbJ
         QDfJL+roK4FFdQRqOnjojWV3m7IFvSc98tWd/hiHa979zMRgzzQBVhc4H04+HhM7eSPR
         g63yKPtVOodI/NxopQGFOlWB+/prgk3CxITPckvhecpxThXhPSLvuPM0Xy5yCcsfhtCx
         t8dDcu3tflWEbNNxeLLkpu4NzMP55yvs1z1kVQMQqbXE7hDZNWZ5NDHL1ltA6FNfROJv
         0zhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035226; x=1798640026;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tcFoY+Qzz8G1qU6uDQhfvSvP0A/ZJXkOyoV9a4IKJ8o=;
        b=v3p2AJWYx+k9zsm/n00HlJUL/4ONHOzmyGGZ5uAXNMdOinaPIkG+CQktASAqR28gpp
         xj7jANRQGaXOH8OZIys8nJj3FPm52Elef45z8TCj8F84jxFhpWwkstxI5A2ssx834q+G
         i/JhMuT4fQznDim/6IZad3hWzdXbtWtj7WcPXrBSKp0QJilTbTv7qEx3rZLnj9ffDaE4
         N1PndQWKpkEj5bTUKF3E0o+RDeybkOWVdyAZXBPKqfCfUPVClcTqRZjTadUyo0lzGbEt
         8zC0Mw8fINpJ27Oob31L6YBFgWN5NWu82SEcklQNxQdVhHNrQmUar7fv1iqtBfOQ2owZ
         mf8A==
X-Forwarded-Encrypted: i=1; AL+hErEVrHPkxO+Oal3/8egqOQKJpmyTKB+Tfea1OResh1mFctHok5lVw/K1d9kKevpGC/9kLgkYkbtvyLY1FA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJErSBlPk5huVkM7hVVXcQTlb+0gADFtlFVCACV+Hs24Opj/Cb
	El8U4tU6vXf9CsXcxO64plmXQ0rDpk9+miKV3aI/U7C6ERdCkUpDci8ZIM3YXo1AAV0CrwrwmFk
	YUJtPTiZllsZOqhoG5CV/kg6NkA369qvBDVB6IGOg2Q==
X-Gm-Gg: AZFdTZd+DaL5yRaKMmHP8hE1ebiePs/kYcnyGbKmgyY2o+8JWBeGcoTssznV1xoekOp
	IiTlQSdKGi5yyj6/+pl5+5f5Iti8KpnDgD+bNeseB9IwODZQGfgIhB4xa3OcgKSalV9erKAYZrZ
	cnx/J+o9+yrXTabAs//MLy5LtZpGaJm4I295tKrLNudLOERq+o2Cz3psesFwPnh3VsohFbmENyh
	71dSamSnIdsJOw9L0fi8JCg5i8cYSQcC87y0hcEeTG729j7Ns8xqri3vdYme1kQEdi77TXvzNp2
	NiEd3At654reuMQz6MYcfz2oHtx0jZjpqS0facEfJVFdi2Xbdh6dvFcdd4RD2nLsAnDx4JtMDr/
	zA00nji7Qwl7aS7dmYxvNbVePS1YS4/q5rxjhm+LAB3vpAI3dYd7ZlN63YevtcQQQwrBFDJ9IKz
	qa2ZIQ/X/CdGALYetrX6F9xhpFbRB8IVzZnAYYDMLQ
X-Received: by 2002:a05:6402:c54b:b0:6c5:4786:5794 with SMTP id
 4fb4d7f45d1cf-6d2fef25aaemr2348990a12.11.1798035225949; Wed, 23 Dec 2026
 06:13:45 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220-kbug-l3346-v1-1-fc81d0684e8c@gmail.com>
In-Reply-To: <20261220-kbug-l3346-v1-1-fc81d0684e8c@gmail.com>
From: Philipp Reisner <philipp.reisner@linbit.com>
Date: Wed, 23 Dec 2026 15:13:34 +0100
X-Gm-Features: Aa3M54odzDwFigq9kIDXh4YOZYXtnn_sGatE1CER6V8NES-Mp5CWurKt1pYCnWI
Message-ID: <CADGDV=X6K5v17BwZ3BFJA-Nmif406bnFCEFyMJQchRq6M24=NQ@mail.gmail.com>
Subject: Re: [PATCH] drbd: Free unused csums/verify tfm in drbd_adm_net_opts()
To: zzjas98@gmail.com
Cc: lars.ellenberg@linbit.com, christoph.boehmwalder@linbit.com, 
	axboe@kernel.dk, drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Zijie,

Applied to the out-of-tree module, thanks. It is commit 4f43aa8d6405 on
drbd-9.2 and will reach master with the next merge from there. It will be
part of 9.2.22 and 9.3.6.

https://github.com/LINBIT/drbd/commit/4f43aa8d6405

Best regards,
Philipp


On Sun, Dec 20, 2026 at 11:37=E2=80=AFPM Zijie Zhao via B4 Relay
<devnull+zzjas98.gmail.com@kernel.org> wrote:
>
> From: Zijie Zhao <zzjas98@gmail.com>
>
> A net-options update can allocate a new csums or verify transform that
> it then does not install because a resync or online verify is running.
> The success path does not free that transform, so it is leaked. Free it.
>
> Found by a static analysis tool.
>
> Fixes: 0fd0ea064c30 ("drbd: Consider all crypto options in connect and in=
 net-options")
> Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
>
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=3D1):
>   drivers/block/drbd/drbd_nl.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/block/drbd/drbd_nl.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
> index a1db06d6e0b9..97f9d013fa0f 100644
> --- a/drivers/block/drbd/drbd_nl.c
> +++ b/drivers/block/drbd/drbd_nl.c
> @@ -4632,6 +4632,9 @@ int drbd_adm_net_opts(struct drbd_adm_ctx *adm_ctx)
>                 connection->verify_tfm =3D crypto.verify_tfm;
>                 crypto.verify_tfm =3D NULL;
>         }
> +       /* Not installed while a resync or online verify is running */
> +       crypto_free_shash(crypto.csums_tfm);
> +       crypto_free_shash(crypto.verify_tfm);
>
>         crypto_free_shash(connection->integrity_tfm);
>         connection->integrity_tfm =3D crypto.integrity_tfm;
>
> ---
> base-commit: 28528f9c58dca69b99afa308e9e0f5b64693d7a2
> change-id: 20261220-kbug-l3346-8aab558fff72
>
> Best regards,
> --
> Zijie Zhao <zzjas98@gmail.com>
>
>
