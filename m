Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035147;
	b=VjSsLAY/AIEqv/8ejpLNKkL4P6yONqsFnnf8Ys7rajOVsYh6M2WGhWTcxPJVMumdk8dc
	 67U7ap8Lmiog4R9RNvj2rUs7NOvItsaM3XHD/pRYv/sY+BrLeJ/PWgV89ZyRBLcD1NjoU
	 ixtnHTtuoZcCJC0iCBfABf0Y4hRRHYv9HjVKqgTFlVBHZKTubBHQ+Fiqo446RGkarmJhJ
	 hAE7aozmWghvjwK2+GkjHGGW/AyouQRtcHEphEPNIIdrty7IJ+QF4onKxjmDdkwzywumd
	 fwOq1Cwzma9P4o5X0OWWNS8/4DIcuqgthmd88YoEIIsGbVLHgShXc5dtcix1jDzJLDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PFoR4Uiemg+3lq7c84DEBQErHjDwiRR3iggp5LUwKfg=;
	b=upDlzNEra5dztnuAO+Sa605ch9AQLTNtJYocs/4HD6FaUZm17qUsp/hGKMqSyqaHhmwM
	 GULoNNUUb/K6Nb+ztDoZyBCHwtaE2FN/Z43mRDHlfsag1zvYQ7y9A1wYlVS0RSuWAfkAI
	 fYjwoMaiP9GlQh0i4PoOrQkjNQmH13kqSuqk3bo40+E0Yw9Ps9TdNkHALPk6zstDnA3GF
	 E2RCF5IrUaPybjUnWAlZDd0tsZ31tnhFlD7qhuAjhAgE6ee+uhtffiRUOsKSCSRiZji2E
	 W2sWYAdXw1eUmqunoerX2TDSjK61/Wn8VfJ+Skt4R5+rK+SDLdM/PxabBmJtachImSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=sWFa0kkc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56876606A31F
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 14:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56876606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=sWFa0kkc
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so2586212a12.0
        for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 06:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798035145; cv=none;
        d=google.com; s=arc-20260327;
        b=Yxsy+fjo0Jy2hFubH1cD8n7YY0LSC20ykwKYng3dTGMtTqY7iAvUakhT+fZFDHiX9f
         oBGfpY8Q7F51vKtoDEYw9Uiuo+Ik3hvG7lEzqkyrbb1oeB2fE/wQEiJgofQE8Rmeij4p
         P357/SblpaBqsUHHHLlRlp8K1c23I0P9BbZVqHjxz5iI02AgeVOye1QTQJTiXO7KN+2P
         2R9roxpoChe7Srtv5/MHDcJMJgu/DbdnvZWixgmBj1ym8Yp229PIiPQiVFmhr5+c5Rpo
         5bVeoX/eaahLJCWA4m9G+uf1SulfCWjlX4SiECmyAcwlTgt+5tQAFaWouR7RKLlX4JJh
         mxVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PFoR4Uiemg+3lq7c84DEBQErHjDwiRR3iggp5LUwKfg=;
        fh=FiGn4eWLuLI8kuBbG3KvnSc6QugWGzwNLZfos6hYfZs=;
        b=kc9sf1smnXT/ov7vGmtt8ONUqaWpAqQikFZl6ORnFpSzIfpmH98CdNQm20xb4jpJYJ
         HAQPXj7hTNjb5m2kTO/U1kezDvq10duaevgduAbWLQ26glx+OiMU/M2M3nY5u8cjsRvw
         rKP+yil+Zui0R5If5dPwcDMdw0LiQ0LaCuuk1a+AQSBgHNYpe7iyTadLAie5X28gtqgc
         EWM5esljLom/epzhjGxBM+7g85kLn+Iq/BiqYnXd+uJl0OsVD2zC7teh/88oDxyPKz0h
         Tu89MsdnWzUs9TvZQP4QMbU8nnZGCMkWLRvL5fy2rsAspvtF/iKKZqpMm3MjDtGHuT0k
         Rnrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798035145; x=1798639945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PFoR4Uiemg+3lq7c84DEBQErHjDwiRR3iggp5LUwKfg=;
        b=sWFa0kkcnnr7cO0+mYbc5d2CwdCO7/08UFkAJXY6iI5s76LO4H+QBraewM49g31k5r
         ExQZ5jQ9fyZEW/Ilh8mJUesbdewFCo9kuu70sEw5hz27pBWxRHhsT511ynFjkUyz5g83
         8xOv0aXYOeCKce74IL7On1jhGFfBOQqAbphrmAUMXUoiiOE9YMQ67Ew8g1hk0cr+EFZu
         H6SFpLlM8FP012P+B/rUjYhFY8S5Py2COeHiiRLd7ESd1DKA1YX6rKv717f8xyGdSrQZ
         YuV0tQbmfgs6lpHZAzJNfIzih8uQWX25l3lB6xTggpKVKl99zCwkG8z18IKzLyQiuuke
         hBew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035145; x=1798639945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PFoR4Uiemg+3lq7c84DEBQErHjDwiRR3iggp5LUwKfg=;
        b=g9h5JEXKz5A/t08QUdz1/bohd+D/EeECDfFwrg1FefWFgtjHD8VFMa8gdWGlvwXU9b
         WXkV2S7vT55XyuEIf9/VAKb4aEHrPkrXsTf3S0wNPHkFd7Ou3C+8JkXMooO8zAmiWrr3
         JWqV9VHahaM03MvZsEvJywLflZPHupTHmGxX+mnV0m/OHXNT/UGOS1tMy71X9wcGrKIy
         2oAjBGDoQHeLFaigggsAXUxQljWoxr63K8TntOLUNuQbiX/nsIeXV2RkxK4GuJMEewI4
         kTvdjKJ1IeDWGIYVZSUWsU/uPxjrUVorfSHXfd+5Crnt3NvPPz7FxyAiT/y2hBaHlUG0
         3w+w==
