Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798256474;
	b=Bu+MjbeTevxNYLoFsqwvjJTpSNWKN1z9EQ1L3SQFgbLkJeUXlAXCyBqWK1ySHkM7/pNj
	 STvyl8cv8HjB4I3s6ArzeQ94gdBKLYXws4ScLwVPC761vfq9iQHWHME0l7Ah0UVH4IARO
	 Dqm6kcTMvSBhZlABi6taHjszKPf2gWQ1EHwRRny2ppPTLUmYe3leQ7sw9zSgBX+F1f1RI
	 7RLejnzIhXIUsReEtlfsmpUMIfJz7j95tz/rcRl8u5cnUqQk+rNC3Ny+lSSgSw5oVgqci
	 Rjxz7Qre997bOWvNiHA22iFOmqvqOuElOLuRi2UkgzMKwxbADI1dSjb/xhCOahv+V0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256474;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=iTL9Ssk8FOfvQiIXYMMpMkbp+4+UwyxMTczzNAyDkRA=;
	b=J244L5KoExiLxgzeSh8rhANgI2BHAfgXH3jQtERoCesHgxYoW6fu5aiGuO9lEC76lSwM
	 IKdynHVid0y8Sh9PvXfBeMOKXBfFmYxuw8LApVm+obUE4qgLR2v6G2CRuPjLLSymlfnrF
	 GanyPhhiEQHz3KSkc01l0GG1NuDlQGFTws3QCBetE6DFAo+GcT/us8OYambD0NVh00B0w
	 cuC3fdsvXW2rnU/fZhajugi3srwsaB3WYBXJo+/eRypkHg3DJa66cu9hkVi17DB/OawFp
	 k3PTDeCZQsgRulerI6tFfkW3apKw5ZbYJt2RFrTBJ+jHLkungCriAeZ4e5mb2mTtfyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=JdVdtXsB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9794C606A31A;
	Sat, 26 Dec 2026 03:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9794C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=JdVdtXsB
ARC-Seal: i=1; a=rsa-sha256; t=1798256437; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=S2dO+sAL+IyF7PaSK5HvCqlkrB5HZyZEp8fyU5Z/MbxqBX+TCR0eDdU7r8iVoRNM8QBcDOXX42tTei06YGuveE4hT3DDSRWd1QiV5cxyO2ZsCvpaee+1Wawk+pwJw+DGqShj6bvBTR5bEmrwdqPNW7ZK7+Hjy5I6n9hMUmwJudI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798256437; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=iTL9Ssk8FOfvQiIXYMMpMkbp+4+UwyxMTczzNAyDkRA=; 
	b=Aj0J8ihogISnlTu4ZXfV9k79BJe8O/W6bp3UqXo144J2RhruYiqBQruyBdrcOcH4AbrWhKF2w3YvNpXEm7mzn17BvS0Jem26bRj82ptl9fhPWnvxHUXFjj7SOQA/heE+yCWvLL9W6OoACfSR56PPswAOMbLCXflO3m9hPqfcEao=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=JdVdtXsBWf6zYWYvoaewzC50ZFWD2egGHUKn3COIukcyJBD/CJAJdHHe/vfIPit/a/ATkc21V+uPMEO3/ASoCgUCs78ZoIqbcdJ2bEdA/ltPY37BOggGkHcrwkVsdFVUplwFAGHtnVwJtETN+X7EoVm13fN0fSkeNKyYDAE/k/s=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=iTL9Ssk8FOfvQiIXYMMpMkbp+4+UwyxMTczzNAyDkRA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798256435746730.9060520025931;
	Fri, 25 Dec 2026 19:40:35 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Ming Lei <tom.leiming@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Yu Kuai <yukuai@fygo.io>,
	Reindl Harald <h.reindl@thelounge.net>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] block: only serialize elevator switches of the same queue
Date: Fri, 25 Dec 2026 19:40:29 -0800
Message-ID: <20261226034029.73139-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <at3xNpJLZ1PeGKUA@shinmob>
References: <20261023201704.20577-1-laveeshb@laveeshbansal.com> <at3xNpJLZ1PeGKUA@shinmob>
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
X-ZohoMailClient: External

Hi Shin'ichiro

> FYI, this patch looks similar as the RFC patch that I created before [*]. It
> adds another mutex in similar manner as this patch.
>
> [*] https://lore.kernel.org/linux-block/aiqaXfTqCLMu2DwF@fedora/
>
> I ran whole blktests applying this patch on top of the kernel v7.3. I
> observed no regression, then looks good from testing point of view.

This one is a bit overdue. Thanks for running all of blktests on v1 and
for pointing me to your RFC.

In v2 I dropped the mutex for a queue flag. It is now in mainline as
603523fd5466.
https://lore.kernel.org/r/20261031044141.5569-1-laveeshb@laveeshbansal.com

Thanks
Laveesh
