Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293266;
	b=Bx+H6cLhYwRTI5ZFk2gPx1Y03D4nu+PkcgIe4le2rpFTelN1AgiRnI4TfrlJMUQKB7+A
	 E7abjaKxHvvZFu8T1+/akH/lZL9UCwQKDq2Ir7s8ouAadl5JaIxdS3/QsAuCWUufQyeX0
	 idvQN8FGcKDlkimSfQQeGsNM2L0+bSi0Z5bZroe9gclNx08hm7tpc1vLQp73iJgMUiIQu
	 djsq7HHmrHRbpsn7e43KaJZmYKPX74y59Hd1mu3iNG44V9k52RYlu5QsU2RrGXRkX+Mks
	 gFBItqM9o2xpQjh7HZlXlEJfN95/EnFxu7Q+ZE4+Ny33f/aZ+ACvgBgWA0wnM2JrAYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=6TD1bGF9xquBHh7wb5ntJPvzR77IR8ER3ZOVzqETDgM=;
	b=XYu/EBBRLd8tNVGj3KaLYfzvSavRXEdm60e9Nnz4mthj2zIexB6S8y8TaL1bZ0rPMg8S
	 +Ro8WGIC7ExkA0yLWqK/QWnJ5fp9vH8jp1o5aEekSTO+lUP2ovdXFGX5txRPKqu/6PNwQ
	 QMEntHUT9sssHiKlE771PBZHSY+UDfmcHFWa4P/T9OUFVI/Q5g5Zf/8Yf+P5T3+6BdNRy
	 eoelGhIWwg8ftWdC3QebWv8xA1dhhSaNm6zFyu59Epuz/eWhatnClgEcDihQA4QYzLxZ5
	 SgYZuZX3V7Nnn/q4iP3LV1jbLtwoHt+22k6a9W3xBBftBl1l6dX8nt8mgIUcuA0B/wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=klHCp6Fy;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2303606A31F
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 13:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2303606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=klHCp6Fy
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d387cb0a3so568769eec.1
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 05:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798293264; x=1798898064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6TD1bGF9xquBHh7wb5ntJPvzR77IR8ER3ZOVzqETDgM=;
        b=klHCp6FysnEOdyRMANZb9Mz3qOZiA4wwfUniyHaAjAzCFnpIlGshQb2uNdEqqIxeMI
         Mtv6Bt5zAl3FRObM8G11nasiAX9T+Iwelei0x9iwGI1uTJjmLWZD38b3pKeu1bbBYfWf
         HtCVqt15MXImZr9b+QE08ZbybOqwWL73FuJMhSqDbugJMboGwYIqVCgbAeek0C0+aTU1
         b2muuQg+hrrSmd0+tTk2ZH8sx4JDHh/TXvJb3MBwIHxgmAfCqZ11uGh+ZlWyrDjOTK91
         MHd1fDw1BcPuM27NYWwe1pNcck/2AFaIE8O441EHe3Dn0cS5d2xQcAwyteLuK+GjGMHm
         LrlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293264; x=1798898064;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6TD1bGF9xquBHh7wb5ntJPvzR77IR8ER3ZOVzqETDgM=;
        b=2dLqIRia6p5X3Y0lIEK7s50b7p1qRkBQEiZD1VYLs8vpEne9wb3wWseH6mHVhB2Dha
         MgpngE/c8EJBzyGh0CTAr7SIo6aGmdE9sryQQq+opKudvck8GLNd9/bDY1VP4P7KgFGA
         1kznQXBl3Ca/mmMJ6DveB8BnM9O0VCC4HR5ZzSFPRSnh5DHR5ZtZpJ3T3TlS4RO2cSze
         e/9UBH3GwLxNlWsZJvqkxQ/c1Zv2+3/Tz/2kM3p4l97Wz3BIhJkn4+gSFawEEZG1kE6a
         JIAXCtR+Mw5gGDMC6o+3dpoKn6hcMkSd5gOd3vdY4OlwIIg5atdJaYjkUEXejVVKl10X
         u0EQ==
