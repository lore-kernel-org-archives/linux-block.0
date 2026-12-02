Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240211;
	b=JszDmGBw/dpQoWa8R/TlsJmizOxHVrODHYzVoXM4mOiSVC3ljTu5LPg4tzIVBADI0Igl
	 3DqvSlEih/UL9gQ2kvy5XXsgeraf4xvtXd+GitwGr2It4pBMaja0R/YoTUoHAeV/4gtpN
	 rTY5PonKybUa9mr0exPDlTcrt2pkrC/lVaT2QDxx9IFmfULxgh8f4oL8uaUODSx3X9K/q
	 WPEjd96Y2XTgSs7JhJ584VnNntpPu5bsUdrugI18YK8S7Q11GL4WcSbjnITi463Gp6RON
	 uKjK8/Nho+GJFQJh6pbNyuMD6nDOyV/GSdY8hfDA9tX39PeLlVNzvOtiBkejlwOXkYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qwmOmieqOGzT4IoLKhV92eQ8oTB0H4jQlW85fEIHA+E=;
	b=l9evMdtDb8Tu8+RNUgmlfygxmnyv81gYDwWL6iodiTfJ7T+5MDtWqpuHF2mSbegIg+mg
	 eoBjjlrBSZN+N7n4WIo9RqMrS0D5zzZWUPQ9m2zlnLOPiNSZocW7mckaXFi5qA2qmEnNA
	 CSluhZ7ycW2x/BIGbc1oVfiTw0BI83jvq7nmGMDWVxexAqK4psB2uuaCUvDv2CXTR4Ic7
	 WzuIURHFhAuODRkPeDqXvq5rD4FOsoKySrn2wFIxkc80rxbZeIesNfS3nNAt4JuIXHFdv
	 9PUa0luAvJh4AYVTyZ8NPGS4aB/cNRlE1WN6GIbBPzzlo23EWFbu22bCzak6ZmnBrNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IlJIqQV+;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E93E606A32C
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 19:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E93E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IlJIqQV+
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so139287025e9.3
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 11:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796240210; x=1796845010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qwmOmieqOGzT4IoLKhV92eQ8oTB0H4jQlW85fEIHA+E=;
        b=IlJIqQV+uZGQSEtShWnZOnL3Q5KEGo7GCz9ieoPoUnIEqaMulqTJSkdkc+trK9qMe3
         oRPV57y7xENLHLu8j18lnZ+dfOGcTSnDC8LWkssirl7+YHiyuh53K2yop9jKTKXHCJ0o
         QpcjXZlbqFYsM2Hw/LBhOyVOsFea9eIkwtepNXVRTN1A2GQhVvJwDblrIUKNUsFuMGgh
         je/3lnSHRGZ2W0QuzWqM732eVUPzG6s/Z2TEku85hhkdqbBSzdfsFAnqVBZOvml1knE+
         2aopvKV13iJmto6aET57N8g2Cnnp+cgqa28jWYL7Ib3OKxcqXX231IrZoAZcSa+4gXVs
         ObSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240210; x=1796845010;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwmOmieqOGzT4IoLKhV92eQ8oTB0H4jQlW85fEIHA+E=;
        b=OLk1y02196BMHtaa6GKvVgwrghCNMyHfsUnk3wIMP8gwR/K0gQ2fOFysMdRSyVqIZs
         a29LnvaGiQTzprgsbszHZbw0CCEVz3v2TggNNk0m8STjyWy/yTtt6KK8qJzyTEfM6lGB
         QQsaFreSxPVimDJBUS1gTzaumZZ1JLa1B6TR0SK+Mae6No6TTiNJp8b4fzPBBc1v3vRT
         DbzrK2tzZBY008DXVMMn3i6KUfWZsJ+hpLp0b7lDFAI5WwyYhCN4A0mLqNRo3TC1KiMV
         gScihbmQGe7unUe4g6Z29iU+Ed6bxJVnOl9OvIuBKPWL56fq3NeFC4ojoqznf52z9ngW
         nNxQ==
