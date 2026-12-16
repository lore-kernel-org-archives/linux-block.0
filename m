Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455674;
	b=rgT3Z5qwYBmsaMiRvhpLWFy0kdDXpNF/aCA+6Gchsc/4TL5rqJw5JX8KBgZZEEygssaf
	 WdaIO5MlxmO6KkprKndK8DLX1NsDDR/VWghIUK3RkWgDhfFpzevVLCt7yXH80/Zdlc+nK
	 xjPUNFZqUUfvDxAJiebk+FP8Q9KGuCCLPNKmxFXIxP2AG8/rUcdUTx0o/fZpC/7he5gAc
	 j5NgVCHdEhLrKBtvshJnyRCAu6CoEJ99hacUdlyHoMsiwUxqP2k4hKfiJKj24E6MHEnHD
	 fk816cSWMdoITqoM14W15/2yu0J+Cs1QSQKh7sP1Ib/L7bKJGjngSRazOLEKYJhQl9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=901JUpQZbRAefhFG7evN43KhvkQrH41XRNh/gnZmwqA=;
	b=l065j3/4BUvt6q8BhE8r5IUilcFflBseext1rCeBq2pKllN5z6d7vE3iDcehk0Y+Dipn
	 scPnC5eB4T47+6jtsmPIcM8MeHPvK39ETmmcpXZunkPznGOFxiA4oySDSX8AZy4iLSSyu
	 p8zlxxgQ05j8upDPKygRk26n/1hnfHrRbc7ZodugCLhsr2eXsM7Xs2v5dmdl09JRYuW3p
	 9+RaSlT+dWqqgidxCb3Co9w9J92HC6XVSn0yFyTIRyqUV00utamI+coVW4ZOeAMRHyBCx
	 Y7rEhGqUIJy2OQOTfYL53Ob/NxbdVNAp0Tp3mbD01ljEkFG4Yeatvp89Ob9BAuuO9Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lbVZcAYO;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE13E606A322
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 21:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE13E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lbVZcAYO
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4c5d8c7f326so28795b6e.1
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 13:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797455673; x=1798060473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=901JUpQZbRAefhFG7evN43KhvkQrH41XRNh/gnZmwqA=;
        b=lbVZcAYOVssicwZDXPf1XwSUNDgzp5wrq7zOE3q8EO7VNEstbRmyc0L/X901Ss/jhS
         6XO2x3024LUpzfvEUn/kieDRK6MB3jFjl3wqmNsGE4GR+I7lskiLqc1cRuDURVEvlbph
         pobdGUsdOhQduQN3/KZ04aDdLs7CP1hRomyll/lWCUm+SwCyEK8ukGkMkI9XKP3EwOYg
         HZHGjtiBh4Gkx31mM+c3xIG/pfFcOi+Q3daaqLX2IknPwciWXceGGXMIIxYcwbiEchby
         ziVNGkTCup1CT1EreC8IpSGQh3gnVClidYMMTXs/eJHCMpOrmWJYZ/ynkh8hjDNBUVYy
         h4Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455673; x=1798060473;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=901JUpQZbRAefhFG7evN43KhvkQrH41XRNh/gnZmwqA=;
        b=0qRC2OskNSs85kE3Z5tTqsYMlMHGU4xR3VpR+FoWkiYFOww0fp9q9HtM3Z4l5FVKPs
         RvHqQYV6i9Rc+/jRtpOuxBbvBGfJDIsClFsOkachrXNbWW4/Tf9Iww6xYLzXv/9QqeZZ
         rrEf1CUr2MKOXPRwXluQPv8FsehcLlynfFyplT0SHKysHUTgYKbTJt8tf6RfQW3HeZzC
         Eakg1FIk32LCFkDkfxb/+mhtStN/G52vh/1rV9B0JynibCQ/suIkl4TQDvy13NDJ9ZFI
         kRue/ZjM0IAuH/uWXRMNbllvcO1iJyJwaVe1QvV62mRKWdNVQzQ3zLKmHzkuRur7+uaG
         +Afg==