X-Forwarded-Encrypted: i=1; AL+hErFmOFlDGD9s/5K2KrWzxB54DMn789vro+l4dqEcm4zt6U8nGLYHbTDIhoERrAgmmwzavY/rLF9J8vCD1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFdPk786z4FpkNFMnj9CQUHTRRbf2Cjt+9xpsjvhetXAohKJgp4
	m+nadFLPgE/fb64nP+N360Swvs20au+Nd7D0FmfUVWNSoYvolKjtKx/QDVc7qdICruAoGPFXrSk
	KMcFAjwWxdDJfemOlCVdRcX1Ba/Df3vii36gyViwE/A==
X-Gm-Gg: AZFdTZdXBT7fPv2K6KLrEqEt84y1wKc71wsVEktGtqKweD/oAFkscDNk3MvFgoSXgOZ
	TYnpXF3FV46FsZkDp8317uUBpindpkrc6l480zt22sMiDPBU9872Q4gd8ly+muRcxuBEhy61Rzm
	O8JWxXr8lIRrcCX+b0uNVZUwrIaw9RtImc8GwpPZF8gjJatyolqAErXdZKvd+0Tzol1ADK5Zg9p
	pl0tf4wY93KC5S7p6W9JLIljb56Ib3ZQvrJ27VE8BL7pIMHIJ9Y0RoUa04vjb2ibAVv+/DSCcid
	M0u3hdCVro3HSsIbzhJI2w6s1okWkvkFPx9EHBeNHHZatclUd4jPEMxT8wvdzBNwn31grlbThxQ
	pyTHZc9FOzaLFNd1kt+xmud7if5dVkvpB5NaMoupUDM7QYkHqhr4SZolgJTVzVn7CDT19YvtmML
	uzRzxjQl0EvEgxjMiV/UiAoB6aeFrRS60QgMqdFxspX0Np7/jWcd+b2qLK8zl4sw==
X-Received: by 2002:a05:6402:234c:b0:6d2:9149:4415 with SMTP id
 4fb4d7f45d1cf-6d300086841mr3422993a12.29.1798035144692; Wed, 23 Dec 2026
 06:12:24 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217030831.193-1-dangyuyan0427@gmail.com>
In-Reply-To: <20261217030831.193-1-dangyuyan0427@gmail.com>
From: Philipp Reisner <philipp.reisner@linbit.com>
Date: Wed, 23 Dec 2026 15:12:12 +0100
X-Gm-Features: Aa3M54oqrHFjVuxJGDEmHe7DdTSfk80ly426cX_T46DpFxaflCOieQabd7aKbzk
Message-ID: <CADGDV=VRdL_y+BqJYTwj0DtdGrLovR_Z07f=f2evz3Or55Dr6A@mail.gmail.com>
Subject: Re: [PATCH next v3] drbd: fix peer_device conf and rs_plan_s memory
 leak in drbd_create_device()
To: dangyuyan0427@gmail.com
Cc: christoph.boehmwalder@linbit.com, lars.ellenberg@linbit.com, 
	axboe@kernel.dk, drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yuyan,

Thanks for the patch. Christoph has applied it to the out-of-tree module.
It is commit 5c14331ee519, on drbd-9.2 and on master. It will be part of
9.2.22 and 9.3.6.

https://github.com/LINBIT/drbd/commit/5c14331ee519

Best regards,
Philipp


