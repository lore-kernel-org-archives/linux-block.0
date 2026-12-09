Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786524;
	b=DqoKmckv7t2qKBe7SKoK1brMid+PF2YyMpSiqFUUOxAPd80UcHZjhExyIheqC0l8bBaL
	 d9/LDswxPQ/HZcgm1NE05+TZeNpZnwZsBG0qdDbhzznMfRwrIdofDyrhUKw2Pv+6upXRc
	 HIafwqor7kqO88c9CEUPxTK3tg2oAhHkJ/jGjdftX5zsjOPDgsnZTQE2KtqjgnT/69dQC
	 Rixi1dvhznsBdaT2HgI2QQYPF5r7GQvlXmbjVNV8zvlocNiowoA0he/zYl71wU9Q70EAa
	 hu7/7dF98dAhFtVDgos+JcSPiepRb/XaG3cSdLO4Hxo5AWgNdCeqnM9lnENxrsPnGkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=NYrNrxZjEyj2/rP3YtwR2eDoryp426rY+aUHw0+nROk=;
	b=Jw1pZUoM+nTv/wsMJb7PDiJkNu5DVTN+aYvVV7TnnwHlr8t6rGyy71WGJ/Ls0yAiBFXv
	 iT5OqHrA+CeG15O6qjGchWS59t7TnLnMNP9zc2ZyQ6sx+Uzse6p6B/CcprPb53VMShVAs
	 +Mg7gmvYX97HFGMvHi0K4PtOQfVT61Ecd3XM7TrK1H9GsVY8bwjmrdTjfZ/UZHJhvKu03
	 aO6RKBujH43hy1dmN+RTbDxAQvao4fpCPiQBMdPQIHuS/QFP/O9KoQWspeaugjlCmaxgr
	 yClE19b2QgZPFnDyXOt5hvnsmmInGueSKSLXCbICm6KyomGackrS7tWzRIdnQz5zq2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fSMFUc3M;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4F7606A33C
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4F7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fSMFUc3M
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso654826eec.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786523; x=1797391323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYrNrxZjEyj2/rP3YtwR2eDoryp426rY+aUHw0+nROk=;
        b=fSMFUc3M8cMR/M5WDDfAapWqQoYavuozjTNN4Pf4G2bGgKm49ftK3phLt2+iznP/L+
         4DBuxKenvq8Vk/hI9ru5EYcXaPLJNp5lgSZHknR+pHRZXd4V46DdNSKjFJUJ0sL4T95c
         Ask7OCKGT2shNCnEifByHWfe5l6dA+hYAi5RqEd8WQwBHwFk97SkUcGNpwI0zeVVbXtU
         DUDTaBiSyyTCTDOD7uQ7Zp9RuLhM/PwjlrD7sqMc2rHMKwUFRm74Yw6U2LrM/Q04ShsX
         Ed3QU2cqBzNfps6bE1/CmqeKGiDdrJMjn5yO9df3sOfJaFtw8siKj8rfnUZ8t7sOGzrK
         KeHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786523; x=1797391323;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYrNrxZjEyj2/rP3YtwR2eDoryp426rY+aUHw0+nROk=;
        b=djYr9oZS84PNw7LyfbrI4ZMSyao49aLz+DQ5oqPmyj9H9zRq06CozGf+CBYn/hfHDj
         o0f1LEPWtw1IhGgYcG+1R8kS5l4plOoDi3tHykb3r3kfS0qyDLUN4UBCEa3mNEe6aQes
         diwP0/zGr3iuXgeHF25bUdpWHMfg5AXIzuxW4xeBdH/vYzLb8ldTxEG5bRGV5W4+b5Fq
         x5zJz2MEh9Oxv8PR7vBWWBb55+kDNRdjkIcXsFsZjXfDrBiJedt1Ea6aLPcnLjt73Gmc
         Prlpx2zhWAfPrwW0eyLQy3/lIWkmOfM52rNZWjnhQGASKDCehXWLxYZoZkA/i/plN/Dm
         IWNw==
