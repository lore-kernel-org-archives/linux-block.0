Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547709;
	b=lUVRUJk4hpSgr/0jNChwGUt8TjrVis5Kl4cOOHKwm7YIioN/AQIZZsDYV8G2SksMs2JX
	 N1IZUNmXgoMPcqDB3Wt1pIBA1MBhFmEIHZiP8fkPrGkQDtms3x8QvjorO+QdvdCQoeh7X
	 rQwfbH8E6ROTuSmpogjJRgEGAxaHzslvkhXvwVGKJSnhdfUzGA3T1RooBKXODx86ubTte
	 gRXjTlEo7yJRUul6NeyMnECrvMSCaC3ugFZD+2eYSq7EUIdKFheI6e0kbT/mgO8Q+HJXj
	 jfjmq4ypCB749hJxyCR7XuP6qZsnJnfPJjonH4ltfbQ7ysSYLZv72pZtj+JuQ3lh6ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547709;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=EC5JEjB4aS0ju6a55wxUaJ3939SNKA/pZBcm0GqStgA=;
	b=w4uecSQaeJggCZSB1IodSTYmXc+lAAS3bB9ohcf1JIMv0BXCmY4OD808bjqFa4y9rD7i
	 /0J0SMPDTvPTVYx8MKmx7NQrUpCnlPpxko7NnhjoGUZJSelS3Lcf5vXgFKDUSb5IH0syt
	 obv77+0homeaxjINfaahkztWq4jTIEXmbcCFwpRvnGTiIK+vDGM59wv50aSpeUjyK7vG0
	 A8Yf2+5oXNTP7pVAoYb8J3xqYgnBVaFp5sI5YzC1GZ4p90QMMVdr+J+YaCxFaTgUZUugi
	 TpYGW/JSSMxns2Y6ySaBFCQtyz9CjpT676gcx1XGhzNnr58wYeOrOEPrOga0gfpryyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="mSI/I80u";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD63606A68A
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 12:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD63606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mSI/I80u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=EC
	5JEjB4aS0ju6a55wxUaJ3939SNKA/pZBcm0GqStgA=; b=mSI/I80uwWM8JdbDd3
	4FMtZTLRGlPtYyADJnA3adAT7nneUQ9BmpFa/SOv/eT1SBocrYBf2qXm01mSqNt7
	eBSWKbm89fE/BpkV8fdgAbgnkrSDOTUZ5rvxmiqWu3PRckKE6P68p6oZnNQJyp+i
	U4sRfD9GoweVSFeP2pCpGd3Q4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDHAXXoqDNr1p9xNA--.43581S2;
	Tue, 29 Dec 2026 20:34:48 +0800 (CST)
From: Yang Xiuwei <yangxiuwei@kylinos.cn>
To: shinichiro.kawasaki@wdc.com
Cc: hch@lst.de,
	linux-block@vger.kernel.org,
	yangxiuwei@kylinos.cn
Subject: Re: [PATCH blktests] block/049: accept polled PI I/O that fits in one bio
Date: Tue, 29 Dec 2026 20:34:48 +0800
Message-Id: <20261229123448.3146215-1-yangxiuwei@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <azN9WupmpxkG6Vy6@shinmob>
References: <20261224085914.475579-1-yangxiuwei@kylinos.cn> <azN9WupmpxkG6Vy6@shinmob>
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
X-CM-TRANSID:PCgvCgDHAXXoqDNr1p9xNA--.43581S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUjZXoDUUUU
Sender: yangxiuwei2025@163.com
X-CM-SenderInfo: p1dqw55lxzvxisqskqqrwthudrp/xtbC6gkMnGszqOk23wAA3D

Hi Shin'ichiro,

Thanks for testing and the comments.

On Tue, Dec 29, 2026, Shin'ichiro Kawasaki wrote:
> I suggest to make src/metadata-iopoll print to stderr how the 1)
> and 2) are handled, so that it is recorded in the FULL file.

Will do in v2.

> I don't find fs related code in the patch, and was able to build
> without the line above. Is it really needed?

No. I'll drop it in v2.

> Shouldn't it be 1 here?

Yes. v2 will return 1.

> The submit_pi_rw() below does read operation, so data preparation
> in the two lines above don't look required.

Right. v2 will drop them.

Thanks,
Yang Xiuwei

