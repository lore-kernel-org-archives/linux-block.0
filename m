Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551557;
	b=i04rrtu2PtPoEhPcYLL6iXY5HbRiEkIm5MjGHwfpkOGMvyZC9MILFZwCvOGLcueOrVvt
	 oUNV6EzYupglncHewL3f56T2qrMOUGODS79lhcp50tubLrvS4UYg3qDuFAI7ViejQ4lww
	 oQq2EQFfkU4gxOMBv8f+t/a8I7/nhy1hxAu4VqbCdfWSmOMp9vgW80GlkDLi6zK+zCaf4
	 JqoOOJw4yCTvZNnzQH0pj/px8syP+vSir0/RcUhOXyl2piJ+gZM+kUsziieddev3n3k1s
	 o32gZOWbRKwi/C3UIl08Jjzdgacyy6J//ZoMazUhi84LZ7kwy/JUlfwIt3AVXj7f9vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=XZD5s2AgXQs02CclDXU/VRUaOg1pD7SwaztGXmheBNo=;
	b=gEMVpTGh+Ucgh2zxVbmwiHgpXdkI2r+EhVW80xnpw9cuIGhj1cUvvk/Paq1O78QzdCLB
	 NAMP0GLfO9iGVo/Uc4vY77GKXSF43tL50SLlLTfhv0SRzJCjJKeX69RyPb2f+cL8PzD/a
	 3vhBrNirVBDr/7NjAj0y57BijqiilC/LhleHZ0my8g5XBA9BkcN1J5ZDwcdJlJiW5OW9p
	 d9JHi+YnC8pFBuXvE0u5F1jzl6LdgJgAPxUPaSbqJBei2fTRV3U1FkQZ6h0Gx+kLxl+xv
	 2bXzExJaUCOfIfCZmbPDVkd0jRtk8FtgW8jfWOJkmnTFgDal6ahbpSsG1gV0BNwazYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cmfVx1cu;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F408E606A691
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 13:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F408E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cmfVx1cu
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38adaf3b69aso6646896eec.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 05:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551556; x=1799156356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZD5s2AgXQs02CclDXU/VRUaOg1pD7SwaztGXmheBNo=;
        b=cmfVx1cuA5dG74xVxp6izU1Z8/RXMYiICpnZ6Y1g6ygtB7gggH8MV6slApI9DXYPWF
         KJjuPL0ShJWQaxrRihSq6p1bxoydijZvm+eVyEQwrq4ufCplppqrlG7akQ4yMZkRGP+e
         8AAU+MUpDqlRVq6RXwydm46vHRe+vqR/okEDyo0JGryLLAhXFX3tvsDEp0eYs/IimqGK
         5Uly9c5IXugBKrurB0EaXSA28dCa/C1FIHk1w7RxtNbwsOaH978fSIj6a25zra3BXVLS
         BEXA8y+q/UKrNrMGIPSgz1ng1bA2gvHAwggi5drg+1ojwnx9bSSKI70w/A/7M0c6/7xm
         wVMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551556; x=1799156356;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZD5s2AgXQs02CclDXU/VRUaOg1pD7SwaztGXmheBNo=;
        b=1wNRtvrbrsmF5VTYOtJEuHooAJ1HIxTmucMC5QCSa4XHNEXYd3HvAWOtVPztryTbNg
         rrMz7tecebkVZmnqAHkcYnsfVImOcTLGBPS+3TWPdJ30v2YdDZW/M2sCt5epCpLJJi0w
         SQ+FfAGQoJfPkKeTLPhPxKYqNjY/F+/ytS1AI3KhggZCVo+WSVlZJDPHMLCDKdVHIxMD
         60BHNXZ+DW4uYwbxS3mR6v1RIuf0dkp6+mCnHEscHd7FUtAawaD56xwlnn1sJ9A+9YXk
         Fohq9wm0/hDxGVf1WMMkTk6TE1DIeYlfey82zKv7Vj0FCAWwY99Rj8vTqTenZtI3Dpzh
         BAlQ==
X-Forwarded-Encrypted: i=1; AL+hErGyRnVLqf0dDXopey3V0/mku+Cp98OHYwHyln+u71tm2rCBIcqhW0qswFCFjKp1aNB+YmUoXGFbpsa+YA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHNirnaz3WWUnlG6VbM/mY58zKfRhkUFFqUEtbq1Jeeh034RePj
	qaQ9b6/oXe6pEhlJehulZaSpMUczcwmbsvzDLpA3twkZVTd6vBWrAvcbkZCk8rUcLahS/oMLd/f
	xeEAbzDU=
X-Gm-Gg: AZFdTZcU42Bt7Yxr5cE2P1RWpUtidS1tJLHwGKeGu5dqut9svAKisWQaKN5DHdypeME
	HWPkIl2duN4RlUmIZ84aegVqjjIsrC3vnLrZV+k9nPK3SlkizJdpGvjAbQHpsCPFnwx14NHPKqX
	6DDoe9a+pzhDCdz6kTA3goasyFuEiTOyn8aAYvL5YzAhI3QaJgJ7x28TG9yRKNR4vwpx53sW3wT
	3cAW3NvWxXHs/Hnh7K8GTzYBsY2shOiA4J9rpIFuHoviZOTUk8MZg7e3X4IUfUg3enhNz/9u96L
	YjCHpzy7xaJ3nZjdObJ0Awqzo7PinV36RfQ77aOFeK6+yle4Nz3Q9WnEHhwq+T3qBHA0bGo2lyg
	A3TbvhXYN6Js5FtXsW8Fpj8f6S01TIrW6nwdQ+a5tS8q8Wh5RjQh6j6XsxE/b2AeLkf6j1fxWVQ
	91P1ute/Gsc05fFBA+KqRn/DUYTsJ4jN8WOnwryPK2AAgd5SjUFOoUIKWHREcW9EMLwl+9Pl017
	odD4ym+uUE07+q6JkWAemydmdp+vWiqYy8wfj/9sSk2F8uX4lB6Tveb+cWsA8Ml9wa2GWXrxfC2
	Bna7NrN0WDee29gxzqMZPS6ukixySdAXmPEjDrLDMwkyA9mlOkneydQUUrGzpojPV59AjjCT1Nl
	Q88S5D81k9jtmJiuL0XGBHL8mnefmapgR5xjodd3hcXxezripwB+Wxk+XeLiH24kh5X/9mqE1
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id 5a478bee46e88-38b182a904amr34948947eec.13.1798551556192;
        Tue, 29 Dec 2026 05:39:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm59060626eec.23.2026.12.29.05.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:39:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Daniel Palmer <daniel@0x0f.com>
Cc: hare@suse.de, linux-block@vger.kernel.org, 
 linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261227130844.908512-1-daniel@0x0f.com>
References: <20261227130844.908512-1-daniel@0x0f.com>
Subject: Re: [PATCH] amiflop: Fix regression with multiple drives
Message-Id: <179855155560.250307.6918299372087142605.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:39:15 -0700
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

On Sun, 27 Dec 2026 22:08:44 +0900, Daniel Palmer wrote:
> Commit 0033a9b41fc2 ("amiflop: use separate gendisks for Amiga vs MS-DOS mode")
> broke having multiple floppy drives connected to an Amiga.
> 
> fd_alloc_disk() sets first_minor to (drive + system) but floppy_open() is doing
> (first_minor & 3) to get the drive number and ((first_minor & 4) >> 2) to get
> the system.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] amiflop: Fix regression with multiple drives
      commit: 8a49385642f700e3337f55fc318a3d08319e4442

Best regards,
-- 
Jens Axboe