X-Forwarded-Encrypted: i=1; AL+hErGqrfOzkB8uUQEDgEhOD+bTvZO15wniovC58GFl4/7PmkbW8nwt1/vEBTjiY+y65pVNIEBPXJ82rVU95A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRmEyO6t38CtlzFBNiEy7jRgP7nwRXHPrcXmR5xuRIDAB7z7Cd
	4/OHENf95nmCINnjxuwvnoAe0PzpH8AzV152C3+8FINboeDgH2jvfGn0X7z95uLUnTA=
X-Gm-Gg: AZFdTZcX4wAq4ufHfgRSZJsqX1orCUAinQqAjqQzto0FU8rywp0lH2mWs+PIpQxXehJ
	JWKe1B27Q4Wtl6fFGpF5KeAmK95sNl1FUzg5Sw8RdTirnzYGMgDNZ9vVoUHHRPsvmrlxHVbOW3s
	afbKEC1KNHA/32CjnPTiBzi7LHtQbbtm0bNHFTfhQU+WTffGnd/YgxFJnD5KnoIMl5N11Lv7JMi
	+pbMYnlN+69wOIb4hpB/93EptT44uUdZTv40mnH0PiQ4ozpzNw1yUGybOumwcOoAky1LJkzVD4i
	7dqmQWuBS+ZGXwnuwdLeg8wm674ypdO9M4Jnia7Flx7cxMuNLP6QjDOKidEq0hjyFZXQB1TncID
	O/cDRUw2xd/Ms4dAz4yKgFFDhTLMud8wJlOlfAu3Uj8X5YFJFbhuWancooT74RzbFGcPUxTKCpQ
	k0nr4KBnk42qfX0jz+RxcJSesiIvhQROzdOMZmEi/kwDpupXy1qh8ZSMBixKb925J2nArEUOPuG
	rnP8elfO7IoRBv94WYNKKrdvaeuOAPBw6wDc3Y1bPgYbp2lPPVlBJGFCStnMl/Xt2bVHfusCC+o
	1AQBDj4sY/uzM5PRhmv3vj5ATf5pWWgPdbAYnb8kOkO7vzi52bx9WZITD1nJpXB0W2PwWwa9JK9
	mOn3jY/7aVl83Vn8tG91MoiEiFQG9QaXE7vy2SiFAAvPW3R3v
X-Received: by 2002:a05:693c:69c5:b0:386:d2a2:135b with SMTP id 5a478bee46e88-389bc40ca7fmr1348758eec.39.1796786523267;
        Tue, 08 Dec 2026 19:22:03 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:01 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ming Lei <tom.leiming@gmail.com>, Sandeep Dhavale <dhavale@google.com>
Cc: kernel-team@android.com, stable@vger.kernel.org, 
 Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261207223647.472703-1-dhavale@google.com>
References: <20261207223647.472703-1-dhavale@google.com>
Subject: Re: [PATCH] ublk: set BLK_MQ_F_STACKING on tag_set
Message-Id: <179678652140.15559.2925310393557682058.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:01 -0700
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


On Mon, 07 Dec 2026 14:36:46 -0800, Sandeep Dhavale wrote:
> ublk_add_tag_set() currently omits BLK_MQ_F_STACKING from tag_set.flags,
> so blk-mq registers every ublk hardware queue on CPUHP_AP_BLK_MQ_ONLINE.
> When the last online CPU mapped to a hctx goes offline while requests
> are still in flight on that hctx, blk-mq waits for all in-flight
> requests to complete before allowing the CPU to go offline.
> 
> Because ublk requests are completed by a userspace daemon rather than
> hardware interrupts, the daemon may be unable to make progress while a
> CPU is being taken offline. For example, on Android systems where
> snapuserd uses multi-queue ublk to serve virtual A/B OTA snapshots,
> system suspend freezes userspace (including snapuserd) before
> freeze_secondary_cpus() takes non-boot CPUs offline. If an asynchronous
> read (such as readahead) remains in flight on a non-boot hctx when
> userspace is frozen, taking the last CPU of that hctx offline stalls
> waiting for the frozen daemon to complete the request until a wakeup
> event occurs or a hardware watchdog resets the device.
> 
> [...]

Applied, thanks!

[1/1] ublk: set BLK_MQ_F_STACKING on tag_set
      commit: 4fb9a1b3c51d390d76ddcddf175a48d4423db883

Best regards,
-- 
Jens Axboe