X-Forwarded-Encrypted: i=1; AL+hErFxZci6h/c5d5VV9vTl8ZFVOmTpzRoHt54T4vu4hIA6H/A7Gwvh7omW/9x1P0CfCFCYJv6W/WiCtyF9+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uENs7v58P4cQaLT24NcL+Qr9Vflh7sITtZUwfVU5DDDYEi2VsAy
	NqllVa+1JAs3L2g1xIxi9EcMrnMbYc/Dn+Dr276Uh3+LNOe7mvaOiMLULxi2PNLAXPI=
X-Gm-Gg: AZFdTZcb49LrgfTxpCIbGjUcN6DB3qNpVaPe45vBK1i6hGPL5JTdhLo1ZsyOOk/bzMb
	YzyYuXxR+nAkpAy9yz6j+TecPr/FaXDCNnaT7CTK9ckvj7fkpB8kKW6VFb+4muDL2hEk2XGstfY
	Q9d79eiMOJR+P26fL2TeSu6s6gRfkCLLNxmBWZvbrjRAxaWo6jTXbKeE7rhtsT564OfxFUX3lS7
	aG8DGVzBWN3/bZ7Zzd8o/9ffuVtPB9FrmJ76aSIdIEVLTwaiYl7I6kLE+k5aGeyTNi63KOLB4wz
	kMcUnXeQLc1FbnSx2h7QY0ovLkfRhP+SJ+NPASnZ+9b4RU52q7a1ut2O2uFj08k0B7QtQINLrqR
	lChnWiMJCUa5YA5Aa6dYrgkAX0iLwaiN91KxPXIclinKmwpBc26rqb/gvoc3cSoS69m7m57VlSG
	Fz3ebs1pEoqwMUg+srB0PQaC+3dgzIdsXiR9Hsi7D4XPqW2dLUd1owbPOZa1oyZOJejyLh3A4mS
	sYGUQCUwpxMit6ShOPmcRqDj3bEDg+RMXudjXD6pRu+amfPPPy915zge4x0WZmNpEaazgF5DTUp
	8q4MqxOfyZbFN3qZeGUlyhSt86GGqydXt9NUgmp9EcrA4bB3qvdeFQaUW/+3bUoyNrPuJ+5Ih8f
	gCgZPJ9sNxbGWS9OMWB/gOpO2HvJbkPURC8PK+xDuMHZ7PlY/H3PsZ2uw1rlnrCVVl48Q
X-Received: by 2002:a05:6808:1b29:b0:57e:b7c8:b14 with SMTP id 5614622812f47-5824260868emr3007393b6e.34.1797455672642;
        Wed, 16 Dec 2026 13:14:32 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043d496c0sm4945357b6e.7.2026.12.16.13.14.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:14:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Christoph Hellwig <hch@lst.de>, Ming Lei <tom.leiming@gmail.com>, 
 Damien Le Moal <dlemoal@kernel.org>, linux-block@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, 
 linux-xfs@vger.kernel.org
In-Reply-To: <20261216185153.1409-1-mason@kernel.org>
References: <20261216185153.1409-1-mason@kernel.org>
Subject: Re: [PATCH v2 0/3] loop, zloop, ublk: don't return BLK_STS_AGAIN
Message-Id: <179745567107.392978.5060655846824914466.b4-ty@b4>
Date: Wed, 16 Dec 2026 14:14:31 -0700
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

On Wed, 16 Dec 2026 15:46:41 -0500, Chris Mason wrote:
> This is v2 of the AI generated fix for blocking I/O that ends in
> BLK_STS_AGAIN.
> 
> The bug first showed up in XFS, which corrupts data when it retries a
> direct write after a stray -EAGAIN.  Christoph pointed out that
> BLK_STS_AGAIN is only valid with REQ_NOWAIT [1], but loop and ublk
> return it without that flag.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/3] loop: stop using errno_to_blk_status()
      commit: 85845dd5074652a5777b8e3c6901b50b91f90077
[2/3] zloop: stop using errno_to_blk_status()
      commit: 254289ad68da4ac347e9164f740352f4419226c1
[3/3] ublk: don't complete requests with BLK_STS_AGAIN
      commit: f8d8fbc25e945a5aa4aaeabe828fd28fbe86b4f7

Best regards,
-- 
Jens Axboe



