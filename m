Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305698;
	b=xUa3uMXowhYF97x3N5Nuvhxr/GqWCk7M6ifB+Ox54tUY/Drl3G9cyj4r/lZE/jsFIBpV
	 SkUXx3IRVatVIquwMbawa+xbiwTrN5V/cfEe3ruPex/aKziyqiFL+hjSNc+fVMwEAmRZy
	 9iAvaD2rLBesnr43deR0r9CuFIqTd7r0iMHez72L6857bpQW4CwQoEEC/SGC8zpDuVkbz
	 anjBbfRhZ+lXuhVUyHfbadyWaQ+R+BrD81elCcEMmVzsUA0WpwZgrO2DGwKEwYjTD5YVe
	 j3CRUWkToz4Va3rRFfe+gH7RQuhtqQJs3I41T2Vf0dU7OsUJSkh83o64HXlEvw82DDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305698;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UsYjUaRoerZdm70T/nA7KH/cYOVGhtbQYd6SdrRMxDI=;
	b=bEMuvhHLs6tSWhynyuRLHu51mR5CGIoloqST0bRHmN1mQ5FJcQYQl67effYIa9PZR+WX
	 8VuA/x2jW4g5UWsA9PcDx4pIBqnT80xEApc/U3xZDRImc7m55d7d2OuPV9oHaQAjto7iC
	 cK1CoLHiyJ29Byc6yxTf/H+hoXU6AEzvdrNFT01E2dAUud15TaiDheXE5TBD9KyhSRpCs
	 9B618wmAd6vPNpQoUBKGME8iQ49mI2bv0XGBSqkfdR+bEeCMAmFc0rplrwUQFHSPJ8VA+
	 AVE1NVRi3t91+DSexb9Oq5LvSB+dP1PwtYBmoifwxJ+Geqr6Nw6xBf7K3j+ef1Iuh+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EeS5t/ZG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A63606A688;
	Thu,  3 Dec 2026 13:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EeS5t/ZG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597CC1F00925;
	Thu,  3 Dec 2026 13:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305698;
	bh=UsYjUaRoerZdm70T/nA7KH/cYOVGhtbQYd6SdrRMxDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EeS5t/ZGWD3bQrRGx5z8vK2Na/tdfdMggxYbRZWVF94acvKmKYJgaRz4Zgvpp1V5H
	 CBygDxMlzFzSgS3ysU8fYur4IN/vdBRf5LyWsrIaUrQ9xQ6Uk1wJd8NCRcqZ3as3I0
	 deLtoWjQmsIWYRTeEdJdsEn/it0HRzA6D17kDfoz/Mj+8I38vW+06XtAzUR+MGS1Ds
	 i/0Ywo0eCueSgnf2s8T01+3XPmA0/sTKRvOUfTwtnIMeZ75kWBjslpM8hUcNvHxIjO
	 Pjy6o7lLaXywg3niho7xa3uJuR7kJjpLOoT/xA/JeUq7gGCqafFor2cXg+F0v97Eo/
	 dPn1RQiQ5jLbQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Jens Axboe <axboe@kernel.dk>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Christoph Hellwig <hch@lst.de>,
	Ming Lei <ming.lei@redhat.com>,
	linux-block@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: Re: [PATCH 6.12.y v3] block: Remove queue freezing from several sysfs store callbacks
Date: Thu,  3 Dec 2026 08:47:47 -0500
Message-ID: <2026-12-03-1-daily-reply-0019@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202-blk-612v3-v3-1-ac10f766d1b5@certik.com>
References: <20261202-blk-612v3-v3-1-ac10f766d1b5@certik.com>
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

> Changes in v3:
>  - Drop q->limits_lock from queue_ra_store() per Sasha Levin's review.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
