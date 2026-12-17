Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542377;
	b=ug9maayC6ktlfxppt783B53EI9XJiulhWuQZ9J045lu/c5uWZnYHGH5nqj6M+ECqq8Y6
	 hmB5Y3OM1adQQbjf2cr5X12AObzHxjDYreThBwbvOUaZlsEj5UFrAg2g3115RUluLx+Pz
	 wB/wvTrjQS77eB4kuX4X0mH7GMYERSPj7DjpWeuwsPlKK+0IZUzEnKJCbcaOkqPhzawaS
	 X4O/n1sx/wP3f1Ybi8B4QLNlNp0IituKsSQz2zDmTNFsvfvopKgtQbTcT/WaeQOAJIxIx
	 l8/dAAuoiZ3s7Gfgd//f1pPj7Wq19vRLfnsgTdd03XLcnwiqp+sPf70E40Iv4VWupYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=V+SfxD6HnufaGHH6EOTTePS/LsBLINFtYtkB+ePh1Aw=;
	b=RpU5C+0W0Dn1jJOn2B5FtHLVkl+TOvRoKmSa42+sSx9XL8AKBgMIxOJ3ckaU5N7r/5O3
	 C7C86zdAVCg8WaLXl+wKR9no2fC71pLn9MSe2eCnBTWlLXr8dtx4WW7vmYmDbKYRYvtii
	 wu4qOq2Op4QHNWyH3ox1AcsMaSwb3iERxx/OrLJNQhTBn6Q0E63R19PpUM/1kw74eEC3D
	 nPnMgX+CGfE/W7kML6+OD7ROpPDx8jxv2dCweZukBGG/Nk5IzJ+iGz+zQbmf9P10pi1jZ
	 iqllQYsoYOxRhnFfcGdnzkZUhYcYBbio6+OBhY2JwHxib2+aXvUEomL+X6+r1LQNBdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="F1Saoq/5";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF70E606A332
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 21:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF70E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=F1Saoq/5
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so2046371eec.1
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 13:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542376; x=1798147176; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V+SfxD6HnufaGHH6EOTTePS/LsBLINFtYtkB+ePh1Aw=;
        b=F1Saoq/50PfdjaJHtGNNGFbrsgMP1YmIoKS8ho3CM+D3W+YC086tdt1ToS+ZmqfVaC
         lxSG3XCQp58SxChmVo5IqZbzMOQglBjkVJs5WUeUeLhU1qYknn361nCo0KSm1si4CVry
         nTD3WZEfdUVNDVPizgWNK1M32V9QT2cAWUJvncAqBh/wootYpoinN/UqOckG7jr6uqQX
         1AcrBY2y5pN1NZWKZHfF9PfqZsW9ahX77WCGniT3U1YN6wr/gS1tvHgOPP03vJPmvm0D
         VdTLF1hI/pqbx3qv0jmoyIVkM0m+koqTsidcnw6umEswBcpX1sQ7nw5KX9zCW6xmSpda
         6xBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542376; x=1798147176;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V+SfxD6HnufaGHH6EOTTePS/LsBLINFtYtkB+ePh1Aw=;
        b=r2oWN9z/gYC8rbhKtzF5gopjXjY0/KnIodQH4rA66hlEUq6DdNVo1EREpBUexC0QX5
         v07PSNHm5LExxkcVgZT4nyuzinFALwCUlNNqcJbLCK1Uq0+K2M+DYJtNwzIKFTEe3zAT
         cKpQNa6X2Z2wcIJf9r0Di1zTfve319uOaJddFOT1h79maH4HGyEJxRGilXjMZl5NKEtQ
         SGMCznCGBD+HT8oPTSVOq+mkFLxeuGAU6tt4b5w6e/pP6JIF5xGkh22iAoxvM+Zkn+Xj
         dHkDBxpLxsCb5HEuzqGWJye65Ep50zxUasAtCxY2M2SJUQHC3Imk9AzovChHxWMjmOep
         OCig==
