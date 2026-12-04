Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375658;
	b=Ym9S/N0LhAY9m8ysAwI8nbg1m0NY2f83VU7UXo7ESnragpuJitukaRqduxyWz2nfpES1
	 adaht4j2UoDANfH2ITvWr89ry4KNuNpZ9V8/BQ1CV8BYI83B6u8CGBYaVzEO7gjdJ3UUd
	 YLybqPLSyfqvxwfOc6d9K3zrkmJVVAM6Ax+DeYpCdJH9fEt4ZTRCz4qlVFAkfQQ/cjMaY
	 Y+mRFvP2GHZcNjFaPkv1ord47zk9MNloNFsH0o6uGQVkqosSpt125m4auiENT0w8u6HO6
	 DpVY/FCN3iv62aWIUltz4/tDog5IZ1uqS2PWTbtWCDBjF5MtukqToCAFPrH5kVDK+sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ymfsupBKs2DmAEsLTSLrr2WNQaQ/om2jXs1zzQMtNp0=;
	b=jnTeeMn5o6xh+QJlQHTvUuguFkWF5VPXok7lOK6c9DbNBsoeir72ruZYdfxF1oDqdUZu
	 OYtgddQYSH/rDD/r3jHr8joapICEJooDVCJ0AQGUbkAGGiJvthqkz0y5fiIz7rqHwuHwW
	 TibBj1CRmPHwQAvjWOpGEdcxNpLmzoCIOy9QjNrC7b7qU5sUlzgHnUhrZTBRxTIxaXsox
	 p5kSDjw2hZN7To1H78FuYgNxGTduexwRA/y5SnIBnCG2BClVoa3Xcp4V+nF3USQMaRzq4
	 uvLZomcSgDNafZccdlsp/u0UL9WB5Q2S1WiZUZSuifa4Wuju3PoKysMgIf/V+mDRjHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JwdS1Y9M;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B5C606A322
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 09:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4B5C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JwdS1Y9M
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso667458f8f.2
        for <linux-block@vger.kernel.org>; Fri, 04 Dec 2026 01:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375656; x=1796980456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ymfsupBKs2DmAEsLTSLrr2WNQaQ/om2jXs1zzQMtNp0=;
        b=JwdS1Y9MwsjJLTIagf1fTZpKwHNEYNTC575vM0AoVSJEL0uhgBAXMAAbtn/K7y4sEG
         xygiiScOtlZKmidh+cloNpznTUu5WjAQ7fvmgnLfVpCLR2zqMrH3ZlwwdcQ+3TrjdHPo
         nXAcVMTkx1Ky3hVizzXzDiGjZqdDxMdEyKSy5/wzZphSLuX/luRdo87wXEVPVFnJhca9
         VBkG1188VHOv4hr2f8vohw0nLFROw2DmUa57fX/pbZZ1VrvW41GavxmKF1vBaQ3VtwK2
         g82WShzkCnOcMo68nU+8NJQplqoKchmNBRBHQ9NlZLRfHjIdEc2doGCMSzDOckZs1zU1
         hSPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375656; x=1796980456;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ymfsupBKs2DmAEsLTSLrr2WNQaQ/om2jXs1zzQMtNp0=;
        b=2V8C+eYel46iHJv9fdjELj0R85vV3tSuY14YZu/nxaqMdaNXB5Vm2h3I0NZFdGS5wT
         sGGXUY4A2aj+eDNwFh1slhnljYvitOeMw7NY4NKGG1AyYBZBiVx+fK2NnshQQMNNu0mE
         s8uZNDL6MR5NyRgVPZ2x75k3B7e7WhrgbfbBdqarU7dSFfpm60HbcnAMovHbb4HhKPma
         mmLgE5hNCOiHCBuon2z+bu7jzcK/Gy9VW6uQoJ5Yo6ocvBHtba6Xwhh+mBgaj5OltRdM
         FcyZ4dd/jQjwXEzl2agj9VSAAjz12AXy2ZKUVVW1Da8qtLKdf+aTwUXEq6VUo4+d8BZs
         7EkQ==
X-Forwarded-Encrypted: i=1; AL+hErE/PdzAj8+DqaxoSka9vmgQ3gukxdUVbaGd3Vm6jgw8A3CShqjxHMxr2xf5vyPa0T1n1Nv4ovYGPd1XJQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/QL18L+7O+uuAUNPP/LExLzPB/KRrrqI7kt22myne7uae4uaWq
	h1f4CqnaZYUJg3+BO/KWokfUS5Z5+olINgqfslwsFhejcOZzxp4KbyA99UlFObm2
X-Gm-Gg: AZFdTZeZt2wI1b2m3pbB9g/61jl0eYxGyoF/2quC0lEoU6DZYLmhGpeQmhTtiSWvmjh
	ckjTsmnn2DDrwMNBITDzKdkh70XhYnSTN7LjmonbOOI3I2ter0DE+4sGP5m3sUtoZ1ZCDfPsNep
	pwy415jEY8kX8+XrG89RsLOF0Ib11yU2C6cSipM7pamdi0028Bnq8S7aX7MYkm7N6ZDISPMAUpz
	rnLR0Ye1ZPFzaI5yA8tyzn8KENR8YNCrAb+i+gcBBz6ugi+nSC/UWpTzWLXfVU0N7CaQcOeJ9jF
	+1t3Xx+7QpHxljWWT73eqBOfGT5ZKsfJUxxZvofrvUrPSfbB4blZYJ0hm0LObi41I0tbXnnPq/H
	VwBNTr2YxBAWbzCDiOOjzK/2g76mA5mR1pdWPLPzI2GsAiXOZM1xL+pO+JRp8NrWm+6Ekdi63e1
	Tp0QDH6KwwZ7rdTgr9RxomqjQ60HOx5JhT5K3fxAZLm+KcDF+RwtC02eWizsGJex7loyhGmN2kb
	ODV/i9ZReGC115IfhY2vc09cKJCy0FA858HyrOWdVkmD8BjkK6MF+xxvvXJiqE2njvFU4jN9gy8
	UCcI4Pmco+5H/HubuJBRq3BXm3R4cqp9IG+3S8rEpCnjk+YwaSiQwplnAcCUj5P5qBYozpfJDq9
	6zXH5sG7H
X-Received: by 2002:a05:600c:4689:b0:4bb:6861:657d with SMTP id 5b1f17b1804b1-4bbeb8dd83emr23819965e9.21.1796375656057;
        Fri, 04 Dec 2026 01:14:16 -0800 (PST)
Received: from Mac ([2a01:599:a43:f7d6:f516:f48f:e861:9a3f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0a642asm24498175e9.0.2026.12.04.01.14.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:14:15 -0800 (PST)
From: =?UTF-8?q?J=C3=A1nos=20Szathm=C3=A1ry?= <szathmary.janos89@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <ming.lei@redhat.com>
Subject: Re: [PATCH] loop: only write back the backing file when direct I/O is used
Date: Fri,  4 Dec 2026 10:14:07 +0100
Message-ID: <20261204091407.81791-1-szathmary.janos89@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130083746.GA10453@lst.de>
References: <20261130083746.GA10453@lst.de>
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

On Mon, Nov 30, 2026 at 09:37:46AM +0100, Christoph Hellwig wrote:
> Looks good:
>
> Reviewed-by: Christoph Hellwig <hch@lst.de>

Hi Christoph,

Thanks a lot for the review!

What are the next steps for this patch?
