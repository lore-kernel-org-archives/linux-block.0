Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437794;
	b=DQV1uBJg9lTrK5RG3dZNx5lVchcxMk1z62kRFcsQng8hl7kmul6NKfSVjWXlptlNkuWk
	 9tS5L4LVjO/ouB6VSt/NtPK4bCTvpgfijPRL8TMt/SFFTu4NBWh2qYPAX+53duTRvB+71
	 MoPyls4Sy1k3qHnRTPEuE2i+UoL2uLQrfoaznsMIINIFi44B8lnMieLSwRsWk5DMBlMNv
	 Y9bNozpDoI91SuzCc17cz/geSVIB5f2cNuI7xMjLG4Z1xw705vlWlfkE6eeVeQwKT/mJh
	 HXKxZhR7ZmVy5NLjGGSwU+ReVu1v+8cWosOv5uQT316yBuv8Tio5BgAVBvkFHUNPDLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437794;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AsqPvujxqL0lziKJmR7ZDOeOD9tEWEPLMfTeEb09bmk=;
	b=1y9KO7KETill041s8miwBYkIh1AwJfoQ65w8Y4LE0dDcgWR4vYU0dxm9xAFB40PizS2o
	 XZizI3+ovdmoXfN+Y1A304XZBGIZWziO+ttDcB2z9fJ+iNgH80DZp10/YluLTtG0tojXK
	 NvAW0mdWOlE46aSp8qUc7W7cS0cMYPdjG58jRVkB9LrRATCGC+wCdpZbOJZJj6dL2U4ai
	 F2QZWfBlf/GsZpxW4iXEwcN9ePUFcz/nH9DzRclCuYkHt4HOltZUDVZfGVabc/xRQcScu
	 ZNkHcfOeElLquZuc4DP5sgJUISpmcqsZqMzY6wHhtfsjtU+6Z+Cr6A4THpYHR2jSjzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.77
Received: from out28-77.mail.aliyun.com (out28-77.mail.aliyun.com [115.124.28.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1FF606A31F;
	Mon, 28 Dec 2026 06:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08576126|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0128372-6.90939e-05-0.987094;FP=12963282422314159673|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=chenliming@kaihong.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kXZBMXm_1798437782;
Received: from ubuntu.example.org(mailfrom:chenliming@kaihong.com fp:SMTPD_---.kXZBMXm_1798437782 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 14:03:03 +0800
From: chenliming <chenliming@kaihong.com>
To: Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>
Cc: linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	john.g.garry@linux.dev,
	Chen Liming <chenliming@kaihong.com>
Subject: [PATCH v2] null_blk: reject invalid blocksize in configfs
Date: Mon, 28 Dec 2026 06:02:17 +0000
Message-Id: <20261228060218.1944307-1-chenliming@kaihong.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225103813.1913953-1-chenliming@kaihong.com>
References: <20261225103813.1913953-1-chenliming@kaihong.com> <8f7d5ad6-4c52-43e1-b7a6-50faa1d1eaa7@kernel.dk>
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

From: Chen Liming <chenliming@kaihong.com>

Hi Jens, Damien,

Thanks for the reviews on v1.

Changes in v2:

- Drop all null_init() changes from v1.  Module parameter bs matches
  upstream again: no silent default to SECTOR_SIZE and no change to the
  existing bs > PAGE_SIZE handling.

- Keep the configfs fix in null_validate_conf(): reject invalid blocksize
  with blk_validate_block_size() and return -EINVAL before add_disk(),
  consistent with the debugfs behaviour.

- Shorten the commit message; remove the long QEMU narrative from the
  main description.

Tested on QEMU/x86_64 (CONFIG_BLK_DEV_NULL_BLK=y, configfs): with
memory_backed=1, blocksize=0 and power=1 fails with EINVAL and prints
"invalid block size value"; blocksize=512, power=1, and dd bs=512 count=1
succeed.

No Reviewed-by tags on this resend yet.

Chen Liming
