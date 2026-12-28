Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479747;
	b=4Io9fjYWo6wS1qq+mkAtaIyRdVcH48rSqOkUGMix3gpreH9hVkRcjwhMGM2AaYmwjOKv
	 WQmZtKyP4FtoNhBWEX+ZVDLM2V5e8jPFDNHWzWtrzHDoZBR0c2Rbs2oY/STlBlh8UuTlp
	 e1ySfpM4vOmAOrU7NB/cOXwgspPgEcaXpIbKO6vWlVrs02+8opdldZzuPNCirUuQidvH5
	 oCBsCe/OZEzdYVaJO8TVdt849qDDJn7t3yc+pgMxphYYRNroeGZmK9BUkmmAsq15jQiDD
	 JUqNlfii3SsVaIdrhj5VkkQChJsDJsbbDLOA2iSbZJjPluUij6EiOM7JzhQ0cc58IJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iMA6tNgtlcgjzguVC8KqKRkH3E9qT8Zpt5ez24Zcask=;
	b=QBva4dkNt0MXxea/b5e0w/lIjuEgUTQ1vBk06S9Voys3RlrR94jfDNe/g/ngPOcnTy83
	 G3pvKRkK+f6rMJLqijaYrWjlOesFNhlvGSuCKLE1DoYH6r9ilDdtAFJz6BmmO1eZvMBlK
	 CNCgfYylvyw4QN7ilBn72+NH1bx0Qzzr5I4tyKSV1XAyxTpeXlEH7dY1BVFjG1j0uQn3b
	 /1Zb8YYiSNeITwLM/Jl1ZGzPrr8yWfK3PdIydBgaMlMmvhhe+FXIQJw9zyHHSMfN8iqaZ
	 PuTV9HZsfNTGpVWGQcfG3AOxQt+lbbb4F4w59M7RKT6yWdRWCBFTrdt8Y/EKCwHHA/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hRd1ALKw;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E54606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 17:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hRd1ALKw
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa42d64daso9258611eec.0
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 09:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798479746; x=1799084546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iMA6tNgtlcgjzguVC8KqKRkH3E9qT8Zpt5ez24Zcask=;
        b=hRd1ALKwJQJSoBpUoECfTVQL+TdYOKS4f3QNITGDbI5054tCnx+Z/Mb7y8B57RKZu2
         aOTVy/9wE6BH3sQ31w5h/mi0qn/CuGaEeOaoGgBI9Zh/oTdoQHeCcZO5jost/6mpRNVS
         ooV30LE1q3r5LTSKX5XoIGJnQgYsMlB5UlfKowmVNt+nBoSYnTmxFEYMpHieEASZY915
         WmTHpEaAmDejDRZTZtatQAO0q+1KiBDSqP0BBSEqOQxD4P9GKEUTDPODpLbYztedX0rQ
         M1yJCKb1v5mTGT9MaNSrISC7WLWG/i98DTXUZAeAp/V2YX9wOdtisexSswZXYijWOtix
         KgYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479746; x=1799084546;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iMA6tNgtlcgjzguVC8KqKRkH3E9qT8Zpt5ez24Zcask=;
        b=jnG0LNzNY5z7eG7b3cq9IVvUbcHaJ715CaNfcw2wCVdvKxJjC8B5ZCdXL87A2UlKRR
         269bT+pZ4jYKwB3JlEypxan1v66nqCOFSYBs+KGG90tzDRml0kkKI6mIapbGmCCK5ioX
         7ubai1OTuV3oMlABuVhA9d/LfPfCPMXP5QjLEqmWktipbEXDBXmRA1f90fNrl8L1wHDw
         2nAkZyitIwRaVNVnDb51oKGLJJP1ASvc+xWpNdIrh/6pQqXoao5k2uDt7q8HABW+yn9G
         z0YuGmyasRCn1B3IeIHZEJXp7zDr6REfyt3h31iA1fHD9hU9oLjcI4NPiXmGf4RFdWtX
         ZzWA==
X-Gm-Message-State: AB4q+uG8CwuDzCDPKWHUpulYz0/jZzd5YIhduXq43Ex26VIgUh3HN5ES
	gArvPqxNkJphbEyq0vx6mVZ9Kjb/4EfuLiBpLVHxd/LEBYb1D59cIMSNE9ifYgZ/4OwLi1O0hqp
	QRGpUPGs=
