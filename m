Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039715;
	b=PCGuq1npxxg+qxsknKcdAMFMa7FV3WTwTtjlMfkOoIPvmQtakbGiHSnB7Ugfti/Dn1SS
	 j29Lc07jJAiklght/Zv+4bkqM5nYeNxaKvfcoQdBFt+3Hm0MMDMRubgjyLi0sBIrYApQ5
	 rpxZ0gEvtUhSmrSNZjpahmtgyx3E+PleZv7Sa5ITezIvDvgXgQdTtaFuMxXTYor82rVcp
	 daGsD9+aluJFm02uMzmMwgM5KQ+rP/jdTfQ7wX2eym1+cA7FX7YYk+/ZErVt3FDapdEVa
	 KIWRINFvxR3k6I5arnIrl7d35E1O3PCrg3glcTbqXUQsh1xXBtpN3Iei3692M7bIfAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TzWfp3271SQBWEgbQIBIvJyI+4DD8cck9vd3QkWTQ3Q=;
	b=RF7VM4WC7xoimRjYl6NlfCR+DRcfvSF8VMRO0g+OBzfgNruimKCXhY1WpTTYiKJA/AJ3
	 RcdYpSCYdqtBi8J28ZUfjuLZ5pxq+lnKz/XvLLaBeuywxaFAXZkXh65X9/cZR978FDMVE
	 w7anw/54sNODmzZQtHVi8cdFhD2SovJpl4ULajtg65hEfmTzm63K4YY4jg4pFAicCt/z6
	 Qqcj5cU7LZ3npB61fA0RKLRuIhoYbet8sl3z7sy3kLDe6x6d6CwyN3r85AJdyjfqnpo19
	 GVyiWV4AKVv+ehYXxn1OX4ujZQfIBo5kwd7y1ruf9rt/nQJ2IZsBC8wHsb84MLjcYgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XZv+k7JY;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A641606A31F
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 15:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A641606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XZv+k7JY
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab8092b33so3162497eec.1
        for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 07:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798039713; x=1798644513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TzWfp3271SQBWEgbQIBIvJyI+4DD8cck9vd3QkWTQ3Q=;
        b=XZv+k7JYQT5caL1iryrGGuqH7NV3P1t1QMuGN6IgGiQJc1aHydybZLXmOkIZ70NFYq
         nJv3CCDG/DPnPbclRyHvaGLr1R/He3uZHsn5iFLZp3KrUXhDo1c/bmqaZG4K5KzgWLvy
         gP4PBvueAwgJrtQrzvrBNSXHEp9hnqWt7FlMrFg3rJykf9T7AfXC2qzmKfsvCG1Te4PP
         SPZRh45pOlO66npV/r9JxwzwqvVQcgQy7Z8umFPuvMsz0lBdrMgPL41GTchii6P1fx8s
         Gwq+33dJsG09Wg4bnLSNSinKCLgyFCeCsucjWqykA0lDMPnJHVDc+FEv7B54Klma0nsk
         VafA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039713; x=1798644513;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TzWfp3271SQBWEgbQIBIvJyI+4DD8cck9vd3QkWTQ3Q=;
        b=vum+b8r+jXt94mph0VL+nkyFBR7cZ7e5LyVtPWpdtm19PpguKO4UkTNRdnlLbd20sy
         rsJoK20n1BpjAKcwrXXqPnAJARddeX8jXB7ELZOXORr8J3/vTQrfPV1eeYah5A5h+vDZ
         43115jxrxf3WfhJFXM9izXSqzzp45nIIJiWVjPCMJaWhYEZYTVKHTNAkV/bW3DOBkWrX
         oAXU/1fN5FBW0MpxcIRLis6gE5MYcHQQSvUEquol/4jsneo97OlwciHo5geStvX4YOnd
         h7pp1/2ew+bZDa2U3oB1AmLiUHJwkVEWb2RM/bNGGBPU3CibGxaIqyQdysgeENun1u2P
         txXA==
X-Gm-Message-State: AB4q+uHlYsUpp54l8b0GHvVSID8140G3UxOm6r2jNK4cpEvREgyfJW7O
	poZEREjiOkQ0aF8Rn8A+ntKHQMvm5sbRFabdvpUEOZuSy/lbwqY2qeSLnLKXqOIBkEw=
