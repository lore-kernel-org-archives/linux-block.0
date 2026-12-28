Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426117;
	b=FjwIj85UgAz8Ki9orC0pKS3+sIuGuVfRDdK55r4Mwux87RsU4bWz4dLeo8zLdEmEvrSY
	 mKDC8PI6HAUY2Gg016M9WZQJL0akzgLrNmZruTBvPZTtXKJeBGmSj7GQdm4SCYJb9XBvC
	 WbgbU2AxHNr1P7OJHzu7g/oa1a9R63jqAFzu5RYOZfN0qRAz0eaOfxSJ5kVcdiFeg4uUa
	 7Sz+K9YRM2r29kD9p0SUlkjk2RuaMUttTJmHGbTIJCgtoG1hi4BdBA52bRiF6/8t6ZoIC
	 nqMXYZp/K0MCRFyIIp5zqWZquQA4+QoV0IEh7m5fXxumOKkbxO9w34CzlmCMyo54hZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426117;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=gKU+N4h5p9qgmzDsv2Y3qs/2ov92EG0XlFSxkRdmv2I=;
	b=CTGKsiBfKiLcsoe7C3fHAofkMm5Syk+ewHR85iR/HPjz48VI1P79+7zeWkAUHSTENtBk
	 Zk8R4cjo87WmL1aSCZFHeW/cq/c8wHzWnZB658oeIhlUIh1uRuUiiS8I3ZDlajvcx6E4v
	 bWLhweY54tADJp77fURlhp4q2fTKzrLDqH7Oyzj9zX/5HJyz6MWRspAmS4b4kbaKvRgU3
	 4OmuJWYQqo9ZFTxvlqb2BqaiwJQ2cp2k+r3nC3Lm3suwrxs22BIWVoK3EVNmPFDYZUVK4
	 2RQpvLR8X4WMNCiUSz849W/scplVSxAGIOCVR4vsGfIHanJzPNNI83OLwyWyeIw2jtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="N8P9Nw/i";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8015A606A6A1
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 02:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8015A606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=N8P9Nw/i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=gK
	U+N4h5p9qgmzDsv2Y3qs/2ov92EG0XlFSxkRdmv2I=; b=N8P9Nw/inFE/QMrGHy
	xTHzFUWOsfQHj/nt75ePDwVyQD2Bf2m3QjUVkWjJRqKaelkWLG1vM2PvVb/JUDwe
	EeaZdmuUOYc9ghBUpmfliNL6bAAMtImD59TgMVPvQDFLToYYBr5yP+EXyy12P0tG
	EqchLH2yacy4JWIrDeI5Yy18c=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnb1_PzTFr7GErRg--.12653S2;
	Mon, 28 Dec 2026 10:47:44 +0800 (CST)
From: Yang Xiuwei <yangxiuwei@kylinos.cn>
To: yangxiuwei@kylinos.cn
Cc: axboe@kernel.dk,
	hch@lst.de,
	linux-block@vger.kernel.org
Subject: Re: [PATCH] block: allow polled dio with user PI metadata
Date: Mon, 28 Dec 2026 10:47:43 +0800
Message-Id: <20261228024743.389719-1-yangxiuwei@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224024238.4123964-1-yangxiuwei@kylinos.cn>
References: <20261224024238.4123964-1-yangxiuwei@kylinos.cn>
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
X-CM-TRANSID:_____wDnb1_PzTFr7GErRg--.12653S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUjlksDUUUU
Sender: yangxiuwei2025@163.com
X-CM-SenderInfo: p1dqw55lxzvxisqskqqrwthudrp/xtbC6RLOX2sxzdLHUAAA34

Hi Jens, Christoph,

Please ignore this patch.

Sashiko found a serious issue in it:
https://sashiko.dev/#/patchset/20261224024238.4123964-1-yangxiuwei%40kylinos.cn

A fix for this was posted a while ago, but it hasn't been merged yet:
https://lore.kernel.org/linux-block/20261028164415.1262013-12-axboe@kernel.dk/

Sorry for not bringing this up earlier.

Thanks,
Yang Xiuwei