X-Forwarded-Encrypted: i=1; AL+hErFAulcCf0GgX0Co3d8oTMZPgvld6Ijea8Nia+YHFsDCfjYXPpPeOhIv8WeIHQxVE5kr7ydXzb01cXNRyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ3ZBKm8D8XEc8rH3vlCQxmKecBVcYJ/rY+BwhRP5S7sNzRUPk
	rR6H5Z0o6ygX+q8cIzhXbo1VCri/HkZ90nEJA2KzlUTQpcgWe+uc3Re10ZtRNW70VjQ=
X-Gm-Gg: AZFdTZd5t/vd86IE3bzVXQWDHJzqIszuZ08nipSsYa+fBjWtvQ9le1lzBv0UPApVqHT
	ZXgxUqjErLDkslNZjTWgohtlpJ3AvJv9Rlct+QDO9ncwT3fnIgE9LPlaQpJWkfaRlOhMxqJwUYj
	cO3oMbp9hk19UhE1GjUl5pcm627aFNqV8SjoixxGmJ2X/f59JYzLViK5Vpe0lRi9E85eXaGXQHn
	pQej+pU2FvSOe1+tTMKQ3IMmFffxRqO7NZmdtGbEI4P0nyT6HmB4BuYQqijxRrGJxEjXzeBAh+k
	35G0EPkcaNs1tGv2WVGMYSCO0bOVAMNKM73vAgBZVLr54glD9DOZcA+J9bUmmyQ8YEf9SywxiAy
	2Dkfav1z/uBFTRlrvEJkNo0XobbmZl3CUGrpPA+6sVePCOijsD1zwaC+GTbUyKSwvQwdbXwgFiP
	uKl/icuil1hGIwSibX+4RbA8VaUZn7/Q06QVSE0/TUD0Ajr7PP6ChzcyBloecGcIVg6cUcyElfm
	q9Ka63BsD84fXv9Us/Nnf/7p74M+ViUNOJOxd7kBmKRbqCFXeAtq1ofptR5ou48rGdEK5Vl8z0T
	JuS9owAeea7Xfh6Vtl2jCvDCa7C2K98CsG/6GaWR1fULQG2N0yNk4Kilvuu7UjKaswkh6wvqSPn
	5cPqAhFb4zj3xyli4ELkqIYidHA+tphXb0Q9//eYuipZB9a5QkcicWK3pS1040aKqp3xreHm5uc
	a+NpP+gjqzv4NKE+McLQ==
X-Received: by 2002:a05:7300:b597:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38b27a7cd2dmr23021463eec.12.1798293263541;
        Sat, 26 Dec 2026 05:54:23 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm68516442eec.4.2026.12.26.05.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:54:23 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Damien Le Moal <dlemoal@kernel.org>, Miroslav Cimerman <mc@raidlab.org>
Cc: Naohiro Aota <naohiro.aota@wdc.com>, 
 Johannes Thumshirn <johannes.thumshirn@wdc.com>, 
 Chaitanya Kulkarni <kch@nvidia.com>, David Sterba <dsterba@suse.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>, 
 Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224130101.599720-1-mc@raidlab.org>
References: <20261224130101.599720-1-mc@raidlab.org>
Subject: Re: [PATCH v6 0/3] block: fix zone write plug error handling
Message-Id: <179829326256.252891.9629639361545013754.b4-ty@b4>
Date: Sat, 26 Dec 2026 06:54:22 -0700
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

On Thu, 24 Dec 2026 13:00:58 +0000, Miroslav Cimerman wrote:
> Patch 1 fixes the zone capacity helper.
> 
> Patch 2 rejects a write that starts past the zone capacity before a zone
> write plug is allocated for it. Without it, patch 3 would leave the zone
> unusable until a zone reset after such a write.
> 
> Patch 3 is the patch from v4. After a failed write, it aborts the
> plugged bios before they are sent to the device.
> 
> [...]

Applied to block-7.5, thanks!

[1/3] block: fix the zone capacity helper for a smaller last zone
      commit: 532a89ed8560acc8a2b202cce4db6758185eb455
[2/3] block: reject writes past the zone capacity before plugging the zone
      commit: 58fc1e1784c5d21b4a3938b0674b222e17b7de7f
[3/3] block: handle zone write plug errors when the bio fails
      commit: 09c6a57ac580dd4af6bcfb46911f120db68167d3

Best regards,
-- 
Jens Axboe



