Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171609;
	b=qY5Llgq8RJlut4w+JDtUd66Csz/4oBw8HZtAJgxU90T01poDohkXeI2rItucdHXthuqs
	 kSZNzO24Eblq+0C/Dtk7ezrzoyZ6jfh/7uo9EeHcX4wiK5KqzdBnXIsnDCTuMaOk2lV2l
	 NiDBPwWUn9XYq6IB7e8+TW0hkzn3xFT/r6KxxVmX5j2ESKOTR92eW6PNVCKdWgbx5FoU/
	 nOVC4yu8BwkIIvPA2ld+pngyl9QTJPONKHCjANy8sKRVSxQirIbIdTysBKCSZQCajcBDa
	 qN6ra+T3teI2FCc6U9ZUJHAI4xCm/Nqchk45HCdnWFWO1HU/jjQsCBijkhiZfsk9JRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171609;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=wYDcWuoj6HKchpSO+optQm7RqAalTjX4QfoaSIUlIlQ=;
	b=UpEQnywMnhtquh2FSui6ORtLO5Qd02GMM5qhwHy5HmNWGciYd5iBZbtGigHXZ5umFlns
	 a6v2eZFxdbTLkxgX5V+cWe9ZkjUujtQJ0mQyI9YG5awMY1BcgxWvHEVFs+p4oamO+DL7C
	 PI3nVSYZ8Er+wQvsuVanUF2bXI87lSC4zlixElG/ZMnbzRcZJn3myxRmiFjn5K20AoDbF
	 BXpcl/LLse3GeJzx15QWp9KBwgnqqmUbZ9s/hD4qshedr8qZEhTxriz6sgLz7GXh2/7fW
	 F2gvqaXAlxmhYM65MTC4ztHTVWIxDrTTuQ9cb3+mR5vPh/r2ELHTJaff4/09/v3kNcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=xVrHsNFb;
	arc=none smtp.remote-ip=109.224.244.20
Received: from mail-24420.protonmail.ch (mail-24420.protonmail.ch [109.224.244.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185F3606A327
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 14:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 185F3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=xVrHsNFb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797171600; x=1797430800;
	bh=wYDcWuoj6HKchpSO+optQm7RqAalTjX4QfoaSIUlIlQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=xVrHsNFbeWcBQMVKERDTGKO0w2ImeLSXuGfrcKCOxSTp4F8Aq0HmzEr+SyxFdkeKR
	 KX7ub4b8RKe5m7QnT+f8VgFOtJaX5I7L5OfdbNPNtCgMB57ex4orYD6k6R0/ui7O1x
	 YCO+E0kZMbWMYZ3XftOkNBaIGh51OEXSm7IsEDEQGlPwvlz4Skv20A+vk5tsdX18JU
	 M7VZMNLC7NWi3g3K+rdEs2P2jmRP4e2niJgGHyQ5dDziqXGzT0BnLG6VzhF0G/LuWn
	 t9wfkzb35AeN8UJaTi9t96mrwmwq+8CzMzmJva55HFgtb8UC2yafTZX/YMxUgBbjAz
	 TgYGIZlNviszw==
Date: Sun, 13 Dec 2026 14:19:56 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, Miroslav Cimerman <mc@raidlab.org>
Subject: Re: [PATCH] null_blk: reset throttled state before device setup
Message-ID: <fibqkBTCDzqEP6H4sWJtF4wQCZ0ktnf_0e7mhmdkid85rzVpRf548XiamHQf70ItiWE_V_WP07qN3TcdEKw6e1UtZvhAqJ1G-qOUqMpnDpo=@raidlab.org>
In-Reply-To: <20261105014245.436826-1-mc@raidlab.org>
References: <20261105014245.436826-1-mc@raidlab.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: f39a97cee10c59f3022266df18703fd8dac57b81
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Jens,

a ping. The patch still applies cleanly to your for-next.

Thanks,
Miroslav