X-Gm-Gg: AZFdTZeP+0tiUOowauYsKL8mGHlVeFML7ZUBWLV31s20Ssx6CrLxyRpdS6f0Gg866QH
	PMyneI0lThfr1uYWowprVonQZo4f1f4IkHd9soZFt+b283R5mCQczdUs8RXimOvIRgxblt/4Cvq
	g6FrfRwI1JNMppEu/Hk5mI+EuyA+GUbDrAN8+AGlrMJBGEMbJBVYbzUxWkJFU4Sx0uZG0OygJ7k
	BvyrkzZd23pTxKjoqA3g8KIHBKP+uI8Z8PfyPh+1sc2IgaUxeaXldWeIAb9Ku4ygolN6WeEv3xP
	F8mKOR66JQOED7sXg82OwrDIxKV1TjB/K0cmCHPD1a9UGoQLfTuVxhgWrK6em9KvG1d+65wG0xY
	wYRDJMXfatVY531qyEqLiYeywdBeaReTOJXsb3HNfCvu4eK4lDYNeiteXYTlnumfJSnFcIjFHtV
	xdVCi7/psiUx6ZRmUt5yt9Lz2pzjEe9oZNTDLBcX7hr01CObnoUTyJjVnfdag+S6GTx62uSz9Ye
	8aHlXHccJ2DX9TiHQnFkFZGbgcCo4N8tYYFlClvmr3R4LCUVfMqz8UBCRI2xBE0NTX1xOOfpiIV
	DT6UOSY0gnfFfOTjErLdCDA1Wkas0QMWU0iN5mwOw2nzV/9yo6JjPfkekrMZu7StvuLtJwhaejT
	Hmm8k5te2qrtF4Fxh/gs3lh4pCiqwKJRwziCQ+jH1waIEiid+jbhiZF+gSiEbOWCOoGECOylA
X-Received: by 2002:a05:7300:cb87:b0:38d:675e:4dab with SMTP id 5a478bee46e88-38d675e4e36mr470251eec.27.1798479745561;
        Mon, 28 Dec 2026 09:42:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm89642667eec.4.2026.12.28.09.42.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 09:42:25 -0800 (PST)
Message-ID: <7102dbf7-c390-439b-a62e-0f3c7b2cd5ee@kernel.dk>
Date: Mon, 28 Dec 2026 10:42:24 -0700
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
To: lizhenqiang@kaihong.com
Cc: linux-block@vger.kernel.org, stable@vger.kernel.org
References: <20261228092243.1976723-1-lizhenqiang@kaihong.com>
Subject: Re: [PATCH] loop: validate LOOP_SET_BLOCK_SIZE argument as unsigned
 long
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261228092243.1976723-1-lizhenqiang@kaihong.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 09:22:43 +0000, lizhenqiang <lizhenqiang@kaihong.com> wrote:
> From: Chen Liming <chenliming@kaihong.com>
>
> LOOP_SET_BLOCK_SIZE passes an unsigned long ioctl argument.  The value is
> then passed to loop_update_limits(), which takes an unsigned int.  On
> 64-bit, the high 32 bits are dropped before blk_validate_limits() checks
> the logical block size.
>
> After setting loop0 to 1024, ioctl(LOOP_SET_BLOCK_SIZE, 4294967808)
> succeeds and logical_block_size becomes 512.  4294967808 is 2^32 + 512.
> An ioctl of 2^32 also succeeds and resets the size to the 512-byte
> default.  An invalid size that fits in 32 bits, such as 768, is still
> rejected.
>
> The ioctl argument used to be validated as an unsigned long, so the high
> bits could not be dropped.  That check was removed when queue limit
> validation started covering the stored block size.  Queue limit
> validation does not see bits lost in the conversion to unsigned int.
>
> Validate a nonzero ioctl argument with blk_validate_block_size() before
> updating the queue limits.  Zero continues to select the default block
> size.
>
> Fixes: 9423c653fe61 ("loop: Don't bother validating blocksize")
> Cc: stable@vger.kernel.org
> Tested-by: Chen Liming <chenliming@kaihong.com>
> Signed-off-by: Chen Liming <chenliming@kaihong.com>

Don't put your own tested-by in there, it's implicit that of course
you tested your own patch, otherwise you'd be sending untested stuff.

-- 
Jens Axboe

