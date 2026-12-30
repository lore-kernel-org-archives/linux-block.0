Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637864;
	b=IKB6ebXKojjldpkRg7ER/o/CrwIzPgMy6lMdMTwb4I1m9v3/Pla+442O02Xqqy+5PBED
	 MAr+WEi+O198JZNGguDjDUSzozqslLRK5FLVyNZ0hQnUCuX9kSBXvv9EQnS94nvA6WlrN
	 d01hMe8DLWh6+MaQG4f19SF1SWZgWU6mJhQvOzYrM9ul1W6ESZGc6aLdED0PTgwVMm7+x
	 Nx4CDh+aM6M3NueK4SEQeVKSJm00UpkfSWk4Cnoo6XfJk3Rz4OeKteh3dueLX/2fSWe8F
	 zRYR/eDqbhK+2wx6XwRUukGt7AmqCpozucGnpRexKipmQzz2O5XitOMxnCqblokAzqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=x72gdE1Xj+O4H4CE9t/4o3VP3HBGCpU1FAxEMaU9Ado=;
	b=Q/5ERm3LhPM+peSzHeqZH9Knd7euiXoKiouMLi7HEbLR9nLx0RMjm9b6q+4K2lZ9+ojS
	 hnbS9ehlMNPUEEMjoHuTd99WAcmGzm5TvPG3F8SrchdHzS/O0Z02RQNN1E3V0XwxDfONV
	 Z/wR6f0vNTb1XRE9i7+kQP+X7smCJxn0yBrHopqpZNstP823bl7sq1BExz8GE3Ehl+52O
	 n8rRumdOeFjCE5hZUW2qv/8p4nj+lWroDUdk+5dXgoPO5JbqF0ygtDLDFYJVgQyli9j1z
	 3RfWgVIcm+Mbq/vTYqqMPtZ6ZwKkQkveHyanAAXv1KuZ7V/RWsNY0HXjPOv5djdkxLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UG4YrdVN;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5853606A69B
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 13:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5853606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UG4YrdVN
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1d46385cc95so4552851c88.0
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 05:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798637863; x=1799242663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x72gdE1Xj+O4H4CE9t/4o3VP3HBGCpU1FAxEMaU9Ado=;
        b=UG4YrdVNmU8Grhao40YLYTTWSnbo7znbN6ZIixiTBr7t8T/XVzMH7bOx6zwVvErEu2
         itKUiwmWWJVFIxvYC5FJ5bc16lebnYOM247Ila4zuOlcbRA7fQVaQU4KkjiG5pPZrN6k
         shKZEP1AuINlVXmKeV4qLTkMFaIbJ6WbYmulDdOIwOOi3TBQVMpodlpyT6SUfowUl8D0
         4Ly0I1LIwCl+urwokMaWYoDNziPJFx43I4XTI1NVeio6gEPPEn8gHkua94M3HMLn7Iw/
         SWxSkPndvMtWjmy/hPpd9gNbHEKE62E5Xv0F/rHh6FoOCN+GPULELR5Kabaw/jjUsLYF
         lauA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637863; x=1799242663;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x72gdE1Xj+O4H4CE9t/4o3VP3HBGCpU1FAxEMaU9Ado=;
        b=QzxzSdcF8qGNL0pArgVrW/yRFaJbnM/1e28SCLxo/XODk9aH/vB7ZMHc52ej+k4m6K
         Ap7Z1spAPmnCurxnKGr8+PQy3eQyr944KzgkoFbpy1cFJss8QO1WPVoMuGR2JjccqbyY
         dkmGqVgQT7CJNBa9csg/vJpA2mcmk6HbR4+TcpQLkXTUW2o7YuwZDC4xM2oIflYu9ldN
         oJO32ni87Ka/lu/QpzM6XIY7/PAuxCebgJ2pcAactseD8QOT2JfbzEOI0ers1KEK234S
         PM4HKGK6oyIMQiqJTIy1S3m6m4yiGGfehHMuH9pBDoKsx44zSfoiakplDnrtafADLhOW
         fD6w==
