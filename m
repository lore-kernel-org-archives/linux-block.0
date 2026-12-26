Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323751;
	b=v2zHXOjEd6it/IReJXnx3a6koMoVIB5cVf2QJWiiYm3FALacOzRlTe6b/a3hQU75Jb46
	 P/mJvUL8de2TjzK794ken33mPiRIF+n9Fhbkm4vCJzcuEd76AWPpJWDB0tWdfBII2rQhX
	 FvtOkwdXed4UFVOhsdKNB37RnJ6FUA+9f09dcYAPIOz2Ln3f0W7v3egV+ndAvo2+TGldf
	 5OaNCadWJY8+srDuS4tojedQ7pi8SPVX5Q+icZ45tvf9/OU0fzWSHExpAYjsMvvo4GR5/
	 853mckgsa4otHGUYnwpsGOl7XlW9/y4WopT41Zg56h8HacQEIxB+vPWUmsPRKwnXGVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ei5rLXFaClUwzi2u5cm3w229zv5JsknJwUQHilHTHbw=;
	b=j4PCbK2jmLAsJMAfD1V5ThdaaOEiGvACvABI2bTnDbzzgsyb8xllfSMG51FcI2HDHQkL
	 EJ1I9CDd3v8TSzWcUsN94N3LErc30JaPxegbf2JEAFZLsJZI3r76W3cCIjZoyo9noLlHd
	 xoSQk/Eo1ilOPiwwB830szdKV6XraaJvj2jXfVBX7/TK7IpE0xpLFzpCiQ5R6nF2dH3RK
	 B/oHv25DG+D9eTZ5c8hUf83NHSZ+CIFnL8Z3Mu1h0OZAm8AQXHBtgdrWzyACbk6x42xNH
	 dwLy7beord1vUVmaYsmK3sMFr3XJR8oiabQhN2ShwkQRG1t0aZ7PhKiMXOX7kmmFU7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=me1aWiff;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC399606A31F
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 22:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC399606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=me1aWiff
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8ed09eaa3so35271697b3.0
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 14:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798323750; x=1798928550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ei5rLXFaClUwzi2u5cm3w229zv5JsknJwUQHilHTHbw=;
        b=me1aWiffS+v2F7SKeI8ZT52FI2NVzdhHVnCTkLLVOVKDfgL9NGkUCdoRSWJgvrsorc
         Fbbz4SJJzb/amN6QYRCKra6nrGq+KsMh8UPvtXMIMS1vyw/HYDjlelhc3GYOQQD1w30M
         tnHj7Juhlg6ANAServ17gczCi1YRE/NhPk+MaX9fHT1Hnz7zMktZJErKJPPcKMS9yO0y
         UBHrq3Y8stM+PXn+ybZtDnDZbpH996jaC1rzSI8/ZYfCzSMc2LToUFdnmt7lmxm4iejQ
         6y99wNPdA8IahPgRi9hHtZhbe54DsPlP99ARJRWvzVgTinLz0uubgGHDuw44eQprCq53
         QDKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798323750; x=1798928550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ei5rLXFaClUwzi2u5cm3w229zv5JsknJwUQHilHTHbw=;
        b=H0BZ6GwZMKO5ma1f50AMbHivyYwMqWikza7+6tVEhNBlMFDBi/kBOWq5FEtlSLl1Q6
         N3/+LZDN/Aj449D/Hha6z4MJDnBWJiQXY7l5K6iBAXyd66ELQ5HGav/29XG4faIyYx6I
         n3mZlv6stdCO5+q2VDckybRH5KyHbLdODPXDAUrMGdlTNe4BAg5mL10GMVZwhJvalcfK
         wRAQ44GuCVW71pl4tffqk+xWLwVCO1ipLQzGTVlY4bsROpGqqdyc2+6Ewp0uh/8TSkay
         cTtayYP5PBG4UsL6Q4SQNPAK5/Ev+ig2b2AAzYkkvnubUOF3VOQpJRsvkBdspJJO/8y0
         HWqA==
