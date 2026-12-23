Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997180;
	b=V8/MnNlg3+l4fNw3f1Hb8Ethl6112pOHfgyIpy4kt8z+1MF8Oc2AB+l8fXeey5Tiwmu+
	 a02XPXcxDxhNTpMFr/c/Cp8QvSRQyeL0tkfnl+cToe3whl4KloxUQfJGRKQwPww7/RhpZ
	 A1K0juXns6r7C5ADkVTydtlee6WdVMzIMVA45wdhqDRXH9TB+w3EWOLAVLRampyOgoRMj
	 JTijHsC8dRLyCzStRDdRKzdxWYhMfJb4cuVmP9hrL58bDsFpefMMQf8uw/xjevFFUWMhe
	 NKdByPkkqIjfIvxUVlunm4GwLoEbe8djpxmQPn6egpRriWUICetc4TZI54uPBvxVH1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Tl6gR8zgYqDBIMBwaSsalC5mHzxPksFNImpMXMfFCfI=;
	b=kFRvI1N2JtbxVxswbWRiLNqtS7PwwmvSE9I1ITXGsGn/SewV4lU/fa4HRsnZPMHBQkco
	 0vWUOwSg9jIc+DoRIOc4+CJVjrNeAOJd5YqYrUCsS8UEr47tHjQoei2bCEWj/qCqbyil4
	 7QEs8V4I7ImxUKrgPbo70Uz9txQImjDNK0Q2Q97yTQr6pKCbwi5gMVAPu+iRecpR0wiAM
	 pAeNCWDhmKcpymlnNS8a6nCWy+HsdlvyLygvyN6J0JWIPuy6FLMRxSSWuCIb2pfMtTj8F
	 kNrjHSGFYxr+uaAuG8htpHCnPMHvM0JCdlnwSOfdecKUn3JJwnrcxpWc3hL+KvdWLng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=leP3Kvrl;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1282E606A681
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 03:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1282E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=leP3Kvrl
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b546061d58so3146314c88.1
        for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 19:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797997179; x=1798601979; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tl6gR8zgYqDBIMBwaSsalC5mHzxPksFNImpMXMfFCfI=;
        b=leP3Kvrldlrfu8taSYFmCczzEfdCS/g+sqLn3iOr5zVTrajBvGwwXVuLa+6GwUyFQZ
         iDFRbuu/oDu8293N3V62caNiohGwd7tvq9+frBRzr488SPu13GI4bQWDvtd+wP0zLgo4
         pAwp8TXip9OEXNqsUv3Bc7l55jZlUVvhT/NP70by9jIok3u12IZtVCrOcFYaN3NewHKF
         pzPjKxnvKV1Ou0895xzvONNuziBqxCKcCUniXtZtb2C8ypuFRsfRX84VUBQIL8CEQByw
         pnBcuBUXRf2wsHwsp+wu0jpXnbj4xxYxjZ6Na1DseqQFCYIssJAJ+ZO4d8RRg7+A2nSA
         6GXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997179; x=1798601979;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tl6gR8zgYqDBIMBwaSsalC5mHzxPksFNImpMXMfFCfI=;
        b=PLhyl/PUVaIf5oVKtF70KFu6Gwu7SBFtm2D4cMRUPaFOCwTVPqwhVr7/QZcU39gc5r
         3NKV1Xzt4fPR0Ud6jkXhVB6QjdZ8ix9K03bgdaWyynC6pd+CpFHQQFTFcaemw0Ho1yhg
         Uc582eqSH+24ByuJZg9Xa0tc0/vG4E2aJzYOCTp5PSPvtz1phuNbQhfv5szk89+6DS1z
         Xn1wtox7+5tvNUKLBWl3RBZZx9jcba2HqCTVnaAToMbz5/juhh1JQsiWqnwQFL2dKoyV
         IL4LDS9qwISqvn2agTRqXtqjmkb6UFEj92ye3di/Ls8iB1CCOQmeAgDI+nn23U5tEGMn
         XkbQ==
