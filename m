Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193021;
	b=M+cJNO7Hk9jCFhSwlOgpI0hh5aE3ZPsgcrpgUhVOAdHARm33hQpfYvhYy214qNLWJ9q4
	 IWWMBAl3Qp4K6RVG/4zSMr8eqBT6OO0QCFiSkgDQi0CbaBqaHLau2jlIVkFry9nXgtY0N
	 ujfdItnyPhbP8IP1yxmDWkA8J+4y1+ESvDsrf+8w3quvA0W+/qQrwjPdVhS9OYjz5DcjE
	 r0oe1nXIAKUjhAcIREbAyL5atZKmMt46W73zgz4vFeREF331gah78C584VedTjA94gmff
	 T4kEpLbX5znyqd/gAc9QdeNju00bVvqD4nYqSoDYo2xWBOvPcZpEIb1mus+i/JHGZ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193021;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=N6pxy+skTbVzL3MPI6a5o9yw6QgncxGzcbXHwnNJkWiuwRu3KYRTObiHYS8Kvovm01wp
	 TiD6IzcUW3kj3G4pYhuD584rJhukM8rWNU6YJwSFA1GRoKbQOV+1kkPZaQkAJdEE35ZQR
	 0twhArczsjDBYUOF03gZWQcuHyaAbdyxgd1TRGfjBEISbMlW5MDS5LaSls7auRS+mYZCD
	 MCDDDkacfOSr0Yyf9RyByImGG71YenKtCjvP248TTLZRdn8I2R4v9nwGKwDyUGEpfp9+9
	 e7Jak7XstsMTOe7ElT88L1/AIlC0pHuey8svgmq3HavKxprcLGYFzwmKiCfxIUc4jkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C897C606A31A;
	Wed,  2 Dec 2026 06:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C897C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id DE15F68BFE; Wed,  2 Dec 2026 07:30:15 +0100 (CET)
Date: Wed, 2 Dec 2026 07:30:15 +0100
From: Christoph Hellwig <hch@lst.de>
To: Bilal Hashim <AeeSec@126.com>
Cc: Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] zloop: log new device before marking it live
Message-ID: <20261202063015.GA3125@lst.de>
References: <179615132148.19728.4925137631421296369@126.com>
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
In-Reply-To: <179615132148.19728.4925137631421296369@126.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