X-Gm-Message-State: AB4q+uE5fulbDtne1LcwrDZc7e3f8OlKDmZmjFYwubJR3EOUaSC0zUek
	tztC2bCgSQuho4KtSKZ9Acs3Hak3bQQXZvjIZVwmJRpPi7wSd/T9/GGw
X-Gm-Gg: AZFdTZfcwoM1tTyUX+7/B7FIHSmeEnB/857GoRMfLgmvvuF50CybRfUcEVVuUh24taH
	+9ilgknyu8CIKnGOxXc+92ttFTAJm5Y2SdpXhPIWYNzAgPUkHDiUb5ou9wDF2XPK1zyCkPnaL4z
	Rn4zV23T33iNUuj2zAaddzhtdkG5k7XTnux/RNH6Jax5An3p7/etWNEOkNgRTAUqQmGfhXjttz8
	UQJOukad+pUQvkCDhMRuJaW/+7QlH5iktpJ0aXnYiphzsX08OqqcjAfM8RIkMNjFPHy79Rd1m9a
	/V1SAn+5Vi6XrxI5i78dKpfsErvQF4PIOunlAiYlgQRR5DnLShFpYKvdCsHHWAIT0N/hV8mWWr6
	NbqvEYEMGuaMxboQcHCjkd0VZxb59S12gqeX51iCGCx6iUij+6P0jwaL6vW0GcdTBZRdFUE0mbz
	KzNZfBkTKrktGeYincRTDjn2hNk35/KrdWN41h3FPLYDirqlieuVi5UaT789H23g1JvBgtHzM7J
	o/0pS5aUw73Eey8I0Wq+fLIN0MstTbbnw8rJarzct1qIbi0VXqXxhr0fWjUemcJpTdZenokbF9t
	0WVpZpWGxCyI3rC5QIOGndyxrlsAXk4Ucjb45cUaAqkb
X-Received: by 2002:a05:690c:998d:b0:8b9:141a:c4c4 with SMTP id 00721157ae682-8b919155cbcmr52677947b3.3.1798323749784;
        Sat, 26 Dec 2026 14:22:29 -0800 (PST)
Received: from beelink ([187.13.210.239])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef411csm105043337b3.35.2026.12.26.14.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:22:29 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Justin Sanders <justin@coraid.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] aoe: two fixes for memory corruption
Date: Sat, 26 Dec 2026 19:22:21 -0300
Message-ID: <20261226222223.1613814-1-qwe.aldo@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Two independent fixes for the aoe driver, both found by testing against
a user space AoE target in QEMU on top of a79543c10b20.

Patch 1 restores the locking of the frame list teardown in
aoedev_downdev(), which races with the receive path since the function
was moved to a work item. It is unchanged from v1.

Patch 2 bounds the number of page fragments that a write frame can
need, which overflows the skb fragment array when the MTU is 9252
bytes or more.

Changes in v2:
 - patch 2: limit only the write frames, by counting bio segments in
   aoecmd_ata_rw(), instead of capping the frame size of the device.
   v1 made read frames and page-aligned write frames smaller on
   interfaces with an MTU above 9251.

v1: https://lore.kernel.org/linux-block/20261226204609.1336984-1-qwe.aldo@gmail.com/

The reproducers are not included; I can send them to the maintainers
on request. Test details and what was not tested are below the --- line
of each patch.

Aldo Ariel Panzardo (2):
  aoe: hold d->lock while aoedev_downdev() tears down the frame lists
  aoe: limit write frames to MAX_SKB_FRAGS bio segments

 drivers/block/aoe/aoecmd.c | 24 ++++++++++++++++++++++++
 drivers/block/aoe/aoedev.c |  2 +-
 2 files changed, 25 insertions(+), 1 deletion(-)

-- 
2.53.0

