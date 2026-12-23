Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048596;
	b=Qrwe7N6/MNq2wIOLnkMA878Yz38tGmwF39HZ0Ss34MkSli05M79H3wEwgFo3YtdRs1qE
	 4i2JoHkLqUT1cXu4BRnbfp9S6qTvHzZS3a6KFRwDtup6wN8/do3eHfr8maD/IyhaDZlWa
	 ZRjZIJa/fZYc4uCpIcavY0dfpDVx2VGGIH/O18pMIcC85QLTaTZwbGDvzPiMsGP9Shkxi
	 rlgmq/+BbFCujs2/kYE0Ae+0vU8i7Mv4FMv+qmgBS7Q4vDNY4OK5j7HwXOE+Q58XH2Lih
	 j0QBNb/Cy4InVpVgavGEEyDdq9fZOc+gkt3+ftVLLBCBijfdPMptVQ0+4QfRFNyDqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=YwhHCIMkaaHJTmZeqnluVVIWaBHxGVgr5tZk0EwSGNA=;
	b=gcfFlaMGWx/qVsDM7+349HpofZSAtAk3I0KaztGEZvRVJHYvbyrgeHQBDvgZkEjJcG3g
	 LI9zQlKTs8F3TFLja8nDx6PLuTCjRvF+D0YufldU7aPuGjXzFpMIdxcOTNynqc9ZVMSYn
	 wF07cIRlQNFptVHawiUvKtPRfXEnKWBvklY7YAWSogIQKm16QKNKUYWTVPFo4uI9zbc2T
	 5TeKth+77a3lZI9q2/detBgbhdJOAhXzUO8b7IS1V4oANMuvY+iwjB0Cxy29dMNXPPiaI
	 AQ79zmz8/Vvouhfe8A9/XWqrZfjgra/eIQkNX9IBwjIYlx1usevjNLzmvzXRA98s9lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fcx7ZgHJ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7E3606A31A
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 17:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB7E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fcx7ZgHJ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa699ce1cso3696041eec.1
        for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 09:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798048590; x=1798653390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YwhHCIMkaaHJTmZeqnluVVIWaBHxGVgr5tZk0EwSGNA=;
        b=fcx7ZgHJVbjqpkbYN3MGy9CgsHIgEebDadGkWsHV8LVBgokSRnI1ifz9/vzo4TUSi4
         Ti3CXu0Dbq2sk3YKIle+El/fIFFB8u3mdYbM9J6hvXnY+5a8x9Npp9Rb236Y0EFp9OsP
         VP9Mouvd49qTuMBhLq4n2jxWb/zbrtVb/MBKtuofcuQ27oxol2L5dD4sEL3O8GqwBCon
         Nvoop7J53NuA9reTpaYEu135XHqW6ZM75VjUV8y3W93T14Hil9mhslm0W2N82vXBFG06
         JNJt1Ec2k1O0TsSWhlfDSBJWS9rw6FeLVx6nK0KtgPVVvpCOLpUlN28M563kZK3bHGjU
         nWvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048590; x=1798653390;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YwhHCIMkaaHJTmZeqnluVVIWaBHxGVgr5tZk0EwSGNA=;
        b=Fa7T7esO/PtS24yU+w0aUznWiRnmMBfuNIN3CUKHemUsLmpa9+RW3hjNfRPrAIL8pL
         i0Jn9YpBL8Ocu3+5Gw0oRCGpva8JN8hm32Lkx0S8LjtCtIMvI952bWF8xsu0pljo+7Fw
         ChbXdBjDnEtMkyNG6x8eyth6Bg+2MNjcHGUPCrWJQNK0Nt7iUsLx7YtIrrdEYXFVssOQ
         Yg6GobIb5I+ziF5pwk9SvbbbzFf03tP0Tv8ITDK02WsAGLTtS3rUw6tj8ULMTWq/UnvB
         PBJ92sD7QMVUF0iovzJnLKByXXbwCEyXMqELUZvX+5iVoXYCnuRFP975KC27zCrTg80F
         1xBw==
