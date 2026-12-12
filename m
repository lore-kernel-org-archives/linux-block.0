Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073033;
	b=XrX2+eInbShEPuN25Hb0WPfLVcQ5shorJA/0LfCwN6+M1tkHhuRXOdqYhFbN31AwLGGc
	 gguJROCfT41pRofA+uzr22OPjvBxpnCp3/YauIj8rCE1fcAZ1q4iolj0eb1EEHi8JxYR8
	 zzQUbNN0kbq4/rTRbph8e/JcmlKMcBF9aNDKMcTbXAFYTs/pvYnN8YzCkuIamlkMAtUQI
	 Ql7dDQAVftvaaRMTzNOwU83ahTjeB11ybTi8zAbwwvX5VqgVopi1EV7a3bKBgD0J72Uy+
	 ZkGeis7DIvXmITTSPUARBqzaQbqoG8vixRdcmlXD2xcMtqLc4RQjzeVM6FEwAGv594g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073033;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Date:Message-ID:
	 X-Envelope-From;
	bh=Z5xwyVrPt6HpI4lWbIXAlwlQJb4vV0boazS5abQ1uMY=;
	b=Wm9jQkRmeO+D/2KKr53lykVAfEV3yrQFKS8i4HBgJ7b6uMcmKqjRieYq8mRoFca2Yx3Z
	 vtYj0ED+NrdMWZO/tR7DwqPIKoLIQGmu8pjv/oGNA/EtUE+9JIKspv7bI+qKFdG38wyyi
	 JzvBXYlDwypEQ3sUfJ+HvaBftPvHRq21lOMdzm46i9Lrevvy/u2OOOgbIkqH3iAHBx7O9
	 dgNsruEjHHWY0X/9hxeFhUo2wWAc4tLSOgDJOhx82KyY4vpmfKX21KyZT+ow9uJVG4WEU
	 fVXoupC8cRZdclHlTSCkp0NLufz6+JBiwgb0UyHO253UKeCDKPSDsDxFv47+xMuFpBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=oBd1O5aZ;
	arc=none smtp.remote-ip=104.207.68.21
Received: from out-93wp-a21.jellyfish.systems (out-93wp-a21.jellyfish.systems [104.207.68.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E524F606A31A
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 10:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E524F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=oBd1O5aZ
Received: from [10.18.116.108] (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmk0M0Wtbz2x98;
	Sat, 12 Dec 2026 10:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797073012;
	bh=Z5xwyVrPt6HpI4lWbIXAlwlQJb4vV0boazS5abQ1uMY=;
	h=From:To:Cc:Subject:Date:From;
	b=oBd1O5aZyH4TSNyjE0ai/ljdTRIs/2+TI2xvd5NQSbe5kP436oGclWnR1Bj73gFhG
	 7sYnL/vbbbKYx+tcWrH9awzTdXLSfNFmP9tFRmpw5Xb6YoqQY+Y1QoZ3aZN4mkcqsG
	 ji7K5VebEqsxXzF4JwedYqH6KC8qfJsDzlgVIobamdgzjWxqXobFd08OKKanqXiBBv
	 rl0U+iGLCkOc+UyuO+Ylakd0duGUJIuZ0JLEFO+x1/S6gK3AxrCVWDsV7/LvTEv5Ak
	 M0InmIpg68CVXQw+x2xm8pt8ytkeW7fZJsOZg5BBemqlAL2WrtvEp9pGTXptSrOr5+
	 E/Z1DD6aH/gZg==
From: Tianyi Chen <hi@tychen.cc>
To: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, cgroups@vger.kernel.org
Subject: blk-throttle: should wbps queue an empty preflush behind writes?
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 19:56:48 +0900
Message-ID: <179707300885.691120.12354566797053201528@tychen.cc>
X-Envelope-From: hi@tychen.cc

I saw Litestream spend seconds in blkdev_issue_flush() while
replicating several databases in one process. I tried to isolate
the queueing part without involving SQLite or the ext4 journal.

On v7.4-rc6 I set only wbps=8388608 in the parent cgroup's io.max.
One thread overwrites 4 MiB in an existing ext4 file with O_DIRECT.
The other calls fsync() on a read-only fd for the underlying virtio
block device, either before the write or about 50 ms into it.

                             median fsync    data bios submitted first
  one process, before write       0.8 ms            0
  one process, during write     446.0 ms            4
  two processes, same leaf      445.8 ms            4
  two processes, sibling leaves  73.8 ms            1

Each row covers 24 calls across four KVM boots. In all three
during-write cases, four 1 MiB bios were outstanding when the
empty preflush reached blk-throttle. In the same-process case,
the median time to resubmission was 443 ms, then 2.9 ms to
bio_endio. Median write time was 495-496 ms across the four rows.

Moving the writer to a sibling cgroup helps, but the io controller
doesn't let me put two threads of one process in separate io domains.

With only wbps set, does an empty preflush need to wait behind
every queued write from the same leaf, or is that just a consequence
of sharing a FIFO at the parent?

Thanks,
Tianyi
