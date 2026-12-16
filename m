Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448017;
	b=jk9csAu55U3HI2IWEOHLFZTLeHLdbcp+OH9vZ4SnvhVjoaDget3ob5F2E6eLTUVdoYmz
	 FnUVY2gb5CFrAHVPc9fq71Y9Qd/4CLGXZAAnr6TzySaThWwrK7vIZ//1QCxbMZeAK+qhm
	 Arqrt/qqG1k12Ow5Hz+KIYfNyxNYizzsxPX44BLyLzHmzsLbsNEH/DfuJJFomlnLW2Kyb
	 nlgrrjP+RB9mRZ8sTWhBNb6V+lAXN0Fp0S6OY0D534biEq1l3xsJt4QioPneCnMIbuXzW
	 fYlSiqAWUgW9fLhxY3MvAjuvEFm8kxNYFJF+uPcOSn/XImZzSvvbWFsgMIooABgEXtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=Z9hdeuKFEefl8joDeAjjrFj9cmZjwcYI7xF4qFYOOSg=;
	b=hjVrExaw2tFdTn0x2WVrV2JCrs1llUhP4RCi/3pTZCDH49mKVuG882Fw5rN1Qx9fpm/1
	 FM4Vh43Yz/gZnqWEPF9vwEYVG4KZSO+C06L3A53oGpbYopD503vWSaT63gFoRChkSG07E
	 Ep7BWu9NEkATdBApJgBEKNmMJR+i+4j07qjOGqxVHwhmpis16Clcab1WtAlCzj/Jk8ohM
	 N0mPv1QcYrCJPeXCYh+Cp0kafuhBmojTFxkH1HtE67m4jycIIj+/9uKUFZ9nX0vvy46Z5
	 +HyLqlzZj0flPYWa9nJiOd4o1k2RlJQQmItV9p3Uk2rjvAR9hC84fJ0AwCROBlegtRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k5OUWXKF;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00E4606A321
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 19:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00E4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k5OUWXKF
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so1235988fac.3
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 11:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797448016; x=1798052816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z9hdeuKFEefl8joDeAjjrFj9cmZjwcYI7xF4qFYOOSg=;
        b=k5OUWXKFiH0a5p6gJL0cloaLTSHJY+tmOWDoFa3kQeM+T7bULrpjTAR9pBt7Zd2t4t
         9YMhjULV3DE5AaEBVSoTZaznYfVh0o5Bt9zH8tAYmXjU9/35VNKfbXpVlGhxPVjmrQP1
         mn+3ySg8wEyOCv0sRE8ELwDdeakVF1ufhE7lEypSDna/MFfHbTDDI3ZgqoIwGlZvuUyb
         biK83J75Ci04MUSPawR/W4PAO0haBcvaZrQz2e19swrCEDvvWHmw7/28+yyRDo9GqlLy
         EacuNUdRVvvjcfSFwWSIxVF+YkKWdvV3WzGAKRprPbOX/6ZTYXuc+eVDvtt+lBVXAlWI
         6MlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448016; x=1798052816;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z9hdeuKFEefl8joDeAjjrFj9cmZjwcYI7xF4qFYOOSg=;
        b=aqlKVvHsB9TXXUhRAvOca0pUwy43U6uIjDuGq4rVNQWvFQmSqV8sPYmt/Is0fNoJLy
         sAM2cZg56n+U5WuUZpJYLgf5qgkHm8jDziPSjG8m1bOkkG5x67kzffHCiw1/gbqO0RLh
         GKEppMbZQ1f6m3l4lZhUGIO7yQrm/sjmTEF3fcoPCgmJQX0PhRwBkDTmX0lBeb2vJZMh
         MDEyb6tmEw1NwgVpRd438aF6owzLe66/ZbVA3Bt+myF2HQXsRRx60mnMgY6oJuiZE21R
         7cqydlUzFQ+TIqd8Fc5eVMB3hCCqrSPaW2H2cchTgchRwTN+AbT+8WprO7INr7qaH3w9
         4r3w==
X-Gm-Message-State: AB4q+uEXpiszLDVOkf9QqH1WvSrVrundnmtT7mRAdVB5lTsNwyCuTp9U
	qmRY6ojkP3PL6r7SDx/e5oO93XMdGG3Xs9MNreB4aeNTdZunDCgSV0XJqPkAdPRgSQ4=
