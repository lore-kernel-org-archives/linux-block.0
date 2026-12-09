Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824992;
	b=Ba/gmt9LZR8/xI7nzz8rN41+Kc5tZQ41ZVAHw4HBiUnBia9cR/8qUpMZHe3fh/atHkZp
	 Zj3c+CPQm0Fei4+Y/iMvwtpKXpRkNCNgcmDDKA3Fs5ifBeviaPQw9GvxUEKc+a5x0QyjC
	 0kH/t34JAYPnzsIg/xfJiQVz1aEx5TvEtWlJ7NH+X/Bu/Q8bc7AxzfCS8wL2fIJXKjDFC
	 Ii2fgfWa3XnnQ8Ac9PTCwvvEkJp77VzYiIR9hpbFA+TUK4Mzj6z5ZjfRs/MA5FrqdH4OI
	 27yAkVdDTW4uKN4mDOHlVuw6UcWiMijliLXAIYYNdZdvs/rfmIztppBbEyBr6ZB4zpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=6Uoz3ZDc0ERkXFAFqDK4hsyI+F1ZSYYzBJviIA5F2tM=;
	b=U5SxUicBLUID+imTZHCVsFtZcYKqgyPyKaQEOv3rLYLFVGCc0m4mN0OIcU36wKMlWyw3
	 LxQRSev2yBT/S1yI9zK9rasBfEUMiQKqoTJ24O5d+XYA+c5PVeAGeNqVUK2elykxJIf0i
	 1oQgnIuSvlgZtR/L3yVgb7dkdpHxo2ymx9T00KZdzt0VWL/akvh/Jkl+I5Hz7F//jAnvT
	 SZclYDKAoohqtJGSFFefFy7+2EKTKohaPAgekgGXoBg/RvZW2rsPgHD9ieKj06DFn4ZuE
	 FeIcVPIl6gz6PV88HZs8JwPRpch2NCFSgYcin9Cxkee2uJ0bF4mhutirIyI2BMI4TcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JVRMFNno;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B3D606A33F
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 14:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B3D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JVRMFNno
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-389abda70cbso1200248eec.0
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 06:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796824991; x=1797429791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Uoz3ZDc0ERkXFAFqDK4hsyI+F1ZSYYzBJviIA5F2tM=;
        b=JVRMFNnotIlCfFzJar+qr6e7C23mHTE0bDwbAAUTF5wFGUUPjac9QWmPzH/ZGSWrN4
         KyXu+/f59J7WjFayVil0Q74a/cBEQPukLdepPXQy2tyRtK3IUUL3Z/MIUN8oL4/oFGjG
         UiuCks8+V4d/TMNAYhSz1ck5PPEkboduSP5ZP7jAlK+KNePQi2c+P+D4aMIJMo348Znf
         Cgd+q2+EFOYcYqCSdjtB0Tv4DoWKgCij4YPxBBiso5+4FDvSemk9lej21C9veUSzYRb8
         fDz2rLuWRcIQGSG//AZfXq/UW2qNzJ3G9MOdnxJ9XCaDtzQl+9l61I/GTAV5FPffBlHR
         lfvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824991; x=1797429791;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Uoz3ZDc0ERkXFAFqDK4hsyI+F1ZSYYzBJviIA5F2tM=;
        b=v99GuNrnQG2bmFZZjY7iuOO6HiLyv1EpvffcPFNttkb0UVdHt755G5oo+Ve6QbW6iF
         5NMysnM6uoLLExmoPpqITFer+YzjaS75OgA3BDWb4eSQdpm4zKM1xfe7CvFAYm2PsuXz
         Da2EEZpsbAuHjC8G/0jefeeNUJWzL5UGuhQNJ6BWr+rINc8GHlR4cDZxNUQ7udNJOunP
         XQ7ML242hdCNVk3uQ/3iXb8G5oe96lOfCMq2wix0RYasSig34eQZdrfXieoD4xVnd2jH
         aIqivX2gYM0ivmpS9KQ/G7EvG8LLjdD2onR60cXqczTRwzfxzmRUgjWh55WOhx5yVWrg
         Vetg==
