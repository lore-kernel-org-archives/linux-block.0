Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466946;
	b=jzUdym8G8WlM6Htze3DWx61R6KiQevOp6b6iianc5MpmpX3WhZ1waOxaEPK+BER3vpyY
	 O66mg6cKDQ7SmJ1tt343CdtNGobc7YiAjS1s7w6vxuuPqYD7YhzoW3abPPWEpazF8Nsyb
	 ZR4W1ini4TUoh+mv/fvwiqzKNdzEWLZN8K7iaN/iL5T14tVjSghCAAnK6Errg+bVrkPDm
	 PdkGBIAlVbjtfnecVXp5tMOfHgKYkOgBbKTHKLvmt+FPLbchOvVLO29R0JCUOdZieN86t
	 QT1ox1/G6RxSmeb7+Jd2D5VyvdVsNSGMH2oXAXz78MENdw5Gipy/jz9BaOY/52rmdFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466946;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:Sender:X-CM-SenderInfo;
	bh=Ed5LZ08/oJMJnwuAWSRyV3kHXyny/pFVCMZKziVtOLI=;
	b=R5uJtRkSMuE6oDI9CuRlAy230C0SVP17XSTpsCxX26RUMmcG375UbBrSdQFDi3HLUUcZ
	 SuhdLxiS6NdHpTdTu7O1hpFg3Vt79JM3WpK9UuGZlUczWYpdpdFU9N0hazffxNIdpew4r
	 SNuFFr/zzWZ9cd8/Sho8rgbMffDgQJtTEANqA9y+e4Lhl6qADJdZEfX7EIArvFaFo1A5r
	 rEDsrVN/Z2e04ZLrIu2J21BFyMNRmO9cYK4YqvWGmqPp9JI1R6FD/kOXVMKbD3SRZFzxY
	 w1glT7zVplbcBvp9QTt8WrvsyeHsbu/b6zbbMzYBMScBC+TrM0gt6XH79WHTIHKIg0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=huawei.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9713E606A685
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 14:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9713E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jydVc2kxJz1ypB
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:56 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 871B640576
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:08:58 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnT5Z3bTJrlhh2Cw--.51559S4;
	Mon, 28 Dec 2026 22:08:58 +0800 (CST)
From: Yang Erkun <yangerkun@huawei.com>
To: axboe@kernel.dk,
	josef@toxicpanda.com,
	prasanna.kalever@redhat.com,
	yukuai@fygo.io,
	nilay@linux.ibm.com
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	yangerkun@huawei.com,
	wangkefeng.wang@huawei.com,
	xiujianfeng@huawei.com,
	chengzhihao1@huawei.com,
	yi.zhang@huawei.com,
	houtao1@huawei.com,
	leijitang@huawei.com,
	huawei.libin@huawei.com
Subject: [PATCH v2 0/7] nbd: allow parallel genetlink operations
Date: Mon, 28 Dec 2026 21:57:33 +0800
Message-ID: <20261228135740.2532786-1-yangerkun@huawei.com>
X-Mailer: git-send-email 2.52.0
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
X-CM-TRANSID:cCh0CgBnT5Z3bTJrlhh2Cw--.51559S4
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw48XFW3tF13AryxXFyfXrb_yoW8WF1fpr
	W3ta9akr4kGF1fuanIva1xJFyruF4kX3WfJF12ga409ryUCryYqrWrKa4kta43Cr97ZF17
	ua18tas7Ca15Cw7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x
	0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0E
	n4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxAIw28IcVAKzI0EY4vE52x082I5MxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IY
	s7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUxrcfUUUUU
Sender: yangerkun@huaweicloud.com
X-CM-SenderInfo: 51dqwvhunx0q5kxd4v5lfo033gof0z/

Each nbd doit only touches the state of one device; the only global
state is nbd_index_idr, accessed briefly under nbd_index_mutex.
genl_mutex nevertheless serializes the whole genetlink doit path, and
nbd_disconnect_and_put() sleeps in flush_workqueue() while holding it,
so one device's teardown blocks every other device. This series enables
parallel_ops for nbd.

Patch 1 is a cleanup. Patches 2, 3 and 4 fix bugs that are reachable
without parallel_ops. Patch 5 makes device publication and the status
walk consistent for concurrent genl handlers, and patch 6 makes other
genetlink operations leave a device alone while a netlink connect sets
it up. Patch 7 enables parallel_ops.

A minimal netlink client on an 8-vCPU KVM guest, 32 devices x 10
connect/disconnect cycles, median of 3 runs: 378 ms -> 27 ms.
Connect-only and status do not change.

The series was developed with assistance from an LLM coding assistant.
It was used to analyze the races, draft the patches and changelog, and
write the QEMU KASAN stress and functional tests. All changes were
reviewed and tested by me.

Yang Erkun (7):
  nbd: drop the dead NULL check in nbd_open()
  nbd: don't open a device while a netlink connect sets it up
  nbd: validate the backend identifier under config_lock
  nbd: decrement nbd_total_devices when a device is removed
  nbd: publish devices atomically
  nbd: don't touch a device while a netlink connect sets it up
  nbd: allow genetlink operations to run in parallel

 drivers/block/nbd.c | 138 +++++++++++++++++++++++++++++++++-----------
 1 file changed, 105 insertions(+), 33 deletions(-)

-- 
2.43.0

