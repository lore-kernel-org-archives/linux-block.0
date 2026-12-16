Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441442;
	b=Vtqfr0Ze/wj4+PMOxaQPq1jGgS245NSNNnGgKs7R3u8KcLb7g8023b5xrrQ7OECDlrJ+
	 xjrhYK0dUr8Ynw/RnhJlQNugk/OOImerSsFUxJ63/e6HPnHXZjEzBP0EW/m5rj4XI4u0U
	 TepdaH5DVxc7y71iT/HMoWe6UNi4IgxcQPjMJMue7Jf+QDJGFjowLJTCwN0XSZ0zgy0Pt
	 2MSzRio19i4/J9YWe+VfAe/yNfPARHywMgUKxouIdRW12zPuInA41R45Abfd+3w3lZD0+
	 L5z3vZzRkpwRYvrgICoVeRG5TW2MrvHbu8zAVInA9lmmKXFxefPRFQBO1RAmoMDVQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=QFAV0eZn/M98MYVjBkcNhFeQpuVZlcZL7Bb8LUSJyD4=;
	b=P+V3a6WIRXogwdukxqt40NBE2ZjBo0OmJzYI+ukVYE1yjkeMxHba7c2qPoSkRxMuh5HA
	 cvGmQK9zYeInFxLKTzDTnC3rqsZdFcky/mjQdTVTCYJSLK2O1o1ZKmBlIs62tl9DRz9YG
	 kNl+HwiTUWBoIwPwoIvazvzWkKE+UeBc4tOJNwcBVvdqXozEFG85aGdnlc7FepYjGoNeH
	 VzuCAqxDW5BkI7mHThpEjLH82siU/m0IvUCRpRIvb9X8IEN0ojtZ6y1trrD7xwjPb2bpV
	 NSZrVYANjLu1N/8szB6VgvZB4h26MF1jVlHPxVqfZvIi8pf7lPYXe4/aQso0jBLtHqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=taws0BDu;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207BD606A322
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 17:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 207BD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=taws0BDu
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4a85c656c58so1355238fac.3
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 09:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797441440; x=1798046240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFAV0eZn/M98MYVjBkcNhFeQpuVZlcZL7Bb8LUSJyD4=;
        b=taws0BDuHsOfCqkv4VSbwFFN28a3GhDWwKShocC0L3ABSpzft566iJs32sOVUmxWAv
         Qd/nmQ6prI515lu7b8ZP2PsnmFgYFfzIFM/b8EHrKMZYri5GZF6B5OcWZr5/UPtRSrSy
         g6MrkOrz944ybQ60dT2OpBSdjMwq96fSqnI1s/aOfjP2fev02mCgV4pqOHg6NWR7tgtN
         z0rPTL/AQ7nD4WOP5fqUQrNhedueSNjol7VPuyWGrPJMd5MGZoKz3elHJf06SGmdxDxz
         Ta0QZh9rlqQPS2vY/SnKqU2VpRLBs9RIyca1Mny35GTvhked5D09OgKJ8mYfwUUt+3TM
         Axig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441440; x=1798046240;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFAV0eZn/M98MYVjBkcNhFeQpuVZlcZL7Bb8LUSJyD4=;
        b=pKI9l5un9gb4770GVU8zeUJUp2EIlsHPwhMrbKsAzAChH8BuTnEiT5vBm4P0lii3vL
         23CmxTt9MywFVamX05i/URUuYerR1MlRFN/F5lZrCF1ProOEeWuIM/Ff//aCSBuH1T0w
         wbjZukBn7FLy5y/hN1jGP6yIuZahgdroUj/hzdpiHmRoJ9dGNiRTdRaIEADIF7ahXP1+
         ledNGgY/7JEz6JFYgdYzh+P1kzPdoM6r5VJweseRr6VJsD2LAfqrIJk3wvCHVZYhTjKm
         CNtpnIWc68+DIHUlx//VK2a+HG6917+/FKge1Oc9w3lBPS5ME8mJ2RJbMsGnn1o97vqf
         2CbA==
X-Forwarded-Encrypted: i=1; AL+hErHnE3JlyAQ0YCcd9DCiRSSGkCiUgEJ7eDZr6FEF3uSh4kKvlYIEl4TE3xSoJUjrqj9VZ8F4SzcsjANrdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGDZO6yszmJxxQRjBEuwz5OUZW1h8C6k4i4LcXQPCbcIQWYt/oI
	lfcEeZivGoc7Vt0RzilB6KCMwrLCuo1pnPzfHz79I4KxX2rC3T/OzrtFq0WBLyKvKQU=