X-Forwarded-Encrypted: i=1; AL+hErGtXsZJ/4Wj0SQqu+s6H9KTvZCAyeb5QsZcuBS7WAsyqijWRqZ4f69vXzGeQoEth65ruFTvOgBtaD+BKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2SyB5J0pLUFd8nMFe8RUddVbxJhxGKK5C1hW7ogkeUR+az1iX
	cBEAA5+FhkqL3dlMN08Ryq/VZjjGQUPdYsenP61ft4uUVAsA+q2Z5t32GiN2l8DJxmg=
X-Gm-Gg: AZFdTZeIvGZjx4fU7TX6YQZdyacOA+DPu72x0oGZMwUSylGdE9hCwSLz9L75urpCINf
	RdtDDVHNPNIDsCmB/J/m0q90kw+qo5LR8pJc5Qu0aj1Ep6qNxRq5jZa+2ZCt/dM8XLWdYuInOiw
	e9RwelzvlpLCqwmA8J4YNetUdNZ3nFvMTn4ZfoLEpfYD4SAHCQp27nus/VGaRlBKUkJY7dcmdb8
	XtUNeuWC3V+0AU8/5jJX3oY1lrWzW/UVlXLBFbQ2gNUW0MqmDwt8K7bBREWAUFvyiVvx0CUJfdf
	GjMTIf/aSSXIkYj0Fa8aPtSKgZCwT2K748EJPoNpnuCcb7EY/kb939vTMFI0vpypvukpVoyN1KG
	AWhQY3xD0BqaeUieksy9HWFZ8z8FEGncyH4WxqVdYBh22nx7BNvMo67CiS4hshNIjxKrJPjKKWd
	aWnQA1LoEdlKax5MR/l0/6zMXSzrBZGmHJxecfY/Snr9w2/2x/fAv0aAER7sj5T6nEb5lnY+aLR
	NmmiJt6P61Q5vHCRtvOtDneNAnyfk9QtCaVvFFBcCGQ6w5yTNxTYJ/mSyml3KxD6UMpN5g851GP
	jnQBGQ3yGzUMH5s8gyIMcqxC3VbYXzW1nBq3Air0hYjm5KFT3qADfUu/4XaVBSDQCz59e9k+D4R
	nMcev84mtFA9RuOlY1xJeFqD73XO4PwfcKk8fyrWjUxd8slDKmI69/Xkejentq2/iF+4BJlPf
X-Received: by 2002:a05:7300:818d:b0:369:5583:bf4c with SMTP id 5a478bee46e88-38b278fca2fmr9834004eec.28.1798048589802;
        Wed, 23 Dec 2026 09:56:29 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm19265957eec.15.2026.12.23.09.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:56:28 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Caleb Sander Mateos <csander@purestorage.com>
Cc: Christoph Hellwig <hch@infradead.org>, Keith Busch <kbusch@kernel.org>, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261121042743.1139584-1-csander@purestorage.com>
References: <20261121042743.1139584-1-csander@purestorage.com>
Subject: Re: [PATCH v2] block/t10-pi: deduplicate
 blk_reftag_remap_{prepare,complete}()
Message-Id: <179804858837.44522.11773792002448329245.b4-ty@b4>
Date: Wed, 23 Dec 2026 10:56:28 -0700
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


On Fri, 20 Nov 2026 21:27:42 -0700, Caleb Sander Mateos wrote:
> blk_set_{t10,ext}_map_ref() and blk_set_{t10,ext}_unmap_ref() are
> identical except that one updates the PI ref tag from virt to ref_tag
> and the other does the opposite. And since blk_reftag_remap_prepare()
> and blk_reftag_remap_complete() just dispatch to the corresponding
> map/unmap functions based on the PI tuple format, they too are identical
> except for the ref tag update direction.
> 
> [...]

Applied, thanks!

[1/1] block/t10-pi: deduplicate blk_reftag_remap_{prepare,complete}()
      commit: 922c671f6e6763b954ad6953f0bd6a5c4f1ebe0b

Best regards,
-- 
Jens Axboe



