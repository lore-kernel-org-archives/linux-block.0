Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232142;
	b=cW2tpdxiAqhwg8RSrKzPSZ0kAospfx7w0BM9KdBBYZIXQGMSK0h24bSJZKpyI6jn+Ku9
	 j7DirGr25eXdzP7fsDE4ldZJfcesOZeUnD1+u4jrjRz6CjOjzi1bqbGdrfTcfy0yqENLF
	 QibCCoC95sCgd8MhTyaPMDpZnXLP6tYLKwTQ1XKSuvnRfnrn6Zl3l2CEiG7obyV092tyn
	 eV/0Sxe9mFbO+Bognjkz0GOxdLvg++uga7BmYWdcsBOSS313ct3Z7m6K93S6lTAC9tZ/S
	 V0hFO1MGaapUH2d2pQLbwpAO7OXMXy5iTB9a/kUAlszP4x1mc5nqlBX+kHYNaSHW2mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TO7fIC55uG4Xy4JjS21uZxodcwqYnKAnR1EKvpQrm2w=;
	b=gVwRupRvSBXWnWq5XuWle1uzJYvmXfa8WWFIwoeQns5qZmIo03TY9CwxAuCedqH0Y66M
	 KezQ7jv3FixfavdxqLGU+ps8XS0JZwiD82EirL2y/m802CTGrS2m+nXpk7lhGPCLDfnD8
	 EjBhuNB7aZmy1eizze7u4wXszbv9xresYL1RI30PV1wk19sYF0SSts9jjbFj9AJ2gl4Pb
	 yTl4DB4vwvlC6mV0g57evrnk97Dw1tl3O6q7jViEbAx4f305swQnOuYZpYiYO2PBXHi9S
	 NOrhwsXuKdoVc9WtVqUc3eSmtfx1rdVowtOo9Bm80ptpc1xS6RuufzD/SvhsfGFusgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOKvrd07;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF1E606A687
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 07:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF1E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOKvrd07
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-53dda625f63so2046294b6e.1
        for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 23:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232141; x=1797836941; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TO7fIC55uG4Xy4JjS21uZxodcwqYnKAnR1EKvpQrm2w=;
        b=sOKvrd07nbwy6yeMNpRi6kpQeQkekxMHcAmhcm5S3Cf+G/9/YXuiph9SLUX+Xwa/27
         kunGoGDNjazFW1Ch0Fs2cOy6lB5dV8TyGqCWSVVFWCotJugrRhcG4xNJbdX/Ie/MH6BK
         5WUdh+VC7t7W5jSAqqwC3uU7hvK1yuVD6aYo00+wO84ixoDIWFuFq9smCcIGfUe1zjny
         ZPQe4hxlLDPLe2qhvLn2TGx6QgofoTOFCqLybcVtmTJRWh4MuH2v3+RtQoCvY92I8vOC
         IlCY3CjgGUSkIYaewX3Px2BsxtRUpKQyOsnzPsUov5FjrJ1UovL2NW5sWCgxjlDl6GRi
         RScg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232141; x=1797836941;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TO7fIC55uG4Xy4JjS21uZxodcwqYnKAnR1EKvpQrm2w=;
        b=FwPbbM9BI1HchPuNsXvHacfSA0ksrAqF+7/HCjNlDB7xE3eToCvlgXnK14XsyCgkDT
         0L/Rg9tEab1tpTSGwrC3VH1UByVmSyhfz/WkknuZ/tEfZbnKn10Ro+qwGUXgYgrUq9Fp
         wsiK9EsbvmOkuImCCqwvldBF79xTjSvEq8fAUyR3QXS2VE/EHv+puMjPNooZk7lo4zL3
         cN8QvtDqthodpXDhQYeutXoQemgfMHnN4G/X1JIum4rerMTNMPTlEZA6pZACuXg9hcGE
         aj0rYLpQEmubRl1u914pVzAnFSUfz5mSySG3Mki07KJCjuXjHnDXVcxMClR+uv7ipf2J
         pZzA==
X-Forwarded-Encrypted: i=1; AL+hErEwkb9bXU7p0hvF5ZAmdFriDtQwtUJF86mGWxkHxMEEjIu+TGoGnlW7QHPTF3XQSr9vmLkNJopNtj2rqQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Spdvg2D5L6AICFjG2Cv8Snkpx6Crb4rlnFxJYciqZxLG+pt71
	0HCB0WZ+lEFzoklGefc4xwnYiXF5dRtV3DZhmtJ4j1qs7HnVJI9VRu7N
