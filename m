Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816016;
	b=C5VDfAamJaIMqe70r0c50k7JLnzjjv0Sn2SFNp+7SLlOq+gEwCv76Hhss61sQ0yF3mLx
	 KdH35H4qob0Ycd42BM9O7TefSmW6rrMk3TeNjXORoM/6L7yg/GI5bstr9yXN7bMwGBfgV
	 aeMYTOzVnNrjuyrixtY5IUK0s8i+rSGPKuu5FVWBFhfO2WOXhHXgiZ1jdZnep7EAfPwZw
	 DfY0Y2oZEXxxgQUYT7mexjXYa1RBT5/VPAIZItbWJ76JX+/9hJBxBAMKFUwhK62Eep+zh
	 14QyU4/KIWiLfSS2PcygXnKFo3vdsR/ZGzI894s4PTrF5SabHdJlCTIvXN4571KRCSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EqwHRzFQRF803bMoBjgwJaF7cwl/sd6u4BoUVx5Omzs=;
	b=o2238yQdPg+NAWHlD2mjOJef2uuZepkA8nK8lH9bhhRIUnZEI1UPqgar+RSoKWYQRn2I
	 O1GwQYMe3cz7nxtbvSvwmcs0rUL+hn5LzNuntWeZS18lQSCrCUOAWA0EdwiyejjonU+VE
	 p26hrcytGzt187/U9X6lTEnBctI/ozRyLTJUiR+/Sn8HtYEfEHykZ+sn4129Tp2aP9mCh
	 Ym7oSDCX7cLTvu4k9E6UHxzwYHMZ4Bha9WucXL3CaOicfmrbTkjJyoJKSG9iQAx3onTjz
	 3iLFZJD2EawomortQOfzQxQlHI7Mo8qoEbFkY5RlBZ2PZcESEEbOalR0fb9R1T5eh3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Wh0fPN9X;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66A4606A32F
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 11:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B66A4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Wh0fPN9X
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso6536885e9.1
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 03:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816014; x=1797420814; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EqwHRzFQRF803bMoBjgwJaF7cwl/sd6u4BoUVx5Omzs=;
        b=Wh0fPN9XqJB90cGs9mLCH5sh9wvCgjMkigVFIA4oaw/LZHBo1sYifVQ5d/D7/thC7a
         uUHH1DuQDnFbMQFDKNEA93Qr5RLiweIv0elT/jj1fwV811zFC19UFXTMoK+OKUh670bG
         9e84wHhH03J0rNp8s67gD2sEtHpj9pqe7ACZK8CnRq4RWH70oOXGoXUJggbdLtqjzW70
         EUtzfTTTwN1pGL+4SXclaHakWQs0F4Jv6ii0HHupLJhdj5upDqSHfGciQYZ7vAljr7lJ
         zHoxmDt6ynidMPQsWRT2Zg9h8+kyKaRYJYhoJiIec05s9gnFMkEYX/Y50HYbVQ7iPdrX
         2ZUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816014; x=1797420814;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EqwHRzFQRF803bMoBjgwJaF7cwl/sd6u4BoUVx5Omzs=;
        b=VGat68v995QCd7tpV5j2etkR5A5iSJ++Mu9pNE3gMBm7QA9VsnIJ5SVpQk4RA8xIDj
         hI2Zv8khA2DqfkNPdXQ0SlzLeI/jwjYfdq46GB6I9m4m5csueo9Aze8BImiMaTl63tcU
         efnQyxestNMXGR0jTVh83Ja8ker6jbBnUowQY62Ssr1CuQwVUhAqLoyw8x0cVzAwkjNM
         d3aReujRx5shtPephmcQ7usWfjVuawqGB9UJMEb2w4AwE5bPKY3usnU+4CsJbOYqES7B
         docqL1WZC+J8QRkTXLuOQwMkwoY7bm4Vhfce1fKGYXjuqY2yJCiZgbZAIdKq1KKHS9Cj
         e7+w==
X-Forwarded-Encrypted: i=1; AL+hErE5uOA2eLYXwzM9w8ApOAbdyzeEoqGw0WUMNVUIIp0AU/vbDGALXHqxH1lyGjzG38fpuxEhfyhkPhfjZw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8p9QyPLXkUIyuFC/6fEZISLiqJNmOvyNziJBq0VQDnrumPjIXo
	jXjr+e4DoeNImwTiss+6thx2MtwL69tftA7WwwijNpW5nRLlvWJfBBANsWAcyV/1PdE=
X-Gm-Gg: AZFdTZfhaMpAd1ZwM1owP+ze1svqCsQCSNYlN0RZnrshxzFsq6RQSCpq1fP5Cg67mkf
	SwOGqFi3tv8d0FGr3n0aieMyhOsZrSbjIwRGBrqwTevBnLHxz93+XPywGz5+g8jCLD2+oNqWfIo
	pOiEZ6eUrlTQyDihzA+wPIalTVdHNu8WhAZPADawwDUdDRAjIItVdLHVIw+Dwg+kaonSRta4j/b
	FCj0+zzj3hUzbvsQ4BDxsSfxTxrU/1RWC0hQ8Gu4r3fBBiT98NhOzc8oORVyVpkm8DXDnt+Ba2O
	Rp80KV/hqRI8yEjuXtjFaF2rWfBKEW4twqUDTbe8ul+sBiG4Pe17RoT4YJ33tiJeasnvdriyN9B
	bAiqf5kcqxn/pzRGQ5myiUCn56BA6LBzGhHsFGW0LxsbNxDQMCuDbe3ocZC28DkUQf5TS14FIgc
	j0Bt3uKlva+jvOcxCaAWkiJsgcrerI+Md/kH9ak1yqcsPA7pf/0NdO/PsWgU500/H02cmkJR3wn
	oL82g5ji7QTdjAlr0XM1UwC/BC5npxn7/FinBTEcvo2rwa31IoFU+9sw96U7SFSR4gY+b/3dD/P
	lEAyDb+lSIWHOPxTl9SU0MoJyIUpCFQmdZjOawWbhPZEt1W2hkmbKMvUKwZQuSvxSd/5kJSizQ=
	=
X-Received: by 2002:a05:600c:698d:b0:4bc:5e8:80e6 with SMTP id 5b1f17b1804b1-4bc0ed3a0d8mr45875655e9.29.1796816014054;
        Wed, 09 Dec 2026 03:33:34 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:33 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH 0/4] drbd: fixes for the DRBD 9 series in for-next
Date: Wed,  9 Dec 2026 12:33:27 +0100
Message-ID: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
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

Hi Jens,

four fixes on top of the DRBD 9 series in your for-next branch, for
problems found since it was applied.

Christoph Böhmwalder (4):
  drbd: remove the unused page chain helpers
  drbd: allocate the connection's digests after its net_conf is set
  drbd: don't truncate the divisor in the c-fill-target 0 controller
  drbd: pack the trailing union of struct p_twopc_request

 drivers/block/drbd/drbd_nl.c        | 26 +++++++---
 drivers/block/drbd/drbd_protocol.h  |  2 +-
 drivers/block/drbd/drbd_sender.c    |  3 +-
 drivers/block/drbd/drbd_transport.h | 79 -----------------------------
 4 files changed, 21 insertions(+), 89 deletions(-)


base-commit: 0f9f9b83b2f99c9db645485f40ea0a56301a379a
-- 
2.56.0

