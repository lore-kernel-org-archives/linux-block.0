Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286754;
	b=vFLP+sbpIRZWXehgaMIAM8i8yDFJyByg2VURGI/0yu7zmXVJgK+9canLFN+URZ35HzBr
	 oPpL4gi8lwFQgMUkHxfT3nuR9/U309kWfnBFXqy29fkV/YPT6sQg0d/XUW9nIt87b6B6f
	 xekllqmMgPC5nhnZF1mKv/r2MTkzXjd7raP7YH10icWYXR5mkQdzp8ava116r0y02Fc8/
	 8e9mD/BWljcyxKH1GNvZiXxTCvQtUt4Up/yLwn2y1eFHyOoPpYonPGH/tDIPACAyTF6RQ
	 ojBU0+S4SZILI12iRBos9jJhfLx0ZuTaZFT1UrP+LwnL2jDmRkR797Qkf+Rgu0TzCYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286754;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Mime-Version:Subject:Reply-To:Sender:From:To:CC:X-Priority:
	 X-Content-Kind-Code:X-CPGS-Detection:X-Drm-Type:X-Msg-Generator:
	 X-Msg-Type:X-Reply-Demand:Message-ID:Date:X-CMS-MailID:
	 Content-Transfer-Encoding:Content-Type:X-Sendblock-Type:CMS-TYPE:
	 X-CPGSPASS:X-CPGSPASS:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=564LcB7PSVAteYO45C7DxWM6VYcAka1LssAdPm2v6zI=;
	b=KcnyHgRoR0ce8GbalC3ltUDPhOO/KhjgpvjrvUT+fPkpt2L7ulfqRYgwuCKQRQ2/kRzX
	 2B9QPqksro74IVrPcdY8LYs5HAxOSpEhbdPCyIh4wCKJ/2l/Zlskr1gRM8yBPv0hAL2l8
	 0drWl1OeJAZ004unoD12Qqh7irRxk6shKlp1+BT7K2JZ1OYG2Tegmx0K/kOFKdx8U+XLE
	 2jk/XReDVssABRC5AIk7c5TYtW9JKkGmLx5RUXQzQ1BRr38HwJ6p2hc65YNhQ4yOUVBVt
	 HHxT00NqAVwTeUa7XRrs5aL1rRcFoexxS83pl2svQoOSrY6PM6Yz5DqPUI5Hpi9jNmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="eZpFoXq/";
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3448606A32C
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 08:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3448606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=eZpFoXq/
Received: from epcas2p1.samsung.com (unknown [182.195.41.53])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261203083229epoutp04608c7f75eb2eb82fb81d44387fdfa873~tsUgcTthU1800618006epoutp048
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 08:32:29 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261203083229epoutp04608c7f75eb2eb82fb81d44387fdfa873~tsUgcTthU1800618006epoutp048
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796286749;
	bh=564LcB7PSVAteYO45C7DxWM6VYcAka1LssAdPm2v6zI=;
	h=Subject:Reply-To:From:To:CC:Date:References:From;
	b=eZpFoXq/GFS9VXhczm0oDM1I44M3/wx48TIjOV+KMB1q64zLlGcs6o+KUWKTKdzqM
	 cYVH4ajq+qHGR8U77473XSS3h6IT1a/7wuLC7TX1MIGmIZ7pelgD67xdCa5reF7PLr
	 7HaRFQsPeKfBlKOjI5RExuuGp8MURWeSJKzIsnlc=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas2p2.samsung.com (KnoxPortal) with ESMTPS id
	20261203083229epcas2p2d51ad3e59d9d9785744483e2a44d7d95~tsUf7WwMi0786007860epcas2p2a;
	Thu,  3 Dec 2026 08:32:29 +0000 (GMT)
Received: from epcas2p4.samsung.com (unknown [182.195.38.212]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jg7Cw5Rzqz2SSKY; Thu,  3 Dec
	2026 08:32:28 +0000 (GMT)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: RE: [PATCH 0/2] block: write streams on partitions
Reply-To: keosung.park@samsung.com
Sender: Keoseong Park <keosung.park@samsung.com>
From: Keoseong Park <keosung.park@samsung.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>, "hch@lst.de" <hch@lst.de>,
	"kbusch@kernel.org" <kbusch@kernel.org>, "hare@suse.de" <hare@suse.de>,
	Kanchan Joshi <joshi.k@samsung.com>, Nitesh Shetty <nj.shetty@samsung.com>
CC: Keoseong Park <keosung.park@samsung.com>, Jinyoung Choi
	<j-young.choi@samsung.com>, Jeuk Kim <jeuk20.kim@samsung.com>, Yunjae Jo
	<yunjae00.jo@samsung.com>, "linux-block@vger.kernel.org"
	<linux-block@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, SSDR Gost Dev <gost.dev@samsung.com>
X-Priority: 3
X-Content-Kind-Code: NORMAL
X-CPGS-Detection: blocking_info_exchange
X-Drm-Type: N,general
X-Msg-Generator: Mail
X-Msg-Type: PERSONAL
X-Reply-Demand: N
Message-ID: <20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d@epcms2p2>
Date: Thu, 03 Dec 2026 17:32:28 +0900
X-CMS-MailID: 20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 102P
X-CPGSPASS: Y
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-223,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d
References: <CGME20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d@epcms2p2>

Hi,

Gentle ping on this series.

Some context on why I'd like to get this moving: commit e6c8140bd06d
("f2fs: map data writes to FDP streams"), merged in v7.2, makes f2fs
tag its data writes with write streams. But bdev_max_write_streams()
returns 0 for partitions, so this never takes effect when f2fs is
mounted on a partition of an FDP-enabled NVMe namespace.

The series still applies cleanly to for-7.5/block.

Jens, Christoph, any comments on the approach? In particular, I'd
appreciate feedback on whether a per-partition sysfs attribute is an
acceptable interface for reserving streams, or if you'd prefer it to
be configured some other way.

Thanks,
Keoseong