X-Forwarded-Encrypted: i=1; AL+hErF5n3RO9fH9gu78NY1E8VOwe88d08BEjnV6UtvaJnW2gRf5cW5dlholo1ba8jNrq/HNarkihIRlVPlvSg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8c1q0W4TdS/rIpW4jDviY3IFV7n28AY34pTwVBgBrXF2CKuBQg
	zjdh4rXJ8dTkAthT/Ys7GPkqQHS8fhT34jLDFce9qzN7LNtjhaOCHHfi
X-Gm-Gg: AZFdTZdR10VREvh4WgSTkppC93mOewzaVm+4opRc7PujSj7mjMzZYDaQRgu+aVQocwr
	iR0S34NPAeEZI+RFuYTv/FuFqhlmvb9paLo79fMW6lpwP09JFFtiCKNC6lbjtucP92AmTtzVgLV
	6LgCuKVzs9h2MADJKol6Qezjz0OJeVf/wI84LrUm1/S1U4LGBoxNxbfGJ5qHMSDPc3F4U6DBQba
	YEA4tDTufk9DQDxhnTBq7zCydcRBTvoJOOdfedSF5MNGcdT53axLXOMDL0bbSRBrsdD1vdS1lTS
	htyf1RmD5gcDwCqAwBUWgXwqMnj8vQTV9WY8+fJiTOHlWicorQ9DHOmsEbi8of9R/slboVLnMkK
	Z8ItojDcYHf0YJ9Whdq21sIZ5fD1tgPgRDWcuiFw+djkJ82Wu0GbgX35r618SrkBsa3JuHJISNI
	VBwyp35CLkNrZRbFb8hBHuEYvgq4+Gmt1kDqpe7uKSYUVgxNLA0AzeCbOhCx4aB54SsGcXnJEl2
	0KZtfQ20G42Mh88qNchKpHEhDTnLzwo4WOZlJYsGTREIHI/JSA90lEdsdAx3hY3nswbOf2bhYS7
	hSi2ufdV783SweiOWdwEy6uLdsghUQMVO9UV
X-Received: by 2002:a05:600c:4514:b0:4bb:6823:3d3c with SMTP id 5b1f17b1804b1-4bb888169d0mr890354555e9.20.1796240209781;
        Wed, 02 Dec 2026 11:36:49 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:30f4:3c72:467d:59f3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm12466305e9.0.2026.12.02.11.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:36:49 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: syzbot+144a1c0e22e53a08ef5a@syzkaller.appspotmail.com
Cc: axboe@kernel.dk,
	cgroups@vger.kernel.org,
	josef@toxicpanda.com,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	tj@kernel.org
Subject: Re: [syzbot] [block?] [cgroups?] possible deadlock in blkg_conf_prep
Date: Wed,  2 Dec 2026 20:36:31 +0100
Message-ID: <20261202193633.1258494-1-linuxsatellite@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6a807bfd.f7a79266.2f965f.0008.GAE@google.com>
References: <6a807bfd.f7a79266.2f965f.0008.GAE@google.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#syz fix: block: don't enter reclaim under rq_qos_mutex

Commit 045cbfc369f5 (v7.4-rc1) switched the radix_tree_preload() in
blkg_conf_prep() to GFP_NOIO, which removes the blkcg_mutex ->
fs_reclaim edge of this cycle. That also covers the change proposed in
"[PATCH] blk-cgroup: use GFP_NOIO for radix tree preload in
blkg_conf_prep". syzbot has not seen the crash since the merge.

I checked it on v7.4-rc5 with a small trigger: write
"<loop0 maj:min> wiops=100" to io.max of a fresh child cgroup, once per
CPU via taskset. The splat only shows when radix_tree_preload() really
allocates, i.e. on a CPU whose preload pool was never filled, so I used
a 4-CPU guest.

- with 045cbfc369f5 reverted: lockdep reports the same blkcg_mutex /
  q_usage_counter(io) / fs_reclaim cycle, with __radix_tree_preload()
  <- blkg_conf_prep() as the new edge (2 of 2 runs);
- with 045cbfc369f5 applied: 3 of 3 runs clean.

The syzbot C reproducer did not trigger it in my guest, with or without
the fix.

The analysis was done with the help of an AI assistant (Claude); I
reviewed the results.

Björn