X-Forwarded-Encrypted: i=1; AL+hErHB8F2Z36lGDWZOr1KHXRN2HDWSP68T0sJ0wv7pXTIetf1zuY/wvmgZ99W+U1bPcR4pQMR3tG/qqSI2Qg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVLFEP3ID7TFWiYGR5tDRIllkB0/PLSwvqsJLZp1EouOM7okN/
	YVfPXZzMWPt45wMuJPa5N4o7jxpH7HgmKphuyh4wHVFpkzCjaxnKsb13OkkyG7BAQsE=
X-Gm-Gg: AZFdTZe1B+mNdv/GrWk4ylTHkAuwYNSotr/DRS/1aX+0MaP/saF6KjoxPSpJciKwG3w
	PnAO76/Wfaj2kdUj3MEqzpi3XZ9iIq9IkNb+5c3e8faWpW6pyqKxp4aibLoy5CbAuUqol90LUyK
	C4J3s5SFZbnbnL1BtbTSp0EVN8f7LZAHkss6NWsjk4owz5c3dLjXFuK3Bwpfk4hdlkvwaBTXASh
	EbVKiafoe9wnducC5+nHO+vzXw7HSLG+62kxL1c6GYnAgL6KbA5wpEgI7JKeMulSwK4Ly2DAFpr
	oxLZWlT1hT96THxVLuNI+oEfj2XcoNBgzxSeS7RGXGbogK2tnUlN0orQLBQvmpT01y+WvhMEJqm
	N6CVS/3heyssESuM00GaTVADXnBVRxF2CveEHnUZ8He/x7pqoFQpqda9Q6LqDFFVVPPbKWzUKyl
	Q4KxLHbyEk5EBg67bVJWDDrdE7CB2ZMjEyeM6dbRdvkGQufsmA7IfrFB1O+Wrof+7gJkyBsXoKs
	8gOEVViNYGXRvUMy4RuKHnvGXqesLMl6PMpgtppD128Z6EsyM72EI3cEAgDF+eiMTwoi/4HNtYd
	3b5ULjs2omH0ADs/8OtqVVeV6K9rD+jKim2bATVp5rjTG1HIpEsp5yZoNdpQ9idxY6ypNIMhYCE
	DJPPZR2DRWoAkGgWJ3iU2DLmy+UiR7EjDQpbgqOrnNICFTPcGx6RTlwb/tSDSCWpawo4m3yZkEA
	==
X-Received: by 2002:a05:7300:bb04:b0:376:6530:248f with SMTP id 5a478bee46e88-38b278d5298mr5406021eec.24.1797997179194;
        Tue, 22 Dec 2026 19:39:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm47832472eec.24.2026.12.22.19.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:39:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 Damien Le Moal <dlemoal@kernel.org>, Bin Luo <luob87709@gmail.com>, 
 Peder Bergan <peder.bergan@gmail.com>, linux-block@vger.kernel.org
In-Reply-To: <20261219114650.118780-1-zwwe1f@gmail.com>
References: <20261219114650.118780-1-zwwe1f@gmail.com>
Subject: Re: [PATCH] null_blk: keep each copy within one logical block
Message-Id: <179799717806.12404.11456725380264510643.b4-ty@b4>
Date: Tue, 22 Dec 2026 20:39:38 -0700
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

On Sat, 19 Dec 2026 19:46:50 +0800, Chung-Wei Lan wrote:
> The memory backing marks the data in a page with one bit per logical
> block, the bit of the block's first sector: discard clears that bit,
> and a cache flush copies the blocks whose bit is set. But
> copy_to_nullb() and copy_from_nullb() use the bit of the sector where
> each copy starts, and end a copy after the logical block size or at
> the end of a page, not at the end of a block.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] null_blk: keep each copy within one logical block
      commit: b3dd5cd18d6267088abfbfed82d1017d9f6210b7

Best regards,
-- 
Jens Axboe



