Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974717;
	b=kqyyC3sa0TU9PqyxxcKKx6iToVik0ESEbJL4Z14gVgrReKwG/cCOPnMSnM68MI0qILGq
	 TpT+kFL4WUb8qkRbWrL8dD7NfMp1UKLFLtynWw2sSwXrlbh7QDsYMzRe2Yn2C1TH5Ursp
	 qzGdOAHprz39eqY4yeEBp1nOyFu+xFVXN/Q1W1wNKf215SstCcTCSIVqf2qzh77PvOqvP
	 p3vpildUFlpSUQoZwMTozULumvnWvRikc99jPptTfHyNO8RhPw5WpMbqkBem9KJFcj8M9
	 hf1UgyRgHWf4L4cCLpCezwdz63MSpGr8vFgnpIO3hKgds/tt2EwRSN+E1xPp1/8TOCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974717;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DkS8hGQtsK3az45LhhCe83BaOVbx3EzejKbjmjcZxwQ=;
	b=ki4TYjALyrHL6THCP4KW2mcuQKyJ1yHvBcr/hgNu4H/AgkRTH+d/k0KAwbtlcj+K5z38
	 oIc/hFtUqn8LbTjPLncNo0ly+mYRUbjWvhJZIRVQiCX5PzAhPjGMyuVZbqMhMRL9mHfDT
	 fJ+YMoH3ptMJIaWC/FvuwEJUWLiPmOgM9mPkSXcyvN0u5vwbjKtOi3zxci2B4g+bSKwmw
	 8FP+GV5Ax56BAs+sWwkyeZJYPszL7ObG/fsZje38tSjkxOIPuIhMaUNevFkl1lLVprE3l
	 hUpAt/Wlz+Dm85pCpmDpo6OInv3sdfZ5/Mo3NVWaz0ViNgbisSBPhzDm83SWXNtdaWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=scst.dev;
	spf=pass smtp.mailfrom=scst.dev;
	dkim=pass header.d=scst.dev header.i=@scst.dev header.a=rsa-sha256 header.s=mail header.b=AwL+JXy2;
	arc=none smtp.remote-ip=31.44.14.17
Received: from forward501d.mail.yandex.net (forward501d.mail.yandex.net [31.44.14.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73387606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73387606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=scst.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scst.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=scst.dev header.i=@scst.dev header.a=rsa-sha256 header.s=mail header.b=AwL+JXy2
Received: from mail-nwsmtp-smtp-production-main-84 (mail-nwsmtp-smtp-production-main-84.yp-c.yandex.net)
	by forward501d.mail.yandex.net (postfix) with ESMTPS id 3C6FB819AE;
	Fri, 11 Dec 2026 10:38:26 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-84 with ESMTPSA id OcO303MXROs0-XnCSZEj9;
	Fri, 11 Dec 2026 10:38:25 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=scst.dev; s=mail;
	t=1796974705; bh=DkS8hGQtsK3az45LhhCe83BaOVbx3EzejKbjmjcZxwQ=;
	h=In-Reply-To:Cc:Date:References:To:From:Subject:Message-ID;
	b=AwL+JXy229zyGF/fNtL14Xh257qlo2SQjZHbCFMtJ1SYo1ocBkhYb1TLUeiZ29QBm
	 L2GFLvAQkJF/d9ZfmyQehbCYx2svMXX6ajXw0Mx6VqPwpq6ANFOUtiLYx6m1r64EUr
	 MIhBAqyc5NWwpoBLYqPZj/F11IkH4j1VjMhs1J78=
Authentication-Results: mail-nwsmtp-smtp-production-main-84; dkim=pass header.i=@scst.dev
Message-ID: <6437045a-ca96-450c-a59b-0794f5267723@scst.dev>
Date: Fri, 11 Dec 2026 10:38:24 +0300
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] block: drop the claim on a rejected write open by path
From: Gleb Chesnokov <gleb.chesnokov@scst.dev>
To: linux-block@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Christian Brauner <brauner@kernel.org>
References: <b520c362-c26f-4796-847e-b982383582b0@scst.dev>
Content-Language: en-US
In-Reply-To: <b520c362-c26f-4796-847e-b982383582b0@scst.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jens, Christian,

On 11/26/26 13:27, Gleb Chesnokov wrote:
> bdev_file_open_by_path() checks whether the device is read-only after
> bdev_file_open_by_dev() has already claimed it for the caller's holder.
> On this error path, fput() can defer ->release() until after the caller
> gets -EACCES. A different holder can still get -EBUSY, and the block
> layer can still call ->mark_dead() after the caller has freed its holder
> state. The caller receives no file with which to release the claim.
> 
> Use bdev_fput() to drop the claim acquired by this open before returning
> -EACCES. The final file release can still be deferred.
> 
> Fixes: f3a608827d1f ("bdev: open block device as files")
> Signed-off-by: Gleb Chesnokov <gleb.chesnokov@scst.dev>
> ---
> Tested in QEMU with two back-to-back opens of a read-only RAM disk from
> the same task. The read/write open returned -EACCES on both kernels.
> The read open with a different holder returned -EBUSY before the fix
> and succeeded with it.
> 
> OpenAI Codex assisted with testing.
> 
>  block/bdev.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/block/bdev.c b/block/bdev.c
> index f20f91b3176e..add1a69f2f4a 100644
> --- a/block/bdev.c
> +++ b/block/bdev.c
> @@ -1127,7 +1127,7 @@ struct file *bdev_file_open_by_path(const char *path, blk_mode_t mode,
>  	file = bdev_file_open_by_dev(dev, mode, holder, hops);
>  	if (!IS_ERR(file) && (mode & BLK_OPEN_WRITE)) {
>  		if (bdev_read_only(file_bdev(file))) {
> -			fput(file);
> +			bdev_fput(file);
>  			file = ERR_PTR(-EACCES);
>  		}
>  	}
> 
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5

Have you had a chance to look at this fix for bdev_file_open_by_path()? Please let me know if you’d like any changes or additional testing.

Thanks,
Gleb
