Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637236;
	b=nYaaSVSwBwx7b14xnsB8pr98uYfBnPw3RoyiNpuAaZ6Q+SG1hAcP/Hk7CiDFi8mnJK2Q
	 Y8Y68Segjsq7VOIabhomfT/xV96nXtfBNbaxnIzlC7Nrff02dZCExBJxJ+qm9tvOC/1dT
	 05/X8pEW6grCxfefNy2/8l+KeskP8qf7M+hFiVwdtbtXj7sOsTSTVD7GWyxfgfVSYN8J4
	 i6zAkwfNppG2xZ45MU8f7SHsUdicfM+voP0/BHUv+4aGWKeZNVvSGd0pLCeDBJh44GTuc
	 ei549pSdgwQAYYMtaNC1XO6p9Kxzw0esvJDScfloE2sF+9FsaBxa+j/eq3YgxDhzl8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637236;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TEgVqaqYsm7t+aB3GwpbaKPvnZv0w/Tk5RR5hbQvgZQ=;
	b=ePnJRCDxWXkE6u8QfylwnBNmpBUSJ1HUdPoBYhf4ODVtjGiIxbAU89zO5ugdSXcYa00/
	 oF1xKw5PkIi6zANsjVVXjEHstwlERB1dIj9BLJfTN6Jow+Fc7L/DDQhKorqvLYAYzxxyJ
	 US5dS20oxrZlIyNBeyNhf328nDoGJ2cU186WoJNBto2PGtet6VwWJtUH5rydKowCQYSPO
	 +wDSJnlNg6KlpU+ptkypL0WhfKNRNK4/s+QvBNGopO2Kg1hEk8qmiCVSQeqvF5cPO1xry
	 TfeOWH9CoDaaWlu+tvOuawK2WifKbxvQMnB5D7rzgsBoefJaIDecLc7LgM9x9flK4KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mykNW83e;
	arc=none smtp.remote-ip=91.218.175.203
Received: from mta0.migadu.com (out-203.mta0.migadu.com [91.218.175.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7813B606A332
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 09:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7813B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mykNW83e
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9jd8ZYkH+yTM4xTmU6N4XJAP+ke2Sb7b26Mp+FVNaHg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796637233; v=1; x=1797242033;
 b=mykNW83evCVpxfJTqFPdfQo+y6i/yyuyyoA/Z2sUBr852fJtrapf6DuCxWl+OcJU9j1mrLO5
 tFDN3oLZNXpNtioVbVgHa0hUbsCPPZypOvviv78mbzW8KLLNFE79jKgYrZyLsP2lz1JVQWWvK6P
 t4yj35Run9WP1h+B5pv/Snh0=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0ed440bc64ee0c7e;
	Mon, 07 Dec 2026 09:53:53 +0000
X-Mizu-Trace-ID: 0ed440bc64ee0c7e
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: Bart Van Assche <bvanassche@acm.org>,
	axboe@kernel.dk
Cc: hch@lst.de,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	cuitao@kylinos.cn,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v11 0/2] loop: defer the queue limits clear to a workqueue
Date: Mon,  7 Dec 2026 17:53:39 +0800
Message-ID: <20261207095341.479013-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126054223.176824-1-cui.tao@linux.dev>
References: <20261126054223.176824-1-cui.tao@linux.dev>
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

From: Tao Cui <cuitao@kylinos.cn>

The loop driver clears discard/write-zeroes queue limits straight from
the workqueue that processes requests: a non-atomic struct assignment
to q->limits without freezing the queue, so lockless readers such as
bio splitting can observe torn values.  This series fixes the race
that the in-tree XXX comment has been warning about.

Patch 1/2 defers the clear to a dynamically allocated work item on a
workqueue shared by all loop devices.

Patch 2/2 fixes a console issue that blktests CI reported on v6: with
the clear asynchronous, concurrent failures reach the console again
before the first clear commits.  Report only the first failure of each
mode and complete repeats quietly, so loop/011 stays at exactly one
dmesg error.

Tested with PROVE_LOCKING enabled on four kernels (each patch alone and
the series, plain and lockdep): loop/011, the concurrency sweep and the
mkfs/unbind stress run clean.

v10: https://lore.kernel.org/r/20261203081657.2577866-1-cui.tao@linux.dev/
v9:  https://lore.kernel.org/r/20261126135628.495497-1-cui.tao@linux.dev/

Tao Cui (2):
  loop: defer the queue limits clear to a workqueue
  loop: report only the first unsupported-fallocate failure of each mode

 drivers/block/loop.c | 128 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 113 insertions(+), 15 deletions(-)

-- 
2.43.0

