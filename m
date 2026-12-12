Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097195;
	b=XXyps9+kJ66Rh+mlAeB3O3pmJfbpBXHYGda2ish/dme/+rjEhczaZHLmoPymUXMlkVwo
	 DD0OIhsWPKyEVnPudekNJcIMg/oDQIAsjw+5zsM2xVelJ4igaiZwz2vSV7dnRhedfPSOU
	 9cj8+fwend+u0bzuu8M0Kwu65dCXqkWnHVpooxq5zEkHpzmc9qfE+sMcuhMY8wqF7F3WQ
	 HukDRDlFZSp1JxQ02j1rwZ/qNCJR0z1XMjQiwwFnNyxtUoDf2se/F0btCtpXEiCCUak+b
	 +jQHvU/SGkGL8pJhVAUUOuWj4IOGrN9CJLXU8FnqnlkOGZYqqIOLkI8c6t4d4uBt0GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097195;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=UqqfFTDXrtgHF4iMuk1pVdelz2ZWJxxYvAT/uHWP+CU=;
	b=HS5SltqCpGdb1b/4hRDzVyTt4tt88ZiE9cUqG18z7gLxkUnmWgV3EsPy0ffEG2Utr1YX
	 lEEuh+PwcRzb2f/atnTIZwbawML+4Bg5S+nG0rAXN1NekPr7EKjGodaw0JDFW2QPRa2nk
	 xZOqhnuAbSPDmsIsj99J6qM9tAq7D78143I2c6YgPBw0iKsAFsoFwbks1yFO/JBb80Z6D
	 x2UNg5RbDzczKKCeXUIVrVx+d+ebYnBYf2iEogNueZYMP8a7vTJp5D4Y0E8ZJITpk82JG
	 OdTlXZ6LzlUbANrlWJim9TnFtkT1eSbiWXU/NSs+EW8wa0m0kuMUh1DRoByUY5+sYkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=be06+IuZ;
	arc=none smtp.remote-ip=198.54.127.77
Received: from out-zbxj-a77.jellyfish.systems (out-zbxj-a77.jellyfish.systems [198.54.127.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E91606A32C
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 17:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E91606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=be06+IuZ
Received: from [10.18.116.108] (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmtxF3g9Lz8sWP;
	Sat, 12 Dec 2026 17:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797097187;
	bh=UqqfFTDXrtgHF4iMuk1pVdelz2ZWJxxYvAT/uHWP+CU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=be06+IuZLv/mPnP5StMWiFXXbD5h9mf/gAr92rMviIJcLeikzYzpbXcHrHmFaixIS
	 jp3mWsxIx/bOH6d3xPwxzkzI/i6oH5+AB2bEoaf42ff4FaaLQ1uc1VaCDXwBd88hqV
	 V3J5dcVvgWgkVey2afGtBbIshOLSlYzRPus3lyTn69vgXpxaDzmcseNunCKAZroQWC
	 gIqfotEGRb9dUv5LBurAPAb3i5U8D+J4nCXbese2U1cdx/lDrgN6F9UwhFKlLwvO9i
	 ghHB7bUHFtNApmuEUU/0+A17wLY7YK+s9H3VeLP9nZ7xgYSwpDV0n3ZIzYdPoeB9dI
	 RY/F6W7qaOk7Q==
From: Tianyi Chen <hi@tychen.cc>
To: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Yu Kuai <yukuai@fygo.io>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Koutny <mkoutny@suse.com>, linux-block@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, hi@tychen.cc
Subject: Re: blk-throttle: does io.max bound metadata writes over time?
In-Reply-To: <20261201163652.467289-1-hi@tychen.cc>
References: <20261201163652.467289-1-hi@tychen.cc>
Date: Sun, 13 Dec 2026 02:39:31 +0900
Message-ID: <179709717143.803298.3902246217040384168@tychen.cc>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Envelope-From: hi@tychen.cc

> Does io.max have a long-term rate guarantee for metadata writes?

I tried one data write after a burst of fsyncs. Adding a 500 ms
pause cut the total time from 2.01 s to 0.55 s, including the pause.

On v7.4-rc6 (XFS on write-back virtio), one thread created and
fsynced 64 empty files, then did a 4 KiB O_DIRECT overwrite of a
separate, prewritten file. Each run used a fresh cgroup with
wiops=32 throughout.

Across three boots, pwrite() took 1.95-1.96 s right after the last
fsync() and 1.8-1.9 ms after the sleep. In both cases io.stat showed
64 writes after the fsyncs and 65 when pwrite() returned.

It looks like tg_update_slice() resets io_disp[WRITE] once the
slice expires with no writes queued. Is that where we expect the
payback for those metadata writes to stop?

Thanks,
Tianyi
