Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204327;
	b=Yr0cMQImqx6fJtZurU9BH5XYtQsvxu79supoRteaNvnSv/q9nqMe09t113TbAdRCXfjg
	 449l1sUGA1GCJ7iRylfuPFvRaTOd1/Mq1uEOjpFSh7k+rzVICx9mDockocWZZ4c/nV1Ya
	 yjU+R5noT6LQUUZQVSHAf1RmMpfAl6puNmrDHmZ0ukRfCz7YMAC/cfpBwjnSpVR/kj+8D
	 FnnBoBmdWYi7hUlao7rlLEbMWdCs2DBkyTONnenX7I8ADgNKM8ayDpWq4VGw5hoYljQDN
	 wFp0J5sHaY5myuS2mznuNioCw8ZNXzKyyZco0b7U0LWF6bk75Xxx0jIof9Qzf5eKyfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204327;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:
	 X-CMS-RootMailID:References;
	bh=83gnoZlsub+xit1SHC59JaSv2Ecu2FcYOKtMFuRYNV0=;
	b=ilx849QCfbEgxtrnF1simvHyhLaYA+iF5bwD3GlLJPfX9sVWQLsyr53FBrHm0K6p+ubA
	 H6gvhvFesDjBITINmUj635jLgXBGAG5dOYW/Co2EV4BHkp5DTuys2gEq08q1FqAePaR86
	 GVdycEJJGXxMD6aHky1JCUveGpPWYh4H+YhateGGYnpc3EHQkn0ycDyOW8HyCMYzB7nEr
	 nqtazxaPMUWOElHna1bJbiJOEHGWk0F1e5vhpNQLsmRvJpPur/k6TfQKrHNC4IRV1BUL4
	 e1iDUaakgsXVWlYthpZUQTv9ex7z8c3Xcm3+840uuuAdfXxhqgOSb/QjKJXTNwYNWgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=nnBFLfSP;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5088F606A337
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 09:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5088F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=nnBFLfSP
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261202093843epoutp04c36da26a038738a30ac10628c01b511b~tZlDbvYdu0213402134epoutp04K
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 09:38:43 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261202093843epoutp04c36da26a038738a30ac10628c01b511b~tZlDbvYdu0213402134epoutp04K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796204323;
	bh=83gnoZlsub+xit1SHC59JaSv2Ecu2FcYOKtMFuRYNV0=;
	h=From:To:Cc:Subject:Date:References:From;
	b=nnBFLfSP02C6RgT4g/Z4S2p4pbcjflIn5p7YJEcwQwXzrAVyezKbAuxyf15GuuAlB
	 gAtvs/iYsNXFkDvt0MY2DYbWmpItic7VHLUcAcO0BWiYRGg2Sien26MAkqlEpUuK4Z
	 C0mpJfJNVlBt/DrlB3cd3WbqZU6aN9NiIiywj7gA=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261202093842epcas5p4b1e368530984a0a50a1dffff3cbb1645~tZlCbtz9Q2480924809epcas5p4d;
	Wed,  2 Dec 2026 09:38:42 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.89]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jfXkn5g91z6B9m7; Wed,  2 Dec
	2026 09:38:41 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261202085206epcas5p325a4bd8c613e503530309907b0ca8cff~tY8VzQuh22449624496epcas5p3l;
	Wed,  2 Dec 2026 08:52:06 +0000 (GMT)
Received: from localhost.localdomain (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261202085204epsmtip19c93841f46e75192d2d79f55a0870db2~tY8UhpgTj1497214972epsmtip1G;
	Wed,  2 Dec 2026 08:52:04 +0000 (GMT)
From: Anuj Gupta <anuj20.g@samsung.com>
To: axboe@kernel.dk, asml.silence@gmail.com, kbusch@kernel.org, hch@lst.de,
	sagi@grimberg.me
Cc: io-uring@vger.kernel.org, linux-nvme@lists.infradead.org,
	linux-block@vger.kernel.org, joshi.k@samsung.com, anuj20.g@samsung.com
Subject: [PATCH v5 0/4] dma-buf backed NVMe passthrough I/O
Date: Wed,  2 Dec 2026 14:21:02 +0530
Message-Id: <20261202085106.2566419-1-anuj20.g@samsung.com>
X-Mailer: git-send-email 2.25.1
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
X-CMS-MailID: 20261202085206epcas5p325a4bd8c613e503530309907b0ca8cff
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261202085206epcas5p325a4bd8c613e503530309907b0ca8cff
References: <CGME20261202085206epcas5p325a4bd8c613e503530309907b0ca8cff@epcas5p3.samsung.com>

This series adds support for dma-buf registered buffers in NVMe
uring_cmd passthrough.

Patch 1 adds import flags to io_import_reg_buf(). Patch 2 adds
io_uring_cmd_import_fixed_dmabuf(), so uring_cmd can users opt in to
dma-buf by calling it. Patch 3 lets the block layer map dma-buf
iterators for passthrough, and patch 4 enables it for the NVMe namespace
character device.

Tested with this liburing test:
https://github.com/anuj7781/liburing/tree/rw-dmabuf-pt

Changes since v4:
- add io_uring_cmd_import_fixed_dmabuf() instead of adding an import
  flags argument to io_uring_cmd_import_fixed() (Jens)

v4: https://lore.kernel.org/linux-block/20261119095615.1840522-1-anuj20.g@samsung.com/

Changes since v3:
- rebase on current for-next; no functional changes

v3: https://lore.kernel.org/linux-block/20261030014540.3065403-1-anuj1072538@gmail.com/

Changes since v2:
- return -EOPNOTSUPP when the controller has no dma-buf support (Pavel)

v2: https://lore.kernel.org/linux-block/20261022144501.2478417-1-anuj1072538@gmail.com/

Changes since v1:
- split into io_uring, block and nvme patches (Christoph)
- pass import flags to io_import_reg_buf() and
  io_uring_cmd_import_fixed(), and make callers opt in to dma-buf
  (Christoph, Pavel)
- add io_uring_cmd_hw_done(), so nvme no longer handles the dma-buf
  map (Pavel)
- warn if task_work is queued with a dma-buf map attached (Pavel)
- make the -EREMOTEIO conversion explicit and comment it (Christoph)
- refuse dma-bufs larger than 4GiB on the character device

v1: https://lore.kernel.org/linux-nvme/20261016103453.1129150-1-anuj1072538@gmail.com/

Anuj Gupta (4):
  io_uring/rsrc: pass import flags to io_import_reg_buf()
  io_uring/uring_cmd: support dma-buf registered buffers
  block: map dma-buf iterators in blk_rq_map_user_iov()
  nvme: support dma-buf registered buffers for passthrough

 block/blk-map.c              | 15 +++++++++++-
 drivers/nvme/host/core.c     | 16 +++++++++++++
 drivers/nvme/host/ioctl.c    |  4 ++--
 include/linux/io_uring/cmd.h | 18 +++++++++++++++
 io_uring/net.c               |  6 ++---
 io_uring/rsrc.c              |  6 ++---
 io_uring/rsrc.h              | 13 +++--------
 io_uring/rw.c                |  5 ++--
 io_uring/uring_cmd.c         | 44 +++++++++++++++++++++++++++++++++++-
 9 files changed, 105 insertions(+), 22 deletions(-)

-- 
2.25.1

