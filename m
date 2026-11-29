Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978822;
	b=ANxPB5iiBkrVeqR9Y8FsT2bfT5PSCbXkw9QvS1Kg7754FUrnBS4L+YntQUlE7ETN2J3V
	 ZWFpp4uAJUlcvSIRrHa6+F5RqHgS/61lw4EuH2Hh2BsFaqgiIcIyqvXdEot0Kwc9BRvPl
	 onH8hq1tCTv7wHAjApMHaddTWS4gHjeXnlRsDWwvyOUGkMgPfq4FBoab0meWNxkj6uPii
	 +FQ992tM/12Il5CTVmrqlaGtymmeyc4g3U6Fa2/6mdZVuQnw5xMvBbYEHdk3cLjf7mHd3
	 VF8/ZaU/k01rtBMkNt7TpynmD43S/WnVnvKJPjfkJiZpPOHBnLvz65/H2c0zwspcrVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6chGXDISnB4Rk8gFXozM3T05L5yBbQsYzmeIRBGB7AQ=;
	b=u/1Oh1xjXnVYLUeJBiiJ8oy1qRM2YAnr/MCejnKkHnNstC+PUwWMWPscnlTSF5zCFCY7
	 NxKLu3lWqusf5KkCaeUOzjyAdOPXNd+dNeHezQ3njXmeW/ewOWDB37328JUSsU/hembrl
	 p5n0WBawJmG4lDjSwhGbWTAxdHEDBKkGX4/8ra0LjrD6llKaYtPo8NuDu9bXjVWHIurQv
	 Jz0zIAjep+GNPO5ehaWtbFncKTDXDoI87JUNY4XGkMr72H83bN46L+1TGw7wgIhMN0RXp
	 jaVcr4H0uFSLVSTjd/lK/X9E42wuHs4GPMsjD2nafnrBvUT3V5QsYPtO5MhexgdXi9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z1Icv/5m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4087A606A31C;
	Sun, 29 Nov 2026 19:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1Icv/5m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94D961F000C1;
	Sun, 29 Nov 2026 19:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978821;
	bh=6chGXDISnB4Rk8gFXozM3T05L5yBbQsYzmeIRBGB7AQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z1Icv/5my2GKud+rS6ilNjJInCm1wIjYECHxuibkPWLDISIn8ZHYfymQcnBGamoQI
	 EHF1NefzepKiGQ58ieDszG+/p+eWvQuqHJaNHKyA2AyPXsYcfcDNaoAGdqx+jFVPdV
	 HiMOSWxtsgNCW79LOHdKJaPaStt17n7sccH4K1rXuX2grnge6GfppWtHYmMfXR5CaS
	 TmJKf1TRMuT8n4PkHM1GFH5hpEQVjzRZ7q6XkTUtv8y+isfHXcCNtfymvhsI+FdC/U
	 Xl5Z2/iCD1+DHzd3WjtZUSk6y77O6rmwq0K/XWbC4wl2wFYUzxVxBOeIh61Hb3bFnP
	 BuldihMMyFRRw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Jens Axboe <axboe@kernel.dk>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Christoph Hellwig <hch@lst.de>,
	Ming Lei <ming.lei@redhat.com>,
	linux-block@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y] block: Remove queue freezing from several sysfs store callbacks
Date: Sun, 29 Nov 2026 13:59:41 -0500
Message-ID: <2026-11-28-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-blk-612b-v1-1-07924ada0464@certik.com>
References: <20261127-blk-612b-v1-1-07924ada0464@certik.com>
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

> commit 935a20d1bebf6236076785fac3ff81e3931834e9 upstream.

This doesn't apply to the current 6.12 queue: the
queue_io_timeout_show() hunk conflicts with the queued 0ac65dbc5d50
("block: Replace sprintf() with sysfs_emit()").

Could you rebase onto the current 6.12 stable queue and resend?

-- 
Thanks,
Sasha
