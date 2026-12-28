Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479842;
	b=MVJzUR+YJg/MDGIKEoICY9+6CcqkcmUVR3jQbZE76Meil+1lydv9GOAMqBPki7MOqOHH
	 8lE1mSJ0Nx/kUDB938ifJSOActrf4icFtluI5nYOHXsb0Qorv954BxHxrZGnCGdd2TRrF
	 O+U2OXcaE4qbFAMADLfvyCM7sxI/KqBwoDYJeWWl11AMFl0yrNEuAxxPilVWACeIxQf1r
	 R4gXF72Gfik4wg4JtKgzVbbSxmDmDCVJ7VIvw1iqNAjmqDTiKSTFvIzB4PjkPvm7ktlQc
	 C3WqdFWqT+LglzUaxvFM1AUWSB5iWY+fhyUrypGUbykHp8Xeabvi5xUZxRbczcMCBrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=bu3yDbTxTk1SgzQvtn+fPvxbR45cFAlfGDp4ZGKYPT8=;
	b=wPACVnopYjAeQlRMjCO3XR2t7OW1YnDRP6SkJrudS1SViQEo/tNRVaeYKDfnjsjjJN1c
	 KR15Jfjv7R1hlr7iy5YeEHjeo29E/iX5KdGY03Y7Q5uIOaonbJWwMB5WwWY9ekKZ+HkoW
	 2H/G99gzaehdAKCBMX2PuYdS1ihSRxj4mArV1i1gPjMk90TkR9xwT/PakIC+LE2pq67bM
	 jovW2yXq4QzRYZpEw2KTdD9NYvJ9BsWje3Fx512iwkjWkxItItIEOGuJj+lq8LFGO3tyd
	 kBqQrLxQawAd8tJ6mxRx1zc30lrNeigkO48U4XMWSh3oBmW6nVw0q03NJNAMfUOQbMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ekQFyRc2;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E88606A335
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 17:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E88606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ekQFyRc2
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a3a7cb097so10388362eec.0
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 09:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798479841; x=1799084641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bu3yDbTxTk1SgzQvtn+fPvxbR45cFAlfGDp4ZGKYPT8=;
        b=ekQFyRc28ddyjg64ffDYVgvulRR2R2CNeq58SBWdHVNtgPXNOZl9ssogE0BqxPRpVl
         iQn9Z3l3xuyxMAljTsH4A7JD3KP2QtTJXBCGVykpGReSeDDsGl1B/u4nuyf4sK5eyOrO
         ZOqK80EZ6gb8c4dmwZBk1Mopl1n/nc+7CmoeZUoObc/jSEl8chktBDAXIHz2nbdg4gle
         TjOJdbG8stoD0lbRQ7DRAbLk2e5ODuEfH8s2M8EIW9Jh2GhqLl213Vyxs7vnbe3Y/1OY
         Ewu+DGp8vUCr6Ufr2qxXjAEXrV7N4ci9fP9kXCx2F7dY0xupQQCp8r9peEskyhszuPBr
         WmUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479841; x=1799084641;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu3yDbTxTk1SgzQvtn+fPvxbR45cFAlfGDp4ZGKYPT8=;
        b=c9BOAwWfPF5HYtpklsxj8U6ZaFcfQuMTKrSsP6Euk0CVc0BHl+V7sYSgVIIcBufjsY
         Zl1yUZTmrFMpA1lnW0quP/JeSZvWF7so60hoZKDKXVDqhQUeFZDL1znYVsIJIC5d7s8/
         W1LFhOYDIMeYIguQvXzq8sn0CMX99HFQc3z9Fzuq6Q6Tw1o6blwE0oPG+NVIxY0MCjgn
         aN0VRnT8D1dmKclP2JoyPDHLQNF0ToYIC6LjFPt4v/ll9hz0HbNeiplnspPQtJZarIHG
         fas1GTlYyv0xnsvDOZBqmU3fz6kKVCQRMjQVGTTylaX/eezgz+Iw4VexL3hVY2URwkCu
         iYqw==
