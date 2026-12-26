Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798256964;
	b=kVeZtGONZoT1lVa6GAY0LkKT0NNH06ZFkxxRqmpj/5vWsKJHP1lJmL7VZgA0kldiiDwe
	 fGD9FAaHCPP1uIWCJRAB4zyG6gIFd67FRNkrscrxXZP2jzchLiYPksfKRaP5D8Z73lc6O
	 3sTp7guiGGasOCIlpFm5IvrvHD1tEtkqBCrEDbdQ9rUrFMvzwX4v1AtCFla0q44Sne7df
	 E6cCwvyiIYX5f8if9TvGNU90cG7uTt3wjINuvqVyOY0k9YP2PCDfAt6ZduUqOW4OVQLMN
	 lZWqIrAweFjkxDa8MxSNEKbxEeFzAUkYuWyptdH5BbpG/Bm+RRhgiWDsz3G87aRDadQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256964;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=S8+1WSmTc3OLLYM9TxqnB3vVqkA3JTVfUloWQY9IsOM=;
	b=ZpyRBkKNxib9abpH5CdhZJvRi17amZGFLV7wqNf+skDIwTo3ItuJD79djTycjHr1xjhl
	 VEKuta4zkDg6t6Xe+3HXQltK8keF8xl6yalLri6WWox9HJlDRkFz0DBYgs9Forjca1GBw
	 pmsxZVbGIiN9HAavmwW1pQeVO1rE4picjw6jFL6t7gWjFH/0ZNoBW7SX8/GXyLOgx4/Qk
	 8IOP82fTdOiFxOyFYUQ2kov074tizc394X1tXmAnEyLwu/P2WPDu9jaLSTya0ckS5h9Sa
	 xAt5wEXvHJTm//vLT634fvj22nTJ0+932ux4pDQtQTy4f/yiuS33jOa+LNPw24Ax3sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=LWzAcEfU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0412D606A31A;
	Sat, 26 Dec 2026 03:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0412D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=LWzAcEfU
ARC-Seal: i=1; a=rsa-sha256; t=1798256946; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=MySEIwAgFqfVnMc5z/tPCbfsE5TEIIr/LD/LBKkQU3cfCRtEWLN9bUXgtpb2fNOowZoF9c2wF9hnibRzjTD0z8KqhG2zLI2gxmlAQeoU8zajnemh3h8Ww8jX/YbNfmgqUgyGZkfs8XkhW/037NWmt3vnIENZ41zqhTNAheg5srU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798256946; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=S8+1WSmTc3OLLYM9TxqnB3vVqkA3JTVfUloWQY9IsOM=; 
	b=GcDwAfWMA/KsTG3kG07kG9uV1I6ExuWqOVAA3cgGHyAqcmPjMSylMbYTEbmhqVyge6BgdS5acdhBGeByUHDPmmYy6RqPrNxl11yneg6gI3+sn5OOnCve1q3+Gz1MRCVHuUTrpPQQS5yoLJzFqZmDVlw7Okg4pfbfRMEakg3ZHZk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=LWzAcEfUx5BQlsNls3V60nbjSdtcpaXZg3JoSw1BdellxFCLviHy0lLe3lOTmnC4H2orrHqIfQ/96IvfBd0/nh0zoxQ12XJUvfVKP2zMl41JueEmuf4ooTseuZJhqxunz+g8ANHXHHrcz4nhb4fhjHSxT3hHtoaR2co9ulK+n8o=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=S8+1WSmTc3OLLYM9TxqnB3vVqkA3JTVfUloWQY9IsOM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798256944292390.2463673983359;
	Fri, 25 Dec 2026 19:49:04 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Reindl Harald <h.reindl@thelounge.net>
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: Linux 7.2 regression - udev setting scheduler
Date: Fri, 25 Dec 2026 19:48:54 -0800
Message-ID: <20261226034854.73504-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <077dd42e-cbc9-4c23-a5ef-3d20e4fc7757@thelounge.net>
References: <077dd42e-cbc9-4c23-a5ef-3d20e4fc7757@thelounge.net>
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

Hi Reindl

> the rules are in place since at least 2019 and with 7.2 now fire errors

Thanks for reporting this. The fix is commit 603523fd5466 ("block: only
serialize elevator switches of the same queue"). It is in 7.3.5 and
later.

7.2 is end of life so this patch won't be backported to it.

Please feel free to let me know if you still see the regression in the
newer versions.

Thanks
Laveesh