X-Forwarded-Encrypted: i=1; AL+hErFiYoEHS0AJ7lDUVMarrergBU9ejdKHPRZ9Zd+UQkvVwPLWdcZ9xkXrOEfQarLT+ARQ0fusXtZXdqH2AQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFewtCZF1s1iqjCViA8+Dcpx73lOuNLC6FdTSvBiJTaQ6hmtxHh
	FnW5kk2z5IqkHcVm7HA7Mk1QY4UIvTzVl5m5YC7qZvsn9a+oi6znzO1FxmnqnW5mvq4aHL/lsxU
	E7WFJQf8=
X-Gm-Gg: AZFdTZf8F0xJKsZfz3oltDagGd9Yx+DMF7T5b0MS7IdK60AqeFjkw7l95hn/Bo+x6pm
	j4B4pm7D34+wQv2JxVffoR6+8dngMR0zN28F6SOCzEqcjtzhwD61OzVKHSu4w7d+SSkTAowmOtp
	F2I9VyeOQb9f7ygZf07roslACImSbMvOrfzHrBgxSMTQAYBDpNpft4oHRHqfgoJbZlC0w6jmFMg
	77PNLk7bqpmsS/e6cPwMtUzMPHIVs0CJyMqHwdlzjWdTV0NcKSk0+cHnz07jgpJKuVmoCau4smd
	kY3/rC8cU9eWn7WCzOGWAx4a14AUDpZ49CBuDYWAm9n13Yna5qwwC87FibQOiKSMX2QXP7+3DO/
	6jwQo+pKNUJfu/e6B5X7xWuHNhNkHiqhy0ccg/zR6MGnL6nyaJ4glvuVOzPWAuFX108EdSA29Om
	V0EccciJ6jvr4/0uaGDqmFVDvKeRK/GeRbQOMOnGc3JNUNbL+qNvK86BeEL70iHV/hA2y5YTNNK
	gu0L+fZwGP3YO+TimSf2zY0CRfjbKvaomxC5F4PsaChv4LXpCSy2f452XWMpHrCb3mgCh0sUsjg
	B66D/QG0ut3+GkQz07LXsxQI+mjqhUmhE7H6vmJG5vuzQ/NO4C/klEiZrh6oW1swtA1xMsLMvdx
	RhrqE3TUqMp+4CxcjcgIFsMZuSfyLio793NNGE4wmtt6CIaAG
X-Received: by 2002:a05:693c:23ca:b0:385:5b47:8aad with SMTP id 5a478bee46e88-389bc5d3195mr2384832eec.19.1796824990563;
        Wed, 09 Dec 2026 06:03:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm8385031eec.4.2026.12.09.06.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:03:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>
In-Reply-To: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
References: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
Subject: Re: [PATCH 0/4] drbd: fixes for the DRBD 9 series in for-next
Message-Id: <179682498886.6093.13132555855225772917.b4-ty@b4>
Date: Wed, 09 Dec 2026 07:03:08 -0700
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Wed, 09 Dec 2026 12:33:27 +0100, Christoph Böhmwalder wrote:
> four fixes on top of the DRBD 9 series in your for-next branch, for
> problems found since it was applied.
> 
> Christoph Böhmwalder (4):
>   drbd: remove the unused page chain helpers
>   drbd: allocate the connection's digests after its net_conf is set
>   drbd: don't truncate the divisor in the c-fill-target 0 controller
>   drbd: pack the trailing union of struct p_twopc_request
> 
> [...]

Applied, thanks!

[1/4] drbd: remove the unused page chain helpers
      commit: ecb3e0ac033728e1749f1e4222b7ba43fb387e90
[2/4] drbd: allocate the connection's digests after its net_conf is set
      commit: 7198b760ae4f2ad7e5740cbb60e318624788c9a2
[3/4] drbd: don't truncate the divisor in the c-fill-target 0 controller
      commit: 92fef3e21305cfbc588c76ca1184f00eb150b024
[4/4] drbd: pack the trailing union of struct p_twopc_request
      commit: 22719ed5794a43d18b66356e3b3002574660fca6

Best regards,
-- 
Jens Axboe



