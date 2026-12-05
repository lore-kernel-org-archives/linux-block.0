Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475325;
	b=nXD+qp+SbASvQCsiDf0TMci1isaUWwrEo387dkFOFa0ojXC01ijMiUOy4VTAxW+KDlg2
	 p6NPq3L2OlC/+ZFag9SBgvxrgexlxb0t/X9P1O9VuYpd+yi2+TqAHic8DZwHzSoerqyQk
	 jGmaIS360t7VRFH6gDV3Xr4RtlKkOtVePVMRDQOV23Shhc6DvuSxfe4mnVez5rdD4u6b+
	 XSX0FCRTAwBE3+8YqGt8M9+HXNZCrydO9KyqvTZOF1XagIn4/Hk1uPCQe6szT0CZU+0PW
	 nikBu860E+oOfNmv3yxxgg4FQZFWyXIycP5UnI165bQwsJbJvKRYCjliLx/3sRFPovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475325;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zD1TAdVoTYX529xInwTezvb0IrnS6flkU64l/nhWZak=;
	b=EWlItu9SrKbP84HBI9k0KyxvyPsO7KCEbDGmryGgqvd1eLajlHZi+D64vDC+o2cUhO1a
	 No21gLVYi9VeGKfLV0qMjH+tRk2Vg3zKDWhD4lIftZ6gt/qNCOqedg6sHmqNdhGPoXy1k
	 sAZdmvjiZAbMrFeFCwRXz172RZKivIygdrq/M8/R/x82grCxIsgRVSmHy1X9Sw+dLnNju
	 8XMFJfKOXZuyTrnbzKpRuPXjZ4P29WxDMEv3+T4S/A856WVei5FJPmkfgRM3DpxBNYMGT
	 EJxUOeYmHuzdZTKlVbsqA4FF4YpI7yzLa6my9cRfKcfqfuGchmyrxFbLuyxD8NSF1xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fbTFgbu0;
	arc=none smtp.remote-ip=91.218.175.14
Received: from mta0.migadu.com (out-14.mta0.migadu.com [91.218.175.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B58F606A32F
	for <linux-block@vger.kernel.org>; Sat,  5 Dec 2026 12:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B58F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fbTFgbu0
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xxG+IFjU0oTowU7hdTmadIWSyN0eY3ZjX6O5Ybj2K34=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796475322; v=1; x=1797080122;
 b=fbTFgbu0Kf72yrF3QpR06icGTSvmroJXqEOwvKpFVEQdr63cwtH37wd6KVbb2xeGZO1VaDcM
 BwUyPjpli97DNGBQUH3XAnJBnxBQTc0yr+CVXubmnII2bQGuEEy4qffixCK1FkjxWvlcqPa9XgW
 R7gyvX/mFGXkYomxHkAv0XNE=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a355863bf056dd4c;
	Sat, 05 Dec 2026 12:55:21 +0000
X-Mizu-Trace-ID: a355863bf056dd4c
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
Date: Sat,  5 Dec 2026 13:55:05 +0100
Message-ID: <20261205125510.29717-1-haris.iqbal@linux.dev>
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

