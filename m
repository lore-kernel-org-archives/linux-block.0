Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996368;
	b=MWg3qahaudVkDrZF8dIkB+j5XEx5NH5VEXTpNXBD2NZoJ1BSMTiy1qd9ojw6vbrvSjVM
	 91TK6wbQIGS3IPw+8teTo4NAAIilYGdHqNlchvozT63g79NGuYCHMO/d5xynpX0uPGaHv
	 GfZgUl5eT4LthqgnZEHvoMlO2vuwyMtwQQTTR3oNMuZsDvgvkYGHJFR6A3Kr9+eTtq1k+
	 3yJu2EKtOYH1CKa4osrLaeJJPiF+aJGCsCjoILKrtuWXFjghNaJhXUqSuRZNL3z6VY8fW
	 rIjA252q4EW5EOptRxRvklwhvm6scXF4N70m6c+YNcsj3YwYzoVvw3GyJekXVhni21w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GJhfqPKNHuCOZhf3w5mWOYMvxcqYkuw9yRG59gz/pNI=;
	b=wp171044AtJ9jL28qjo2O4K1GIPEqSENNNBi5N34yV5ldwhERKhCGpVHhjuHfKURTofU
	 /lm3N5Jp9YYf73lkYnyiYimtLC9P4S1b7w0wrbmmLcIiQlivWK67Jqww0fpb3QGDAkCek
	 EX5wQrNolNRDVFeyISwnumd2td4/qf/1A2UIS7Gfnbu6eBQYi3iKdGRKjA7+s+JSJCHWc
	 3GUlayAED4Gcxdg+NsbguYTTvOifuqbO/VnvM4N6TClGjehAoR1XCJiRQDmR5fS2p57MZ
	 Xk+4FIeBs86qaEpIC0uf/Nd7138xatI3ipnl5Hen7dtmUuFH50RCN7r8yQGLMkc6k0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yIU0pJgR;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70787606A31C
	for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 23:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70787606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yIU0pJgR
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jd3qg6lwlzlfvqS;
	Sun, 29 Nov 2026 23:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:x-mailer:message-id:date
	:date:subject:subject:from:from:received:received; s=mr01; t=
	1795996366; x=1798588367; bh=GJhfqPKNHuCOZhf3w5mWOYMvxcqYkuw9yRG
	59gz/pNI=; b=yIU0pJgRiFstM2u/2TL0ckGnLlt6j3JGS2rBMJvvhOgIlKc4a3I
	TXVqz9Zz3ylt8avMyh6Q3wlq09RP1/b6Guz3bSQ6CNtZCyfR30LCqIIcrQY2RByP
	tmBYLryyX2T0K9nEyDUuYmXmIHj/Z4IvqKavVtAIFbNauvXWRQXfFUkCUUYRCU7j
	gP7M0hhsWilMDHQoZz5ZqR8UnuIlsTeAWaSlOTqeg5y+4cnajcGm+bHYABir3VP9
	UtUgwW5Ga2Fwd2jw5FNB4nhaYU7w+yCxR7RXp4M2QU+FEfuP2OhOLmBdhMW9AnDn
	Xat9vzKO0zZe5RnEOdrhYB748WvsoV9x9WQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id dbgIwQHHuRsJ; Sun, 29 Nov 2026 23:52:46 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jd3qf2prvzlfvpK;
	Sun, 29 Nov 2026 23:52:46 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH blktests v3 0/2] Add an NBD performance test
Date: Sun, 29 Nov 2026 15:52:36 -0800
Message-ID: <20261129235238.3445710-1-bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hi Shin'ichiro,

This patch series adds an NBD performance test. Please consider it for
inclusion in blktests.

Thanks,

Bart.

Changes compared to v2:
 - Detect Unix domain socket support also if "nbd-client --help" only
   mentions the -u option.
 - Removed the _init_null_blk call since _configure_null_blk loads the
   null_blk driver if necessary.
 - Enable io_uring while fio runs since some test environments disable
   io_uring by default.
 - Use long grep options instead of short options.
 - See also
   https://lore.kernel.org/linux-block/20261120213434.2945873-1-bvanassch=
e@acm.org/

Changes compared to v1:
 - Added queue depth one tests.
 - Added a bug fix for tests/nbd/rc.

Bart Van Assche (2):
  nbd/rc: Declare the loop variables of the wait helpers local
  nbd/006: Measure NBD IOPS with a null_blk backing device

 tests/nbd/006     | 199 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/nbd/006.out |   2 +
 tests/nbd/rc      |   4 +
 3 files changed, 205 insertions(+)
 create mode 100755 tests/nbd/006
 create mode 100644 tests/nbd/006.out