X-Forwarded-Encrypted: i=1; AL+hErET6z8dasGbNig/RGj6qfiD4SGAMrWyGXUSarZY3xOn5gI4xTPzKuPY3rUgN+NwYB7DrzD0y2P298dMng==@vger.kernel.org
X-Gm-Message-State: AB4q+uGOHLdvcOqzj2Hsgnan1Ocv4LJ6dDI+wz1JVTn1u0yyq0l+5y0l
	xikpf2oulQd/Sm3CiRC9wX165DtVC+q8CtVEyjzYjRpWgtHXql9u/YLc0Ea6db3lEGQ=
X-Gm-Gg: AZFdTZfBZQ59WcwmeTi0Y8cZQt4loNLV9zFMy73nUV6OMuSFWbUvHnwnKUfnoSCHUmD
	EyarYNBZeKn5cRKUpPHcRlBJoeBcBMm1pQG2sv6m4hN1Es4wNMg5zkbsbxTESIK4gRWmho7WT2J
	pDD/I+zu9CRYFd76VGGP8ehpR0dKAg14eYTvRm/1LF7pafBTBjWcSjqiLRQFr+Bg1khAc8p1C3L
	B0yvh5zU/fhcLLVr9IOkexdmPCXOKKG7rBDReylmh6b9f3FfuodkSpjn//bdZmVCr0jeQRMw4VV
	41FRyLyn2UPvdpnrHdo2zTy3uBr7YjYECqRXVyXRFKGLKA+89Vwofg+jPEtQ++Wx+208oioDkKU
	3r6cjUP1gArVg0XbDydQcUtVoq3NFNgtoBydP2JARUbLOKJK+aYVTNxBdI86MuGhKrLwPdopQp/
	qKCT54CuVp/ehgo43Q3TKwa6xItOV1rXvy2O8hXZRQ2ooKPiPPvCYYFnN3d66+wABJKIaBhSAo0
	XJcUUaZ5p8BkXSAgZ+naGR6VHhSWCyz3bmIkpO04pprBPJh61A5lK9bSvMOQz5OxEwK81vtwl02
	3C5rX+bs4e1izev7wqWYwRxkBG7K+AYCYQ+NAByuN8EH7FZzTZBv9wja7VoZ46jQ7HssUc3410I
	rcEFuJ5fyOgcwTB0oNpnte0CQ6Pk97pMSHXei2SK5f3C9biVua/xcpnTV5YqYcTEPCPNNg0DR
X-Received: by 2002:a05:701a:8152:10b0:1b6:aa23:a37c with SMTP id a92af1059eb24-1c9b3738800mr27609521c88.3.1798637862753;
        Wed, 30 Dec 2026 05:37:42 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm98735641c88.14.2026.12.30.05.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:37:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Bin Luo <luob87709@gmail.com>
Cc: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
 Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <179828246311.375.7896022133591245275.null-blk-lbs-oob-v2@b4>
References: <179828246311.375.7896022133591245275.null-blk-lbs-oob-v2@b4>
Subject: Re: [PATCH v2] null_blk: clamp cache flush and discard chunks to
 PAGE_SIZE
Message-Id: <179863786193.30787.3263716314845426966.b4-ty@b4>
Date: Wed, 30 Dec 2026 06:37:41 -0700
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

On Sat, 26 Dec 2026 18:50:35 +0800, Bin Luo wrote:
> Each page tracked in a memory-backed null_blk device's cache and data
> xarrays is a single order-0 page (PAGE_SIZE). Since commit 47dd67532303
> ("block/bdev: lift block size restrictions to 64k") allows logical block
> sizes up to 64K when CONFIG_TRANSPARENT_HUGEPAGE is enabled, dev->blocksize
> can exceed PAGE_SIZE.
> 
> While copy_to_nullb() and copy_from_nullb() clamp each chunk to PAGE_SIZE
> via null_block_span(), two paths still assume dev->blocksize <= PAGE_SIZE:
> 
> [...]

Applied to block-7.5, thanks!

[1/1] null_blk: clamp cache flush and discard chunks to PAGE_SIZE
      commit: 29979962f7b2a6cfeb7bcfc13f2b9cadbc8d8b88

Best regards,
-- 
Jens Axboe



