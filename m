Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600410;
	b=SQQllOWC6mGbzk9YVsF4PvMXbEKGVC0FGplSDuZp6QJnU0FE0tS7SWVxuuFfWhFcxynS
	 HhAd3Z3Adn45DdqsfT8Ndaqrn1mHPaiaAIaLKOxLeLLE8jnGlUUrvH8OKuzWb9ca4wMAG
	 5uuHUYJB2lUe2/ppRyrkVpuMj6MGWGC129Dl0MvJSRbd26e9X4zMnCz412pzG2uL1q9k1
	 EiyA8oycWlp2Xxywb2rxfCqVq7AuC/0fTUddpDqcsFKE4rGm8NsN7byK+0Q0GSaDGoptx
	 ngwi+cXdBAdiB4wNxgtaRwqVH3xFdMQyGRxscYklwT9he0fNo0NIOpakSr7TwkGb7Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IL7GzhQ3XSnyIrSip450JyRV+7K0btK5CLHI40htv58=;
	b=qosZ/iths/MDlTJQ30Fln7Ye3nwxb+7MkSZdeup6uKE0lBRMDFbmoSUr2ObTmw4HQ2by
	 JJh3uy6WghEeRc99Nv0X6qNLMgYe75L8/ZmB3Fb3KA7tCy10wV3Hkh7hph4Rt9UaCJZrR
	 I4GewOWqOO2ANWwtQCHW+n+K9DdPbMNVrVkQqPjxn5cux73EFC9aNHrHpxtDGmW9gMD6W
	 qMKtfhu1gxpw3iRxS9eTyY2z3eySC3j/EgTdhS95ZXret8JJ0D85+g+ZotdIc9iXncpJ0
	 5CfASgR1kbsON8JK8BUH4jJEYC6AZ6VNozem+Rps/yePlQiiWMS6M/BTA5l4nLqYZsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crusoe.ai;
	spf=pass smtp.mailfrom=crusoe.ai;
	dkim=pass header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=QiwlgEhK;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E164D606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 03:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E164D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=QiwlgEhK
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1c00498b978so3861809c88.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 19:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1798600409; x=1799205209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IL7GzhQ3XSnyIrSip450JyRV+7K0btK5CLHI40htv58=;
        b=QiwlgEhKLJF7cinT4vIT7gEZ2cvFq8lkE+0vWN5n8+LWqqI8gIwH5rB2fDYMEvl4FN
         nOrnGVvjMfxWYdAjRnl6hWdEnxlH0FEh3OEKn0fvQrbGvh9jElOgpplaqinb5vl3R6KO
         5XXQDPQnODnPElcpuI68hrX2LgXvy21fYhawUqTIV9hd4xJDAuqlYCiW0rGbDlkjwlb9
         JUBQUNQuBYPI5gklUENDu//oXyapWe5bZfJTm/b+4w0E2D/SmR1f4Yj/blrAro723u88
         bSzR4kTliSzeva2pIQr498p0rQApNyvpSHGqaDPKtTjjYBj2UUBRkEHlZoigKWilpVhB
         Iecw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600409; x=1799205209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IL7GzhQ3XSnyIrSip450JyRV+7K0btK5CLHI40htv58=;
        b=mb2HwJRbAfbAoxrzQ1jJDIqmjLwSoQFyAxtGw6E4qXyc985WkDvQgiIaWEhylNI6wM
         08t0k2dfz1uzF+ep7Rg16XwL+VEkEirNf7C5JCHYzejRmaeex7ye6eo3PXE9gjk1VKf1
         D1UjQntJLtoHLrkScjNP+PuFxhL/zdvRveXsu8Vr/lOYCF9O8a17aBj/RPxrPbCQAxM/
         28YavkCcTM0Nagwb26HQo+BTXUYlZq6Q3dVm70/5hvbB3DhmD7mUHebATJTjixoTGyzb
         LATRQ+D36JFOE35Oa+mtykJwKH4/LpCekIpNGcfEed1sYyUZSYyBlTkt/k9AZsgE4+Bd
         tsCA==
