Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574241;
	b=HLx18GFE5hLZyHHRiYYRsdC2l3edA38cNK7/F7OzGfNcmFcYchF2bvpNCaDFmRLIsXC2
	 0lr/Cf13+PWAZeWehpVDpzwGaQwi1ryZgZfD5he3x5+yLfshEELs6HrNyAiTFRuuZAsX/
	 DIThvPmj9YOpG4Tt67qmUjtyTmDoYn2k8m8OzpJ6WsY/uU9bHixJzE49UM2L3dITPrhcQ
	 GYnu5mF96W8++GV7KCJnb8xJbpiQ8Obm/7NiCOAewhFacv09jZ98doeIh6L1Hk0yfJ4fC
	 QRpsBbLGYyqdlq9N8kHzO9VFimTfKe8l9fV1iCjhWQvFnci9o0I6JgkqP6GAuC6/2+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ldZgc19pHZgXh6f1/ehelUPjhmcPX8itsRdErvPHnf4=;
	b=nZXwR67jH23IT2KUmWPwN03o1hlch+W3vJCoHxRaaGVCH36eLJFz0pfhEZ5NsXkc2v1F
	 vRgWCMBJNlzr6ZzVc8VovS6t5yAx/vGfTMjiOaowacRZW6FoNeH+xEDRUftxrU/CUUgC4
	 NLGFoJkSoqhmjRdTC4sTyuildkyK7WnGia22508Mag104cHPQE49PwmmdZYxvdREbmQni
	 V/s0ziOpk5gZkdeTlTVI6S6ZHIWoSpWpUcUGTzSv3/GAbysdaCgF5A/Ek7+riAFv2KNgR
	 Y3iEV26tNUnPxQ+jY3QbGKUR+qB70JipJx9hjc8FMuv/A99ZAf7dW0NQHH0TbGUAPWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=philpotter.co.uk;
	spf=pass smtp.mailfrom=philpotter.co.uk;
	dkim=pass header.d=philpotter-co-uk.20260707.gappssmtp.com header.i=@philpotter-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ITRKKAho;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC1C606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 19:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=philpotter.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=philpotter.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=philpotter-co-uk.20260707.gappssmtp.com header.i=@philpotter-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ITRKKAho
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so4188809f8f.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 11:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=philpotter-co-uk.20260707.gappssmtp.com; s=20260707; t=1798574239; x=1799179039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ldZgc19pHZgXh6f1/ehelUPjhmcPX8itsRdErvPHnf4=;
        b=ITRKKAhowNYWN8hZkX/BYpEWphvdhulbdg01jn4qf9VHd1PRTl7QSYXbm9h69gzFlv
         1olmbal23kCQGRdut1XVAQVvcu2XPujZGRxLnl0WnHgx68K1wb9aVtjJ/jJpSPvW6Yhx
         xlFRYtQAXMQRmo3CA2wtZ9Nhf6YdoGY671eOr+ECF09X+ouDTT49N9TwaOSFjmns112g
         trcZJ+pk7yXCa0Xw0yZMfutdIMW6RPXZDi/k29d7U0Kz2s+gCNlltXyX+zhVKMk/Nteu
         u85OKl9Bg7Yb6HAhAyDKtjOl2IZciA8QLANAzRQIeODDrKL4f8lHo54nZ7Zy0JrS/ZRS
         MGaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574239; x=1799179039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ldZgc19pHZgXh6f1/ehelUPjhmcPX8itsRdErvPHnf4=;
        b=r+g1ntBD1m60pfMrQ602rodvTM8kHyOGolFQsRpyPpeaYq7VqsF4B6rRnPPBHo7C83
         Raahcy74RGTOnoP+9OoH2FeZgnLg0HZb8RoH4FBkyvKIP7KK2RXDgZz23KYvxSSNJJK/
         xZH9l+7xe3yN5pEIkQ40OVdcpgokzTBG9GSZK5FjBSdngyReY2lP/59VeexDBW1ln4kW
         GWieNFY8TOJHd2zOo+sUtxp71QNuTzLG2psS7y3VPBpoYRUcZzAa4YyBlOM9QgzbPMkQ
         jYOEmRu4WZW5HQHMbH2rh5l0IfLcKumz0eZCQ7vc8OvcCWP82drlVt/WpLQJiglYNk1m
         awfA==
X-Gm-Message-State: AB4q+uGUFhN/tEJzQeS19HGWxGa1v0p6U82ohl5IpWI3Y1221Dy+7h0l
	2Q4K4yD41D9DvPn9uJECC6MinbkMx8Rb6wFULO9MNKgtiGD481VM7v2UqwLC5mEtA1ikeyQ+oRe
	nrFRMCJA=
X-Gm-Gg: AZFdTZdVtrMiwqIiLhPBxrg9s1+V1EqBeNE0Gg7wYvYsSJ15UfgIGEcm++AxX1f0T8P
	+EmxqghgIotg2KU82yehUiOoFZ6c2WXu6JnuMPKrRZ0JQeGOPko2cq3fxI8dIirz8V9pXxvwfFS
	/7oSykWEy+IlP2fAQeZrDQDip860g6NSfzskpy8cLQNl19wgrxcnVJXG+KsZqDRO0k+LX+d/Q7u
	jmJhsG4plZKhW1zM3dSoZ2QoOalkzH2o9YPJh2b61z5dzQ0wE4iKMyzm94cxcvPmu3/D9SJa/ke
	fRWlU56DR9Jq61BF+vSMr3qxz+UcYun70U0WQzieJQPb1bU8dirljDWcjfXSRMaUp/IDO2CBSM+
	EDiaUmEav3FHAU1/608DJDyB8QkLV1N/SopzouyQGVaYgZ/xcK1QGUTNEdQvFdQME+8GWdzd96y
	qLJLdTIkFcyJFZoANo+GCIJ/MwjMM49K8w25bAF86wVs5aTFwsbCSEtfTPORkmRoWzCqzqOUFnI
	g9w08lh0bqJbbdv3DWbN43KveWVi8Gmap/SxY4PfBdyLtP08Q8IKPLq4zlBOwt1kF1bFSAPpR0w
	yYXl73L5N2f9Lns1sd2YHw==
X-Received: by 2002:a05:6000:40dc:b0:4ee:af0c:4232 with SMTP id ffacd0b85a97d-4f00dbfd82amr39839379f8f.26.1798574238850;
        Tue, 29 Dec 2026 11:57:18 -0800 (PST)
Received: from KernelVM ([2001:8b0:df16::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm46619804f8f.15.2026.12.29.11.57.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:57:18 -0800 (PST)
From: Phillip Potter <phil@philpotter.co.uk>
To: axboe@kernel.dk
Cc: linux-block@vger.kernel.org
Subject: [PATCH 0/1] cdrom: new patch for inclusion
Date: Tue, 29 Dec 2026 19:57:16 +0000
Message-ID: <20261229195717.1077-1-phil@philpotter.co.uk>
X-Mailer: git-send-email 2.98.0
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

Hi Jens,

Please apply the following patch from Hoa X. Nguyen, which introduces
some validation inside cdrom_mrw_set_lba_space(). I've reviewed and
tested this myself, using a reproducer, and can confirm that in
addition to it making sense/looking good to me, it also resolves
the problem it claims to.

Many thanks in advance.

Regards,
Phil

Hoa X. Nguyen (1):
  cdrom: Validate MODE SENSE lengths in cdrom_mrw_set_lba_space()

 drivers/cdrom/cdrom.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

-- 
2.98.0

