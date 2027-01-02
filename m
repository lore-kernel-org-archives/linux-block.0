Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856704;
	b=BM+R+/ULdvNjr44S/tjwAEfx+qoxec+PDU+295FK8LQERQ5wOAjK9Yrsb6RmUHYcGPmm
	 UujH4uu0Un4MtIkVYbrKSvPghoozlIY0yrCjjoLOk66TdBpkSmTb0l2Cdw6F6tuuoxoFQ
	 5JS8rYJnUg08LM9KZQWyxP5oPWDyTAzpHOinM3KuJzEmvBR1kZ82x64laHOKXkDXSwOqS
	 DeqsWddCr5RidbwFOzAFgjX4W6F44AkyVyOLnpULn4JnVowNuNCNUn/eGp/73Ec6dLERE
	 UUZ3JhT+Bbxlmqh0YHLlQHQgq1mmuy7O4nwJn4LnQVaNU6h/jlrNK590ke34VkNrUGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856704;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5BQm5Xc1T82AzFBcuWJpIzyz60VU4n/qNV80bDJuh1U=;
	b=DIoNLCep7YneKp3WgJw4paXJYh2kEzMH1o1erNogP63Nj0soaxUp7oK2q5Jv1/s8/DXu
	 jyTxTr+YPwtZb+ExWe3Jz81iyY3+qmpyWbQEdPjOW8WYnn2EQfuO1OhYj54JUG7uY9V1X
	 Ye3tiKP43hbp0/ZNjJBsW4CYjrnfDaWaFNaN+hPFhEbzrKd/IpM/Lzx0GucTDRi8KpKTN
	 /KNTL6xx2K8mtvEtD1YolYZFOMhUeGoVRTPkEWAsnlZFprrQme2D+QONAyRDrErpXTy8u
	 wOEaeNDBNJ9+l5DgdOS1+TEUFvRlio2hifTkyjVhbVDmCaqEghZdfUmFASVKk0q4T4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Rl/UWIdd";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98938606A683
	for <linux-block@vger.kernel.org>; Sat,  2 Jan 2027 02:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98938606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rl/UWIdd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5B
	Qm5Xc1T82AzFBcuWJpIzyz60VU4n/qNV80bDJuh1U=; b=Rl/UWIddR9GGLw5kAO
	qLP7rgDP7OVJKZhCEAOZh4Av9hQUau3VaWpLsMpon0Hc5DYnl/WusDF3ztSAuCZc
	2Lfz8cVNLi93VSorA92uEKZ0kjynldF4R1TWIVKpzSH0MOacKz9RQ4xJP7H7xXo2
	XchBaeTT/z3uBa5sP/4uUeKuw=
Received: from XLL-9950X.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBXXZbSXzhrda_TRw--.50354S2;
	Sat, 02 Jan 2027 10:24:19 +0800 (CST)
From: Longlong Xia <xialonglong2025@163.com>
To: Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org
Subject: [PATCH 0/2] zram: reduce post-processing overhead
Date: Sat,  2 Jan 2027 10:24:12 +0800
Message-ID: <20270102022414.1936603-1-xialonglong2025@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wBXXZbSXzhrda_TRw--.50354S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF18Zr4DtF17Gr1xWr1DGFg_yoW8GFyDpF
	W3Gry3Crs7X34xJws3AayvgFy5JrW8AF15JF12vryxCas5Z34IqFWjgF1ktrWUJr1fWa9x
	uw4qqr95Kr1jqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UPHUkUUUUU=
X-CM-SenderInfo: x0ldz0pqjo00rjsqjki6rwjhhfrp/xtbC3BP07Ws4X9NiPwAA3U

Skip objects below the recompression threshold before allocating
candidate nodes.  Keep a bucket cursor so recompression and writeback
scan each empty bucket only once per operation.

Native tests compared v7.4-22496-gf69035c81d74 with and without this
series.  Each page had a pseudorandom prefix (xorshift32, seed 42)
followed by zeros.  Short and Long count pages with prefixes of
512-1792 and 2048-3400 bytes, respectively.

After lzo-rle compression, repeated zstd passes mostly measure the
cost of rescanning idle pages.  Each writeback used fresh idle pages
and a loop device.  The table shows median caller CPU time in ms for
passes 2-11 (20 samples per result, 30 for the arm64 baseline).

  System     Operation   Threshold (B)  Short   Long   Base  Patched
  x86_64 4K  recompress          2048  100000  20000   25.9     14.8
             recompress             0  100000  20000   14.4     14.4
             writeback              -   60000      0   83.8     82.4
  arm64 64K  recompress          2048   60000   5000   98.1      3.3
             recompress             0   60000   5000    3.7      3.7
             writeback              -   20000      0  217.9    185.4

With 64K pages, median writeback wall time went from 549.0 to 542.8 ms.

zram selftests and readback checks passed.

Longlong Xia (2):
  zram: filter small recompression candidates
  zram: scan post-processing buckets once

 drivers/block/zram/zram_drv.c | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.43.0

