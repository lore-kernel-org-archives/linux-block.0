Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624011;
	b=IFghCzfmohDMDkmCcZ0oSu/ds+OiwnNZllM9gkH71CyYRDZsox4tiIX68DGwiwd0PdEs
	 CqV5N9VvCYmlPFVKc13wX98xc2+PH6DY8uScPdWOK/c464pI388nh25jfMOE3oH7iQrNM
	 NFzT2W8NLkNAgonFBZbeWr7QHE25c6aeVSJiJ+7TAJZhb0pSxLnFnSnbDKppRTCW40C7p
	 7pAni/Q7rcssgAtQFW6vd9+RQ9Wz2u5lMppWNgWg4XP4hgOTj3kxuWT0SbUTUmgnmlnnW
	 Ni8ureOZVBD8IrHamRZhxQ1ln7j9Tt6vlJHSWOiDm8iTUvtoby4ctmbIX+c575yLZlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624011;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Mime-Version:Subject:Reply-To:Sender:From:To:CC:X-Priority:
	 X-Content-Kind-Code:In-Reply-To:X-CPGS-Detection:X-Drm-Type:
	 X-Msg-Generator:X-Msg-Type:X-Reply-Demand:Message-ID:Date:
	 X-CMS-MailID:Content-Transfer-Encoding:Content-Type:X-Sendblock-Type:
	 CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=oCfTD5gXq+tNq0R8AhqTvmMv4hBiuVKSEFO+0LyY/EY=;
	b=CGCMl1t6Hpi58z9yOB1CK6juWQUJgi50Ov2P7h47YAlb2zLJ7vHxyAQn2rr2QbVZ+NEW
	 DDs2lxlzdUs9f6MIdRKHV7rhYzK2c7KRcZ/gfnFEtAKxM4B6rCy4MyzW9yeXnVQ/I/i6A
	 UhU8QHWhy93Lhj9VMFzdg0XPvsZFnRGnr8mB6XtYSgBdnMVHagsf08mzT8gt+4S+kUSkT
	 1yFkwMNA/gCBGZxzZ5cfZLsL8SOVdGZ6HkCMuRJmxKa8Xnw+KG+tHu2gOAYghkyhxKAEN
	 zS9l5e2HfAS1sr2dFUW6Nn8fyEOKBa4KwEUbjndY4xOPc4CHFm3TRS0NtHk6sr1+UDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=vgPean1W;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFCE606A322
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 06:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFCE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=vgPean1W
Received: from epcas2p3.samsung.com (unknown [182.195.41.55])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261207061321epoutp020709f48cabfc13c0ed5530ba4c77cdbb~u5ALJDUs-0485004850epoutp02M
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 06:13:21 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261207061321epoutp020709f48cabfc13c0ed5530ba4c77cdbb~u5ALJDUs-0485004850epoutp02M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796624002;
	bh=oCfTD5gXq+tNq0R8AhqTvmMv4hBiuVKSEFO+0LyY/EY=;
	h=Subject:Reply-To:From:To:CC:In-Reply-To:Date:References:From;
	b=vgPean1WUeD/ps/E7XKhBp35uAmQHQ2wKsQZIfNIPs9V+UDTfcAM232W91AUv/68S
	 Rv7y5D+m5ZZqNE+FwlQVZ2/GqFUArtbTPS7HhzKgoOqLqENuRlvsyXhzbg9qkAGCAA
	 FB9XPZxXuePvGuNKTI5OmBOkYx0fax3ev01qQajg=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas2p4.samsung.com (KnoxPortal) with ESMTPS id
	20261207061321epcas2p4f6dfef3f064631deceb8368522a1c26a~u5AKu4WZ70964809648epcas2p4A;
	Mon,  7 Dec 2026 06:13:21 +0000 (GMT)
Received: from epcas2p3.samsung.com (unknown [182.195.38.210]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jjWxY1c8Mz2SSKm; Mon,  7 Dec
	2026 06:13:21 +0000 (GMT)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: RE: Re: [PATCH v3] blk-mq: scope the no-sleep requirement in
 blk_mq_alloc_request_hctx()
Reply-To: hmi.jeon@samsung.com
Sender: =?UTF-8?B?7KCE66+87Iud?= <hmi.jeon@samsung.com>
From: =?UTF-8?B?7KCE66+87Iud?= <hmi.jeon@samsung.com>
To: Hannes Reinecke <hare@suse.de>, "hch@infradead.org" <hch@infradead.org>,
	"axboe@kernel.dk" <axboe@kernel.dk>, "linux-block@vger.kernel.org"
	<linux-block@vger.kernel.org>
CC: =?UTF-8?B?7KCV7J6s7JuF?= <jaew.jung@samsung.com>
X-Priority: 3
X-Content-Kind-Code: NORMAL
In-Reply-To: <562f7e29-5613-41fd-be2b-960aaa8b10ec@suse.de>
X-CPGS-Detection: blocking_info_exchange
X-Drm-Type: N,general
X-Msg-Generator: Mail
X-Msg-Type: PERSONAL
X-Reply-Demand: N
Message-ID: <20261207061320epcms2p56b8a46088b84ad1eb26630a1dd70b494@epcms2p5>
Date: Mon, 07 Dec 2026 15:13:20 +0900
X-CMS-MailID: 20261207061320epcms2p56b8a46088b84ad1eb26630a1dd70b494
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 102P
cpgsPolicy: CPGSC10-223,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261125073914epcms2p653a329ef9213d5a9e2f74ec5401a3018
References: <562f7e29-5613-41fd-be2b-960aaa8b10ec@suse.de>
	<20261125073914epcms2p653a329ef9213d5a9e2f74ec5401a3018@epcms2p6>
	<CGME20261125073914epcms2p653a329ef9213d5a9e2f74ec5401a3018@epcms2p5>

Hi Jens,

Gentle ping. Could you pick up this patch, please?

Thanks,
Minsik
