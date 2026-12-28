Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438283;
	b=RVKzUmE1z5WpAsZ0hAK5Gu2liiPByIhIFK35hwc1XWhT7vlpSD55Svlh6mWaobnYYn5R
	 vhq9kBKjO5gGB+9Wora9MnPs/Dh6hp+Nb/jPNCeLxKspYVHiOpoo4bvfAhGqidwqRCuKg
	 m5/YeRYzCGgWUW2g6txqVunzslShDHMN3bmmcK9QWD2fyox+o+T55Aze35cGqGkrXf3Qr
	 DmJBUuRK3enKtb/RAjUlauuTCP3NQKW0t3n4gES346pDxcXSZtA/SY40kEUew8hepnXuu
	 MmFa/QdMOawMdl7n4cMI+zjAthypwksUmVJiH2fwl9roy4DxY7lKJswC+CBBzibuRLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438283;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AsqPvujxqL0lziKJmR7ZDOeOD9tEWEPLMfTeEb09bmk=;
	b=JjHG0iKBbgk+QnlicBYceOPko7ug6LmZ+2cWanOQAEUHNzVEQK8BqoiGOns2FhFqRAYZ
	 s/yyyU05Gd5VAV0Me1VK4PicciTx/gaRdLVPMNXZrSQZWkln1HxjlYcjn/ihOvXH37kIy
	 J+LB7M9+CZFc6DcGjtNU0fQw+mgYKDzh8MwOa6hf2sOHlL5Mwe8MmnAVtVmQoM3PiySJl
	 Ag6tFaX8LAYuQ4+JPguf0m9llpaa8tK1jmcGrtnpZm6RV28hj+KGTTKWrD0rZ3HtN5r2P
	 4pBxAxlc/dwkPVTzeUhpqonPB9n5cuyFj//ggyxlM5GlrOTte5wb3c4zFWA4Uk6gJ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.99
Received: from out28-99.mail.aliyun.com (out28-99.mail.aliyun.com [115.124.28.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8393D606A31F;
	Mon, 28 Dec 2026 06:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8393D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08576126|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0128372-6.90939e-05-0.987094;FP=12963282422314159673|1|1|4|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=chenliming@kaihong.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kXZhPRn_1798438270;
Received: from ubuntu.example.org(mailfrom:chenliming@kaihong.com fp:SMTPD_---.kXZhPRn_1798438270 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 14:11:11 +0800
From: chenliming <chenliming@kaihong.com>
To: Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>
Cc: linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	Chen Liming <chenliming@kaihong.com>
Subject: [PATCH v2] null_blk: reject invalid blocksize in configfs
Date: Mon, 28 Dec 2026 06:10:37 +0000
Message-Id: <20261228061038.1944650-1-chenliming@kaihong.com>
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