X-Forwarded-Encrypted: i=1; AL+hErGBS7mPmmt+kGybuG0JUZlqgjZ4TIXEPZS4KIKMDVkgZJgogJoMuL4chzvN5ebnRqodRLE9db5wwf+R1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQhqmKpalMHCnnLGewOjkha5JPmFSohWrAFJu05U20NbESyyEV
	ICZRmah5cTMufa8bagay+Rnjci7asJe+Fw9r49ynTrLIEUcWZlFqJmKze6OSh3UDo18=
X-Gm-Gg: AZFdTZeIjzO4/dFE16RPmYT43yfA+lKkRccMrTYhjPPEkdyip5Tj5sbQFT9f3u5Z0+W
	z0MnflVoCBOh0WNVL6hFpyho/ASK4YSUauAMO7GzcEt2qLSWybWjYAp0u5XT0y18uBnqYNuo7/d
	3A4k0V6mpH/KmZs4H9vlMM3JjEHxgARzXyHtbsoOonofwX7tW+gH0oxr31otiNp/3jxI/K85PhN
	yXBQgDN/f0G+9l1XMsrlUYCryxXgGoacIuoDpUU2i+xGqveEbyygzTtJbp0qALtv1Jsen9R0TWK
	ecAzOHN90YcUrMNbCI3ZXYoU3JM2ThUmMnth4t2Yb15TiGaC2cs9j5ri3B2HpOFClgWSwMAfxjK
	vUMffPdjLvtXohkA6S9sWFMYDWwHB6XV+83oS8wh4e9ebKDhFOVTGOQplJGJ6RggVqag5z/Y4s3
	7HfbDZCi9mIkQd48jjKAG4tudEofZfNxjujtEIiPAPS2JXs4/UmP630pcc59ETSF3Uf/Z8yOzsE
	YEjuIP82N6PaQbi9AkR4bCz6tx1h1LMHEIlm/MxroTAPXaQGBRjYRvMqRc+VvvBQ1zOtwgdzMtx
	h+GBy/ai4NTlurYADosiIkdvySwpApOLSQPA2fqHEAO9VmNtR1GN5a/S3I5SOs9P4cWnN0+1xkU
	3lkga2PgL/uDnzyV5dF0Y8rQMyiN8UHFKVNrF+6s6kF9U3U8rgQ4yjKTdJtkDcJ6znEmX8A==
X-Received: by 2002:a05:7301:9c87:b0:389:f0ff:7dab with SMTP id 5a478bee46e88-38a7221a1b5mr4241426eec.1.1797542375822;
        Thu, 17 Dec 2026 13:19:35 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm21455958eec.20.2026.12.17.13.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:19:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Josef Bacik <josef@bacik.io>, 
 Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Cc: mchristi@redhat.com, linux-block@vger.kernel.org, nbd@other.debian.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+90895f5bfaa7243c2d20@syzkaller.appspotmail.com
In-Reply-To: <20261011033739.18434-1-ngocthang2710.1999@gmail.com>
References: <20261011033739.18434-1-ngocthang2710.1999@gmail.com>
Subject: Re: [PATCH] nbd: fail requests stuck on a dead socket when timeout
 is 0
Message-Id: <179754237495.554748.6062204109029283495.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:19:34 -0700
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

On Sun, 11 Oct 2026 10:37:39 +0700, Nguyen Ngoc Thang wrote:
> With a zero command timeout, nbd_xmit_timeout() only logs a "possible
> stuck request" message and resets the timer. A request already sent on
> a socket that has since died is never completed this way, because
> nothing will ever answer it.
> 
> That blocks nbd_set_size(), which freezes the queue while holding
> nbd->config_lock and genl_mutex. The freeze waits for the stuck request
> forever, and reconnecting a socket (which would change the cookie and
> get the request requeued) can't happen as it is handled later by the
> same reconfigure call. Everything touching the device then hangs,
> including partition scanning in udev:
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] nbd: fail requests stuck on a dead socket when timeout is 0
      commit: 33ca60b48c94425c1bdb407134dac78b223c964a

Best regards,
-- 
Jens Axboe