X-Gm-Gg: AZFdTZf4mNX/wOPkUCS1CO8vtgec2pc7Xr/2eVyel5PNyBknVlBBMXbQLe3lSAdoUsQ
	K7J9S9YHjdrA3rAgUENKJ3OnWZGx9pN/AzdYY1f92ZOtDZuF8emKSS4vw+TGdjZe3b369/Z4mZ+
	aWdpKTAqEvNNZhFAYGVmrqyj1BCdbw1u/Ee7FakBrtHQZ1t17VaKHDYe8sC8G1xadKWSQKZ4DbJ
	Y3KMCsmNQTTaSJjuMTh0NKHIQPp2MZZthkz9bFjkLKWKivHK83Ds5ErHHqjEucmGMe+q3FoCAT0
	Q4erupJ4I+mYjhA1Q2BLpnOUZDZGXEVvpR/1k+fqJhS2tydwTWejNThhR1YBzU3TkcSb9mvEsRX
	ZHk30WpxcnSJFNmdAcXq6Y6UIB8J+8BEsPmvoWq/dPrBpY945jJ7PY6MFx+s6otDrHt6ZOY2+qP
	/iboaHRgm3uVt/5uuSJQHaH4O/KLplCsNCRkBwkXQEiKnW4RmS5np7TtYu1DYmaFeG3kQMBPLA1
	p8NamaTYupND5+fIcpuqHpt7qM7EhXsc7AH7DMO1QiT296HUnOmUf8LNVJICNwB46atJQVerlbn
	awryCMvt8f/qd2/6JcuRZ8NroSznRxA0jhGoeFzUsOb5ITK7Oi/hpptS+do+JdEVrDqULw9Ajc7
	ebyIsPhbK1prtUNESLotHjwGmlnRhd2RtSWViK7jG7peCqq41ohLcwRP41hjutnTfh/st
X-Received: by 2002:a05:6820:338f:20b0:71b:c1a8:c8ba with SMTP id 006d021491bc7-71f6d37043fmr1966709eaf.80.1797441439938;
        Wed, 16 Dec 2026 09:17:19 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659614672dsm5993704a34.4.2026.12.16.09.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:19 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Yu Kuai <yukuai@kernel.org>
Cc: Yu Kuai <yukuai@fygo.io>, linux-raid@vger.kernel.org, 
 linux-block@vger.kernel.org, Aibing Chen <chenaibing@cmss.chinamobile.com>, 
 Bart Van Assche <bvanassche@acm.org>, 
 Chandradhar Kumar <chandradhar.2003@gmail.com>, 
 Chen Cheng <chencheng@fygo.io>, Chengyu Liu <lui2012qwq@gmail.com>, 
 Chris Down <chris@chrisdown.name>, Corey Hickey <bugfood-c@fatooh.org>, 
 Hristos Nenkov <nenkov2004@gmail.com>, 
 Jack Wang <jinpu.wang@cloud.ionos.com>, 
 Konstantin Nikiforov <helllamer@gmail.com>, 
 Kyuwon Cho <kyuwoncho18@gmail.com>, Li Youhong <liyouhong@kylinos.cn>, 
 Miroslav Cimerman <mc@raidlab.org>, 
 Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>, Ni Xiao <nixiao@fygo.io>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>, 
 Sajal Gupta <sajal2005gupta@gmail.com>, 
 Sanan Hasanov <sanan.hasanov@ucf.edu>, Tal Zussman <tz2294@columbia.edu>, 
 Vasiliy Kovalev <kovalev@altlinux.org>, 
 Yingjie Wang <x-professor@outlook.com>, Zheng Shuhao <viennaoffh@gmail.com>, 
 Zhou Minqiang <zhouminqiang2@huawei.com>, 
 incharilla <incharilla@incharilla.site>, 
 Shao Mingyin <shao.mingyin@zte.com.cn>, zhanghao <zh_exit@163.com>
In-Reply-To: <20261216040809.1024309-1-yukuai@kernel.org>
References: <20261216040809.1024309-1-yukuai@kernel.org>
Subject: Re: [GIT PULL] md-7.5-20261216
Message-Id: <179744143771.335608.610499649214089700.b4-ty@b4>
Date: Wed, 16 Dec 2026 10:17:17 -0700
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

On Wed, 16 Dec 2026 12:08:09 +0800, Yu Kuai wrote:
> Hi Jens,
> 
> Please consider pulling the following changes into your for-7.5/block
> branch.
> 
> This pull request contains:

Merged into for-7.5/block, thanks!

merge commit: 7f2a0fec2e4319af70d7a063791fbd1940d45afd

Best regards,
-- 
Jens Axboe