On Thu, Dec 17, 2026 at 4:08=E2=80=AFAM Yuyan Dang <dangyuyan0427@gmail.com=
> wrote:
>
> In drbd_create_device(), create_peer_device() allocates a default
> peer_device->conf (32 bytes) and peer_device->rs_plan_s (128 bytes via
> adjust_resync_fifo()) inside drbd_create_peer_device_default_config().
>
> However, if a subsequent step in drbd_create_device() fails (for example
> idr_alloc(&resource->devices, ...) returning -ENOSPC when a duplicate
> volume number is requested with a new minor, or
> idr_alloc(&connection->peer_devices, ...) failing), both the
> out_remove_peer_device and out_no_peer_device rollback paths directly
> call kfree(peer_device) instead of free_peer_device(), leaking both
> peer_device->conf and peer_device->rs_plan_s:
>
>   BUG: memory leak
>   unreferenced object 0xff11000028301dc0 (size 32):
>     comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
>     backtrace:
>       __kmalloc_cache_noprof+0x55a/0x720
>       drbd_create_peer_device_default_config+0x45/0x110 drivers/block/drb=
d/drbd_nl.c:4822
>       create_peer_device+0x24a/0xa20 drivers/block/drbd/drbd_main.c:4363
>       drbd_create_device+0x14b8/0x3410 drivers/block/drbd/drbd_main.c:456=
9
>       drbd_adm_new_minor+0x451/0x8b0 drivers/block/drbd/drbd_nl.c:8192
>       drbd2_do+0x63/0x230 drivers/block/drbd/drbd_nl_drbd2.c:1967
>
>   unreferenced object 0xff11000039011d00 (size 128):
>     comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
>     backtrace:
>       __kmalloc_noprof+0x5aa/0x850
>       fifo_alloc+0x22/0xf0
>       adjust_resync_fifo.isra.0+0xc4/0x680
>       drbd_create_peer_device_default_config+0x95/0x110
>       create_peer_device+0x24a/0xa20
>       drbd_create_device+0x14b8/0x3410
>
> Additionally, in drbd_create_peer_device_default_config(), if
> adjust_resync_fifo() fails, the freshly allocated conf is returned
> without being freed.
>
> Use the existing free_peer_device() helper in both rollback paths of
> drbd_create_device(), and free conf on error in
> drbd_create_peer_device_default_config().
>
> Fixes: 0375d719bbc3 ("drbd: rework module core for DRBD 9 transport and m=
ulti-peer")
> Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")
> Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
> Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>
> ---
> Changes in v3:
>   - Add Fixes tags for both affected commits and Christoph's Reviewed-by =
tag.
>
> Changes in v2:
>   - Resend via git send-email with intact tab indentation and no line
>     wrapping (v1 was whitespace-mangled by webmail).
>
> Reproduction & Verification Notes:
>   1. Create a resource via DRBD2_CMD_RESOURCE_NEW ("r0", node_id=3D0).
>   2. Create a connection via DRBD2_CMD_CONNECTION_NEW ("r0", peer_node_id=
=3D1).
>   3. Create a device via DRBD2_CMD_DEVICE_NEW ("r0", volume=3D0, minor=3D=
0).
>   4. Request a duplicate volume with a new minor via
>      DRBD2_CMD_DEVICE_NEW ("r0", volume=3D0, minor=3D1), which bypasses
>      pre_doit and fails at idr_alloc(&resource->devices, ...) with -ENOSP=
C.
>   5. Tear down the resource via DRBD2_CMD_RESOURCE_DOWN ("r0") and run
>      kmemleak scan.
>
>   Before patch: kmemleak reports unreferenced 32-byte (peer_device->conf)
>   and 128-byte (peer_device->rs_plan_s) objects on every failed call.
>   After patch: kmemleak reports 0 leaks under the exact same reproducer.
>
>  drivers/block/drbd/drbd_main.c | 4 ++--
>  drivers/block/drbd/drbd_nl.c   | 4 +++-
>  2 files changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_mai=
n.c
> index e5fb543c3..090ef0148 100644
> --- a/drivers/block/drbd/drbd_main.c
> +++ b/drivers/block/drbd/drbd_main.c
> @@ -4662,7 +4662,7 @@ enum drbd_ret_code drbd_create_device(struct drbd_a=
dm_ctx *adm_ctx, unsigned int
>
>                 idr_remove(&connection->peer_devices, device->vnr);
>                 list_del(&peer_device->peer_devices);
> -               kfree(peer_device);
> +               free_peer_device(peer_device);
>                 kref_put(&connection->kref, drbd_destroy_connection);
>         }
>         idr_remove(&resource->devices, vnr);
> @@ -4679,7 +4679,7 @@ enum drbd_ret_code drbd_create_device(struct drbd_a=
dm_ctx *adm_ctx, unsigned int
>  out_no_peer_device:
>         list_for_each_entry_safe(peer_device, tmp_peer_device, &peer_devi=
ces, peer_devices) {
>                 list_del(&peer_device->peer_devices);
> -               kfree(peer_device);
> +               free_peer_device(peer_device);
>         }
>
>         __free_page(device->md_io.page);
> diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
> index 1e879a3f7..9db0e9f9d 100644
> --- a/drivers/block/drbd/drbd_nl.c
> +++ b/drivers/block/drbd/drbd_nl.c
> @@ -4825,8 +4825,10 @@ int drbd_create_peer_device_default_config(struct =
drbd_peer_device *peer_device)
>
>         drbd_set_peer_device_conf_defaults(conf);
>         err =3D adjust_resync_fifo(peer_device, conf, NULL);
> -       if (err)
> +       if (err) {
> +               kfree(conf);
>                 return err;
> +       }
>
>         RCU_INIT_POINTER(peer_device->conf, conf);
>
> --
> 2.47.0