X-Gm-Gg: AZFdTZdEk/cIrKBJj2Qq6cnHds8Q329vs5DubK0XM6Z7AsCZ/v5U7BGtiEkJexe5xbR
	9Jk2+FYpIFT3PXKBGII9asz0cNqCREcd8s1RFAMICpIqGan04UBA7EpHnKbk7KbMPzFrYwoJk0x
	gUif8AK6FHGD+rniTyVWk0hnWnMKZ+ofF6pJiNDF8n1SeHOJ6fVq9GQrkTdRwJHNz6wGPp5X5Iq
	r/ryX/i6b2z1Wbe5uqS5/zXCayP3TAw+RzSxkDUC7U1VMW6g123FK9jtCp3BSDpnU9Y9wGkzxly
	6ZwXyVO8IGWb2EvumJHmlwh1HVsfeZBIWqU0MDcRvAksonqV4c2KSf9FzBN6tF4tPyh4WaT4tDl
	DjMvcrImQdbDEygecaSpGF3SX4g6uUudOwqSkZ/NiQkSB5qac8AOj2XjKEPZj9wdvC9KM6yLSVN
	iK++WYn9fIut6Ny9m5j3GzJ1QR9dmN2x7HlruPmeSHUgWbBCqnlFZata5dAqz5Bh9kOnNNeAJ8e
	BMQqjT+CKH/wB4p2+v7M3iFcWhzyzmjYZYkQb7c+eLYtTy3iwO800BLFsIt5KFmQOND1AVJR89D
	9Upmq0I4/pDbs9krbHmjgVwmka2SbKUuvMjF9QK8xIvd2Qtj9Vbtntp3BnuHzuBpNy0/g3grc5f
	8eKKWEVSNHpVyudVMJk5lmq/GfYtCdIgL3Nj/mvWc7bHK0QB0TqlVYrn4
X-Received: by 2002:a05:6808:23c7:b0:57f:4406:a220 with SMTP id 5614622812f47-57fedbeb789mr6378292b6e.34.1797232140851;
        Sun, 13 Dec 2026 23:09:00 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe70bdff7sm5154745b6e.4.2026.12.13.23.08.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:09:00 -0800 (PST)
Date: Mon, 14 Dec 2026 08:08:54 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: luob87709@gmail.com
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ublk: prevent starting a device after deletion begins
Message-ID: <ax-WBpzO1NsRx0WG@fedora-laptop>
References: <20261214033358.494-1-luob87709@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214033358.494-1-luob87709@gmail.com>

On Mon, Dec 14, 2026 at 11:33:58AM +0800, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> In ublk_ctrl_del_dev(), UB_STATE_DELETED is claimed atomically before
> calling ublk_remove(), which runs ublk_stop_dev() and then
> cdev_device_del(). When no server holds /dev/ublkcN open at the time
> ublk_stop_dev() runs, ublk_get_ch_file() returns NULL so
> UB_STATE_STOPPING is not set and nr_queue_ready waiters are not woken.
> 
> Before cdev_device_del() finishes unregistering the character device, a
> concurrent open() on /dev/ublkcN can succeed while pinning ub->cdev_dev
> via cdev_get(). After DEL_DEV_ASYNC returns 0 and removes /dev/ublkcN,
> that server can still submit FETCH requests and issue
> UBLK_U_CMD_START_DEV. Because ublk_ctrl_start_dev() checks
> UB_STATE_STOPPING but not UB_STATE_DELETED, it allocates and calls
> add_disk() for /dev/ublkbN on an already-deleted device.
> 
> With UBLK_F_USER_RECOVERY, closing /dev/ublkcN then leaves /dev/ublkbN
> live in UBLK_S_DEV_QUIESCED while /dev/ublkcN is already gone (making
> recovery impossible) and UB_STATE_DELETED is already set (causing any
> subsequent synchronous UBLK_U_CMD_DEL_DEV to skip ublk_remove() and wait
> indefinitely for ublk_idr_freed()). For UBLK_F_UNPRIVILEGED_DEV,
> unprivileged_ublks_added has also already been decremented. Similarly,
> if UBLK_U_CMD_START_DEV or UBLK_U_CMD_END_USER_RECOVERY is already
> sleeping in ublk_wait_dev_ready_and_lock() when DEL_DEV runs with no
> server attached, ublk_stop_dev() returns without waking nr_queue_ready,
> leaving both the waiter and DEL_DEV blocked.
> 
> Fix this by:
>  - Unconditionally waking ub->nr_queue_ready in ublk_stop_dev() even
>    when no char file is attached.
>  - Including UB_STATE_DELETED in ublk_dev_ready_or_stopping(), checking
>    UB_STATE_DELETED under ub->mutex in ublk_wait_dev_ready_and_lock() to
>    return -ENODEV, and propagating that error from ublk_ctrl_start_dev()
>    and ublk_ctrl_end_recovery().
> 
> Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
> Changes in v2:
> - Drop the UB_STATE_DELETED checks in ublk_ch_open() and
>   ublk_ctrl_start_recovery() (as suggested by Ming Lei).
> - Wake ub->nr_queue_ready unconditionally in ublk_stop_dev().
> - Move the UB_STATE_DELETED check into ublk_wait_dev_ready_and_lock()
>   returning -ENODEV and propagate its return value in both callers
>   (ublk_ctrl_start_dev() and ublk_ctrl_end_recovery()).

Looks fine:

Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Thanks,
Ming
