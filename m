Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027871;
	b=flYO6qyPKPFvVSg010EkinxGchBbQtfiNpE8WyrVe37HM4lyVcCaUv1j6RqPtf+aoE8l
	 BXhIGYMxLxyk4HuT+AUMy3xo7zxbVM4c6dWsHe0Gz5VSDJaq8bJT0qxyvZ6cNvyk1PbkT
	 fKvuP5/N0oGThAA93Q1RqizQ54LdXMQEJ+kzvzEDX2F1ZI0UjslDqla9uOR4o7pMt+mNG
	 yc89WCe1VfdcGiwuJeHhTlk8zv4cLjzyFOIM2PUyCiOZ4P0DMgEAws5ryFo91sTaB/QLY
	 esV3/uLsbGBJcLpQpoXc6VrQSt0ctLCip1F2EZNPRSFu+oADuzQd0T2A9WpT3DjfDuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027871;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=10ELxo0uaT+WxVT5vKyaBz5aJUL07mGUzuRlKOvqmz8yEEXUcbT7A1CRR8a3iXMhMwtS
	 qJJFiIN8W7UtDTg/Afc9Ol2E2p3XSN7/tjccb503bDkUNrYm1jbkzrOqnfu9OB1GWVFpm
	 YOjpUuXPYESpFVPtMxyoLr+f/z2uW5OKB/nF937BHcD3YtXQfXe/FDzePHhzG8EhCwkbx
	 vIXE7jonXovl66lqTI/vFfpeUysUHCPW0YQ0buloyGe5Zji1fKd1q2r6g2NX9m1XzP0CR
	 dVqDSYIO1d8WkHS2h0s3jlIDuPzLtmz3SckkjtyuGqXX4mIBtxEKi/5dtKR7eeWGZ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180FD606A31C;
	Mon, 30 Nov 2026 08:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 180FD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id D9DDD68BEB; Mon, 30 Nov 2026 09:37:46 +0100 (CET)
Date: Mon, 30 Nov 2026 09:37:46 +0100
From: Christoph Hellwig <hch@lst.de>
To: =?iso-8859-1?Q?J=E1nos_Szathm=E1ry?= <szathmary.janos89@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	Ming Lei <ming.lei@redhat.com>, stable@vger.kernel.org
Subject: Re: [PATCH] loop: only write back the backing file when direct I/O
 is used
Message-ID: <20261130083746.GA10453@lst.de>
References: <20261126233710.42048-1-szathmary.janos89@gmail.com>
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
In-Reply-To: <20261126233710.42048-1-szathmary.janos89@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
