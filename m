Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322352;
	b=KWtJYPD2UpK2gxpAmadVO62tDZlKLOk79jYgKpNt9TEholfxjiOchifxR3Q+hqwXIAX3
	 RFYUg6F7DAqBy4GxBgKCUXpRwVXVkVjno6TTnawxVORwACO5QEjhBtlJ9NpvRofo1SZjV
	 06Y/q5u/7LOqEGHE7DZ6nSEwTAbF+7nCEwITq6IX0uFj3phELtmJwUA6jq+o76us7ivYj
	 0r8rO4J/RpJ8lqvADiQ6BbH6oZCF+aUXgGmP2cdIkQafPmf4u9SlsiYmDtktR14QDhUPK
	 e/3eYhjGjXeiskXa5PS/JkET3s1jNTk9WW1HzV30aSFGvWgWNU69t2MiwiXg8kcM7/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322352;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tr0VUfGajKrw4oiipociHWdvVSJlS8+OlXEAyeLVACw=;
	b=j2m14RWktMNeHxviBzju/PViDfRkXHGstQc/LL3hJdRog5lM5+l51+/+7wrE/nOK8jao
	 RxsbnzfDpUTR/nx8BNEeOHYyEBTN1/zHyCvQOhiD6ruSnbpkwF0T2tv65kJER4BL7YWwK
	 7qQiwnJypi80rhB5iQj2cwfcOpNhiWC0IVxM3rZJKq+LdwbR1f8dVor5ycXjn/+ifQ7Vt
	 WApmSDxaR8Y/cpOKttbHUHpJJW3HfpOHI2QoR1/Fa+mKIMUrBqqN6Uma4Y5Q4sZI7RtO3
	 +CzW4Co6/RfMzEyxAwvXdk8c0j5oR/W66zY/s+uNs1sYeF1o9RthNePpkDIMPjzPDrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=yiQxeZN1;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47C1606A31A
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 21:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E47C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=yiQxeZN1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798322348; x=1798581548;
	bh=tr0VUfGajKrw4oiipociHWdvVSJlS8+OlXEAyeLVACw=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=yiQxeZN1UaXah9CEmZhg/4uPABas1dbeENZKPVgWPAxtpQxeYhyxz5Cpt6eYdEeUo
	 T9qPoRhrfrSXdMITP2zDbgJlHEPr0vMcyQscpkAsIGPRwuogoZ0Chcdh2HH3cIWf3N
	 qQsa6ydg/dNSVQm3EN5qMbPmCgxWoQju+n0yZiQFdJiWSkebWVcby4kmfZuGCIe3EB
	 PrSRtn3nL35i1mpReeU7tubRL6p5z7mevkP2eg2rciKb5A952+uZFK+QdAX+MkIM8e
	 zFW4i/PN9yjOk8UGb4mnrJB2y/WUBzIXWvVucevGXXkiJePFByP/YbE8cxfOF0fVYv
	 hk0xrj0KEMfRQ==
X-Pm-Submission-Id: 4jxc200rzcz1DGnJ
From: Miroslav Cimerman <mc@raidlab.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: Zizhi Wo <wozizhi@huawei.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nilay Vaish <nilayvaish@google.com>,
	Yingjie Wang <x-professor@outlook.com>,
	Chung-Wei Lan <zwwe1f@gmail.com>,
	Niklas Cassel <cassel@kernel.org>,
	Kyungchan Koh <kkc6196@fb.com>,
	linux-block@vger.kernel.org
Subject: [PATCH] null_blk: don't let overwrites bypass the write cache
Date: Sat, 26 Dec 2026 21:58:28 +0000
Message-ID: <20261226215828.2573356-1-mc@raidlab.org>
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

With cache_size set, writes should go to the cache first, and a power
off should discard the cache. But if a block is already on the disk, an
overwrite of it survives the power off.

null_insert_page() currently uses null_lookup_page(), which looks for an
existing page on the disk if there is no cache page. A write then goes
straight to the disk.

If a write goes to the cache, look up only the cache pages.

Fixes: deb78b419dfd ("nullb: emulate cache")
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Reproducer. It prints "new" without the patch and "old" with it:

  modprobe null_blk nr_devices=0
  cd /sys/kernel/config/nullb
  mkdir n0
  echo 1 > n0/memory_backed; echo 64 > n0/cache_size
  echo 1 > n0/power
  echo old | dd of=/dev/n0 oflag=direct conv=sync,fsync
  echo new | dd of=/dev/n0 oflag=direct conv=sync
  echo 0 > n0/power
  echo 1 > n0/power
  head -c 3 /dev/n0

 drivers/block/null_blk/main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index d439f29e5210..1cd96825e6a8 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -986,7 +986,7 @@ static struct nullb_page *null_insert_page(struct nullb *nullb,
 	u64 idx = sector >> PAGE_SECTORS_SHIFT;
 	struct nullb_page *t_page, *cur;
 
-	t_page = null_lookup_page(nullb, sector, true, ignore_cache);
+	t_page = __null_lookup_page(nullb, sector, true, !ignore_cache);
 	if (t_page)
 		return t_page;
 

base-commit: 09c6a57ac580dd4af6bcfb46911f120db68167d3
-- 
2.53.0

