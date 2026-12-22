Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923749;
	b=08Ht1Le7Jr5/Sic3t9jTa68HNph+8IpvABgTLVASalPxT0AVG9MBvIENte6GfOfC47f4
	 vO0G8MgcrKU0+y7zFd17UyUspjJ6svI0qSnapkgPgSeRWUwX/eNvUGaK+3Dj03v8XEo/r
	 OSkf10rukzKW27eYdu3nMQbSvHQWlm1T9oSdKoHavctZBRsZU1UvwjzukQCbLbG1pJ2Ed
	 tIrELO6xYBK9xzpzqe+8Td0B9dkFTy0wnMmaTEpWNcNxdxoJxxbFu5xscVAeH8oYtefa2
	 FhJhoRQbZgJjZA6yGMuS9XOYOHVLwJpkP6h8i5sW5VLp2WJPWuoTQBwK5a91+zDfxxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923749;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=pe1drhWY4BGWmCVu9bj8g1TKKpbRt8VLGthY51C8x3I=;
	b=WRFTbWzG9NaajIGYj/mgjuMKbjJGpFghkmhvwnXvR2qRtuq1/uXQ5bqurrR5aDvdVS20
	 Qwf3Sh+B/r9VAYEX3XHpPY86S9xdTLgqRhrLID6rGxhBz4Co7inTBU3cT4s2kea6sGySh
	 pfAYdgb/oOg3a0C2BjLw1hEZVsPK+TqUIqLQN0Cq56chgcMn1NiSpJqZhgikmpWag1Kpr
	 6aJzZsMSvvys3zmvU4PFjNeX/bpQ8bl4y547ortHwMeYIUVeexHLyR9QMLnVvYbF2W/TM
	 LDfQSz2f9QFAPIKPI8mpHAcHmgubgKpV/Vfq2pUbqjIdXvAskxa3LwEpXP3SEAUccgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2393E606A688
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 07:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2393E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 31FE268D1C; Tue, 22 Dec 2026 08:15:46 +0100 (CET)
Date: Tue, 22 Dec 2026 08:15:45 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH v2 04/11] block: split bios to the integrity segment
 limit
Message-ID: <20261222071545.GD8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-5-kbusch@meta.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217162413.3308252-5-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

This idea looks right with the various implementation issues pointed
by Sashiko fixed (modulo the whole racing format change thing that
can't be addressed here).

