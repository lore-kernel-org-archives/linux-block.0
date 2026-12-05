Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480367;
	b=EyVPE7j++Grpy2DQKvN41Aj58bVLfGDEoMNFzW6J7c/WZyP3wC/2HTguEJXfwHGicjWR
	 J08AhV7EiYAJWl9aRIb+24pvSuf6wZSeaQEtWQCv303DsvS2jSZ/FCJdX09blRmIE/oeV
	 Z3slByLT7lFxH7tT6IOF5dvKS4Gay9EZ98sjff3kAAXrKAVvoHkGQ5tIvjh2OLYHreU8h
	 gUPdW8spx7gRCXmKnr7BqbeJ1sOWnXez9pHh5L4kiG7rcjvEJ3N9EU3eAfu3ayUIb7zMg
	 sCUjm7iwmYEuIqap8UIVWk2FE/gWaBkaQ+JzKdKSa89g7BzMqxLF85pqFCnldJPpMoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480367;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zD1TAdVoTYX529xInwTezvb0IrnS6flkU64l/nhWZak=;
	b=Shek19S8jfGYZoVjy4JdK8U6Gh+6EQlDI5hsu7BL4ergz7nEmcMXBaPVBBS4+PKQfRe1
	 s5CH3RkZdBZ1LqCkTYkhSEsMcZ7OEYfewrNtV5IsBhFRtPzSG/l6+TLsJ2x+vkZEDCrxU
	 bL/2VyoePlEfa8wZhC40VcDyAsGTI56GouqaGrDoGSIbHL5UfvEfOj8U/KXxAkYUWlIPa
	 R7NSTrpsZ8hUIukxucbp3o+kTBmU5lusqftIIzKt9W5vm7lrYS+kaqYo5cNItTRPX4VI1
	 sxYnPcISfpFtEUSh2jQ8ruReee4R4Eo/UgyNnZf1HHwEQEAWJJ4mjIM1HkkEwHQR9pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MQ20JNsM;
	arc=none smtp.remote-ip=95.215.58.240
Received: from mta1.migadu.com (out-240.mta1.migadu.com [95.215.58.240])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8377C606A337
	for <linux-block@vger.kernel.org>; Sat,  5 Dec 2026 14:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8377C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MQ20JNsM
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xxG+IFjU0oTowU7hdTmadIWSyN0eY3ZjX6O5Ybj2K34=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796480364; v=1; x=1797085164;
 b=MQ20JNsMUjV9GA1jibFW7nl9ERIP2pb/6zE1en29Lrjlzhv6UrOlxGqeNlqGPjW101qJhcmZ
 BjmY4+CefU0Pf4OT+AvjZh2aRU/qAj79Z+Vbc8YX5HHaAJKl9IR8ckQ0jepSFB/dzE5tKJtwKeg
 dV2n5Pit6XwOQVnYWf6/Mpto=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6168b378778d0151;
	Sat, 05 Dec 2026 14:19:24 +0000
X-Mizu-Trace-ID: 6168b378778d0151
X-Migadu-Flow: FLOW_OUT
From: Md Haris Iqbal <haris.iqbal@linux.dev>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org,
	Md Haris Iqbal <haris.iqbal@linux.dev>
Subject: [PATCH for-rc 0/3] block: error injection delay fixes
Date: Sat,  5 Dec 2026 15:19:09 +0100
Message-ID: <20261205141912.37608-1-haris.iqbal@linux.dev>
X-Mailer: git-send-email 2.53.0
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

Please consider these for the current rc.  They fix the error injection
delay_us option added in 6bd856cc9996 ("block: allow error injection
rules to delay bios").

1: fail a delayed bio if its disk was removed; unbinding sd while a bio
   is delayed oopses without it.
2: clear BIO_ERROR_INJECTED in bio_set_dev(), so it only covers the
   device the bio was delayed on.
3: copy the flag to bio_split() splits, so raid10's discard split isn't
   checked twice.
 
Tested in a VM with null_blk, nvme-loop and scsi_debug.

Claude helped with the fixes and was used to review them.  I went through
all of it and tested it myself.

Md Haris Iqbal (3):
  block: fail a delayed bio if its disk was removed
  block: clear BIO_ERROR_INJECTED when a bio changes device
  block: copy BIO_ERROR_INJECTED to the split in bio_split()

 Documentation/block/error-injection.rst |  6 +++---
 block/bio.c                             |  2 ++
 block/error-injection.c                 | 10 ++++++++--
 include/linux/bio.h                     |  4 +++-
 4 files changed, 16 insertions(+), 6 deletions(-)

-- 
2.53.0