X-Gm-Gg: AZFdTZcbHhrxdhYNENw85Lyc5Rm3B/wmhDfp8DWahnVci/1T9zZeKcvplNJs2sHvtmH
	xvZRyUSFau4x1U+0RPFxbXw+cyo8KPTXELIFV+8JgMfilzkQVWNe6tixf+SbrPYgoj5r3tvku41
	INyXA45/bwvAavwHOwBJFKBMOIXF94kahoE2149dKf+i5D5W9sHF4raVr66DN9WLnCpJKKAkl1b
	f/9ye8H92xoeP6eRjXOdMrQTYGjE3/y4AF0Jc+lwY+dTzyzdaOemHg0Q62v4dPybZ1tpCnQ5UCF
	mlDaKKT1f5XayCciSHHcMKAUcgl3KeW9ZKzYPo3EhAJq2yDUZCJOIuIPXXRhKx7/9sXSybjn5as
	4a/Et6suPB6TmKuaQPgQ1RrDBs7/Ligx8QYD/8zzuZFppXZAwlbJTDkPeI4BzwKAyh479Um2Eov
	WqxbnCxLnJEOJEnFTxCAhibyh3MxgtzPDnnxfcQq8+RcvOAcM6YgbRKn2Asc6n1WS+6xTpQY44d
	PYu8z7sZNchQUVXPWbhtGYQmNOIAFbJ6cFQUKOFcInOreuI2HVEQOlbuz3zhq11767ia/UhJYlR
	FxQS1/g2TNKBqVTECTrlq4njuaqmYKvo25zqkxxka8bdUsEqbjhoL5Cl+vFX+kNCOd4Nb4ctYYG
	1xKwcdVFBTyJNdaVDu6Hl/Y3kg0RDb4EmhA6zXMoBOTPugYI/g0u3p6818pnRfIFc3hFTfsPAFw
	t0k34mkSrwerJSVy62Rg==
X-Received: by 2002:a05:7300:6ca8:b0:38a:5954:46c0 with SMTP id 5a478bee46e88-38b2787c109mr7578121eec.8.1798039713206;
        Wed, 23 Dec 2026 07:28:33 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm2630284eec.5.2026.12.23.07.28.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 07:28:32 -0800 (PST)
Message-ID: <cc234305-31c6-41b9-84e8-8b62c6bd6db4@kernel.dk>
Date: Wed, 23 Dec 2026 08:28:31 -0700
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
Subject: Re: [PATCH v2] blk-mq-sched: preserve nr_requests and async_depth
 across nr_hw_queues updates
To: muness@gmail.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>,
 Yu Kuai <yukuai3@huawei.com>, Ming Lei <ming.lei@redhat.com>
References: <20261223-preserve-nr-requests-v2-1-5f98daf7747f@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261223-preserve-nr-requests-v2-1-5f98daf7747f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 1:30 AM, Muness Castle via B4 Relay wrote:
> diff --git a/block/blk-sysfs.c b/block/blk-sysfs.c
> index 520972676ab4..af4684ef5191 100644
> --- a/block/blk-sysfs.c
> +++ b/block/blk-sysfs.c
> @@ -145,6 +145,7 @@ static ssize_t
>  queue_async_depth_store(struct gendisk *disk, const char *page, size_t count)
>  {
>  	struct request_queue *q = disk->queue;
> +	struct blk_mq_tag_set *set;
>  	unsigned int memflags;
>  	unsigned long nr;
>  	int ret;
> @@ -159,6 +160,10 @@ queue_async_depth_store(struct gendisk *disk, const char *page, size_t count)
>  	if (nr == 0)
>  		return -EINVAL;
>  
> +	set = q->tag_set;
> +	if (!down_read_trylock(&set->update_nr_hwq_lock))
> +		return -EBUSY;
> +
>  	memflags = blk_mq_freeze_queue(q);
>  	scoped_guard(mutex, &q->elevator_lock) {
>  		if (q->elevator) {

This will now lead to spurious -EBUSY errors if you have multiple
devices with a shared tag set and a script is updating the depths on
some of them at the same time.

-- 
Jens Axboe