X-Gm-Gg: AZFdTZeE6YBoHsfwZAlTuAPT+5ax7qSFV6joHAjnBVDN04bfIfnFi/U4DunEtwIL6XD
	ycRqjpFoxUSrQ5dXoA4f5h8OVMEI29CLLs4NDhN/pMxhFLkZ/3gnMLkCoEOFAZOgY3FrzrbXibn
	WdnqVX8+WNCtBZYtRR4dfMelxrC/Z0ugQowlTslqxWeImW6zga9U8QYAE67NmWvPyOckeP9hH2W
	Rla8D4zVTAhaYQZ8PqXxtH1jVnX3J31CmnTAoqsB+ILQuO5jjtaU0krW8ztt2bwpUqPgtStkmBP
	wtkl+E3avj2AqwfXhOTIB6zIP8mPm350qJ1iadbUqEpnmasuzMKJuA5zDxyLoAyf8dEqM/R+Fun
	1BIYiXXslUuJgmwpAlmur9sdcapWCtKSVteemDHtLgBjsxesv1mdCLf7gMGKx8T5fbe/qLLE4bd
	OidxkX2T4CwBvtwEUytiDg1jW04Ax5RIS6YTaHiA75QNwHENwAyjfj/l4C31pYtAvu0l5YMqJe2
	noSmZ/e6gVTSpQ6fkuQr6oLV4sY443vc2EVi+1E0E68EqD6DN2C+t4CklFOcENKhqAY/7eJIIXp
	RA7xIVqr8nc8ApUepbPTLrsaMUidxE9DxkAsZ9wSqfX9fqJUWAUE2ZqDQlRH9jM1QwrwFugDHV9
	qEVgIWlyWztkCDY9q5kEpFQwPCefz1IdQd2vqaKlkK8kM3Dt6zTFgRrm1CABqJR7FY/v9
X-Received: by 2002:a05:6871:81d6:10b0:50a:afc9:f23c with SMTP id 586e51a60fabf-50aafc9f5e9mr1251463fac.58.1797448015839;
        Wed, 16 Dec 2026 11:06:55 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bca08b7asm5686884fac.15.2026.12.16.11.06.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:06:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Stefan Haberland <sth@linux.ibm.com>
Cc: linux-block@vger.kernel.org, Jan Hoeppner <hoeppner@linux.ibm.com>, 
 linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>, 
 Vasily Gorbik <gor@linux.ibm.com>, Ellen McIntyre <ellen@linux.ibm.com>, 
 Volkan Unal --suppress-cc=all <vunal@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261216163444.1812752-1-sth@linux.ibm.com>
References: <20261216163444.1812752-1-sth@linux.ibm.com>
Subject: Re: [PATCH 0/7] s390/dasd: FBA cleanup
Message-Id: <179744801310.363084.10561632993948980935.b4-ty@b4>
Date: Wed, 16 Dec 2026 12:06:53 -0700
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

On Wed, 16 Dec 2026 17:34:37 +0100, Stefan Haberland wrote:
> please apply the patch series for the upcoming merge window.
> It applies onto your for-next branch.
> 
> The series contains some small improvements and cleanup for the DASD FBA
> driver.
> 
> Ellen McIntyre (1):
>   s390/dasd: fix coding style issues in dasd_fba.c
> 
> [...]

Applied to for-7.5/block, thanks!

[1/7] s390/dasd: fix coding style issues in dasd_fba.c
      commit: 61458ac5e9134dbaae8c4f14c0298a7730577acf
[2/7] s390/dasd: Add device type defines for FBA devices
      commit: 1af8d9c1279da76c17369185f8ff122ea71f4296
[3/7] s390/dasd: Restrict discard support to virtual DASD devices
      commit: dbb125befe4a3980bff568ee77a1e2e97c793976
[4/7] s390/dasd: Make FBA discard support conditional per device
      commit: 21d704ed434715a08a75b3a26f148af62439b828
[5/7] s390/dasd: Fix memory leak in FBA driver initialization
      commit: 6c7ecea37194989f1bf47cd5a1551af5f659b2db
[6/7] s390/dasd: Fix dasd_vol_info_req leak on module unload
      commit: 12cd6854edbe4dcc3dabb6e0d4a91b944ed94b9c
[7/7] s390/dasd: Fix off-by-one in FBA dump_sense CCW print loop
      commit: 8fec43350b6834372b0246193694b59fa815781b

Best regards,
-- 
Jens Axboe



