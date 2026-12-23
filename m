Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997178;
	b=oTUEJvHaqM5aOs4uE8fJs3FaW1laDaAA9nk3p6bqioQbzbX5YzGJ77fCfmdb6xS+dF9y
	 TsCApLe6q4m0LBUgl0PJiHMo/5BuUQMaBateHKO4U4yZOyvEacmBm8zWHRgP6Qjz5pPXk
	 koIa0rzBA/VGysaQRxjH1ixUOqDk3W4OB2jJptEkG/4BbTOrmcBEI7ONnsODNjCTEd80l
	 zROwzloxRIpB7BbKZOgrbDcgEMRMMfpiw8/1H1ITQZOgjcC69BGJHZZWG60DtBOQ1wFLa
	 TX+9lnSW5IKqEMp6boh/2d+Au3VPxKQDU1X2SZYcy7yh7ouF+NySYvniLqkg4QPMy1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=QK1aMlT3kg2yt6v/Hw3UTQU6OnyEUxjolMq2TNjEEDo=;
	b=rdopo0S3ePs76aNnL38YWywni/Rlx84YlOJ3Myiin33q7QfC/OkJu4ZmGR+mL4qBqJ16
	 Iu2Bfz93d3HaEwHoyv9BzXVWzI5Go6DbZz+BWGu+Lj0azHr0CJ0I5YLuF//wTqv8/T3DC
	 HwI4r+PAjPJE0j22WGwBWJHZ54Htrvpto2W/qRuppzYfHGO9M25idwp1nDwFr9kA+Wx9p
	 Fw2GqqgUe6zid/io11ApgEJLF2rs8UQzMEy9wK4SBsiME1ESjlnu5wpqkYprBsrAtyxNA
	 KSxCrfPYxkQ4+2oHbYqjBs1vg6Hp/28iqYGlpPgJIZ9c4BEdsg7YEp57gCHSyJOmT9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=G2EbY0Gn;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC3E606A31A
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 03:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=G2EbY0Gn
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b546061d58so3146252c88.1
        for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 19:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797997177; x=1798601977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QK1aMlT3kg2yt6v/Hw3UTQU6OnyEUxjolMq2TNjEEDo=;
        b=G2EbY0Gn9dpS/0Fwo9xHpJPhJBa//uwq8YnKUVc9bPq6Ma020xOhGFJt4l5n6GL3qt
         QJuyZDjqkjDFnjYsfnlCbCXg2qhxe5YQx7MQlrFVz2ZaB372k+lEC4iTt9+TpcjXZCtm
         cp0v5w1oAxrF1x5YJ4ry4sK0awpL7QGKy7Q7d84R69Y3LBMhzyaT12W5kRTS86XLVl+d
         FOMXxcuMAZG3KhNhXuXB/0x5QSOKr0EogavzQj82hZ7w0WbbYKGuS/xh78graqROQkx/
         uBPTAFf3PcDX3DAvy1vlk54BE1m9H0vEg4fsvBCqVWHecjcopQxG1MMSC9ewCUpyU72H
         5OOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997177; x=1798601977;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QK1aMlT3kg2yt6v/Hw3UTQU6OnyEUxjolMq2TNjEEDo=;
        b=IKPtV6wRDrvwKNayBG10KQjO7ZG5Cou1WZpsocPNDCU7lq11PBpj/R/vG9kPABy7Gc
         Q81wOqW3V2L9i7uD3UZ9wdEgC1VpDA0hcPhbsnHNbJiMGtPZ+H3vYNVsPVqF60hx3hnL
         m9UHfWQ4J8XnFGhqmYpaXCeXmHWJ1aocsuiRlTTio6QupjEKI3OnR6xOv/sRxficWE7X
         2EmGkgNIRZV096gLdVZfePDXwxBECdg71fI0Ye/XLKUf94tcFCqMl8c8DDEExxVME1se
         Y0Re7H8oVtNUk6iWb4+LKcdyxDvpMjWHe/2CoxvIcfHrwcdkRu+nTIG+kwuYBJrjpGYk
         HAmw==
