Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825302;
	b=IaDBNQ5xxfZeGpLaOOeJ9PA1kiDFAb5d9OvMJn2m1ABI/+Xvb0+Z63sJ4oYIpR2bwoR+
	 2ULwI8yIPioH8PIefpv4mqm73QUVJ+FuKmdoi9N2ux8HUnjOUVxrGShF6trVY7FHLMB/b
	 /ZvDn07wep7Sn6t9R5n85JXLCpXnhgO8kaGmG6DqXSHbLfa6jNzQeIjqPu7YVAYYrY0BT
	 peJlSCZ8l0tB3pjZ1GOfyBIpzDuW0GWgfZQSfwFHbOfUx5gGHoWQBMnatemvGz7XvWXMM
	 Lk1xUNF9IQyeLRrVtgDXrsr5Luk9O/HpFkP6IvfaG5qIF0fNuwgiv3apcbtUIrGcqZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=UJhh5CwK6pmGQrw2aetfsU3M9PQ32fDsB3oJUqwBudk=;
	b=cfOeU9xHvrsF3nm4bzPz+26Hi8vIKCBUskRZeq4VucC9xhtJqN3qXDu20tzUu23KPuyK
	 B6acoOL3XuojkHxoQYfp3/s8Gi5ZF44tDsVX6hdVNS7lfPt/fESDZaQha9XzGe1yvDGY3
	 4Oima1B/sKJEmQS8kTAhkhp7UpMx/O34O5DoKtttCbqELUZV9OZfMGnQaaq9fDS8aQ8mv
	 /ij61Y6M/kLBw07xtHQS0n1MkgVgWbY14o5it3bOCMgLA6Bnx4kg6oMosY5l7p9ybEsBm
	 iW+2CV6c6cRPORpOTbxVKYvvI8P+OzEAhngwSbTqNwwx8Cgl45BYMxZtegpD3mzpF1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Nhx2gZQU;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D8E606A336
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 14:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D8E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Nhx2gZQU
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-389abda70cbso1209057eec.0
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 06:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796825301; x=1797430101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UJhh5CwK6pmGQrw2aetfsU3M9PQ32fDsB3oJUqwBudk=;
        b=Nhx2gZQUFcgGZfQ5sbYa/ZeVAYWyxNQkPQUu9CN2pruUkzdqwaF0JACzViEr9Jagpd
         pEu1ficYzOzN668iOR0ydaLfrguQUQ6C/EtREf171IsMmSHtn1nRnwyKYNbD/MhpHR7Z
         AzfLx78fNTeAeu/xjU19i6rk0zdQi0qgCwILcjiZ320YnViLiXbazZ5Kb4GyOnHx0iEX
         65tmQzONAqcb5t/q1U7P7vqvhTyuXNw8Z94ILeTTlSBlyHW/Ho23E0KPYhNQtCOFW6s1
         JM9L/jdwnNVqdnP/yFNVVHDWTzc5kTckqvSSnmi3t6EsmVf3cnW8TgXU/J7Oi+LFvY5d
         ns1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825301; x=1797430101;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJhh5CwK6pmGQrw2aetfsU3M9PQ32fDsB3oJUqwBudk=;
        b=ljfYjsSlQ3+6zNj2s1RJM2/5KJ3upf5Ju8y15+p8Z6I8S6SwBG7N2F0eDUB71w9fIz
         YR9MmXyOSEIMLbBV3PgY4E1oi4yswHkJ2wQ3scICfsIAUEFEqxHcUHuNVJz9WIVYaC5U
         xU08LPryHx32OleTms6YlByHjZx9GbWsGdlSH5h76MaUWct/dz2ao8+/lbq2pLeQFIXv
         4asZXsx1jD+HW9I3ZPpjh6SVsuCUG5Yp6qoZ1bI+luxVEOQCZWEOQvNcL4wF5XVmd1tm
         A450td7o5dZtdxeiBcQOlxUbLrraXniePMRRCLxdZkd3/i74EwahFVV2fppe/XuMhhJw
         GnLw==
X-Gm-Message-State: AB4q+uEPunlAXrA765Sq9OpFqIe/oXAcxE7iMS81inAkgy4iXC6TP19t
	nbs6bRrjQpVii5Lbhr4WJ38qPmEUCe2nsdJJ2sRuO3opyD84HlHz2wN1Aa6j8mc07N5mJLDQ26q
	ie1bVEug=
X-Gm-Gg: AZFdTZdld3ToxY8twO8ykaOeOU+VaxJ/wDV+Ataw6o3bGOKMEsuPEto6HrrK8xDC8fO
	p5BJLZOwohDHQDFk6JelrxXs6r+Cjcvu1vBAh+gixD5p5wv9+6rkLOcO0wXIlS6tJUjr4RNUy5m
	DKuePby97SDoQijr2yDuSIFnHYbWMpCLvdyf8kKWTdDOcAbajB8IEkX369qGcNj3CcoaP1A47Rn
	H1h44VpFBGHr65aReZ8MDLBGjMpdC7ibiqQO54WORfWzSmwym+74MSpWQ24LzJlyB+sRAPSndxg
	eLSESRchMtBHiHKpg7IZvcYMcX8F6UyazfE90tOvywuE3VhCaCPCHlD60EM2yRk3iYuD3nsqXDo
	eIY7nkj2yRnF41n00zLAOvu5giqKFoz+GYaSjaOc15Yi/Q4RiVqbKTljR/KqWVPsVs49RWgX0Xn
	u6Tr0fY2LFASOIW5LZFODsnkynA6FQulzSw6TgTxK6ABtgG9Zu96ZdrOghHaPUO73NzxUC+e5WT
	5OVvmhWVhcrKorksQta3WtNMxLNv61s38O2mPvZwAU8fYnkHEOKESHLc2zSBfiWBy3RdVDaDPuf
	Fd0JD0Mrcsz5arMx5aAaOET6ic6QnbaQnEa4HADDOFdcTVJ4tb9RVxbqKcrTwdG8AEYM4nxa0h0
	sbBXu2MdnujUaSUwymeODpSLCOxNaFEQREYfLqiRYTDsdAfXt
X-Received: by 2002:a05:693c:4144:10b0:387:2ecc:c5bc with SMTP id 5a478bee46e88-389bc6667c2mr2874950eec.41.1796825300663;
        Wed, 09 Dec 2026 06:08:20 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm10142834eec.17.2026.12.09.06.08.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:08:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Andreas Hindborg <a.hindborg@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org
In-Reply-To: <20261209122150.62736-1-akkun11.open@gmail.com>
References: <20261209122150.62736-1-akkun11.open@gmail.com>
Subject: Re: [PATCH] rnull: Add license header to Makefile
Message-Id: <179682529985.9295.18014185307804419852.b4-ty@b4>
Date: Wed, 09 Dec 2026 07:08:19 -0700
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


On Wed, 09 Dec 2026 21:21:50 +0900, Akari Tsuyukusa wrote:
> Commit edd8650691c3 ("rnull: move driver to separate directory") split
> the rnull driver into its own directory, but the license header in the
> Makefile was forgotten, leaving an empty first line.
> 
> Add the GPL-2.0 license header inherited from drivers/block/Makefile.
> 
> 
> [...]

Applied, thanks!

[1/1] rnull: Add license header to Makefile
      commit: 4fdf834ac7d24d6f10d3622ab8fd4b1020fca2fa

Best regards,
-- 
Jens Axboe