X-Gm-Message-State: AB4q+uG9FfVJjCLmj9fdkoIQ1JTCKmeOiR3iRpOAM5m8cdc5C57e5gh8
	yFpA8eWni3Fxb4wPtWkq5fjyz3JMQBfeINDQQNryztSejGq7Feb2CaacXKonYdNDL7g=
X-Gm-Gg: AZFdTZcao23q9ZFSHgYOFMbeKO2Qw4uf6pk1Mvmd7CZE53HBP+V0Qxc/jxQ2aWY0fqw
	aGsumgp8RamoF4OYz/FM6n+DPWDoO9MEurIC3RVW1JDmqkh07qLPhJTLuPJAA/Yz0HOQqKY21J5
	TaQJNshLHX7x+bWrfnU0FBR0DjfvYhLZijGBNJXdIPG/egQiQvC14JwlRTrP3iF0weDUYEA0M9m
	nn/WxTZHtmx5NNprqVtMuufo0UnSZxU3nd+Aw/k42vOw6kHj9v2T16dWZ8aL7gfsZsanGzhQAJO
	HXj0TNcxziafF9a1LbcLP94nCVA3FaFHHdHQk4/rercCBYnrm1QTi765nqH6whRmEK2CZqdOymZ
	lyDGCQnnRzxtkTtOZFqi88lVBGQCr5Yf/jAYtus0+6mtEtt7REvdSi3ryrh3utLqDr3bxASflHn
	Dhxcgoc0Jaiun7pomRUmB0c8c4XqlvItl4mR0ssclGv24OrXuvleq77hDInPNKa3/bmt4b9aBBw
	hiK1NEy5eiNoIxL0jE4U1EkBhHr8F5zXof/16xMbeD5BheVAqFpSweV8AhrFYHUoldYS2ro111X
	O5rnri13FzxreU+2wMkqfyRkLPIbvzScqEDx68kVss/UXuf+Hk3LN/GNTHMwvC5dlxy2uLUhU6r
	xiLNXUSd21L2+WrP2i4lR
X-Received: by 2002:a05:7301:2f85:b0:38a:9ce4:6c9 with SMTP id 5a478bee46e88-38b27905209mr42932633eec.8.1798600408863;
        Tue, 29 Dec 2026 19:13:28 -0800 (PST)
Received: from MBP-Saravanan-D.civet-hops.ts.net ([67.208.231.220])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm47614504eec.26.2026.12.29.19.13.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 19:13:28 -0800 (PST)
From: Saravanan D <saravanand@crusoe.ai>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	nilay@linux.ibm.com,
	linux-nvme@lists.infradead.org,
	dwagner@suse.de,
	hare@suse.de,
	sagi@grimberg.me,
	kbusch@kernel.org,
	iyamahata@crusoe.ai,
	kiyer@crusoe.ai,
	ganbalagane@crusoe.ai,
	sjpark@crusoe.ai,
	bchen@crusoe.ai
Subject: Re: [PATCH blktests v2] nvme/081: test the per-queue io_cpu sysfs attribute
Date: Tue, 29 Dec 2026 19:13:01 -0800
Message-ID: <20261230031312.7696-1-saravanand@crusoe.ai>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <avglC5DZBx6_P0M5@shinmob>
References: <cover.1794015622.git.saravanand@crusoe.ai> <20261107095350.98072-1-saravanand@crusoe.ai> <7a2bcf1c-990f-46fa-badd-dc1b14dfa96f@linux.ibm.com> <20261110115005.47367-1-saravanand@crusoe.ai> <avglC5DZBx6_P0M5@shinmob>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Nov 14, 2026 at 06:10:24PM +0900, Shin'ichiro Kawasaki wrote:
> Thanks for the patch. It looks good to me. I would like to wait for the
> corresponding kernel side patches get applied. Please ping me when the
> kernel patches land on the Linus master branch,

Both kernel patches are now in Linus' master branch. They were merged
on December 22 for v7.5-rc1.

  1545ae39e2c2 ("nvme: add per-queue sysfs directories")
  524994430562 ("nvme-tcp: allow setting per-queue io_cpu through sysfs")

nvme/081 has been taken by the tbkas test since I posted v2, so I will
send a v3 in this thread. It is rebased on the current master and
renumbered to nvme/086, because 084 and 085 are used by patches already
on the list.

Thanks,
Saravanan D.