X-Forwarded-Encrypted: i=1; AL+hErFroEnWMZkeoFbOof0gVmyCYop6F8RoKNW3roVEJ1w4VfWO6uCg+J/G2HInMjfQPIJQSddGzr7pYjh+AQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFsh+ZsbDFM1UqJjymJyA5PsJ6soJBZwRDJKy9+lRug17hYj9Mv
	4PbjnrqsBdcyH/1EnuOhUjGzmQh4Ny0ExRbYNcO2EfHEad5/wyCeoPdFg621vl7lyws=
X-Gm-Gg: AZFdTZc5PuZSmrE8NrA7+XbRlWbix1sKkgpd/3gzJ8L+IKfSaC//DVV5Pl2uvOTxngo
	InmEf/8xQAG8XItL5y5bsKumV/4NfYKYCMOovk0No8eWm1Xd6+PCYoQqPupFkoswuM6lgeIgBWu
	0cDyAA1a7zzIkYwwTbefqLIAtwGLgZBf7t8RnwQzIHJmFbsGNE7HA3Y0ZPVvL34dJOzuqyyvCHv
	4EJPYQkPUXnPcQleBFa1bjMrHyVXD6soOspGHsnNBd9gWscDzxS0+NhnLpcpH/N67HGJS2mazvt
	nLMo+1qwtB86WhEJxcQH4QDP41XD5kTYmiV+3U4wRZg8KhLvkKIBsis1Xs4eOh22d4ip8ApPkua
	11hVpHxKWolVb78kcBMoQa3C1nYvZCe3nECwu2nCqXImMoiLJMfl+fL6nJYFkl8tmTl3vDmf9kb
	+br5oR194DFZpoYvBI9dEGUfsivvRAYK91vZ9kwAZbdyiTnKnCoQ2O7UCi8gZBOu6E3r9ZxtGi0
	AfcpJ6i0uGfuZYw+zLyOoqGuPRZCtge5lb28G/w6VBZ2FDrS3kOPWL8ykvcl4FIsyMX28owZPb/
	Kydh1+EhJk03gf9PNg6eSoSWjogDpT25681k6jV4FMX512agAp7t2FrzFIZp3TuAC2wYiHFDR6o
	x0Xmc/9Hv/xhdQRel0shIsmQ6bzAsX7VWYbjwbSiHcNWKXxYbF7CPn181Wkle6yrdynwUXJQD
X-Received: by 2002:a05:701a:6990:20b0:1b6:21e8:bb7 with SMTP id a92af1059eb24-1c9b93e26f0mr3930275c88.26.1797997176891;
        Tue, 22 Dec 2026 19:39:36 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm40366790c88.10.2026.12.22.19.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:39:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Xing Ma <maxing.lan@bytedance.com>
Cc: Christoph Hellwig <hch@lst.de>, Yu Kuai <yukuai@fygo.io>, 
 Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>, 
 Jan Kara <jack@suse.cz>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261222112038.1308046-1-maxing.lan@bytedance.com>
References: <20261222112038.1308046-1-maxing.lan@bytedance.com>
Subject: Re: [PATCH v2] blk-wbt: cap wb_recent_wait() boost to wb_normal
 under close_io()
Message-Id: <179799717606.12294.8215050949325263062.b4-ty@b4>
Date: Tue, 22 Dec 2026 20:39:36 -0700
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

On Tue, 22 Dec 2026 11:20:38 +0800, Xing Ma wrote:
> In get_limit(), wb_recent_wait() currently shares the REQ_HIPRIO branch
> and unconditionally raises the writeback depth limit to max_depth.
> Under sustained buffered writes, foreground writers regularly sleep in
> balance_dirty_pages(), keeping wb_recent_wait() (last_bdp_sleep + HZ)
> true almost continuously.
> 
> When recent read activity is present (close_io(), within 100ms of a
> read bio submission or completion), non-REQ_HIPRIO buffered writeback
> therefore bypasses close_io() and receives max_depth (~2x wb_normal and
> 4x wb_background) whenever max_depth > 2 -- for default_depth=16 and
> blk_queue_depth() == 1023, that is 767 vs 384 at step -6, 31 vs 16 at
> step -1, 16 vs 8 at step 0, 8 vs 4 at step 1, and 4 vs 2 at step 2.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] blk-wbt: cap wb_recent_wait() boost to wb_normal under close_io()
      commit: e592f40751d7928595536dbb3afb7af13b9f3596

Best regards,
-- 
Jens Axboe