X-Gm-Message-State: AB4q+uHsybaBsEKQdif8qD4zRx8h1SsVq6BBD8rwoyVmCRwV2bXLJId/
	T/3fZDp2RC+KWGMBAPvhJ2miXK7KApNMGLtGy51SMEpletT+yvpUGfEeCrEcOzQdRR4=
X-Gm-Gg: AZFdTZdVD7k/d/0wgHl7v3/U9hmM/+UTWzv4Ogsw7KnSGee8wsw3zT1CwYnOZRvFMdf
	FTfk7+tJHYpjdX9jLSqdFMq9QGSUWAtqGirBrI3yrK0GlkKMegBylMapS3V3pEZGt0IWol043rw
	N/Phym9uO6A32PrDqiURPHbWLiTPv6WLZ6S/nsygAptKXo21vqqz5l50/grtcypMh74UxM3Ca+Y
	mIU2UjMeEc6okmXspH4cYXKxFHXrXB8ii5SNIQR5+7Tnu42EGbA4urIyH2yMt1fIxmj3HgODIch
	kV4MQ4XEYKPhTux0mJEh4Mg78eR3MwvyYBIxGum0cpMzXDOAsySIbtfWS2j/YRF6w+59R7TX1sf
	65K5+hZjYg795jad3zWxlCzt50j5sr5B/Dhja3dJHlhR+U2VWVn7JALGKHFEPRCNajwmifXsJB4
	NZbHiykdst1GdGDMCILMrDp1oRTItLO0P+faBvsaVsRcKsf77OlDekvbfpEmqJlBE/Y1fsQuJwh
	CGT6R+6XgUa9nuf+n/BihWn7K5VVCVhIPCuL8SZWKWEaYQ2DNXJfAKfhedEbC8ID9iJfwAzrXmD
	fXzbN5ASfF/C4dPjtvT8qTLhr0NU3O1mx28CnbgJRh/dA4IqpDav/SUP4x9ahpoULP0U8Yu0D5y
	bN8qiUHiu7KtpmrYwC5EjFwzHI2n9hi1Dpmk7z0HiA1aVxgrGG9F0exY+YcMwMrOv8HDcAclcby
	JIruA9PFM2T5E0D/r8fw==
X-Received: by 2002:a05:7300:8c15:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38b278b26b2mr32074945eec.15.1798479841297;
        Mon, 28 Dec 2026 09:44:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm84242315c88.7.2026.12.28.09.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:44:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Damien Le Moal <dlemoal@kernel.org>, 
 chenliming <chenliming@kaihong.com>
Cc: linux-block@vger.kernel.org, stable@vger.kernel.org, 
 john.g.garry@linux.dev
In-Reply-To: <20261228061038.1944650-2-chenliming@kaihong.com>
References: <20261228061038.1944650-2-chenliming@kaihong.com>
Subject: Re: [PATCH v2] null_blk: reject invalid blocksize in configfs
Message-Id: <179847984057.34675.17911173403346922560.b4-ty@b4>
Date: Mon, 28 Dec 2026 10:44:00 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Mon, 28 Dec 2026 06:02:18 +0000, chenliming wrote:
> null_validate_conf() never validated dev->blocksize.  configfs accepts
> any unsigned value, including 0.  With memory_backed enabled, powering
> on such a device can spin forever in copy_from_nullb() or
> null_handle_discard(): the block layer may present logical_block_size as
> 512 when the limit is zero, but the driver still uses dev->blocksize in
> min3()/min_t() progress calculations, so a step size of 0 never advances
> the loop while nullb->lock is held with interrupts disabled.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] null_blk: reject invalid blocksize in configfs
      commit: ae90a09801ce7aadfdaed19c2bb1053faa708279

Best regards,
-- 
Jens Axboe



